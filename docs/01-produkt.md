# Produkt

Dwie edycje na jednym rdzeniu. Różnią się rolami, ekranami i tym, co wolno zbierać.

| | Rodzina | Szkoła |
|---|---|---|
| Kupuje | rodzic | dyrektor lub organ prowadzący |
| Zarządza | rodzic, drugi opiekun | administrator, nauczyciel |
| Jednostka | profil dziecka | pracownia, klasa, grupa komputerów |
| Urządzenia | Android, Windows | Windows (tablety z Androidem później) |
| Skala | 1–9 urządzeń | 15–500 komputerów |

## Edycja Rodzina
Budujemy wszystkie funkcje z tej tabeli. Kolejność i etapy są w [PLAN.md](PLAN.md).

Numer zrzutu odnosi się do `references/beniamin/`. „Play” to wersja z Google Play, „APK” to wersja z naszej strony.

| Funkcja | Zrzut | Play | APK | Windows |
|---|---|---|---|---|
| Profile dzieci, wiele urządzeń, przenoszenie między profilami | 01 | tak | tak | tak |
| Podsumowanie dnia i tygodnia | 01 | tak | tak | tak |
| Statystyki aplikacji według godziny, liczba uruchomień | 02 | tak | tak | tak |
| Dzienny limit na każdy dzień tygodnia, bonus czasu | 03 | tak | tak | tak |
| Osobny dzienny limit internetu | 03, 17 | tak | tak | tak |
| Harmonogram 7 × 24 dla aplikacji i internetu | 03 | tak | tak | tak |
| Lista i blokada aplikacji, zgoda na nowe | 16 | tak | tak | tak |
| Filtr stron (pornografia, przemoc, hazard, używki), bezpieczne wyszukiwanie, próby wejścia | 14 | tak | tak | tak |
| Lista odwiedzonych stron | 18 | domeny | domeny | domeny, pełny adres przez rozszerzenie |
| YouTube: historia, blokada filmu i kanału | 05 | prototyp | prototyp | rozszerzenie |
| Lokalizacja, trasa, postoje, prędkość | 04 | tak | tak | nie |
| Poziom baterii | 09 | tak | tak | tak |
| Widok ekranu na żądanie | 10 | prototyp | prototyp | tak |
| Zrzuty co 1–5 minut, także z komunikatorów i poczty | 11, 15 | prototyp | prototyp | tak |
| Kontakty | 08 | za zgodą Google | tak | nie |
| Połączenia | 06 | raczej nie | tak | nie |
| SMS | 07 | raczej nie | tak | nie |
| Asystent w nauce, sprawdzanie odpowiedzi, postępy | 17 | tak | tak | tak |
| Wczesne sygnały zagrożeń | 15 | po premierze | po premierze | po premierze |

„Prototyp” oznacza, że wykonalność trzeba potwierdzić na prawdziwych telefonach.

E-maile ze zrzutu 15 to u konkurencji także zrzuty ekranu, więc nie budujemy osobnego czytania poczty. Sygnały zagrożeń opisuje [07-dobrostan.md](07-dobrostan.md).

Asystent w nauce działa w panelu dziecka: zdjęcie zadania, wyjaśnienie krok po kroku, najpierw podpowiedź, potem rozwiązanie. Do modelu językowego nie wysyłamy danych dziecka.

## Edycja Szkoła
**Beta (minimum do pilotażu)**
- organizacja, pracownie i grupy komputerów, role: właściciel, administrator, nauczyciel, podgląd
- instalacja pakietem MSI bez klikania, przypisanie kluczem do pracowni
- siatka komputerów: online, zalogowany użytkownik, miniatura ekranu
- polecenia dla jednego, grupy lub całej pracowni: zablokuj ekran, wyślij wiadomość, otwórz stronę, zamknij program, wyloguj, uruchom ponownie, wyłącz
- filtr internetu i blokada programów na pracownię
- tryb sprawdzianu: dozwolone tylko wskazane strony i programy, koniec o ustalonej godzinie
- dziennik działań administratorów i nauczycieli

**Po becie**
- logowanie przez Microsoft Entra ID i Google Workspace, import klas
- Wake-on-LAN, zdalna instalacja programów, spis sprzętu i oprogramowania
- pokazanie ekranu nauczyciela uczniom, rozsyłanie i zbieranie plików
- konto organu prowadzącego dla wielu szkół
- serwer pośredniczący w szkole o słabym łączu

**Nauczyciel** widzi tylko swoje pracownie i tylko w czasie zajęć. Klika „Rozpocznij zajęcia”, a dostęp kończy się sam o ustalonej godzinie. Administrator ustawia polityki, ale każdy podgląd ekranu trafia do dziennika.

## Dodatkowe pomysły
Mamy 17 pomysłów, których nie ma na zrzutach, np. prośbę dziecka o czas, przycisk SOS i gotowe zestawy lekcji. Lista z etapami i decyzjami zespołu jest w [PLAN.md](PLAN.md#dodatkowe-pomysły).

## Czego nie robimy
- ukrytego działania i ukrywania ikony
- podsłuchu mikrofonu i włączania kamery
- przechwytywania haseł i naciśnięć klawiszy
- łączenia danych ze szkoły z kontem rodziny

## Czym się wyróżnić
Sam zestaw funkcji Beniamina nie wystarczy, żeby ktoś zmienił dostawcę. Kandydaci: lepszy panel pracowni, tryb sprawdzianu, przejrzystość wobec dziecka, szyfrowanie treści, później sygnały dobrostanu.
