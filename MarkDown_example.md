### Podstawowa ściągawka typograficzna
Składnia

**Tekst**

*Tekst*

***Tekst***

~~Tekst~~

<u>Tekst</u>

<ins>Tekst</ins>

Tekst<sup>2</sup>

Tekst<sub>2</sub>

`git status`

:warning:

:white_check_mark:

:information_source:

:x:

:bulb:

:rocket:

### Nagłówki
Składnia

# Nagłówek 1

## Nagłówek 2

### Nagłówek 3

#### Nagłówek 4

##### Nagłówek 5


### Kolorowe komunikaty informacyjne
GitHub obsługuje pięć typów wyróżnionych komunikatów. Poniżej składnia i przykładowy efekt.
> [!NOTE]
> Informacja dodatkowa.


> [!TIP]
> Przydatna wskazówka.


> [!IMPORTANT]
> Ważna informacja.


> [!WARNING]
> Wykonaj kopię bazy.


> [!CAUTION]
> Ryzyko utraty danych.


### Zamieszczanie grafiki

Przechowuj zrzuty ekranu w katalogu images/ w gałęzi install. Stosuj ścieżki względne, aby odnośniki działały niezależnie od adresu repozytorium.

phpbb-OSL-install/
  README_INSTALL.md
  README_INSTALL_pl.md
  LICENSE, license.txt
  ZIP/
  images/
    01-acp.png
    02-install.png
    03-new-league.png
    04-results.png

#### Zwykłe wstawienie obrazka

![Panel administracyjny phpBB](images/01_MD_example.png)

#### Obrazek o określonej szerokości

<img src="images/01_MD_example.png" width="600" alt="Panel ACP">

#### Obrazek wyśrodkowany

<p align="center">
  <img src="images/01_MD_example.png" width="600">
</p>

#### Obrazek z podpisem

<p align="center">
  <img src="images/01_MD_example.png" width="600">
  <br>
  <em>Rys. 1. Panel administracyjny phpBB</em>
</p>

#### Dwa obrazki obok siebie

<p align="center">
  <img src="images/01_MD_example.png" width="45%">
  <img src="images/01_MD_example.png" width="45%">
</p>

#### Obrazek powiększany po kliknięciu

[![Panel ACP](images/01_MD_example.png)](images/01_MD_example.png)

### Tabele

| Wersja     | Zegar testowy | Status |
|------------|:-------------:|-------:|
| main       | Nie           | OK     |
| test-clock | Tak           | OK     |

Wyrównanie: :--- do lewej, :---: do środka, ---: do prawej.

### Rozwijane fragmenty dokumentacji

<details>
<summary>Rozwiązywanie problemów z instalacją</summary>

Jeżeli rozszerzenie nie pojawia się w ACP,
wyczyść pamięć podręczną phpBB.

</details>
Użytkownik klika nagłówek, aby rozwinąć dodatkową treść.

### Diagramy bez plików graficznych

```mermaid
flowchart TD
    A[Pobierz ZIP] --> B[Rozpakuj archiwum]
    B --> C[Uruchom ACP]
    C --> D[Włącz OSL]
    D --> E[Utwórz ligę]
```





