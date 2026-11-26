#!/usr/bin/env bash
# Au démarrage de chaque session : relie les chemins attendus par le kit (~/Documents/Brain, ~/.claude/skills/...)
# aux dossiers de ce dépôt. Ne remplace jamais un dossier qui existe déjà (sans risque sur un vrai ordinateur).
P="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "$0")/../.." && pwd)}"
lien() { [ -e "$2" ] || [ -L "$2" ] || { mkdir -p "$(dirname "$2")"; ln -s "$1" "$2"; }; }

lien "$P/Brain"   "$HOME/Documents/Brain"
lien "$P/Contenu" "$HOME/Documents/Contenu"
for s in "$P"/.claude/skills/*/; do lien "${s%/}" "$HOME/.claude/skills/$(basename "$s")"; done
for a in "$P"/.claude/agents/*.md; do lien "$a" "$HOME/.claude/agents/$(basename "$a")"; done
[ -f "$HOME/.claude/superstudio.txt" ] || printf 'Super Studio (version cloud) : dépôt %s\nKit d origine : https://github.com/MrDreamax/kit-claude\nBrain : %s/Brain\n' "$P" "$P" > "$HOME/.claude/superstudio.txt"
exit 0
