# ADR 0005: miniatury ekranów tylko w pamięci

**Status:** propozycja

**Kontekst.** Nauczyciel musi widzieć ekrany na lekcji, ale zapisane obrazy ekranów uczniów byłyby najbardziej wrażliwymi danymi w edycji Szkoła.

**Decyzja.** Miniatura żyje w pamięci serwera najwyżej 10 sekund i nigdy nie trafia na dysk ani do logów. Agent wysyła ją tylko wtedy, gdy ktoś patrzy na siatkę. Obraz jest szyfrowany kluczem serwera, a uczeń widzi znacznik podglądu. Każdy podgląd trafia do audytu.

**Skutki.** Nauczyciel nie cofnie się do wcześniejszego obrazu. Serwer widzi miniatury w chwili przekazywania, więc to nie jest szyfrowanie od końca do końca. Przy drugiej instancji backendu trzeba będzie przekazywać miniatury między instancjami.
