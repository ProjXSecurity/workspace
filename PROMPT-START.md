# Prompt startowy (tryb plan)

> Ten prompt został już wykonany. Wynik jest w [docs/PLAN.md](docs/PLAN.md) i [docs/PLAN-TECHNICZNY.md](docs/PLAN-TECHNICZNY.md). Prompty na kolejne etapy są niżej.

Jesteś głównym architektem produktu opisanego w @CLAUDE.md. Przeczytaj wszystkie pliki w `docs/` oraz obejrzyj obrazy w `references/beniamin/`. Obrazy pokazują zakres funkcji, którego oczekujemy w becie. Nie kopiuj ich wyglądu.

**Kontekst.** Zespół to 4 osoby: backendowiec (Java/Spring, prowadzi projekt), frontendowiec, prawnik, marketingowiec. Nikt nie jest specjalistą od Androida ani Windowsa. Beta ma mieć wszystkie funkcje ze zrzutów oraz podstawową edycję Szkoła. Moduł dobrostanu powstaje dopiero po premierze.

**Teraz tylko planuj, nie pisz kodu.** Zanim ułożysz plan:
1. Sprawdź stan podfolderów i co już istnieje.
2. Wypisz sprzeczności i luki w dokumentacji.
3. Zadaj mi najwyżej 8 pytań, tylko takich, których odpowiedź zmienia plan. Poczekaj na odpowiedzi.

**Następnie przygotuj plan, który zawiera:**
1. Tabelę: każda funkcja ze zrzutów → API systemu → edycja i wariant (Play / bezpośredni / Windows / Szkoła) → ryzyko → etap.
2. Strukturę każdego repo do poziomu modułów i pakietów.
3. Model danych z organizacjami, grupami, urządzeniami i politykami, wspólny dla rodziny i szkoły.
4. Schemat polityki w JSON z wersjonowaniem i regułami dziedziczenia.
5. Protokół agent–serwer: parowanie, tożsamość urządzenia, synchronizacja, polecenia, praca offline.
6. Model zagrożeń: obejście przez dziecko, przejęte konto rodzica lub administratora, wyciek między szkołami, użycie do śledzenia dorosłego.
7. Trzy prototypy, które najszybciej mogą obalić założenia, z kryterium sukcesu dla każdego.
8. Etapy zgodne z `docs/08-plan.md`, każdy zakończony czymś, co da się pokazać.
9. Pierwsze 15 zadań, każde na jeden pull request, z kryteriami odbioru.

Gdy dokumentacja się myli, powiedz to wprost i zaproponuj zmianę. Po akceptacji zapisz plan w `docs/PLAN.md`, a decyzje w `docs/adr/`.

---

# Prompty na kolejne etapy

**A. Prototyp Androida (przed etapem 3)**
> Tryb plan. W `android-agent` zbuduj minimalny prototyp bez backendu: wykrywanie aplikacji na pierwszym planie, blokada po limicie, lokalny filtr DNS, powrót po restarcie telefonu. Przygotuj scenariusz testu na 7 dni dla Samsunga, Xiaomi i Pixela oraz tabelę wyników.

**B. Prototyp pracowni szkolnej (najpierw to)**
> Tryb plan. W `windows-agent` zbuduj prototyp: usługa Windows, blokada ekranu na polecenie, zrzut ekranu, blokada programu i domeny. Sterowanie 5 maszynami wirtualnymi przez testowy serwer. Zmierz opóźnienie poleceń i wykorzystanie sieci.

**C. Szkielet backendu**
> Tryb plan. W `contracts` i `backend` zrób organizacje, role, zapraszanie, parowanie urządzenia i wersjonowaną politykę. Do każdego endpointu dodaj test izolacji organizacji.

**D. Jedna funkcja od końca do końca**
> Tryb plan. Funkcja: [nazwa z docs/01-produkt.md]. Zacznij od `contracts`, potem backend, agent, panel. Podaj uprawnienia, retencję, zachowanie offline i sposoby obejścia przez dziecko.

**E. Przegląd bezpieczeństwa przed betą**
> Sprawdź wszystkie repo pod kątem zasad nienaruszalnych z CLAUDE.md. Podaj naruszenia z plikiem i linią, od najpoważniejszych. Niczego nie zmieniaj.
