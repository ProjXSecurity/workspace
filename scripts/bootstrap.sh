#!/usr/bin/env bash
# Tworzy brakujace prywatne repo w organizacji i klonuje je do tego folderu.
# Istniejacych repo ani folderow nie zmienia.
set -euo pipefail

ORG="${ORG:-ProjXSecurity}"
REPOS=(contracts backend web android-agent windows-agent infra)
DRY=0
[[ "${1:-}" == "--dry-run" ]] && DRY=1

cd "$(dirname "${BASH_SOURCE[0]}")/.."
command -v git >/dev/null || { echo "Brak git"; exit 1; }
command -v gh  >/dev/null || { echo "Brak GitHub CLI: https://cli.github.com"; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "Najpierw: gh auth login"; exit 1; }
# Odroznia "nie ma repo" od "brak dostepu do organizacji"
gh api "orgs/$ORG" >/dev/null || { echo "Nie widze organizacji $ORG"; exit 1; }

run() { if ((DRY)); then echo "  [dry-run] $*"; else "$@"; fi; }

ensure_repo() {
  if gh repo view "$ORG/$1" >/dev/null 2>&1; then echo "$1: istnieje na GitHubie"
  else echo "$1: tworze (prywatne)"; run gh repo create "$ORG/$1" --private; fi
}

for r in "${REPOS[@]}"; do
  ensure_repo "$r"
  if [[ -e "$r" ]]; then echo "  folder $r juz jest, pomijam"
  else run gh repo clone "$ORG/$r" "$r"; fi
done

ensure_repo workspace
[[ -d .git ]] || run git init -b main
if ! git remote get-url origin >/dev/null 2>&1 || [[ ! -d .git ]]; then
  run git remote add origin "$(gh config get git_protocol 2>/dev/null | grep -q ssh \
    && echo "git@github.com:$ORG/workspace.git" || echo "https://github.com/$ORG/workspace.git")"
fi

echo
echo "Gotowe. Sprawdz i wyslij dokumentacje sam:"
echo "  git add . && git status"
echo "  git commit -m 'Add project docs' && git push -u origin main"
