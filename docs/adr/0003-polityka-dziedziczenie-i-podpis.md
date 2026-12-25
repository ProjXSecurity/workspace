# ADR 0003: dziedziczenie, wersje i podpis polityki

**Status:** propozycja

**Kontekst.** Zasada „wygrywa bardziej szczegółowa” pozwalała nauczycielowi osłabić filtr ustawiony przez szkołę. Agent musi też działać bez internetu i nie może przyjąć podłożonej, starszej polityki.

**Decyzja.**
- Listy blokad i kategorie się sumują. Wyjątek działa tylko tam, gdzie organizacja nie zablokowała pola.
- Pojedyncze wartości, limity i harmonogram bierze się z bardziej szczegółowego poziomu, chyba że wyższy poziom oznaczył pole `locked`.
- Nadpisania mają kolejność LOCK > EXAM > LESSON > BONUS. W szkole mogą tylko zaostrzać, a BONUS istnieje tylko w rodzinie.
- Serwer składa gotowy dokument dla urządzenia i go podpisuje. Agent odrzuca wersję starszą niż ta, którą ma.

**Skutki.** Agent jest prostszy, bo nie zna dziedziczenia. Serwer przelicza politykę po każdej zmianie na wyższym poziomie. Wyciek klucza podpisu wymaga procedury jego wymiany.
