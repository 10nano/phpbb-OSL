# OSL – Internetowa Liga Strzelecka

Rozszerzenie do phpBB 3.3.x (`tennano/osl`), służące do prowadzenia lig strzeleckich w tematach forum. Każda liga może obejmować wiele niezależnych konkurencji, z osobnym zgłaszaniem wyników i miesięcznymi tabelami klasyfikacji.

## Struktura bazy danych

**Jedna scalona migracja** (`migrations/v10x/m1_initial_schema.php`) tworzy cztery tabele z prefiksem phpBB:

- `osl_leagues`: konfiguracja ligi, miesiące kalendarzowe, dodatkowe dni, widoczność grupy oraz instrukcje zgłaszania wyników wraz z ich stanem włączenia;
- `osl_competitions`: nazwy konkurencji, kolejność wyświetlania i definicje serii punktowych w JSON;
- `osl_results`: zgłoszenie wyniku, post, uczestnik, data strzelania, punkty i sumy, liczby 10X dla serii (`x_scores_data`) i suma 10X (`total_x`);
- `osl_forum_creators`: początkowo pusta tabela uprawnień do zakładania lig w poszczególnych forach.

Migracja tworzy wszystkie niezbędne indeksy, w tym unikalność `(post_id, competition_id)` oraz `(league_id, competition_id, user_id, round_index)`. **Nie** dodaje przestarzałego globalnego uprawnienia `u_create_shooting_league`.

Opcjonalna grupa korzysta z `osl_leagues.groups_enabled` (wartość logiczna w JSON) i `osl_results.shooter_group`; klasyfikacja nie jest dzielona według grupy. Ta migracja służy **nowej instalacji**, a nie aktualizacji wcześniej stosowanych migracji OSL.

