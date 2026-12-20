#!/usr/bin/env bash
# Crea labels, milestones e issues a partir de docs/user-stories/*.md
# Requisitos: gh instalado y autenticado (gh auth login). Correr desde la raíz del repo.
# Uso:  ./scripts/seed-issues.sh --dry-run   (solo muestra qué haría)
#       ./scripts/seed-issues.sh             (crea todo)
set -euo pipefail

DRY=0; [[ "${1:-}" == "--dry-run" ]] && DRY=1
DIR="docs/user-stories"

run() { if [[ $DRY -eq 1 ]]; then echo "[dry-run] $*"; else "$@"; fi; }

echo "== Labels"
for l in user-story setup epic:auth epic:cuentas epic:transferencias epic:calidad size:S size:M size:L; do
  run gh label create "$l" --force
done

echo "== Milestones"
for n in 0 1 2 3 4; do
  run gh api "repos/{owner}/{repo}/milestones" -f title="Sprint $n" --silent \
    || echo "   Sprint $n ya existe (o falló), sigo"
done

DOD='
---

## Definition of Done
Ver `docs/definition-of-done.md`.
- [ ] Criterios de aceptación cumplidos
- [ ] Validación y autorización en el servidor
- [ ] Tests (incluye caso de abuso/error) y CI en verde
- [ ] Migración si tocó la base
- [ ] OpenAPI / docs actualizados
- [ ] PR revisado por la otra persona
- [ ] Desplegado y probado en el server'

existing=""
[[ $DRY -eq 0 ]] && existing=$(gh issue list --state all --limit 200 --json title --jq '.[].title')

echo "== Issues"
for f in "$DIR"/*.md; do
  title=$(awk '/^---$/{c++; next} c==1 && /^title:/{sub(/^title: */,""); print; exit}' "$f")
  labels=$(awk '/^---$/{c++; next} c==1 && /^labels:/{sub(/^labels: */,""); print; exit}' "$f")
  milestone=$(awk '/^---$/{c++; next} c==1 && /^milestone:/{sub(/^milestone: */,""); print; exit}' "$f")

  if grep -Fxq "$title" <<< "$existing"; then
    echo "   ya existe: $title"
    continue
  fi

  tmp=$(mktemp)
  { awk '/^---$/{c++; next} c>=2' "$f"; echo "$DOD"; } > "$tmp"
  run gh issue create --title "$title" --label "$labels" --milestone "$milestone" --body-file "$tmp"
  rm -f "$tmp"
done

echo "Listo."
