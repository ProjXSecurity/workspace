# ProjXSecurity: folder roboczy

Ten folder jest repozytorium `workspace` w organizacji. W środku leżą sklonowane repozytoria kodu, każde z własnym gitem.

## Start
1. Zaloguj się w GitHub CLI: `gh auth login`
2. Zobacz, co skrypt zrobi: `./scripts/bootstrap.sh --dry-run`
3. Uruchom: `./scripts/bootstrap.sh` (tworzy brakujące **prywatne** repo w organizacji i je klonuje)
4. Uruchom Claude Code w tym folderze: `claude --permission-mode plan`
5. Wpisz: `Przeczytaj @PROMPT-START.md i wykonaj`

## Co jest w środku
| Plik | Po co |
|---|---|
| `CLAUDE.md` | stałe zasady, Claude Code czyta je sam |
| `PROMPT-START.md` | prompt do trybu plan i prompty na kolejne etapy |
| `docs/PLAN.md` | plan dla całego zespołu: funkcje, pomysły, etapy, pytania |
| `docs/PLAN-TECHNICZNY.md` | jak to budujemy, pierwsze 15 zadań |
| `docs/adr/` | decyzje architektoniczne |
| `docs/rozmowa-z-informatykiem.md` | scenariusz rozmowy ze szkołą |
| `docs/01-produkt.md` | funkcje: rodzina i szkoła |
| `docs/02-architektura.md` | repo, moduły, model danych, polityki |
| `docs/03-android.md` | agent Android i ograniczenia Google |
| `docs/04-windows-i-szkola.md` | agent Windows, pracownia, wdrożenie w szkole |
| `docs/05-infrastruktura.md` | VPS, domeny, kopie, koszty |
| `docs/06-prawo.md` | lista zadań i pytań dla prawnika |
| `docs/07-dobrostan.md` | sygnały z TikToka i alerty, etap po premierze |
| `docs/08-plan.md` | ocena terminu i bramki decyzyjne |
| `references/beniamin/` | zrzuty konkurencji, ignorowane przez git |
