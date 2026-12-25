# Plan techniczny

**Status:** propozycja, czeka na opinie zespołu. Zakres, etapy, terminy i podział pracy są w [PLAN.md](PLAN.md). Ten plik opisuje, jak to budujemy.

Trzy założenia, które ukształtowały plan:
- **Czas:** programiści mają łącznie 20–40 godzin tygodniowo, więc całość zajmie około 2 lat.
- **Wąskie gardło:** backendowiec pisze serwer i agenta Windows, więc te dwa repo idą na zmianę. Android nie ma jeszcze właściciela.
- **Pieniądze:** do 2 tys. zł na start, więc jeden serwer, bez Redis i object storage na początku.

## 1. Funkcje

P = Google Play, D = wersja bezpośrednia, W = Windows w domu, S = Szkoła. Numery to zrzuty. Budujemy wszystkie funkcje z tej tabeli; ryzyko mówi, gdzie najpierw potrzebny jest prototyp.

| Funkcja | API systemu | Gdzie | Ryzyko | Etap |
|---|---|---|---|---|
| Profile, wiele urządzeń, przenoszenie (01) | serwer; Android Keystore, TPM | P D W; w S pracownie | niskie | 1 (S), 3 |
| Podsumowanie dnia i tygodnia, raporty (01, 18) | agregaty na serwerze | P D W | niskie | 3 |
| Użycie według godzin, liczba uruchomień (02) | UsageStatsManager; zdarzenia okna pierwszoplanowego | P D W S | średnie: różnice producentów | 2 (S), 3 |
| Limit dzienny aplikacji i bonus (03, 12) | AccessibilityService + ekran blokady; obserwacja procesów | P D W | **wysokie** na Androidzie | 3 |
| Osobny limit internetu (17) | VpnService; Windows Filtering Platform (WFP) | P D W | średnie | 3 |
| Harmonogram 7 × 24 (03) | jak wyżej | P D W | średnie | 3 |
| Lista i blokada aplikacji (16) | PackageManager; podpis i skrót pliku | P D W S | średnie | 2 (S), 3 |
| Zgoda na nowe aplikacje (16) | wykrycie instalacji, blokada do decyzji | P D W | średnie | 3 |
| Filtr stron z kategoriami (14) | lokalny DNS przez VpnService; lokalny DNS + WFP + polityki Edge i Chrome | P D W S | **wysokie**: błąd odcina internet | 2 (S), 3 |
| Bezpieczne wyszukiwanie (14) | [DNS Google](https://support.google.com/websearch/answer/186669) i YouTube | P D W S | niskie | 2 (S), 3 |
| Zablokowane próby (14, 18) | dane z filtra | P D W S | niskie | 2 (S), 3 |
| Odwiedzone strony (18) | domeny z DNS; pełny adres z rozszerzenia | P D W | średnie | 3 domeny, 4 adresy |
| YouTube: historia, blokada filmu i kanału (05) | odczyt ekranu; rozszerzenie na Windows | W; P D prototyp | **wysokie** na Androidzie | 4 |
| Lokalizacja, trasa, postoje, prędkość (04) | Fused Location, usługa pierwszoplanowa | P D | średnie: deklaracja Google | 3 |
| Bateria (09) | BatteryManager; stan zasilania Windows | P D W | niskie | 3 |
| Widok ekranu na żądanie (10) | `takeScreenshot` (Android 11+); przechwytywanie ekranu Windows | P D W | wysokie: zgoda Google | 4 |
| Zrzuty co 1–5 min, także komunikatory i poczta (11, 15) | jak wyżej; okna z FLAG_SECURE pomijamy | P D W | **wysokie**: prawo | 4 |
| Kontakty (08) | ContactsContract | D; P po deklaracji | średnie | 4 |
| Połączenia i SMS (06, 07, 13) | CallLog, Telephony | tylko D | **wysokie**: prawo. W Play [brak wyjątku](https://support.google.com/googleplay/android-developer/answer/10208820) | 4 |
| Asystent, sprawdzanie odpowiedzi, postępy (17) | model językowy przez backend | P D W | średnie: koszt, umowa z dostawcą | 4 |
| Wczesne wykrywanie zagrożeń (15) | do ustalenia, źródła danych w [07-dobrostan.md](07-dobrostan.md) | do ustalenia | **wysokie**: fałszywe alarmy, dane o zdrowiu | 6 |
| Pracownie, role, dziennik działań | serwer | S | niskie | 1 |
| Instalacja MSI z kluczem pracowni | Windows Installer, klucz w TPM | S W | średnie | 1–2 |
| Siatka: online, użytkownik, miniatura | sesje Windows, przechwytywanie ekranu | S | średnie | 2 |
| Polecenia: blokada, wiadomość, strona, zamknij program, wyloguj, restart, wyłącz | osobny pulpit Windows, WTS API | S | średnie | 2 |
| Tryb sprawdzianu | AppLocker, lista dozwolonych stron, WFP | S | **wysokie** | 2 |

SMS, połączenia, kontakty, lokalizacja, zrzuty w tle i historia stron **nie istnieją** w edycji Szkoła.

Dodatkowe pomysły z [PLAN.md](PLAN.md#dodatkowe-pomysły) nie są tu rozpisane. Każdy, który zespół przyjmie, dostaje wiersz w tej tabeli przed rozpoczęciem pracy.

## 2. Repozytoria

Nazwa marki nie jest wybrana, więc kod używa neutralnego pakietu `com.projxsecurity`.

```
contracts/   openapi/{panel,agent}.yaml   schemas/{policy,command,agent-message}/v1/
             examples/{valid,invalid}/    tests/          wydanie: paczka z numerem wersji

backend/     Java 25, Spring Boot 4.1, Spring Modulith, PostgreSQL, Flyway, Maven
  com.projxsecurity.
    identity organization device policy command audit shared        etap 1
    agentgateway (podpisy, WebSocket)                              etap 1
    classroom (zajęcia, miniatury) telemetry filterlist             etap 2
    location alert                                                  etap 3
    media communication assistant                                   etap 4
    billing                                                         etap 5
  każdy moduł: api/ (interfejsy, zdarzenia)  web/  domain/  persistence/

web/         Next.js, TypeScript, jedna aplikacja, dwa adresy
  src/app/(auth) (school) (family) (marketing)
  src/features/{labs,lesson,commands,policies,devices,audit,...}
  src/lib/{api (generowane),auth,i18n}   src/ui/   e2e/ (Playwright + axe)

windows-agent/   .NET 10 LTS (wsparcie do 14.11.2028), pakiet z wbudowanym środowiskiem
  src/Agent.Core       silnik polityk, bez zależności od Windows
  src/Agent.Windows    WTS, WFP, AppLocker, przechwytywanie, polityki przeglądarek
  src/Agent.Service    usługa: sieć, polityka, aktualizacje, pilnowanie sesji
  src/Agent.Session    zasobnik, blokada, komunikaty, „Co widzi szkoła”
  src/Agent.Ipc        potok nazwany z listą uprawnień
  installer/ (WiX 7)   extension/ (etap 4)   tools/AgentSimulator   tests/

android-agent/   Kotlin (od etapu 3)
  :app (warianty play i direct, osobne identyfikatory)
  :core:{policy,sync,storage}  :feature:{usage,blocking,dns,location,capture,childpanel}
  :direct:communication        SMS i połączenia, moduł nieobecny w wariancie play

infra/       compose/{staging,prod}  ansible/  backup/ (pgBackRest)  monitoring/
```

- Klienci przypinają wersję `contracts` i generują typy podczas budowania.
- WiX 7 pobiera opłatę dopiero od [10 tys. USD rocznego przychodu](https://docs.firegiant.com/wix/osmf/).

## 3. Model danych

Każda tabela z danymi klienta ma `organization_id`, klucze obce po parze `(organization_id, id)` i Row Level Security.

```
organization (type FAMILY|SCHOOL, timezone)
 ├ membership (user, role OWNER|ADMIN|TEACHER|VIEWER|GUARDIAN) ─ membership_scope (group)
 ├ device_group (kind LAB|CHILD_PROFILE) ─ child_profile (imię, rok urodzenia)
 ├ enrollment_key (group, skrót sekretu, termin, limit, wymaga zatwierdzenia)
 ├ device (platform, role STUDENT|TEACHER_STATION, status PENDING|ACTIVE|REVOKED,
 │         klucz publiczny, odcisk sprzętu, zastosowana wersja polityki)
 │   └ device_assignment (konto systemowe lub puste → group)
 ├ policy ─ policy_revision (niezmienna) ─ policy_assignment (organizacja|grupa|urządzenie)
 ├ policy_override (LOCK|EXAM|LESSON|BONUS, od, do, autor)
 ├ effective_policy (device, version, dokument, skrót)
 ├ lesson_session (LAB, nauczyciel, start, koniec); jedna aktywna na pracownię
 ├ command ─ command_delivery (stan na każde urządzenie)
 ├ program_usage, blocked_attempt                    partycje dzienne
 ├ web_visit, location_point, battery_sample, media_object,
 │  call_entry, message_entry, contact_entry         tylko FAMILY
 └ audit_event                                       tylko dopisywanie
```

- **Zakaz dla szkoły pilnuje baza:** tabele „tylko FAMILY” niosą typ organizacji w kluczu obcym i warunek `CHECK (type = 'FAMILY')`.
- **Klasa to uczniowie, pracownia to komputery.** Klasy dochodzą po becie razem z importem kont.

**Retencja (propozycja, zatwierdza prawnik)**

| Dane | Szkoła | Rodzina |
|---|---|---|
| Miniatury na żywo | tylko pamięć, 10 s | – |
| Użycie programów, login | 30 dni | 90 dni |
| Zablokowane próby, strony | 30 dni (same próby) | 30 dni |
| Lokalizacja, SMS, połączenia | nie istnieje | 30 dni |
| Zrzuty, bateria | nie istnieje | 7 dni |
| Audyt | 12 miesięcy | 12 miesięcy |

## 4. Polityka

Serwer składa politykę wynikową dla urządzenia. Agent nie zna dziedziczenia, dostaje gotowy, podpisany dokument.

```json
{
  "schemaVersion": "1.0",
  "edition": "SCHOOL",
  "version": 42,
  "deviceId": "0199c0de-0000-7000-8000-000000000001",
  "timezone": "Europe/Warsaw",
  "programs": {
    "mode": "BLOCKLIST",
    "blocked": [{ "match": "PUBLISHER", "value": "O=Example Games" }]
  },
  "web": {
    "mode": "BLOCKLIST",
    "categories": ["adult", "gambling", "malware"],
    "blockedDomains": ["game.example"],
    "allowedDomains": ["school.example"],
    "safeSearch": true
  },
  "telemetry": { "programUsage": true, "signedInUser": true, "blockedAttempts": true },
  "overrides": [{
    "id": "0199c0de-0000-7000-8000-000000000002",
    "type": "EXAM",
    "startsAt": "2027-10-04T08:00:00Z",
    "expiresAt": "2027-10-04T08:45:00Z",
    "web": { "mode": "ALLOWLIST", "allowedDomains": ["exam.example"] },
    "programs": { "mode": "ALLOWLIST", "allowed": [{ "match": "PUBLISHER", "value": "O=Example Browser" }] }
  }]
}
```

**Dziedziczenie: organizacja → grupa → urządzenie → nadpisanie**

| Rodzaj pola | Zasada |
|---|---|
| Listy blokad, kategorie | suma wszystkich poziomów |
| Wyjątki (`allowedDomains`) | działają, jeśli organizacja nie zablokowała danego pola |
| Pojedyncze wartości, limity, harmonogram | wygrywa bardziej szczegółowy poziom, chyba że pole ma `locked` wyżej |
| Nadpisania | kolejność LOCK > EXAM > LESSON > BONUS. W szkole mogą tylko zaostrzać, BONUS jest tylko w rodzinie |

**Wersje**
- `version` rośnie dla każdego urządzenia. Agent odrzuca starszą, więc nie da się podłożyć poprzedniej polityki.
- `schemaVersion`: agent podaje, co obsługuje, a serwer składa dokument w tej wersji. Przy nieznanej wersji głównej agent zostaje przy ostatniej polityce i zgłasza błąd.
- Osobny schemat dla każdej edycji. `location` w polityce szkoły to błąd walidacji.

## 5. Protokół agent–serwer

**Parowanie**
1. Administrator tworzy klucz pracowni: termin ważności, limit sztuk, opcjonalne zatwierdzanie.
2. Agent tworzy klucz ECDSA P-256 w TPM lub, gdy go brak, w magazynie systemu. Na Androidzie w Keystore.
3. Wysyła klucz publiczny i odcisk sprzętu. Serwer nadaje identyfikator i stan `PENDING` albo `ACTIVE`.
4. Inny odcisk sprzętu przy tym samym kluczu oznacza sklonowany dysk: agent rejestruje się od nowa.

**Tożsamość i transport**
- Każde żądanie jest podpisane (HTTP Message Signatures, RFC 9421) z czasem i jednorazowym numerem.
- Polityki i polecenia podpisuje serwer (JWS, ES256). Agent ma wbudowany klucz publiczny i obsługuje jego wymianę.
- **Nie przypinamy certyfikatu TLS**, bo zaawansowana ochrona OSE odszyfrowuje ruch. Miniatury są dodatkowo szyfrowane kluczem serwera, żeby pośrednik ich nie widział.
- Wszystko idzie przez port 443 i jeden adres `agent.`.

**Synchronizacja**
- Windows: WebSocket, sygnał życia co 30 s, „offline” po 75 s. Zapasowo odpytywanie co 15 minut z losowym przesunięciem.
- Android: FCM niesie tylko sygnał „zsynchronizuj się”, bez treści.
- Agent podaje zastosowaną wersję, a panel pokazuje osobno „ustawione” i „zastosowane”.

**Polecenia**
- Stany: `QUEUED → SENT → RECEIVED → DONE | FAILED | EXPIRED`. Powtórzony identyfikator nic nie robi.
- Wiadomość i otwarcie strony wygasają po 60 s, wyłączenie po 5 minutach.
- **Blokada ekranu to stan, nie zdarzenie:** nadpisanie `LOCK` przetrwa restart i samo znika z końcem zajęć, także bez internetu.

**Miniatury:** serwer prosi o nie tylko wtedy, gdy ktoś patrzy na siatkę, na 30 s z odnawianiem. Uczeń widzi wtedy znacznik na ekranie.

**Offline:** ostatnia polityka działa bez terminu, sprawdzian kończy się o czasie, a telemetria czeka do 7 dni lub 50 MB. Przy utracie danych agent zapisuje informację o luce.

## 6. Model zagrożeń

| Zagrożenie | Obrona | Co zostaje |
|---|---|---|
| Uczeń zabija agenta lub zmienia nazwę programu | konto standardowe, usługa systemowa, dopasowanie po podpisie i skrócie, alert o zniknięciu | konto administratora i start z pendrive'a. Instalator ostrzega, instrukcja każe zablokować BIOS |
| Uczeń omija filtr (DNS w przeglądarce, VPN, hotspot) | polityki przeglądarek, blokada obcych DNS, lista serwerów omijających | nowe serwery spoza listy |
| **Uczeń siada do komputera nauczyciela** | zajęcia kończą się same, wygaszenie sesji po bezczynności, ponowne hasło przy wyłączaniu i zmianie filtra | krótkie okno przy otwartym panelu |
| Dziecko wyłącza uprawnienia na telefonie | alert do rodzica, ekran naprawy | nie wszystko da się zablokować |
| Przejęte konto administratora szkoły | obowiązkowe 2FA, alert o nowym logowaniu, limit poleceń masowych, audyt | przejęta skrzynka e-mail i telefon naraz |
| Przejęte konto rodzica | 2FA, ponowne hasło przed SMS, zrzutami i lokalizacją, powiadomienie drugiego opiekuna | rodzic bez 2FA |
| Wyciek między szkołami | filtr w kodzie + Row Level Security + klucze złożone; test obcej organizacji dla każdego endpointu | błąd w zapytaniu administracyjnym z pominięciem RLS |
| Śledzenie dorosłego | stałe powiadomienie i ikona, ekran „co jest zbierane”, rok urodzenia, wyłączenie funkcji w dniu 18. urodzin, przycisk zgłoszenia | rodzic może skłamać co do wieku |
| Fałszywa aktualizacja lub przejęty serwer | podpisane paczki, klucz podpisu poza serwerem, fale 1/10/100% | przejęty klucz podpisu |
| Wyciek klucza pracowni z obrazu dysku | termin, limit, zatwierdzanie, ukrycie w logach MSI | komputer czekający na zatwierdzenie |

## 7. Trzy prototypy

| Prototyp | Obala założenie | Sukces |
|---|---|---|
| **1. Pracownia** (etap 0): 5 maszyn wirtualnych, blokada, miniatura, zamknięcie programu | „Bez specjalisty od Windows zrobimy stabilne sterowanie” | 95% poleceń do 2 s; blokada przetrwa restart i 10 prób obejścia przez osobę spoza projektu; 30 symulowanych miniatur do 1 Mb/s |
| **2. Filtr i sprawdzian** (etap 0): DNS, WFP, polityki Edge i Chrome, AppLocker, bez domeny | „Da się filtrować i nie zepsuć internetu” | 20 z 20 prób obejścia zablokowanych lub zgłoszonych; po zabiciu agenta internet wraca do 10 s; działa za serwerem odszyfrowującym TLS, jak w OSE |
| **3. Android** (przed etapem 3): blokada, limit, DNS, restart; Pixel, Samsung, Xiaomi, 7 dni | „Blokada na telefonie działa bez dotykania ustawień” | blokada do 2 s, brak luki ponad 15 min, powrót po restarcie, bateria do 5% dziennie |

Największym ryzykiem jest jednak popyt, więc równolegle do prototypów 1 i 2 marketing prowadzi 5 rozmów z informatykami szkolnymi. **Sukces:** co najmniej 2 zgody na test w pustej pracowni i podana cena, którą szkoła przyjmie. Pytamy też o Windows, domenę, konta uczniów, OSE i obecny program. Cen konkurencji nie udało się potwierdzić, więc pytamy też, ile szkoła płaci dziś.

## 8. Etapy

Tabela etapów, terminy i warunki przejścia dalej są w [PLAN.md](PLAN.md#etapy). Tutaj są tylko sprawy, które trzeba zacząć z wyprzedzeniem.

**Firma:** zacząć w czerwcu 2027. Numer D-U-N-S trwa [do 28 dni](https://support.google.com/android-developer-console/answer/16561738), a weryfikacja podpisu [1–30 dni roboczych](https://learn.microsoft.com/en-us/azure/artifact-signing/quickstart). Do tego czasu używamy własnego certyfikatu na maszynach testowych.

**Budżet:** rok jednego serwera (ok. 9 € miesięcznie), podpisywania (od 9,99 USD miesięcznie) i konto Google Play (25 USD) to około 1000 zł netto. Reszta zostaje na domenę i używane telefony. **Nie mieszczą się:** firma, księgowość, ubezpieczenie i zewnętrzny audyt.

## 9. Pierwsze 15 zadań

| # | Repo | Pull request | Odbiór |
|---|---|---|---|
| 1 | workspace | `docs/PLAN.md`, ten plik, ADR 0001–0008, poprawki dokumentacji, [scenariusz rozmowy z informatykiem](rozmowa-z-informatykiem.md) | Dokumenty nie przeczą sobie, przykłady JSON poprawne |
| 2 | windows-agent | Szkielet: usługa, proces w sesji, potok nazwany, CI na Windows | Zabity proces sesji wraca do 5 s, zwykły użytkownik nie zatrzyma usługi |
| 3 | windows-agent | Serwer testowy, WebSocket, symulator agentów | 30 symulowanych i 5 prawdziwych agentów naraz, pomiar opóźnień |
| 4 | windows-agent | Blokada ekranu na osobnym pulpicie, bez przechwytywania klawiszy | Alt+Tab i klawisz Windows nie działają, blokada wraca po restarcie i wygasa o czasie |
| 5 | windows-agent | Miniatury na żądanie i znacznik dla ucznia | Do 15 KB, brak wysyłania bez widza, nic na dysku |
| 6 | windows-agent | Blokada programu: obserwacja procesów kontra AppLocker | Zmiana nazwy pliku nie pomaga, zmierzony czas reakcji obu metod |
| 7 | windows-agent | Filtr domen i lista dozwolonych | 20 prób obejścia opisanych, internet wraca do 10 s po awarii, test z odszyfrowaniem TLS |
| 8 | workspace | Wyniki prototypów i rozmów, ADR o blokadzie i filtrze | Decyzja: dalej, zmiana zakresu albo najpierw Rodzina |
| 9 | contracts | Schemat polityki i poleceń, OpenAPI parowania, paczka z wersją | `location` w polityce szkoły odrzucone, typy generują się dla Javy, C# i TS |
| 10 | backend | Szkielet: moduły, Flyway, baza w Dockerze, CI | Test granic modułów i start na czystej bazie |
| 11 | backend | Organizacje, role, pracownie, Row Level Security | Endpoint bez testu obcej organizacji psuje budowanie |
| 12 | backend | Logowanie, 2FA, zaproszenia, audyt | Administrator bez 2FA nie wejdzie, brak sekretów w logach |
| 13 | backend | Klucz pracowni, parowanie, podpisane żądania, odwołanie | Wygasły klucz, powtórzone żądanie i odwołane urządzenie odrzucone |
| 14 | windows-agent | Prawdziwe parowanie, klucz w TPM, wykrycie klona, MSI `/qn` | Sklonowana maszyna dostaje nową tożsamość, klucza nie ma w logach MSI |
| 15 | web | Logowanie, pracownie, klucz, lista komputerów | Pokaz etapu 1 bez polityki: komputer pojawia się w panelu; axe bez błędów krytycznych |

Zadania 2–7 to prototyp. Do produktu przechodzi tylko to, co zatwierdzi ADR z zadania 8.

## Decyzje

Wszystkie mają status „propozycja” do czasu opinii zespołu.

- [0001](adr/0001-wspolny-rdzen-rodzina-i-szkola.md): wspólny rdzeń dla rodziny i szkoły
- [0002](adr/0002-zakres-i-kolejnosc.md): zakres i kolejność
- [0003](adr/0003-polityka-dziedziczenie-i-podpis.md): dziedziczenie, wersje i podpis polityki
- [0004](adr/0004-tozsamosc-urzadzenia-i-transport.md): tożsamość urządzenia i transport
- [0005](adr/0005-miniatury-tylko-w-pamieci.md): miniatury tylko w pamięci
- [0006](adr/0006-start-na-jednym-serwerze.md): start na jednym serwerze
- [0007](adr/0007-listy-filtra.md): źródła list filtra
- [0008](adr/0008-dwa-warianty-androida.md): dwa warianty Androida

## Czego jeszcze nie wiemy

- Czy polityki `URLBlocklist` w Edge i Chrome działają bez domeny. Dokumentacja tego nie mówi, sprawdza to prototyp 2. Limit w Edge to [1000 wpisów](https://learn.microsoft.com/en-us/deployedge/microsoft-edge-policies/urlblocklist), więc duże listy muszą iść przez DNS.
- Czy JDG przejdzie weryfikację podpisu Microsoft jako organizacja.
- Jak Android potraktuje w 2027 aplikacje niezweryfikowanych twórców pobrane ze strony.
- Czy serwery Hetzner z serii CX będą dostępne przy zakupie.

## Weryfikacja

**Po etapie 0:** nagranie 5 maszyn i tabela wyników prototypów 1 i 2 z progami z rozdziału 7.

**Po zadaniu 15:** na czystej maszynie Windows uruchomić `msiexec /i agent.msi /qn ENROLLMENT_KEY=…`, zobaczyć komputer w panelu, odwołać go i sprawdzić, że stracił dostęp. Zalogować się jako druga szkoła i potwierdzić, że go nie widać.
