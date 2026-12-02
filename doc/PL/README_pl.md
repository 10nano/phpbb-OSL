# OSL – Internetowa Liga Strzelecka

Rozszerzenie do phpBB 3.3.x (`tennano/osl`), służące do prowadzenia lig strzeleckich w tematach forum. Każda liga może obejmować wiele niezależnych konkurencji, z osobnym zgłaszaniem wyników i miesięcznymi tabelami klasyfikacji.

## Tworzenie ligi

- Podczas tworzenia nowego tematu otwórz zakładkę **Liga Strzelecka**, włącz tworzenie ligi i podaj tytuł, **miesiąc i rok rozpoczęcia** (RRRR-MM), czas trwania oraz liczbę najlepszych startów uwzględnianych w klasyfikacji. Każda runda trwa od pierwszego do ostatniego dnia miesiąca kalendarzowego, także w lutym i w latach przestępnych. Baza danych zapisuje pierwszy dzień wybranego miesiąca w istniejącym polu `start_date`; migracja schematu nie jest potrzebna.
- W sekcji **Konkurencje** zmień nazwę pierwszej konkurencji (np. `Karabin`) i skonfiguruj pola punktacji, każde z własnym dopuszczalnym zakresem. Dla tarcz papierowych włącz **Zliczanie wewnętrznych dziesiątek (10X)** dla danej serii. Liczba strzałów jest **zawsze wyliczana** jako **maksymalna liczba punktów za serię / 10**; nie ma pola do ręcznego wpisywania liczby strzałów. Aby włączyć 10X, maksimum musi więc być dodatnią wielokrotnością 10 (np. 400 punktów oznacza 40 strzałów i dopuszcza od 0 do 40 wewnętrznych dziesiątek).
- Każda seria punktowa domyślnie przyjmuje **punkty całkowite**. Zaznacz **Dziesiętne** między polem maksymalnej liczby punktów a opcją 10X, aby dopuścić wartości i limity z dokładnością do **0,1** (jedno miejsce po przecinku). Strzałki w formularzu wyników będą wtedy zwiększać i zmniejszać wynik o 0,1 zamiast o 1. Po zapisaniu wyników w konkurencji nie można już zmienić tej opcji.
- Użyj przycisku **+ Dodaj konkurencję**, aby utworzyć kolejne konkurencje (np. `Pistolet`) z niezależnymi polami punktacji.
- Zaznacz **Pokaż opcjonalną kolumnę Grupa / Klub w tabeli wyników**, aby dodać pole klubu/grupy do zgłaszania wyników oraz kolumnę Grupa przed kolumną Nick w każdej tabeli klasyfikacji. Jeśli opcja jest wyłączona, zarówno pole, jak i kolumna pozostają ukryte. Grupa nie jest dodatkową konkurencją.
- Umieść regulamin ligi w treści pierwszego posta.

## Zgłaszanie i edycja wyników

- Podczas odpowiadania w temacie ligi otwórz zakładkę **Wynik Zawodów**. Każda konkurencja ma osobne pole wyboru, **własną datę** i własne pola punktacji. Jeśli włączono kolumnę Grupa, ponad konkurencjami widoczne jest jedno opcjonalne pole tekstowe **Grupa / Klub**, wspólne dla uczestnika w całej lidze.
- Zaznacz i wypełnij tylko te konkurencje, dla których chcesz zgłosić wyniki. Niezaznaczone konkurencje nie są zapisywane. Jeśli dla serii włączono 10X, wpisz bezpośrednio po wyniku punktowym niezależną, całkowitą liczbę 10X (od 0 do automatycznie wyliczonej liczby strzałów). Nie dodaje ona dodatkowych punktów.
- Wynik w innej konkurencji możesz zgłosić w późniejszej odpowiedzi, nawet po kilku dniach.
- Każdy uczestnik może mieć tylko **jeden wynik w danej konkurencji i rundzie (miesięcznym okresie ligi)**, niezależnie od grupy i posta.
- Podana nazwa klubu/grupy jest przypisana uczestnikowi w danej lidze i automatycznie uzupełniana przy kolejnych zgłoszeniach. Jest opcjonalna (maksymalnie 100 znaków); można ją zmienić lub usunąć przy kolejnym zgłoszeniu albo podczas edycji istniejącego. Zmiany aktualizują również wcześniejsze wyniki tego uczestnika w tej samej lidze, bez dzielenia jego pozycji w klasyfikacji.
- Edycja odpowiedzi pozwala poprawić zapisane wyniki. Odznaczenie konkurencji podczas edycji usuwa **wyłącznie wynik tej konkurencji z edytowanego posta**.
- Pierwszy post wyświetla osobną tabelę klasyfikacji dla każdej konkurencji. Gdy włączono 10X, kolumna **Suma 10X** pokazuje liczbę wewnętrznych dziesiątek z najlepszych zaliczanych startów, a każda runda miesięczna ma osobne podkolumny **PTS** i **10X**. Miesiące bez wyniku mają w obu komórkach myślnik; zgłoszona runda z zerową liczbą wewnętrznych dziesiątek pokazuje `0`. O miejscu w klasyfikacji decydują kolejno suma punktów i suma 10X z najlepszych zaliczanych startów, następnie suma punktów i suma 10X ze wszystkich startów, najlepszy pojedynczy wynik oraz większa liczba wszystkich startów. Gdy równe wyniki konkurują o ostatni zaliczany start, wybierany jest start z większą liczbą 10X. Odpowiedzi zawierające wyniki pokazują zgłoszone rezultaty wszystkich zaznaczonych konkurencji.
- Po zapisaniu wyników w konkurencji nie można zmieniać jej pól punktacji ani usunąć tej konkurencji. Nadal można poprawić jej nazwę. Po pojawieniu się wyników zablokowana jest także zmiana dat ligi i ustawienia widoczności kolumny Grupa. Uczestnicy wciąż mogą aktualizować nazwy swoich klubów/grup.
- Wynik można wysłać bez wpisywania dodatkowej treści wiadomości; komentarz tekstowy pozostaje opcjonalny.

## Klasyfikacja &ndash; liczenie wyników

|Priorytet | Kryterium	   |Wygrywa           |
|:--------:|:--------------|:-----------------|
|1 | Suma punktów 8 najlepszych startów (8z12)| Większa suma        |
|2 | Suma 10X z tych 8 najlepszych startów    | Większa liczba 10X  |
|3 | Suma punktów ze wszystkich startów	      | Większa suma        |
|4 | Suma 10X ze wszystkich startów	      | Większa liczba 10X  |
|5 | Najlepszy pojedynczy wynik	              | Wyższy wynik        |
|6 | Liczba wszystkich startów	                | Większa liczba startów |

## Uprawnienia do tworzenia lig w poszczególnych forach

**Po instalacji żaden użytkownik nie może domyślnie tworzyć ligi**, w tym administratorzy i moderatorzy. Administrator może nadawać i odbierać uprawnienia w dowolnym forum; moderator może to robić wyłącznie w forach, które moderuje. Obie te role mogą również nadać uprawnienie samym sobie.

1. Otwórz forum, np. **Silhouette** (`viewforum.php?f=ID`).
2. Wybierz **Zarządzaj twórcami lig** obok nazwy forum. Odnośnik jest widoczny wyłącznie dla administratorów oraz moderatorów uprawnionych do zarządzania danym forum.
3. Wpisz nazwę istniejącego użytkownika (np. `jurek`) i kliknij **Przyznaj dostęp**. Możesz podać własną nazwę użytkownika.
4. Taki użytkownik może następnie tworzyć tematy lig OSL **wyłącznie w tym forum**, pod warunkiem że ma również standardowe uprawnienie phpBB `f_post` do zakładania tematów.
5. W każdej chwili możesz odebrać uprawnienie na tej samej stronie.

Migracja inicjalizacyjna tworzy pustą tabelę uprawnień dla poszczególnych forów. Nie instaluje globalnego uprawnienia do tworzenia lig ani wyjątków dla administratorów i moderatorów.

**Aktualizacja starszych instalacji OSL nie jest obsługiwana przez tę wersję kandydacką.** Jeżeli masz wyniki do zachowania, nie nadpisuj ani nie usuwaj danych — najpierw przygotuj i przetestuj osobną migrację.

### Rozszerzone okno zgłaszania wyników

Organizatorzy ligi mogą podczas jej tworzenia ustawić **Dodatkowe dni** (0–7, domyślnie 0).
Przez wskazaną liczbę dni kalendarzowych po zakończeniu rundy strzelec może osobno dla każdej konkurencji wybrać opcję **Wyniki za poprzedni miesiąc**. To pole wyboru jest widoczne tylko podczas aktywnego okresu dodatkowych dni; po jego upływie znika i pojawia się ponownie podczas okresu dodatkowych dni kolejnej rundy. Zgłoszona data strzelania musi należeć do wybranej rundy. Niezależnie od momentu zgłoszenia nadal obowiązuje limit jednego wyniku na strzelca, konkurencję i rundę. Istniejące wyniki można edytować bez otwierania możliwości nowych, spóźnionych zgłoszeń. Po zapisaniu wyników ustawienie zostaje zablokowane. Schemat inicjalizacyjny definiuje `extension_days` z wartością domyślną 0.

### Eksport pełnych tabel wyników ligi

W pierwszym poście ligi obok jej tytułu znajdują się odnośniki do pobrania plików **PDF** i **CSV**. Każdy plik zawiera wszystkie konkurencje:

- PDF: poziome strony A3 z powtarzanymi kolumnami klasyfikacji i podziałem miesięcy na poziome sekcje; polskie znaki są obsługiwane, jeśli na serwerze dostępny jest Arial lub DejaVu Sans.
- CSV: UTF-8 z BOM, sekcje poszczególnych konkurencji oddzielone średnikami.

Eksport korzysta z tego samego mechanizmu klasyfikacji co tabele wyświetlane na forum i wymaga uprawnienia do odczytu forum, w którym znajduje się liga. Migracja bazy danych nie jest potrzebna.

## Licencja

GPL-2.0-only. Pełny tekst licencji znajduje się w pliku `license.txt`.


