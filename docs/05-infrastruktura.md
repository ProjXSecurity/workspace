# Infrastruktura

## Środowiska
| Środowisko | Gdzie | Dane |
|---|---|---|
| dev | komputer programisty, Docker Compose | sztuczne |
| staging | własny Proxmox, dostęp przez WireGuard | sztuczne |
| produkcja (beta) | chmura w UE | prawdziwe |

Danych dzieci nie trzymamy na domowym serwerze: jedno łącze, jeden prąd, brak umowy powierzenia.

## Produkcja na betę
| Serwer | Przykład | Rola | Cena netto/mies. |
|---|---|---|---|
| app-1 | Hetzner CX43 (8 vCPU, 16 GB) | Caddy, backend, web, Redis | 15,99 € |
| db-1 | Hetzner CX33 (4 vCPU, 8 GB) | PostgreSQL, tylko sieć prywatna | 8,49 € |
| mon-1 | Hetzner CX23 (2 vCPU, 4 GB) | logi, metryki, alarmy | 5,49 € |

Razem 29,97 € netto bez adresów IPv4, kopii i object storage. Ceny z niezależnych zestawień po podwyżce z 15 czerwca 2026; sprawdź cennik i dostępność przed zakupem. Wspólne vCPU wystarczą na betę.

Kubernetes nie jest potrzebny. Compose i Ansible wystarczą do pierwszych tysięcy urządzeń. Pierwszy krok skalowania to druga maszyna aplikacyjna za load balancerem.

## Domeny
Nazwa marki nie jest wybrana. Przed zakupem prawnik sprawdza znaki towarowe. Unikaj „spy”. Kup `.pl` i `.com`.

| Adres | Cel |
|---|---|
| `marka.pl` | strona firmowa i sklep |
| `app.marka.pl` | panel rodziny |
| `szkola.marka.pl` | panel szkoły |
| `api.marka.pl` | API dla paneli |
| `agent.marka.pl` | API dla urządzeń |
| `pobierz.marka.pl` | instalatory |
| `status.marka.pl` | status, u innego dostawcy |
| osobna domena | staging |

Adres `agent.` jest wbudowany w zainstalowane programy. Ustal go przed betą, bo potem trudno go zmienić. Poczta wymaga SPF, DKIM i DMARC.

## Bezpieczeństwo
- SSH tylko przez WireGuard, bez haseł
- baza bez publicznego adresu
- 2FA obowiązkowe dla administratora szkoły i zespołu
- sekrety w SOPS lub menedżerze, nie w repo
- klucze podpisu APK i MSI poza serwerami; utrata klucza APK oznacza utratę aktualizacji
- dostęp pracownika do danych klienta tylko na zgłoszenie, z wpisem w audycie

## Kopie
PostgreSQL z ciągłą archiwizacją (pgBackRest) do innej lokalizacji, zaszyfrowane. Próba odtworzenia co miesiąc. Kopie też mają termin usunięcia.

## Wdrożenia
GitHub Actions: testy → obraz → staging automatycznie → produkcja po ręcznym zatwierdzeniu. Agenty aktualizują się falami: 1%, 10%, 100%, z możliwością zatrzymania.
