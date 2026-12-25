# ADR 0007: źródła list filtra

**Status:** propozycja

**Kontekst.** Filtr ma obejmować pornografię, przemoc, hazard, używki i strony oszustów. Nie utrzymamy sami dużych list, a gotowe mają różne licencje.

**Decyzja.**

| Kategoria | Źródło | Do sprawdzenia |
|---|---|---|
| Oszustwa | [CERT Polska](https://cert.pl/lista-ostrzezen/) | użycie komercyjne dozwolone |
| Hazard | rejestr domen Ministerstwa Finansów | warunki korzystania |
| Pornografia, serwery omijające filtr | [Hagezi](https://github.com/hagezi/dns-blocklists) | licencja GPL-3.0, ocenia prawnik |
| Przemoc, używki | krótka lista własna | brak gotowego źródła |

**Skutki.** Kategorie przemoc i używki będą na początku słabsze i trzeba to uczciwie napisać w panelu. Listy pobiera serwer, a nie agent.
