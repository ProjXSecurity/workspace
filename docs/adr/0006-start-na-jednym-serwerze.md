# ADR 0006: start na jednym serwerze

**Status:** propozycja

**Kontekst.** Budżet na start to 2 tys. zł, a pilotaż obejmie jedną lub dwie pracownie. Dokumentacja zakładała trzy serwery, Redis i object storage od początku.

**Decyzja.** Pilotaż działa na jednym serwerze w UE z PostgreSQL i jedną instancją backendu. Obecność i polecenia trzyma backend i baza. Redis dochodzi z drugą instancją backendu, a object storage ze zrzutami w etapie 4.

**Skutki.** Koszt spada do około 9 € miesięcznie. Awaria serwera zatrzymuje panel, ale agenty stosują ostatnią politykę. Kopie zapasowe muszą leżeć w innej lokalizacji. Przed płacącymi klientami wracamy do osobnego serwera bazy.
