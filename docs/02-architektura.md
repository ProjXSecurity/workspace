# Architektura

```
 Panel (Next.js) ──► API (Spring Boot) ──► PostgreSQL
                       │   │   └────────► Object storage (zaszyfrowane zrzuty)
                       │   └────────────► Redis (obecność, kolejka poleceń)
        ┌──────────────┴───────────────┐
   HTTPS + FCM                    HTTPS + WebSocket
        ▼                              ▼
  Agent Android                  Agent Windows
```

## Repozytoria w organizacji ProjXSecurity
| Repo | Zawartość |
|---|---|
| `workspace` | ten folder: dokumentacja, prompty, skrypty |
| `contracts` | OpenAPI, JSON Schema polityk, generowane typy |
| `backend` | Spring Boot |
| `web` | panel rodziny, panel szkoły, strona firmowa |
| `android-agent` | Kotlin, warianty `play` i `direct` |
| `windows-agent` | usługa, proces sesji, instalator MSI, rozszerzenie przeglądarki |
| `infra` | Compose, Ansible, kopie, monitoring |

Osobnego repo na moduł dobrostanu na razie nie zakładamy.

## Moduły backendu
`identity` (konta, 2FA), `organization` (rodziny, szkoły, role), `device` (parowanie, stan), `policy`, `command` (polecenia), `telemetry` (użycie, strony, bateria), `location`, `media` (zrzuty), `communication` (SMS, połączenia, kontakty), `alert`, `billing`, `audit`, `assistant`.

Moduły rozmawiają przez interfejsy i zdarzenia, a nie przez cudze tabele. Granice pilnowane testem (np. Spring Modulith).

## Model danych: jeden dla rodziny i szkoły
```
Organization (FAMILY | SCHOOL)
 ├─ Membership (user, role, scope)
 ├─ Group      (rodzina: profil dziecka; szkoła: pracownia lub klasa)
 │   └─ Device (ANDROID | WINDOWS)
 ├─ PolicyAssignment (organizacja | grupa | urządzenie)
 ├─ Command
 └─ AuditEvent
```
- `organization_id` w każdej tabeli z danymi klienta, dodatkowo Row Level Security w PostgreSQL.
- Kolejność polityk: organizacja → grupa → urządzenie → tymczasowe nadpisanie (bonus, sprawdzian). Wygrywa bardziej szczegółowa.
- Funkcje zależą od edycji. Serwer odrzuca dane, których edycja nie zbiera.
- Tabele użycia i lokalizacji partycjonowane po czasie, usuwanie przez kasowanie partycji.

## Polityka (szkic)
```json
{
  "version": 42,
  "timezone": "Europe/Warsaw",
  "apps": {
    "dailyLimitMinutes": { "mon": 120, "sat": 180 },
    "limitedPackages": ["com.example.game"],
    "blocked": ["com.example.chat"],
    "newAppsRequireApproval": true
  },
  "schedule": { "apps": { "mon": [[7, 21]] }, "internet": { "mon": [[7, 20]] } },
  "web": { "mode": "blocklist", "categories": ["adult", "gambling"], "safeSearch": true },
  "capture": { "enabled": false, "intervalMinutes": 5, "retentionDays": 7 },
  "overrides": [{ "type": "bonus", "minutes": 30, "expiresAt": "2027-01-10T20:00:00Z" }]
}
```
Agent zgłasza numer polityki, którą faktycznie stosuje. Panel pokazuje „ustawione” i „zastosowane” osobno.

## Parowanie i tożsamość urządzenia
1. Panel tworzy jednorazowy kod (QR w rodzinie, klucz pracowni w szkole).
2. Agent tworzy parę kluczy w Android Keystore lub TPM i rejestruje klucz publiczny.
3. Żądania agenta są podpisane. Zgubione urządzenie odwołuje się jednym kliknięciem.

Klucz pracowni ma termin ważności i limit urządzeń, a nowe komputery mogą czekać na zatwierdzenie.

## Polecenia
Każde ma identyfikator, termin ważności i stan: wysłane, odebrane, wykonane, błąd. Są powtarzalne bez skutków ubocznych. Android budzi FCM, Windows trzyma WebSocket.

## Zrzuty ekranu
- wysyłane wprost do object storage przez podpisany adres, z pominięciem backendu
- osobny klucz szyfrujący na organizację; do decyzji w ADR: szyfrowanie od końca do końca kluczem rodziny
- pomijane, gdy ekran się nie zmienił

Szacunek przy 100 KB na zrzut i 4 godzinach dziennie:

| Częstotliwość | Retencja | Na urządzenie | 1000 urządzeń |
|---|---|---|---|
| co 1 min | 30 dni | 720 MB | 720 GB |
| co 5 min | 7 dni | 34 MB | 34 GB |

Domyślnie wyłączone, a po włączeniu co 5 minut i 7 dni.
