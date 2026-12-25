# Plan ProjXSecurity

**Status:** propozycja z 25 grudnia 2026, czeka na opinie zespołu. Szczegóły dla programistów są w [PLAN-TECHNICZNY.md](PLAN-TECHNICZNY.md), a decyzje w [adr/](adr/).

Budujemy program do kontroli rodzicielskiej i do prowadzenia lekcji w pracowniach. Zaczynamy od szkół, potem dokładamy wersję dla rodziców ze wszystkimi funkcjami, które ma Beniamin, i z własnymi pomysłami. Przy 20–40 godzinach tygodniowo obu programistów łącznie zajmie to około 2 lat.

Nic nie jest jeszcze programowane. Każdy z zespołu odpowiada na [pytania dla siebie](#pytania-do-każdej-osoby) i zaznacza, z czym się nie zgadza.

## Co budujemy

Jeden system w dwóch wersjach. W obu dziecko zawsze widzi, że program działa i co zbiera.

| | Szkoła | Rodzina |
| --- | --- | --- |
| Kto płaci | dyrektor lub gmina | rodzic |
| Gdzie działa | komputery z Windows w pracowni | telefon z Androidem i komputer z Windows |
| Co daje | podgląd ekranów na lekcji, blokada komputerów jednym kliknięciem, filtr stron, tryb sprawdzianu | limity czasu, blokady, filtr, lokalizacja, zrzuty ekranu, YouTube, SMS, połączenia, asystent w nauce; pełna lista jest w tabeli niżej |
| Czego nie robi | nie zbiera SMS, połączeń ani lokalizacji, nie zapisuje zrzutów ekranu | nie działa w ukryciu, nie włącza mikrofonu ani kamery |

## Funkcje dla rodziców

Robimy wszystkie funkcje z naszych 18 zrzutów aplikacji Beniamin (`references/beniamin/`, poza gitem). Bierzemy z nich zakres, a wygląd i teksty tworzymy własne.

| Funkcja | Co dokładnie | Gdzie działa | Etap | Zrzut |
| --- | --- | --- | --- | --- |
| Profile dzieci | kilkoro dzieci i wiele urządzeń, przenoszenie urządzenia między profilami | telefon, komputer | 3 | 01 |
| Podsumowanie i raporty | najczęściej używane aplikacje, dzień i tydzień, historia aktywności | telefon, komputer | 3 | 01, 18 |
| Statystyki aplikacji | użycie godzina po godzinie, łączny czas, liczba uruchomień | telefon, komputer | 3 | 02 |
| Limit czasu aplikacji | osobno na każdy dzień tygodnia, dla wybranych aplikacji, z bonusem czasu | telefon, komputer | 3 | 03, 12 |
| Limit czasu internetu | osobny limit, po przekroczeniu internet sam się wyłącza | telefon, komputer | 3 | 03, 17 |
| Harmonogram | siatka 7 dni × 24 godziny, osobno dla aplikacji i internetu | telefon, komputer | 3 | 03, 12, 17 |
| Lista i blokada aplikacji | wszystkie zainstalowane aplikacje, blokada wybranych, zgoda rodzica na nowe | telefon, komputer | 3 | 16 |
| Filtr stron | pornografia, przemoc, hazard, używki; bezpieczne wyszukiwanie w Google i YouTube; lista prób wejścia | telefon, komputer | 3 | 14, 18 |
| Odwiedzone strony | nazwy stron, a na komputerze później także pełne adresy | telefon, komputer | 3 i 4 | 18 |
| Lokalizacja | mapa, trasa, postoje z godziną, prędkość | telefon | 3 | 04 |
| Bateria | wykres poziomu naładowania | telefon, komputer | 3 | 09 |
| YouTube | historia filmów, blokada filmu albo całego kanału | komputer; telefon po udanej próbie | 4 | 05 |
| Widok ekranu | aktualny ekran dziecka na żądanie | komputer; telefon po udanej próbie | 4 | 10 |
| Zrzuty ekranu | automatycznie co 1–5 minut, przeglądanie według dnia, usuwanie | komputer; telefon po udanej próbie | 4 | 11 |
| Komunikatory, social media, e-mail | WhatsApp, Instagram, Snapchat, TikTok i poczta, widoczne na zrzutach ekranu | komputer; telefon po udanej próbie | 4 | 15 |
| Połączenia | kto, kiedy, jak długo, przychodzące i wychodzące | telefon, tylko wersja z naszej strony | 4 | 06, 13 |
| SMS | treść wiadomości wysłanych i odebranych | telefon, tylko wersja z naszej strony | 4 | 07, 13 |
| Kontakty | lista kontaktów i zmiany, łatwe zauważenie nieznanych numerów | telefon; w Google Play za zgodą Google | 4 | 08, 13 |
| Asystent w nauce | zdjęcie zadania, wyjaśnienie krok po kroku, sprawdzanie odpowiedzi, postępy | telefon, komputer | 4 | 17 |
| Sygnały zagrożeń | cyberprzemoc i niepokojące treści, ze wskazówką, jak zacząć rozmowę | do ustalenia | 6 | 15 |

Dwóch ograniczeń nie usuniemy, bo narzucają je Google i Android:

- **SMS i połączenia** nie mogą być w wersji z Google Play. [Zasady sklepu](https://support.google.com/googleplay/android-developer/answer/10208820) nie robią wyjątku dla kontroli rodzicielskiej, więc te funkcje dajemy w wersji pobieranej z naszej strony.
- **Zrzuty ekranu** będą puste w aplikacjach, które same je blokują, np. w wielu aplikacjach bankowych.

## Funkcje dla szkół

Nauczyciel prowadzi lekcję z jednego ekranu i widzi komputery tylko swojej pracowni, tylko w czasie zajęć.

| Funkcja | Co dokładnie | Etap |
| --- | --- | --- |
| Pracownie i role | właściciel, administrator, nauczyciel, osoba z samym podglądem | 1 |
| Dziennik działań | kto, kiedy i co zrobił, także każdy podgląd ekranu | 1 |
| Instalacja bez klikania | informatyk instaluje program od razu na całej pracowni | 1–2 |
| Siatka komputerów | kto jest zalogowany, co jest na ekranie, co jest wyłączone | 2 |
| Polecenia | zablokuj ekran, wyślij wiadomość, otwórz stronę, zamknij program, wyloguj, uruchom ponownie, wyłącz | 2 |
| Filtr i blokada programów | osobne ustawienia dla każdej pracowni | 2 |
| Tryb sprawdzianu | działają tylko wskazane strony i programy, koniec o ustalonej godzinie | 2 |

Po pierwszych wdrożeniach dochodzą: logowanie kontem szkolnym Microsoft lub Google, import klas, spis sprzętu, zdalna instalacja programów i jedno konto dla gminy z wieloma szkołami.

## Dodatkowe pomysły

Tych funkcji nie ma na zrzutach. Każda wydłuża prace, więc zespół decyduje w ostatniej kolumnie, co bierzemy. Kolumna „Praca” to wstępny szacunek do sprawdzenia przez programistów.

| Pomysł | Dla kogo | Co daje | Praca | Etap | Decyzja |
| --- | --- | --- | --- | --- | --- |
| Prośba o czas | Rodzina | dziecko prosi o dodatkowe 30 minut, rodzic zgadza się jednym kliknięciem | mała | 3 | Do dyskusji |
| Tryby jednym kliknięciem | Rodzina | nauka, sen, wakacje: gotowe zestawy limitów i blokad | mała | 3 | Do dyskusji |
| Ustawienia według wieku | Rodzina | gotowy start dla 7, 10, 13 i 16 lat; im starsze dziecko, tym mniej zbieramy | mała | 3 | Do dyskusji |
| Powiadomienia o miejscach | Rodzina | wiadomość, gdy dziecko dotrze do szkoły albo do domu | średnia | 3 | Do dyskusji |
| Przycisk SOS | Rodzina | dziecko jednym przyciskiem wysyła rodzicom swoją lokalizację | średnia | 3 | Do dyskusji |
| Zgubiony telefon | Rodzina | głośny dzwonek, ostatnie miejsce i blokada telefonu | średnia | 3 | Do dyskusji |
| Drugi opiekun | Rodzina | babcia może dodać czas, ale nie widzi wiadomości | mała | 3 | Do dyskusji |
| Ochrona przed oszustwami | Rodzina, Szkoła | blokada fałszywych sklepów i stron z [listy CERT Polska](https://cert.pl/lista-ostrzezen/) | mała | 2 | Do dyskusji |
| Czas za naukę | Rodzina | zadanie zrobione z asystentem daje dodatkowe minuty | średnia | 4 | Do dyskusji |
| Wspólny raport tygodnia | Rodzina | rodzic i dziecko widzą to samo i razem ustalają zasady | mała | 4 | Do dyskusji |
| Aplikacja dla rodzica | Rodzina | powiadomienia i szybkie zgody na telefonie rodzica | duża | 4 | Do dyskusji |
| Gotowe zestawy lekcji | Szkoła | jedno kliknięcie otwiera strony i programy potrzebne na daną lekcję | mała | 2 | Do dyskusji |
| Podniesienie ręki | Szkoła | uczeń prosi o pomoc, nauczyciel widzi to na siatce | mała | 2 | Do dyskusji |
| Zgłoszenie usterki | Szkoła | nauczyciel zgłasza zepsuty komputer prosto z panelu do informatyka | mała | 2 | Do dyskusji |
| Ekran nauczyciela u uczniów | Szkoła | pokaz na wszystkich komputerach, przydatny bez rzutnika | duża | po premierze | Do dyskusji |
| Rozsyłanie i zbieranie plików | Szkoła | karta pracy trafia do wszystkich, a gotowe prace wracają do nauczyciela | średnia | po premierze | Do dyskusji |
| Wyłączanie pracowni o godzinie | Szkoła | wszystkie komputery gasną po lekcjach, szkoła oszczędza prąd | mała | 2 | Do dyskusji |

Na początek warto wziąć prośbę o czas, tryby jednym kliknięciem, gotowe zestawy lekcji i podniesienie ręki. Wymagają mało pracy, a rodzic lub nauczyciel użyje ich codziennie.

## Dlaczego najpierw szkoła

Wersja szkolna jest prostsza prawnie i technicznie, a większość pracy przyda się potem w wersji dla rodziców.

**Za:**

- Nie dotyka najtrudniejszych danych: SMS, połączeń, lokalizacji i zapisanych zrzutów ekranu.
- Działa tylko na Windows. Blokowanie aplikacji na telefonach to najbardziej niepewna technicznie część projektu.
- Serwer, panel i program na Windows wykorzystamy ponownie w wersji dla rodziców.

**Przeciw:**

- Nie mamy jeszcze ani jednej szkoły, która chce to przetestować.
- Szkoły mogą mieć darmowy filtr stron z [Ogólnopolskiej Sieci Edukacyjnej](https://nask.pl/media/2026/02/Regulamin-OSE-obowiazujacy-od-14.03.2026.pdf) (OSE). Musimy więc wygrać prowadzeniem lekcji i sprawdzianów.
- Nie wiemy, ile szkoła zapłaci. Zakładamy, że niewiele.
- Pełną wersję z tabeli funkcji pierwszy rodzic kupi dopiero w drugiej połowie 2028.

## Etapy

Każdy etap kończy się pokazem i warunkiem przejścia dalej. Terminy są orientacyjne i nie obejmują dodatkowych pomysłów.

| Etap | Kiedy | Co pokazujemy | Warunek przejścia dalej |
| --- | --- | --- | --- |
| 0. Próby i rozmowy | styczeń–luty 2027 | 5 komputerów sterowanych z jednego ekranu, próba oszukania filtra | co najmniej 2 szkoły zgadzają się na test w pustej pracowni |
| 1. Podstawa | marzec–maj 2027 | instalujemy program, a komputer pojawia się w panelu | jedna szkoła nie może zobaczyć danych drugiej |
| 2. Szkoła | czerwiec–wrzesień 2027 | cała lekcja: podgląd, polecenia, filtr, sprawdzian | firma i dokumenty RODO gotowe, zanim pojawią się dane uczniów |
| 3. Rodzina, podstawa | październik 2027 – styczeń 2028 | limity, harmonogram, blokady, filtr, lokalizacja, bateria, raporty | blokada działa na co najmniej 2 z 3 testowanych telefonów: Pixel, Samsung, Xiaomi |
| 4. Rodzina, pełny zakres | luty–lipiec 2028 | zrzuty, widok ekranu, komunikatory, YouTube, SMS, połączenia, kontakty, asystent | prawnik zatwierdza każdą funkcję osobno |
| 5. Premiera | sierpień–grudzień 2028 | rodzic i szkoła mogą kupić sami | przegląd bezpieczeństwa zaliczony |
| 6. Sygnały zagrożeń | od 2029 | spokojna wskazówka dla rodzica, gdy coś się wyraźnie zmienia | psycholog dziecięcy w zespole i zgoda prawnika |

Jeśli do końca lutego żadna szkoła nie zechce testu, zmieniamy kolejność i zaczynamy od wersji dla rodziców.

Etap 6 jest ostatni, bo błędny alarm może skrzywdzić dziecko. Pokazujemy zmianę i podpowiadamy rozmowę, ale niczego nie diagnozujemy.

## Kto co robi w styczniu i lutym

Przez pierwsze dwa miesiące sprawdzamy dwie rzeczy: czy szkoły tego chcą i czy umiemy to zrobić.

| Osoba | Zadanie | Efekt do końca lutego |
| --- | --- | --- |
| Backend | próbna wersja programu na Windows: podgląd, blokada, filtr | 5 komputerów sterowanych z jednego ekranu i lista sposobów, którymi da się to obejść |
| Frontend | klikalna makieta panelu nauczyciela | makieta gotowa na pierwszą rozmowę ze szkołą |
| Marketing | 5 rozmów z informatykami szkolnymi | co najmniej 2 zgody na test i cena, którą szkoła przyjmie |
| Prawnik | forma firmy, umowa ze szkołą o przetwarzaniu danych, ocena skutków dla ochrony danych (DPIA) | lista tego, co musi być gotowe przed pierwszym testem z uczniami |

## Pytania do każdej osoby

„Nie wiem” też jest odpowiedzią. Odpowiedzi zapisujemy tutaj, gdy zespół je prześle.

### Backend

1. W tym planie robisz i serwer, i program na Windows. Co odkładamy, jeśli nie zdążysz?
2. Ile godzin tygodniowo masz naprawdę, licząc inne obowiązki i wakacje?
3. Które z dodatkowych pomysłów są trudniejsze, niż wygląda w tabeli?

### Frontend

1. Ile godzin tygodniowo masz naprawdę?
2. Czy klikalna makieta panelu nauczyciela do końca stycznia jest realna?
3. Czy odpowiada Ci jeden panel w Next.js i TypeScript dla szkół i rodziców?
4. Czy chcesz wziąć aplikację na Androida? Nikt jej jeszcze nie ma.

### Marketing

1. Do kogo łatwiej Ci dotrzeć: do szkół czy do rodziców?
2. Z którymi pięcioma informatykami szkolnymi możemy porozmawiać w styczniu?
3. Które funkcje z listy przekonają rodzica do zapłacenia, a które są tylko dodatkiem?
4. SMS i połączenia będą tylko w wersji z naszej strony, a aplikacja z Google Play [nie może do niej odsyłać](https://support.google.com/googleplay/android-developer/answer/9888380). Jak o tym powiemy rodzicom?
5. ProjXSecurity to nazwa robocza. Jaka powinna być docelowa?

### Prawnik

1. Czy przed założeniem firmy możemy testować w szkole, w pustej pracowni i bez danych uczniów?
2. Jednoosobowa działalność czy spółka? Microsoft w Unii [podpisuje programy tylko organizacjom](https://learn.microsoft.com/en-us/azure/artifact-signing/quickstart) i nie wiemy, czy działalność się liczy.
3. Na jakiej podstawie nauczyciel może oglądać ekrany uczniów na lekcji i kogo trzeba o tym poinformować?
4. W SMS-ach i na zrzutach są też wiadomości innych dzieci. Czy i na jakich warunkach możemy to oferować?
5. Od jakiego wieku potrzebna jest zgoda dziecka i co robimy w dniu 18. urodzin?
6. Czy zgadzasz się na te czasy usuwania danych: zrzuty po 7 dniach, SMS, połączenia i lokalizacja po 30, dziennik działań po 12 miesiącach?

## Decyzje dla całego zespołu

| Pytanie | Propozycja | Co z tego wynika |
| --- | --- | --- |
| Od kogo zaczynamy? | od szkoły | rodzice czekają dłużej, ale zaczynamy od prostszych danych i jednego systemu |
| Kiedy sprzedajemy rodzicom? | decydujemy na początku 2028, gdy działa etap 3 | możemy sprzedawać wcześniej bez zrzutów i SMS albo czekać na pełny zakres |
| Kto robi Androida? | brak propozycji | bez tej osoby nie ruszy etap 3; na wykonawcę nie ma teraz pieniędzy |
| Kiedy zakładamy firmę? | zaczynamy w czerwcu 2027 | bez firmy nie podpiszemy programu ani umowy ze szkołą |
| Skąd pieniądze? | do 2 tys. zł na start | około 1000 zł netto rocznie to serwer, podpis programu i konto Google Play; firma, księgowość, ubezpieczenie i audyt są poza tą kwotą |
| Które dodatkowe pomysły bierzemy? | cztery na początek: prośba o czas, tryby jednym kliknięciem, gotowe zestawy lekcji, podniesienie ręki | każdy kolejny pomysł przesuwa premierę |

## Źródła

- [Regulamin OSE od 14 marca 2026](https://nask.pl/media/2026/02/Regulamin-OSE-obowiazujacy-od-14.03.2026.pdf): darmowy filtr dla szkół
- [Google Play: SMS i połączenia](https://support.google.com/googleplay/android-developer/answer/10208820)
- [Google Play: kontakty](https://support.google.com/googleplay/android-developer/answer/16935362)
- [Google Play: odsyłanie do aplikacji spoza sklepu](https://support.google.com/googleplay/android-developer/answer/9888380)
- [Microsoft: podpisywanie programów](https://learn.microsoft.com/en-us/azure/artifact-signing/quickstart)
- [CERT Polska: lista ostrzeżeń](https://cert.pl/lista-ostrzezen/)
