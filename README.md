# Claude Assist : Super Studio, version cloud

Mon kit Claude (d'après [MrDreamax/kit-claude](https://github.com/MrDreamax/kit-claude)), adapté pour Claude Code dans le cloud (claude.ai/code), sans Mac.

## Utiliser
1. Sur claude.ai/code, démarre une nouvelle session avec ce dépôt sélectionné.
2. Dis « Bienvenue » la première fois (questionnaire de départ), puis « tu sais faire quoi ? ».
3. À la fin d'une tâche, Claude propose de sauvegarder la mémoire (`Brain/`) sur GitHub : dis oui, sinon elle est perdue.

## Contenu
- `CLAUDE.md` : le master prompt (avec la section « Mode cloud »).
- `.claude/skills/` : 28 skills · `.claude/agents/` : 15 agents.
- `Brain/` : la mémoire (fiches d'experts, livres, conseillers, ton profil).
- `Contenu/` : tes fichiers de travail.
- `.claude/hooks/setup-kit.sh` : au démarrage, relie `~/Documents/Brain` et `~/.claude/skills/...` à ce dépôt.

## Pas inclus (demandent un Mac)
Le Monteur vidéo, Super Studio (la vitrine), SuperDA, les musiques, la transcription vidéo du Scripteur.

Crédit du kit d'origine : Cyril MrDreamax · byStratosphere.
