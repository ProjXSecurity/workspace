# ADR 0001: wspólny rdzeń dla rodziny i szkoły

**Status:** propozycja

**Kontekst.** Chcemy sprzedawać rodzicom i szkołom. Model „rodzic → dziecko → urządzenie” nie obsłuży pracowni, ról ani dziedziczenia polityk.

**Decyzja.** Jedna encja `Organization` z typem, pod nią grupy i urządzenia. Edycja decyduje o ekranach, rolach i dozwolonych danych. Dwie encje pokrywają różnice między edycjami:
- `device_assignment` łączy konto systemowe z grupą, bo domowy komputer bywa wspólny dla rodzeństwa.
- `lesson_session` zapisuje zajęcia w pracowni, bo nauczyciel ma dostęp tylko w ich czasie.

**Skutki.** Trochę więcej pracy na początku, za to bez przebudowy bazy później. Izolacja organizacji staje się najważniejszym testem w systemie.
