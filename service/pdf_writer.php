<?php

namespace tennano\osl\service;

/** PDF renderer for complete OSL standings tables using the bundled Unicode font. */
class pdf_writer
{
    private $fontData = '';
    private $tables = [];
    private $cmap = 0;
    private $metrics = 0;
    private $metricCount = 0;
    private $upem = 1000;
    private $used = [];
    private $objects = [];
    private $fontObj = 0;

    private function u16(int $off): int { return unpack('n', substr($this->fontData, $off, 2))[1]; }
    private function u32(int $off): int { return unpack('N', substr($this->fontData, $off, 4))[1]; }
    private function s16(int $off): int { $v = $this->u16($off); return $v > 32767 ? $v - 65536 : $v; }

    private function prepare_font(): void
    {
        // Use the same redistributable TrueType font on every platform.
        $path = __DIR__ . '/../fonts/NotoSans-Regular.ttf';
        $bytes = is_readable($path) ? @file_get_contents($path) : false;
        if ($bytes === false || strlen($bytes) < 12 || strlen($bytes) > 15000000)
        {
            throw new \RuntimeException('OSL PDF bundled font is missing or invalid.');
        }
        $this->fontData = $bytes;
        $num = $this->u16(4);
        for ($i = 0; $i < $num; $i++)
        {
            $offset = 12 + $i * 16;
            $tag = substr($this->fontData, $offset, 4);
            $this->tables[$tag] = $this->u32($offset + 8);
        }
        foreach (['cmap', 'head', 'hhea', 'hmtx'] as $tag)
        {
            if (!isset($this->tables[$tag])) { throw new \RuntimeException('OSL PDF font table is missing: ' . $tag); }
        }
        $this->upem = max(1, $this->u16($this->tables['head'] + 18));
        $this->metricCount = $this->u16($this->tables['hhea'] + 34);
        $this->metrics = $this->tables['hmtx'];
        $cmapBase = $this->tables['cmap'];
        $numTables = $this->u16($cmapBase + 2);
        $picked = 0;
        for ($i = 0; $i < $numTables; $i++)
        {
            $entry = $cmapBase + 4 + 8 * $i;
            $platform = $this->u16($entry);
            $encoding = $this->u16($entry + 2);
            $base = $cmapBase + $this->u32($entry + 4);
            if (($platform === 3 && $encoding === 1 || $platform === 0) && $this->u16($base) === 4)
            {
                $picked = $base;
                if ($platform === 3 && $encoding === 1) { break; }
            }
        }
        if (!$picked || !$this->metricCount) { throw new \RuntimeException('OSL PDF font has no supported Unicode character map or metrics.'); }
        $this->cmap = $picked;
        if (!$this->glyph(63)) { throw new \RuntimeException('OSL PDF font has no replacement glyph.'); }
    }

    private function glyph(int $cp): int
    {
        if (!$this->cmap || $cp > 65535) { return 0; }
        $offset = $this->cmap;
        $segments = $this->u16($offset + 6) / 2;
        $ends = $offset + 14;
        $starts = $ends + 2 * $segments + 2;
        $deltas = $starts + 2 * $segments;
        $ranges = $deltas + 2 * $segments;
        for ($i = 0; $i < $segments; $i++)
        {
            if ($cp > $this->u16($ends + 2 * $i)) { continue; }
            if ($cp < $this->u16($starts + 2 * $i)) { return 0; }
            $delta = $this->s16($deltas + 2 * $i);
            $range = $this->u16($ranges + 2 * $i);
            if (!$range) { return ($cp + $delta) & 65535; }
            $pos = $ranges + 2 * $i + $range + 2 * ($cp - $this->u16($starts + 2 * $i));
            if ($pos + 2 > strlen($this->fontData)) { return 0; }
            $glyph = $this->u16($pos);
            return $glyph ? ($glyph + $delta) & 65535 : 0;
        }
        return 0;
    }

    /**
     * Decode valid UTF-8 with core PHP only, without iconv or mbstring.
     * Map unsupported characters to one question mark per Unicode code point.
     */
    private function text_glyphs(string $value): array
    {
        $chars = preg_split('//u', $value, -1, PREG_SPLIT_NO_EMPTY);
        if ($chars === false)
        {
            throw new \RuntimeException('OSL PDF text is not valid UTF-8.');
        }
        $result = [];
        foreach ($chars as $char)
        {
            $first = ord($char[0]);
            switch (strlen($char))
            {
                case 1: $code = $first; break;
                case 2: $code = (($first & 0x1F) << 6) | (ord($char[1]) & 0x3F); break;
                case 3: $code = (($first & 0x0F) << 12) | ((ord($char[1]) & 0x3F) << 6) | (ord($char[2]) & 0x3F); break;
                default: $code = (($first & 0x07) << 18) | ((ord($char[1]) & 0x3F) << 12) | ((ord($char[2]) & 0x3F) << 6) | (ord($char[3]) & 0x3F); break;
            }
            $glyph = $this->glyph($code);
            if (!$glyph)
            {
                $code = 63;
                $glyph = $this->glyph($code);
            }
            $result[] = [$glyph, $code];
        }
        return $result;
    }

    private function hex_text(string $str): string
    {
        $hex = '';
        foreach ($this->text_glyphs($str) as [$glyph, $code])
        {
            $hex .= sprintf('%04X', $glyph);
            $this->used[$glyph] = $code;
        }
        return '<' . $hex . '>';
    }

    private function add(string $body): int { $this->objects[] = $body; return count($this->objects); }
    private function reserve(): int { return $this->add(''); }
    private function put(int $id, string $body): void { $this->objects[$id - 1] = $body; }
    private function compressed(string $bytes, string $dict = ''): string
    {
        $compressed = gzcompress($bytes, 6);
        return '<< /Length ' . strlen($compressed) . ' /Filter /FlateDecode ' . $dict . ' >>' . "\nstream\n" . $compressed . "\nendstream";
    }
    private function rect(float $x, float $y, float $w, float $h, string $color): string
    {
        return $color . ' rg ' . sprintf('%.2F %.2F %.2F %.2F re f', $x, $y, $w, $h) . "\n";
    }
    /** Convert a colour from the OSL palette to PDF RGB operands. */
    private function rgb(string $hex): string
    {
        return sprintf('%.4F %.4F %.4F',
            hexdec(substr($hex, 1, 2)) / 255,
            hexdec(substr($hex, 3, 2)) / 255,
            hexdec(substr($hex, 5, 2)) / 255
        );
    }

    private function marker_legend(array $report, float $x, float $y, float $available): string
    {
        $size = 9;
        $title = $report['legend_title'] . ':';
        $offset = $this->text_width($title, $size) + 10.0;
        $out = $this->text(0.0, 0.0, $title, $size);
        foreach ($report['legend'] as $entry)
        {
            $label = '– ' . $entry['label'];
            $out .= $this->rect($offset, 0.0, 17.0, 7.0, $this->rgb($entry['color']));
            $out .= $this->text($offset + 21.0, 0.0, $label, $size);
            $offset += 21.0 + $this->text_width($label, $size) + 12.0;
        }
        // Keep the full legend on one line even with several long labels.
        $scale = min(1.0, $available / $offset);
        return sprintf("q %.6F 0 0 1 %.2F %.2F cm\n", $scale, $x, $y) . $out . "Q\n";
    }

    private function line(float $x1, float $y1, float $x2, float $y2, bool $vertical = false): string
    {
        return ($vertical ? '0.20 G 1.00 w ' : '0.38 G 0.45 w ') . sprintf('%.2F %.2F m %.2F %.2F l S', $x1, $y1, $x2, $y2) . "\n";
    }
    /** Paint continuous vertical borders on top of the table cell fills. */
    private function vertical_separator(float $x, float $bottom, float $top, bool $header): string
    {
        $style = $header ? '0.88 G 1.40 w ' : '0.12 G 1.40 w ';
        return $style . sprintf('%.2F %.2F m %.2F %.2F l S', $x, $bottom, $x, $top) . "\n";
    }
    private function text(float $x, float $y, string $value, int $size = 9, string $color = '0.1'): string
    {
        $value = preg_replace('/[\x00-\x1F]/u', ' ', $value) ?? '';
        return $color . ' g BT /F1 ' . $size . ' Tf ' . sprintf('1 0 0 1 %.2F %.2F Tm ', $x, $y) . $this->hex_text($value) . " Tj ET\n";
    }
    /** Measure a numeric rank so its right edge can align with the column. */
    private function rank_width(string $value, int $font_size = 8): float
    {
        return $this->text_width($value, $font_size);
    }

    private function abbreviate(string $value, int $max): string
    {
        $chars = preg_split('//u', $value, -1, PREG_SPLIT_NO_EMPTY);
        if (!$chars || count($chars) <= $max) { return $value; }
        return implode('', array_slice($chars, 0, max(0, $max - 1))) . '…';
    }

    /** Keep the update timestamp and author intact when a long title must be shortened. */
    private function report_title(array $report, float $available, int $size): string
    {
        $title = (string) $report['title'];
        $suffix = (string) ($report['title_suffix'] ?? '');
        if ($this->text_width($title . $suffix, $size) <= $available)
        {
            return $title . $suffix;
        }
        $chars = preg_split('//u', $title, -1, PREG_SPLIT_NO_EMPTY) ?: [];
        while ($chars)
        {
            array_pop($chars);
            $candidate = implode('', $chars) . '…' . $suffix;
            if ($this->text_width($candidate, $size) <= $available)
            {
                return $candidate;
            }
        }
        return ltrim($suffix);
    }

    /** Width of text at a given font size, in unscaled PDF points. */
    private function text_width(string $value, int $size = 8): float
    {
        $width = 0.0;
        foreach ($this->text_glyphs($value) as [$glyph, $code])
        {
            $index = min($glyph, $this->metricCount - 1);
            $width += $this->u16($this->metrics + $index * 4) * $size / $this->upem;
        }
        return $width;
    }

    /** Keep a header legible within its available cell width. */
    private function fit_header_text(string $value, float $available): string
    {
        if ($this->text_width($value) <= $available) { return $value; }
        $chars = preg_split('//u', $value, -1, PREG_SPLIT_NO_EMPTY) ?: [];
        while ($chars)
        {
            array_pop($chars);
            $candidate = implode('', $chars) . '…';
            if ($this->text_width($candidate) <= $available) { return $candidate; }
        }
        return '';
    }

    /** Wrap column headings onto at most two lines rather than cutting words. */
    private function header_lines(string $title, float $available): array
    {
        $words = preg_split('/\s+/u', trim($title), -1, PREG_SPLIT_NO_EMPTY) ?: [];
        $lines = [];
        $current = '';
        foreach ($words as $word)
        {
            $candidate = $current === '' ? $word : $current . ' ' . $word;
            if ($this->text_width($candidate) <= $available)
            {
                $current = $candidate;
            }
            else
            {
                if ($current !== '') { $lines[] = $current; }
                $current = $word;
            }
        }
        if ($current !== '') { $lines[] = $current; }
        if (count($lines) > 2)
        {
            $lines = [$lines[0], implode(' ', array_slice($lines, 1))];
        }
        return array_map(function ($line) use ($available) {
            return $this->fit_header_text($line, $available);
        }, $lines);
    }

    private function column_width(array $column): float
    {
        if ($column['key'] === 'nick') { return 90.0; }
        if ($column['key'] === 'group') { return 65.0; }
        if ($column['key'] === 'rank') { return 45.0; }
        if ($column['key'] === 'starts') { return 46.0; }
        if ($column['key'] === 'sum_x') { return 57.0; }
        if (preg_match('/^[px]\\d+$/', $column['key'])) { return preg_match('/\\b\\d{4}\\b/', $column['title']) ? 78.0 : 46.0; }
        return 62.0;
    }

    /**
     * Fit month columns into landscape A3 pages without shrinking the table.
     * Repeat the fixed ranking columns on every horizontal slice and keep
     * each PKT/10X pair together.
     */
    private function column_slices(array $columns, array $widths, float $availableWidth): array
    {
        $fixedColumns = [];
        $fixedWidths = [];
        $monthGroups = [];

        for ($i = 0, $count = count($columns); $i < $count; $i++)
        {
            $column = $columns[$i];
            if (!preg_match('/^[px]\d+$/', $column['key']))
            {
                $fixedColumns[] = $column;
                $fixedWidths[] = $widths[$i];
                continue;
            }

            $groupColumns = [$column];
            $groupWidths = [$widths[$i]];
            if (preg_match('/^p(\d+)$/', $column['key'], $match)
                && isset($columns[$i + 1])
                && $columns[$i + 1]['key'] === 'x' . $match[1])
            {
                $groupColumns[] = $columns[++$i];
                $groupWidths[] = $widths[$i];
            }
            $monthGroups[] = ['columns' => $groupColumns, 'widths' => $groupWidths];
        }

        $fixedWidth = array_sum($fixedWidths);
        if ($fixedWidth > $availableWidth)
        {
            throw new \RuntimeException('OSL PDF fixed columns exceed the A3 page width.');
        }

        $slices = [];
        $sliceColumns = $fixedColumns;
        $sliceWidths = $fixedWidths;
        $sliceWidth = $fixedWidth;
        foreach ($monthGroups as $group)
        {
            $groupWidth = array_sum($group['widths']);
            if ($fixedWidth + $groupWidth > $availableWidth)
            {
                throw new \RuntimeException('OSL PDF month columns exceed the A3 page width.');
            }
            if (count($sliceColumns) > count($fixedColumns) && $sliceWidth + $groupWidth > $availableWidth)
            {
                $slices[] = ['columns' => $sliceColumns, 'widths' => $sliceWidths];
                $sliceColumns = $fixedColumns;
                $sliceWidths = $fixedWidths;
                $sliceWidth = $fixedWidth;
            }
            $sliceColumns = array_merge($sliceColumns, $group['columns']);
            $sliceWidths = array_merge($sliceWidths, $group['widths']);
            $sliceWidth += $groupWidth;
        }
        $slices[] = ['columns' => $sliceColumns, 'widths' => $sliceWidths];
        return $slices;
    }

    /**
     * Keep every PDF page landscape A3. Continue long standings on subsequent
     * pages with a fresh title and column header, without reducing text size.
     */
    private function table_pages(array $report): array
    {
        $pages = [];
        $margin = 40.0;
        $rowH = 21.0;

        foreach ($report['competitions'] as $competition)
        {
            $columns = $competition['columns'];
            $rows = $competition['rows'];
            // A 10X round consists of two adjacent point/10X subcolumns.
            $hasXColumns = false;
            foreach ($columns as $column)
            {
                if (preg_match('/^x\d+$/', $column['key']))
                {
                    $hasXColumns = true;
                    break;
                }
            }
            $headerH = $hasXColumns ? 40.0 : 34.0;
            $widths = [];
            foreach ($columns as $column)
            {
                // Paired 10X columns need less width when the month is shared.
                $width = $hasXColumns && preg_match('/^[px]\d+$/', $column['key'])
                    ? 40.0 : $this->column_width($column);
                $widths[] = $width;
            }

            $pageW = 1191.0; // Landscape A3, in PDF points.
            $pageH = 842.0;
            $slices = $this->column_slices($columns, $widths, $pageW - 2.0 * $margin);
            $widestSlice = 0.0;
            foreach ($slices as $slice)
            {
                $widestSlice = max($widestSlice, array_sum($slice['widths']));
            }
            // Preserve the existing enlargement for compact tables. Never
            // scale down, and keep the same scale across all pages.
            $tableScale = min(1.25, ($pageW - 2.0 * $margin) / max(1.0, $widestSlice));
            $headerBottom = $pageH - 138.0;
            $tableTop = $headerBottom + $headerH;
            // Leave room for the footer and, when present, the legend.
            $has_legend = !empty($report['legend']);
            $bottomLimit = $has_legend ? 69.0 : 55.0;
            $rowsPerPage = max(1, (int) floor(
                (($tableTop - $bottomLimit) / $tableScale - $headerH) / $rowH
            ));
            $rowPages = array_chunk($rows, $rowsPerPage);
            if (!$rowPages) { $rowPages = [[]]; }
            $totalPages = count($slices) * count($rowPages);
            $pageNumber = 0;

            foreach ($slices as $slice)
            {
                $columns = $slice['columns'];
                $widths = $slice['widths'];
                foreach ($rowPages as $rowPageIndex => $pageRows)
                {
                    $pageNumber++;
                    $y = $headerBottom;
                    $x = $margin;
                    $out = '';
                    $out .= $this->text($margin, $pageH - 52.0, $this->report_title($report, $pageW - 160.0 - $margin - 10.0, 17), 17);
                    // Repeat the competition heading, including the update metadata, on every page.
                    $headingWidth = $pageW - 2.0 * $margin;
                    $headingSize = 13;
                    // Extremely long usernames must not cause the timestamp to run off the page.
                    while ($headingSize > 1 && $this->text_width((string) ($competition['title_suffix'] ?? ''), $headingSize) > $headingWidth - 20.0)
                    {
                        --$headingSize;
                    }
                    $suffix = (string) ($competition['title_suffix'] ?? '');
                    $title = $this->report_title(
                        ['title' => $competition['title'], 'title_suffix' => ':'],
                        $headingWidth - $this->text_width($suffix, $headingSize) - 1.0,
                        $headingSize
                    );
                    // Fill and lightly stroke the title glyphs for bold without a second font.
                    $boldTitle = $this->text($margin, $pageH - 75.0, $title, $headingSize);
                    $out .= "q 0.1 G 0.35 w\n" . str_replace(' Tf ', ' Tf 2 Tr ', $boldTitle) . "Q\n";
                    $out .= $this->text($margin + $this->text_width($title, $headingSize), $pageH - 75.0, $suffix, $headingSize);
                    $out .= $this->text($pageW - 160.0, $pageH - 47.0, date('Y-m-d'), 9);

                    // Only enlarge compact tables, anchored at the top left.
                    // Titles and footer keep their original positions.
                    $out .= sprintf("q %.6F 0 0 %.6F %.2F %.2F cm\n",
                        $tableScale, $tableScale,
                        (1.0 - $tableScale) * $margin, (1.0 - $tableScale) * $tableTop);

                    foreach ($columns as $index => $column)
                    {
                        $width = $widths[$index];
                        $out .= $this->rect($x, $y, $width, $headerH, '0.18 0.18 0.18');
                        // Share one month heading across PKT and 10X subcolumns.
                        // Draw the month when painting the SECOND cell, after both
                        // backgrounds have been filled.
                        $is_points = $hasXColumns && preg_match('/^p(\d+)$/', $column['key'], $match)
                            && isset($columns[$index + 1])
                            && $columns[$index + 1]['key'] === 'x' . $match[1];
                        $is_tenx = $hasXColumns && preg_match('/^x(\d+)$/', $column['key'], $match)
                            && $index > 0 && $columns[$index - 1]['key'] === 'p' . $match[1];
                        if ($is_points || $is_tenx)
                        {
                            $subheading = $is_points ? 'PKT' : 'X';
                            $out .= $this->text(
                                $x + ($width - $this->text_width($subheading, 8)) / 2.0,
                                $y + 7.0, $subheading, 8, '1'
                            );
                            if ($is_tenx)
                            {
                                $pair_width = $widths[$index - 1] + $width;
                                $pair_x = $x - $widths[$index - 1];
                                $month = preg_replace('/\s+PKT$/u', '', (string) $columns[$index - 1]['title']);
                                $month = $this->fit_header_text($month, $pair_width - 6.0);
                                $out .= $this->text(
                                    $pair_x + ($pair_width - $this->text_width($month, 8)) / 2.0,
                                    $y + 27.0, $month, 8, '1'
                                );
                                $out .= '0.72 G 0.55 w ' . sprintf(
                                    '%.2F %.2F m %.2F %.2F l S',
                                    $pair_x, $y + 19.0, $pair_x + $pair_width, $y + 19.0
                                ) . "\n";
                            }
                        }
                        else
                        {
                            $header_padding = $index === 0 ? 3.0 : 15.0;
                            $tiebreak = !empty($column['tiebreak']);
                            $marker_width = $tiebreak ? $this->text_width('=', 6) : 0.0;
                            $headingLines = $this->header_lines(
                                (string) $column['title'], $width - $header_padding - 3.0 - $marker_width
                            );
                            if ($headingLines)
                            {
                                $heading_x = $x + $header_padding;
                                $heading_y = $y + 13.0;
                                if (isset($headingLines[1]))
                                {
                                    $out .= $this->text($heading_x, $y + 19.0, $headingLines[0], 8, '1');
                                    $heading_y = $y + 8.0;
                                }
                                $last_line = end($headingLines);
                                $out .= $this->text($heading_x, $heading_y, $last_line, 8, '1');
                                if ($tiebreak)
                                {
                                    $marker_x = $heading_x + $this->text_width($last_line);
                                    $out .= $this->text($marker_x, $heading_y + 3.0, '=', 6, '1');
                                }
                            }
                        }
                        // The full-height separator is drawn after all cell backgrounds.
                        $x += $width;
                    }
                    $out .= $this->line($margin, $y, $x, $y);

                    foreach ($pageRows as $index => $record)
                    {
                        $y -= $rowH;
                        $x = $margin;
                        foreach ($columns as $j => $column)
                        {
                            $width = $widths[$j];
                            $colors = null;
                            if (preg_match('/^[px](\d+)$/', $column['key'], $round))
                            {
                                $colors = $record['round_colors'][(int) $round[1]] ?? null;
                            }
                            $background = $colors ? $this->rgb($colors[0])
                                : (($rowPageIndex * $rowsPerPage + $index) % 2 ? '0.95 0.95 0.95' : '0.84 0.84 0.84');
                            $out .= $this->rect($x, $y, $width, $rowH, $background);
                            $value = $record[$column['key']] ?? null;
                            $display = $value === null ? '-' : (string) $value;
                            // Indent non-ranking columns 12 pt further without moving rank numbers.
                            $is_rank = $column['key'] === 'rank';
                            $padding = $is_rank ? 3.0 : 15.0;
                            $display = $this->abbreviate($display,
                                max(2, (int) (($width - $padding - 3.0) / 5.0)));
                            // Keep numeric rankings right-aligned at their existing position.
                            $text_x = $is_rank && ctype_digit($display)
                                ? $x + $width - 18.0 - $this->rank_width($display)
                                : $x + $padding;
                            // Small paired month values are easier to scan when centered.
                            if ($hasXColumns && preg_match('/^[px]\d+$/', $column['key']))
                            {
                                $text_x = $x + ($width - $this->text_width($display, 8)) / 2.0;
                            }
                            $foreground = $colors ? ($colors[1] === '#ffffff' ? '1' : '0') : '0.1';
                            $out .= $this->text($text_x, $y + 7.0, $display, 8, $foreground);
                            // The full-height separator is drawn after all cell backgrounds.
                            $x += $width;
                        }
                        $out .= $this->line($margin, $y, $x, $y);
                    }

                    // Draw the separators last: otherwise the next cell fill can obscure
                    // half of each line. Light lines divide the dark header, dark lines
                    // divide the alternating body rows.
                    $separatorX = $margin;
                    foreach ($widths as $index => $width)
                    {
                        $out .= $this->vertical_separator($separatorX, $y, $headerBottom, false);
                        // The middle of a PKT/10X pair does not split its month heading.
                        $is_inner_pair = $hasXColumns && $index > 0
                            && preg_match('/^p(\d+)$/', $columns[$index - 1]['key'], $match)
                            && $columns[$index]['key'] === 'x' . $match[1];
                        $header_top = $is_inner_pair ? $headerBottom + 19.0 : $headerBottom + $headerH;
                        $out .= $this->vertical_separator($separatorX, $headerBottom, $header_top, true);
                        $separatorX += $width;
                    }
                    $out .= $this->vertical_separator($separatorX, $y, $headerBottom, false);
                    $out .= $this->vertical_separator($separatorX, $headerBottom, $headerBottom + $headerH, true);
                    $out .= "Q\n";

                    if ($has_legend)
                    {
                        $table_bottom = $tableTop - ($tableTop - $y) * $tableScale;
                        $out .= $this->marker_legend($report, $margin, $table_bottom - 15.0, $pageW - 2.0 * $margin);
                    }
                    $out .= $this->text($margin, 32.0,
                        'OSL | ' . $this->abbreviate($competition['title'], 80) . ' | ' . $pageNumber . '/' . $totalPages, 9);
                    $pages[] = ['content' => $out, 'width' => $pageW, 'height' => $pageH];
                }
            }
        }

        if (!$pages)
        {
            $pages[] = ['content' => $this->text(40, 790, $this->report_title($report, 1111.0, 16), 16),
                'width' => 1191.0, 'height' => 842.0];
        }
        return $pages;
    }

    private function font_objects(): void
    {
        $ttf = $this->compressed($this->fontData, '/Length1 ' . strlen($this->fontData));
        $ttfObj = $this->add($ttf);
        $descriptor = $this->add('<< /Type /FontDescriptor /FontName /NotoSans-Regular /Flags 32 /FontBBox [-1000 -300 2000 1200] /ItalicAngle 0 /Ascent 950 /Descent -250 /CapHeight 760 /StemV 90 /FontFile2 ' . $ttfObj . ' 0 R >>');
        ksort($this->used);
        $widths = [];
        $cmap = [];
        foreach ($this->used as $gid => $code)
        {
            $index = min($gid, $this->metricCount - 1);
            $width = (int) round($this->u16($this->metrics + $index * 4) * 1000 / $this->upem);
            $widths[] = $gid . ' [' . $width . ']';
            $cmap[] = '<' . sprintf('%04X', $gid) . '> <' . sprintf('%04X', $code) . '>';
        }
        $cid = $this->add('<< /Type /Font /Subtype /CIDFontType2 /BaseFont /NotoSans-Regular /CIDSystemInfo << /Registry (Adobe) /Ordering (Identity) /Supplement 0 >> /FontDescriptor ' . $descriptor . ' 0 R /CIDToGIDMap /Identity /DW 500 /W [' . implode(' ', $widths) . '] >>');
        $unicode = "/CIDInit /ProcSet findresource begin\n12 dict begin\nbegincmap\n/CIDSystemInfo << /Registry (Adobe) /Ordering (UCS) /Supplement 0 >> def\n/CMapName /OSLUnicodeMap def\n/CMapType 2 def\n1 begincodespacerange\n<0000> <FFFF>\nendcodespacerange\n";
        foreach (array_chunk($cmap, 90) as $chunk)
        {
            $unicode .= count($chunk) . " beginbfchar\n" . implode("\n", $chunk) . "\nendbfchar\n";
        }
        $unicode .= "endcmap\nCMapName currentdict /CMap defineresource pop\nend\nend\n";
        $toUnicode = $this->add($this->compressed($unicode));
        $this->put($this->fontObj, '<< /Type /Font /Subtype /Type0 /BaseFont /NotoSans-Regular /Encoding /Identity-H /DescendantFonts [' . $cid . ' 0 R] /ToUnicode ' . $toUnicode . ' 0 R >>');
    }

    public function pdf(array $report): string
    {
        // The service may be reused for another export.
        $this->objects = [];
        $this->used = [];
        $this->tables = [];
        $this->cmap = 0;
        $this->prepare_font();
        $this->fontObj = $this->reserve();
        $pagesObj = $this->reserve();
        $pages = [];
        foreach ($this->table_pages($report) as $page)
        {
            // Table pages are fixed landscape A3; no whole-page shrink.
            $contentObj = $this->add($this->compressed($page['content']));
            $mediaBox = sprintf('[0 0 %.2F %.2F]', $page['width'], $page['height']);
            $pageObj = $this->add('<< /Type /Page /Parent ' . $pagesObj . ' 0 R /MediaBox ' . $mediaBox . ' /Resources << /Font << /F1 ' . $this->fontObj . ' 0 R >> >> /Contents ' . $contentObj . ' 0 R >>');
            $pages[] = $pageObj . ' 0 R';
        }
        $this->put($pagesObj, '<< /Type /Pages /Kids [' . implode(' ', $pages) . '] /Count ' . count($pages) . ' >>');
        $catalog = $this->add('<< /Type /Catalog /Pages ' . $pagesObj . ' 0 R >>');
        $this->font_objects();
        $pdf = "%PDF-1.4\n%\xE2\xE3\xCF\xD3\n";
        $offsets = [0];
        foreach ($this->objects as $i => $object)
        {
            $offsets[] = strlen($pdf);
            $pdf .= ($i + 1) . " 0 obj\n" . $object . "\nendobj\n";
        }
        $xref = strlen($pdf);
        $pdf .= "xref\n0 " . (count($this->objects) + 1) . "\n0000000000 65535 f \n";
        foreach (array_slice($offsets, 1) as $offset)
        {
            $pdf .= sprintf('%010d 00000 n ', $offset) . "\n";
        }
        $pdf .= 'trailer << /Size ' . (count($this->objects) + 1) . ' /Root ' . $catalog . " 0 R >>\nstartxref\n" . $xref . "\n%%EOF\n";
        return $pdf;
    }
}
