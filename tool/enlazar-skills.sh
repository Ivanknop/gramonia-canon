#!/usr/bin/env bash
# Enlaza las skills del canon en .claude/skills/ del juego, para que Claude
# Code las encuentre. Se corre desde la raíz del juego:
#   bash canon/tool/enlazar-skills.sh
# Son enlaces: al actualizar el canon, las skills se actualizan solas.
set -euo pipefail
mkdir -p .claude/skills
for dir in canon/skills/*/; do
  name=$(basename "$dir")
  ln -sfn "../../canon/skills/$name" ".claude/skills/$name"
  echo "Skill enlazada: $name"
done
