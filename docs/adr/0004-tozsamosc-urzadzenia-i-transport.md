# ADR 0004: tożsamość urządzenia i transport

**Status:** propozycja

**Kontekst.** Szkoły klonują dyski, więc jeden klucz może trafić na wiele komputerów. Część szkół korzysta z zaawansowanej ochrony OSE, która odszyfrowuje ruch HTTPS ([regulamin, §9a](https://nask.pl/media/2026/02/Regulamin-OSE-obowiazujacy-od-14.03.2026.pdf)).

**Decyzja.**
- Urządzenie tworzy klucz ECDSA P-256 w TPM lub Android Keystore i podpisuje nim każde żądanie (RFC 9421).
- Inny odcisk sprzętu przy tym samym kluczu oznacza klon. Agent rejestruje się wtedy od nowa.
- Nie przypinamy certyfikatu TLS. Autentyczność zapewniają podpisy żądań, polityk i poleceń.
- Cały ruch idzie przez port 443 i jeden adres `agent.`.

**Skutki.** Program działa w sieci OSE. Pośrednik odszyfrowujący ruch widzi telemetrię, dlatego miniatury szyfrujemy dodatkowo ([ADR 0005](0005-miniatury-tylko-w-pamieci.md)). Prototyp 2 musi to sprawdzić.
