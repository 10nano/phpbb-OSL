## Instalacja OSL


# OSL – Internetowa Liga Strzelecka

Rozszerzenie do phpBB 3.3.x (`tennano/osl`), służące do prowadzenia lig strzeleckich w tematach forum. Każda liga może obejmować wiele niezależnych konkurencji, z osobnym zgłaszaniem wyników i miesięcznymi tabelami klasyfikacji.

## Instalacja i aktualizacje (XAMPP)

1. Jeśli OSL jest już zainstalowane i działa, **nie usuwaj jego danych ani tabel bazy danych**. Przed zastąpieniem plików wykonaj kopię zapasową katalogu rozszerzenia i bazy danych.
2. Zamknij wszystkie otwarte sesje edycji na forum i wykonaj kopię zapasową katalogu `ext/tennano/osl`.
3. Skopiuj katalog `tennano/osl/` z archiwum instalacyjnego do `C:\xampp\htdocs\<katalog-twojego-forum>\ext\tennano\osl\`, zachowując strukturę katalogów i w razie potrzeby nadpisując istniejące pliki. Alternatywnie rozpakuj katalog `tennano/` bezpośrednio do katalogu `ext/` forum.
4. Przy nowej instalacji otwórz Panel administracyjny phpBB (ACP), przejdź do **Dostosuj → Zarządzanie rozszerzeniami** i włącz **Online Shooting League**. Jeśli aktualizujesz już włączone rozszerzenie, a wymagane są migracje, postępuj zgodnie z procedurą aktualizacji opisaną niżej w sekcji *Uprawnienia do tworzenia lig w poszczególnych forach*.
5. Wyczyść pamięć podręczną phpBB w ACP (**Ogólne → Wyczyść pamięć podręczną**). Jeżeli stary, skompilowany szablon uniemożliwia dostęp do ACP, ręcznie usuń wygenerowane pliki pamięci podręcznej phpBB, zachowując `index.htm` i `.htaccess`.

**Uwaga:** Aktualizacja do rund opartych na miesiącach kalendarzowych zmienia granice rund. Jeżeli masz ligi testowe z wynikami zapisanymi według poprzednich granic przypadających w środku miesiąca, wykonaj kopię zapasową danych i utwórz te ligi testowe ponownie, zanim sprawdzisz nowe tabele wyników. Stare wyniki zachowują swoje pierwotne wartości `round_index` i nie są automatycznie przypisywane do innych rund. Ta aktualizacja nie usuwa żadnych tabel ani rekordów bazy danych. Opcjonalną kolumnę Grupa można włączyć podczas tworzenia nowej ligi; po zapisaniu wyników w istniejącej lidze tego ustawienia nie można już zmienić.

