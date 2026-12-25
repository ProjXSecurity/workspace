# Agent Windows i edycja Szkoła

## Budowa agenta
- **Usługa** (LocalSystem): polityka, sieć, aktualizacje, pilnowanie drugiego procesu
- **Proces w sesji użytkownika**: zrzuty, blokada ekranu, komunikaty, ikona w zasobniku
- **Rozszerzenie** Edge i Chrome: pełne adresy, YouTube; instalowane polityką
- **Instalator MSI** podpisany certyfikatem. Podpis pokazuje wydawcę, ale ostrzeżenia SmartScreen znikają dopiero, gdy program [zbuduje reputację](https://learn.microsoft.com/en-us/windows/apps/package-and-deploy/smartscreen-reputation). Trwa to tygodniami, także z certyfikatem EV.

Uczeń lub dziecko musi pracować na koncie standardowym. Konto administratora Windows pozwala usunąć każdy taki program, więc instalator ma to sprawdzać i ostrzegać.

| Funkcja | Mechanizm |
|---|---|
| Blokada programów | obserwacja procesów, dopasowanie po podpisie i skrócie, nie po nazwie |
| Filtr internetu | lokalny DNS i reguły Windows Filtering Platform |
| Tryb sprawdzianu | lista dozwolonych, AppLocker ([wszystkie edycje](https://support.microsoft.com/en-us/topic/kb5024351-removal-of-windows-edition-checks-for-applocker-e3a763c9-6a3e-4d9c-8623-0ffe69046470) od Windows 10 2004; Home sprawdzi prototyp 2) |
| Zrzuty i miniatury | Windows.Graphics.Capture, skalowanie na komputerze |

## Wdrożenie w szkole
```
msiexec /i agent.msi /qn ENROLLMENT_KEY=xxxx
```
Rozsyłanie przez GPO, Intune lub pendrive. Kluczowy test: informatyk bez naszej pomocy uruchamia 20 komputerów w godzinę. W pracowniach klonuje się dyski, więc agent musi wykryć sklonowaną tożsamość i zarejestrować się od nowa.

## Sieć w pracowni
30 komputerów z miniaturą 15 KB co 5 sekund daje około 0,7 Mb/s wysyłania. Miniatury płyną tylko wtedy, gdy ktoś patrzy na siatkę. Powiększony ekran odświeżamy częściej, ale tylko jeden.

Gdy szkoła traci internet, polityka działa nadal, ale polecenia z chmury nie dochodzą. Bramka lokalna to etap po becie.

Szkoły z zaawansowaną ochroną OSE mają odszyfrowywany ruch HTTPS, więc agent nie może przypinać certyfikatu ([ADR 0004](adr/0004-tozsamosc-urzadzenia-i-transport.md)).

## Zajęcia
Nauczyciel klika „Rozpocznij zajęcia” i podaje godzinę końca. Dopiero wtedy widzi ekrany i może wysyłać polecenia. Zajęcia kończą się same, a z nimi blokady i sprawdzian, także bez internetu.

## Dane w szkole
Zbieramy: stan komputera, zalogowanego użytkownika, użycie programów, zablokowane próby, miniatury na żywo bez zapisu.
Nie zbieramy: treści wiadomości, zrzutów w tle, lokalizacji, niczego poza siecią i godzinami szkoły.
Komputery nauczycieli i sekretariatu to monitoring pracowników i osobny temat prawny. Domyślnie wykluczone.

## Konkurencja do sprawdzenia
Beniamin (oferta dla szkół), Veyon (darmowy, otwarty kod), NetSupport School i classroom.cloud, Microsoft Intune for Education. Veyon oznacza, że sam podgląd pracowni nie wystarczy: przewagą musi być prowadzenie lekcji, tryb sprawdzianu, panel w chmurze i wsparcie po polsku.

Sam filtr nie jest przewagą, bo szkoły mogą mieć darmowy w ramach [OSE](https://nask.pl/media/2026/02/Regulamin-OSE-obowiazujacy-od-14.03.2026.pdf).

## Sprzedaż
- Marketing powinien sprawdzić, kiedy szkoły planują wydatki. Rozsądne założenie: pilotaż wiosną, wdrożenia w sierpniu.
- Potrzebne: faktura z odroczonym terminem, umowa powierzenia, oferta roczna na komputer, instrukcja dla informatyka.
- Przed budową: 5 rozmów z informatykami szkolnymi ([scenariusz](rozmowa-z-informatykiem.md)) i co najmniej 2 zgody na test w pustej pracowni.
