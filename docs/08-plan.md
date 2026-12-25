# Plan

## Ocena terminu
Wszystkie funkcje Beniamina na dwóch systemach i edycja Szkoła przy dwóch programistach to realnie 9–12 miesięcy, nie 6. To szacunek przy pracy zbliżonej do pełnego etatu. Agenci kodujący przyspieszą pisanie, ale nie testy na telefonach, weryfikację Google ani pilotaże.

Pół roku jest możliwe na **zamkniętą betę** o węższym zakresie. Największa luka w zespole: Android i Windows. Rozważcie wykonawcę Android na pierwsze 2–3 miesiące.

## Etapy
| Etap | Miesiące | Wynik do pokazania |
|---|---|---|
| 0. Prototypy | 1 | blokada na 3 telefonach przez 7 dni; 5 komputerów sterowanych z jednego ekranu |
| 1. Rdzeń | 2–3 | organizacje, role, parowanie, polityka, limity, harmonogram, statystyki |
| 2. Szkoła, pilotaż | 4–5 | MSI, siatka pracowni, polecenia, filtr, tryb sprawdzianu w 1 szkole |
| 3. Rodzina, beta zamknięta | 5–6 | filtr, lokalizacja, bateria, aplikacje na Windows; 20 rodzin |
| 4. Pełny zakres | 7–9 | zrzuty, widok ekranu, YouTube, kontakty, połączenia i SMS w `direct`, asystent |
| 5. Premiera | 10–12 | Google Play, płatności, wsparcie, audyt bezpieczeństwa |
| 6. Dobrostan | później | według `07-dobrostan.md` |

Szkoła idzie wcześniej, bo Windows w pracowni nie zależy od zgody Google, komputery są jednolite, a dane mniej wrażliwe. Jedna umowa to kilkadziesiąt stanowisk.

## Podział pracy
| Osoba | Teraz | Potem |
|---|---|---|
| Backend | prototyp Androida, `contracts`, rdzeń | agent Windows, infrastruktura |
| Frontend | makiety panelu pracowni i rodziny | `web`, rozszerzenie przeglądarki |
| Prawnik | DPIA, forma spółki, pytania z `06-prawo.md` | umowy ze szkołami, regulamin |
| Marketing | 10 rozmów z rodzicami, 5 z informatykami szkolnymi, szkoła do pilotażu | nazwa, strona, lista oczekujących |

## Bramki decyzyjne
- **Po etapie 0:** blokada nie działa stabilnie na 2 z 3 telefonów → najpierw sama Szkoła.
- **Po rozmowach:** żadna szkoła nie chce pilotażu → najpierw Rodzina.
- **Przed zrzutami i SMS:** brak zgody prawnika → funkcja nie wychodzi.

## Decyzje do podjęcia przez zespół
1. Szkoła czy rodzina jako pierwszy płacący klient?
2. Nazwa marki i domena.
3. Kto odpowiada za Androida?
4. Budżet na certyfikat podpisu, telefony testowe, audyt i psychologa.
