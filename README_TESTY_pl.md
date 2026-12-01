# OSL – Internetowa Liga Strzelecka

Rozszerzenie do phpBB 3.3.x (`tennano/osl`), służące do prowadzenia lig strzeleckich w tematach forum. Każda liga może obejmować wiele niezależnych konkurencji, z osobnym zgłaszaniem wyników i miesięcznymi tabelami klasyfikacji.

## Lista kontrolna funkcji Grupa / Klub

1. Utwórz ligę z dwiema konkurencjami i włącz opcjonalną kolumnę Grupa. Sprawdź, czy w tabeli klasyfikacji kolumna Grupa znajduje się przed kolumną Nick.
2. Zgłoś wynik bez nazwy grupy, a potem drugi wynik w innej konkurencji. Pole grupy powinno pozostać puste, a punkty uczestnika nie mogą zostać rozdzielone na kilka pozycji w klasyfikacji.
3. Wpisz `Club A` przy kolejnym zgłoszeniu, zapisz je i ponownie otwórz formularz. Formularz i tabele wszystkich konkurencji powinny teraz pokazywać `Club A`.
4. Przy kolejnym zgłoszeniu lub edycji zmień grupę na `Club B`, a następnie wyczyść jej nazwę. Wszystkie wcześniejsze wyniki uczestnika powinny odzwierciedlać ostatnio podaną wartość.
5. Utwórz osobną ligę z wyłączoną kolumną Grupa. Ani pole formularza, ani kolumna tabeli wyników nie powinny się pojawić.

## Lista kontrolna po instalacji

1. Utwórz ligę z konkurencjami karabinową i pistoletową o różnych maksymalnych wynikach.
2. Wyślij odpowiedź zawierającą tylko wynik karabinowy; nowy wynik powinien pojawić się wyłącznie w tabeli karabinu.
3. Wyślij kolejną odpowiedź z wynikiem pistoletowym za ten sam miesiąc; zgłoszenie powinno zostać zaakceptowane.
4. Spróbuj zgłosić drugi wynik karabinowy za ten sam miesiąc, nawet z inną grupą; duplikat powinien zostać odrzucony.
5. W kolejnym miesiącu zgłoś obie konkurencje w jednej odpowiedzi, używając różnych dat.
6. Edytuj post z dwoma wynikami, odznacz jedną konkurencję i sprawdź, czy drugi wynik pozostaje. Usuniętą konkurencję powinno być można ponownie zgłosić.
7. Sprawdź kolejność w klasyfikacji, sumy najlepszych rund, sumy wszystkich punktów, średnie, liczbę startów i miejsca ex aequo.
8. Przetestuj serię z 10X (w tym zero, maksymalną liczbę oraz wartość spoza zakresu), dwóch strzelców z taką samą liczbą punktów, lecz różną liczbą 10X, a następnie inną konkurencję z wyłączonym 10X. Potwierdź, że punkty nie są podwajane i że nadal można prawidłowo edytować istniejący wynik.
9. Sprawdź, czy tworzenie lig jest niedostępne dla wszystkich użytkowników, dopóki nie zostanie przyznane uprawnienie dla konkretnego forum.

## Uwagi dotyczące testów

Pliki PHP przeszły kontrolę składni; nadal konieczne są pełne testy integracyjne zaktualizowanej wersji w środowisku phpBB/XAMPP. W przypadku instalacji na nowym forum przeprowadź powyższe testy integracyjne, w tym test świeżej instalacji wszystkich trzech migracji.

