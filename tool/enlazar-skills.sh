#!/usr/bin/env bash
# Enlaza las skills del canon en .claude/skills/ y borra los enlaces a skills
# que ya no están. Las del juego no se tocan. Desde la raíz del juego:
#   bash canon/tool/enlazar-skills.sh
set -euo pipefail
shopt -s nullglob
mkdir -p .claude/skills

for link in .claude/skills/*; do
  [[ -L "$link" ]] || continue
  case "$(readlink "$link")" in
    ../../canon/skills/*) ;;
    *) continue ;;
  esac
  if [[ ! -e "$link" ]]; then
    rm "$link"
    echo "Skill borrada: $(basename "$link")"
  fi
done

for dir in canon/skills/*/; do
  name=$(basename "$dir")
  ln -sfn "../../canon/skills/$name" ".claude/skills/$name"
  echo "Skill enlazada: $name"
done
