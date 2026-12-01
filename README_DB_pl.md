# OSL – Internetowa Liga Strzelecka

Rozszerzenie do phpBB 3.3.x (`tennano/osl`), służące do prowadzenia lig strzeleckich w tematach forum. Każda liga może obejmować wiele niezależnych konkurencji, z osobnym zgłaszaniem wyników i miesięcznymi tabelami klasyfikacji.

## Struktura bazy danych

Pierwsza migracja (`migrations/v10x/m1_initial_schema.php`) tworzy trzy tabele z prefiksem tabel phpBB:

- `osl_leagues`: konfiguracja ligi i parametry rund;
- `osl_competitions`: nazwy konkurencji, kolejność wyświetlania oraz definicje pól punktacji;
- `osl_results`: wynik danej konkurencji, post, data, punktacja i runda.

Druga migracja (`migrations/v10x/m2_forum_creators.php`) dodaje:

- `osl_forum_creators`: uprawnienia do tworzenia tematów lig w poszczególnych forach.

Trzecia migracja (`migrations/v10x/m3_inner_tens.php`) rozszerza tabelę `osl_results` o `x_scores_data` (liczby 10X dla poszczególnych serii) i `total_x` (sumę 10X w danym starcie), zachowując dotychczasowe wyniki i ustawiając dla starych wpisów domyślną liczbę 10X równą zeru.

Unikalne indeksy tabeli `osl_results` wymuszają unikalność zestawów (`post_id`, `competition_id`) oraz (`league_id`, `competition_id`, `user_id`, `round_index`).

Opcjonalna funkcja grup korzysta z istniejących kolumn `osl_leagues.groups_enabled` (dla nowych lig wartość logiczna zakodowana jako JSON) i `osl_results.shooter_group`. Starsze ligi z niepustą listą wcześniej zdefiniowanych grup są interpretowane jako ligi z włączoną kolumną Grupa. Klasyfikacja nigdy nie jest dzielona według grup.

