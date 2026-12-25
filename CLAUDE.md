# ProjXSecurity

Kontrola rodzicielska (edycja Rodzina) i zarządzanie komputerami uczniów (edycja Szkoła). Jeden backend, jeden panel, dwa agenty.
Odpowiadaj po polsku. Kod, nazwy i commity po angielsku.

## Repozytoria
Ten folder to repo `workspace`. Podfoldery to osobne repo: commituj w tym, którego dotyczy zmiana.
- `backend`: Java, Spring Boot, PostgreSQL, Flyway, modularny monolit
- `web`: Next.js, TypeScript; panel rodzica i panel szkoły
- `android-agent`: Kotlin
- `windows-agent`: C#/.NET, usługa i proces w sesji użytkownika
- `contracts`: OpenAPI i JSON Schema polityk, jedyne źródło prawdy o API
- `infra`: Docker Compose, Ansible, skrypty kopii

## Dokumentacja
Przed pracą nad obszarem przeczytaj odpowiedni plik: `docs/01-produkt.md`, `docs/02-architektura.md`, `docs/03-android.md`, `docs/04-windows-i-szkola.md`, `docs/05-infrastruktura.md`, `docs/06-prawo.md`, `docs/07-dobrostan.md`, `docs/08-plan.md`.
Decyzje architektoniczne zapisuj w `docs/adr/`.

## Zasady nienaruszalne
1. Brak trybu ukrytego. Agent jest zawsze widoczny, a dziecko lub uczeń widzi, co jest zbierane.
2. Każde zapytanie do danych jest ograniczone do organizacji (tenant). Do każdego endpointu test, że obca organizacja nie dostaje danych.
3. Treści wrażliwe (zrzuty, SMS, połączenia, lokalizacja) są szyfrowane, mają termin usunięcia i nigdy nie trafiają do logów.
4. Funkcje inwazyjne są domyślnie wyłączone. W edycji Szkoła SMS, połączenia, kontakty, lokalizacja i social media nie istnieją także po stronie serwera.
5. Agent egzekwuje ostatnią politykę także bez internetu.
6. Nie obchodzimy zabezpieczeń Androida, FLAG_SECURE ani zasad sklepu. Jeśli czegoś się nie da, zapisz to w docs.
7. Bez diagnoz medycznych w kodzie, tekstach UI i marketingu.
8. Nie kopiujemy interfejsu, ikon ani tekstów Beniamina. Zrzuty pokazują zakres funkcji, nie wygląd.
9. Żadnych sekretów w repo. Żadnych prawdziwych danych dzieci w testach.

## Sposób pracy
- Zmiana API zaczyna się od `contracts`, potem backend, potem klienci.
- Małe pionowe kawałki: działająca funkcja od panelu po urządzenie.
- Funkcja jest gotowa, gdy ma testy, limit uprawnień, okres retencji i wpis w audycie.
- Wymagania sklepów i API systemów sprawdzaj w aktualnej dokumentacji, nie z pamięci.
- Nie wdrażaj na produkcję i nie wypychaj do `main` bez zgody człowieka.
