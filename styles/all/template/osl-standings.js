(function () {
    'use strict';

    function pinSummary(scroller) {
        const table = scroller.querySelector('.osl-results-table');
        const headings = Array.from(table.tHead.rows[0].cells);
        const firstRound = headings.findIndex(cell => cell.classList.contains('osl-col-round'));
        if (firstRound <= 0) {
            return;
        }

        const summary = headings.slice(0, firstRound);
        const rows = [table.tHead.rows[0], ...table.tBodies[0].rows];
        rows.forEach(row => {
            summary.forEach((heading, index) => {
                const cell = row.cells[index];
                cell.classList.add('osl-pinned-cell');
                cell.style.setProperty('--osl-pin-offset', 'var(--osl-pin-' + index + ')');
                if (index === summary.length - 1) {
                    cell.classList.add('osl-pinned-edge');
                }
            });
        });

        function update() {
            const widths = summary.map(cell => cell.getBoundingClientRect().width);
            const summaryWidth = widths.reduce((total, width) => total + width, 0);
            const roundWidth = headings[firstRound].getBoundingClientRect().width;

            // Leave room for at least one full round before pinning the summary.
            const canPin = scroller.scrollWidth > scroller.clientWidth
                && summaryWidth + roundWidth <= scroller.clientWidth;
            scroller.classList.toggle('osl-pinned-summary', canPin);
            if (!canPin) {
                return;
            }

            let offset = 0;
            widths.forEach((width, index) => {
                table.style.setProperty('--osl-pin-' + index, offset + 'px');
                offset += width;
            });
        }

        update();
        if (typeof ResizeObserver === 'function') {
            const observer = new ResizeObserver(update);
            observer.observe(scroller);
            observer.observe(table);
            headings.forEach(cell => observer.observe(cell));
        } else {
            window.addEventListener('resize', update);
        }
    }

    document.querySelectorAll('#osl-standings .osl-results-scroll').forEach(pinSummary);
})();
