# ADR 0001: wspólny rdzeń dla rodziny i szkoły

**Status:** propozycja

**Kontekst.** Chcemy sprzedawać rodzicom i szkołom. Model „rodzic → dziecko → urządzenie” nie obsłuży pracowni, ról ani dziedziczenia polityk.

**Decyzja.** Jedna encja `Organization` z typem, pod nią grupy i urządzenia. Edycja decyduje o ekranach, rolach i dozwolonych danych.

**Skutki.** Trochę więcej pracy na początku, za to bez przebudowy bazy później. Izolacja organizacji staje się najważniejszym testem w systemie.
