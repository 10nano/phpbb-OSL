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

Migracja `m2_forum_creators` tworzy początkowo pustą tabelę przypisań i usuwa przestarzałe globalne uprawnienie `u_create_shooting_league`, które wcześniej pozwalało administratorom i moderatorom globalnym tworzyć ligi. W aktualnym kodzie administratorzy i moderatorzy nie mogą omijać wymogu indywidualnego przypisania uprawnienia dla forum. Istniejące ligi i wyniki nie są zmieniane.

**Aktualizacja ze starszej wersji OSL:** Wykonaj kopię zapasową bazy danych i katalogu rozszerzenia. Wyłącz OSL w ACP **bez usuwania jego danych**, zastąp pliki, a następnie ponownie włącz rozszerzenie, aby phpBB wykonał ewentualne oczekujące migracje. Na koniec wyczyść pamięć podręczną phpBB. Nie edytuj wcześniej wykonanej migracji `m1_initial_schema.php` ani nie usuwaj danych lig.

### Rozszerzone okno zgłaszania wyników

Organizatorzy ligi mogą podczas jej tworzenia ustawić **Dodatkowe dni** (0–7, domyślnie 0).
Przez wskazaną liczbę dni kalendarzowych po zakończeniu rundy strzelec może osobno dla każdej konkurencji wybrać opcję **Wyniki za poprzedni miesiąc**. To pole wyboru jest widoczne tylko podczas aktywnego okresu dodatkowych dni; po jego upływie znika i pojawia się ponownie podczas okresu dodatkowych dni kolejnej rundy. Zgłoszona data strzelania musi należeć do wybranej rundy. Niezależnie od momentu zgłoszenia nadal obowiązuje limit jednego wyniku na strzelca, konkurencję i rundę. Istniejące wyniki można edytować bez otwierania możliwości nowych, spóźnionych zgłoszeń. Po zapisaniu wyników ustawienie zostaje zablokowane. Migracja `m4_extension_days` zachowuje istniejące dane i ustawia dla starych lig domyślnie 0 dodatkowych dni.


### Eksport pełnych tabel wyników ligi

W pierwszym poście ligi obok jej tytułu znajdują się odnośniki do pobrania plików **PDF** i **CSV**. Każdy plik zawiera wszystkie konkurencje:

- PDF: poziome strony A3 z powtarzanymi kolumnami klasyfikacji i podziałem miesięcy na poziome sekcje; polskie znaki są obsługiwane, jeśli na serwerze dostępny jest Arial lub DejaVu Sans.
- CSV: UTF-8 z BOM, sekcje poszczególnych konkurencji oddzielone średnikami.

Eksport korzysta z tego samego mechanizmu klasyfikacji co tabele wyświetlane na forum i wymaga uprawnienia do odczytu forum, w którym znajduje się liga. Migracja bazy danych nie jest potrzebna.


## Opcjonalny zegar testowy (tylko gałąź test-clock)

Zegar testowy OSL jest domyślnie wyłączony. W ACP przejdź do **Rozszerzenia → OSL → Zegar testowy OSL**, aby włączyć lub wyłączyć symulację czasu i wybrać datę oraz godzinę testową (Europe/Warsaw). Ustawienia są zapisywane w konfiguracji phpBB tego forum, a nie w pliku konfiguracyjnym śledzonym przez Git.

Symulowany czas wpływa wyłącznie na logikę okresów zgłaszania wyników w OSL (wyświetlanie formularza, sprawdzanie poprawności zgłoszeń oraz początkową domyślną wartość roku ligi) i tylko wtedy, gdy żądanie HTTP pochodzi z adresu `127.0.0.1` lub `::1`. Wszystkie inne żądania używają rzeczywistego czasu serwera, nawet jeżeli przełącznik w ACP jest włączony. Symulator nie zmienia znaczników czasu postów phpBB, zegara systemu Windows ani działania innych rozszerzeń. Nie wpływa też na znaczniki czasu eksportów.

**Instalacja/aktualizacja:** Nowa migracja zachowująca dane rejestruje moduł ACP i ustawienia domyślnie wyłączonego zegara. W ACP wybierz **Dostosuj → Zarządzanie rozszerzeniami** i wyłącz OSL (**nie usuwaj** jego danych), skopiuj zaktualizowane pliki rozszerzenia, ponownie włącz OSL i wyczyść pamięć podręczną phpBB. Instalacja wymaga administratora z uprawnieniem `a_board`. Zachowaj tę funkcję w gałęzi Git `test-clock`, a nie w `main`.

**Ostrzeżenie:** Zgłoszenia wysyłane podczas testów nadal tworzą rzeczywiste rekordy w lokalnej bazie danych. Korzystaj z osobnego forum testowego i osobnej bazy danych. Zegar jest celowo ograniczony do bezpośrednich żądań z localhost i powinien pozostawać wyłączony na każdej instalacji publicznie dostępnej.

## Licencja

GPL-2.0-only. Pełny tekst licencji znajduje się w pliku `license.txt`.


