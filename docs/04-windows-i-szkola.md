# Agent Windows i edycja Szkoła

## Budowa agenta
- **Usługa** (LocalSystem): polityka, sieć, aktualizacje, pilnowanie drugiego procesu
- **Proces w sesji użytkownika**: zrzuty, blokada ekranu, komunikaty, ikona w zasobniku
- **Rozszerzenie** Edge i Chrome: pełne adresy, YouTube; instalowane polityką
- **Instalator MSI** podpisany certyfikatem. Bez podpisu szkoły zobaczą ostrzeżenia SmartScreen i antywirusa.

Uczeń lub dziecko musi pracować na koncie standardowym. Konto administratora Windows pozwala usunąć każdy taki program, więc instalator ma to sprawdzać i ostrzegać.

| Funkcja | Mechanizm |
|---|---|
| Blokada programów | obserwacja procesów, dopasowanie po podpisie i skrócie, nie po nazwie |
| Filtr internetu | lokalny DNS i reguły Windows Filtering Platform |
| Tryb sprawdzianu | lista dozwolonych, w Windows Education do rozważenia AppLocker |
| Zrzuty i miniatury | Windows.Graphics.Capture, skalowanie na komputerze |

## Wdrożenie w szkole
```
msiexec /i agent.msi /qn ENROLLMENT_KEY=xxxx
```
Rozsyłanie przez GPO, Intune lub pendrive. Kluczowy test: informatyk bez naszej pomocy uruchamia 20 komputerów w godzinę. W pracowniach klonuje się dyski, więc agent musi wykryć sklonowaną tożsamość i zarejestrować się od nowa.

## Sieć w pracowni
30 komputerów z miniaturą 15 KB co 5 sekund daje około 0,7 Mb/s wysyłania. Miniatury płyną tylko wtedy, gdy ktoś patrzy na siatkę. Powiększony ekran odświeżamy częściej, ale tylko jeden.

Gdy szkoła traci internet, polityka działa nadal, ale polecenia z chmury nie dochodzą. Bramka lokalna to etap po becie.

## Dane w szkole
Zbieramy: stan komputera, zalogowanego użytkownika, użycie programów, zablokowane próby, miniatury na żywo bez zapisu.
Nie zbieramy: treści wiadomości, zrzutów w tle, lokalizacji, niczego poza siecią i godzinami szkoły.
Komputery nauczycieli i sekretariatu to monitoring pracowników i osobny temat prawny. Domyślnie wykluczone.

## Konkurencja do sprawdzenia
Beniamin (oferta dla szkół), Veyon (darmowy, otwarty kod), NetSupport School, Microsoft Intune for Education. Veyon oznacza, że sam podgląd pracowni nie wystarczy: przewagą musi być filtr, polityki, panel w chmurze i wsparcie po polsku.

## Sprzedaż
- Marketing powinien sprawdzić, kiedy szkoły planują wydatki. Rozsądne założenie: pilotaż wiosną, wdrożenia w sierpniu.
- Potrzebne: faktura z odroczonym terminem, umowa powierzenia, oferta roczna na komputer, instrukcja dla informatyka.
- Przed budową: rozmowy z 5 informatykami szkolnymi i jedna szkoła pilotażowa.
