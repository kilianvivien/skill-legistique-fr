# legistique-fr : installation

Assistant de légistique pour Claude, ChatGPT ou Mistral Vibe : rédiger, corriger et analyser une loi,
un décret, un arrêté ou un amendement selon le Guide de légistique du Conseil d'Etat et du SGG.

Cette archive contient ce fichier et le dossier `legistique-fr/`, qui est la skill elle-même.

## Claude (claude.ai, application de bureau)

1. Paramètres → Capacités : activez « Exécution de code et création de fichiers ».
2. Personnaliser → Skills → + → Créer une skill → Importer une skill.
3. Sélectionnez l'archive `legistique-fr.zip` telle que vous l'avez téléchargée.
4. Vérifiez que l'interrupteur de la skill est activé.

## ChatGPT (offres Business, Enterprise et Edu)

1. Plugins → onglet Skills → Ajouter (ou Créer) → Importer depuis votre ordinateur.
2. Sélectionnez l'archive `legistique-fr.zip`.

## Mistral Vibe (chat.mistral.ai, onglet Work)

1. Contexte → Skills → Importer → Importer un dossier de skill.
2. Choisissez le dossier `legistique-fr` de cette archive décompressée.
3. Activez la skill.

## Microsoft 365 Copilot

Copilot limite les instructions d'une skill à 30 000 caractères : cette archive ne passe pas.
Téléchargez plutôt `legistique-fr-copilot.zip` (variante allégée) sur la page des releases, puis,
dans Copilot, ouvrez la page des plug-ins → Charger la compétence, et sélectionnez cette archive.

## Vérifier

Dans une nouvelle conversation : « Utilise la skill legistique-fr : dans quel ordre mettre les visas
d'un décret ? ». Ensuite, la skill s'active d'elle-même dès que la demande porte sur un texte
normatif.

## Agents en ligne de commande (Claude Code, Codex, Vibe, Cursor, Gemini CLI, Copilot…)

Copiez le dossier `legistique-fr/` dans le dossier de skills de l'agent. `~/.agents/skills/` est
reconnu par Codex, Mistral Vibe, Cursor, Gemini CLI et GitHub Copilot ; Claude Code utilise
`~/.claude/skills/`.

```bash
mkdir -p ~/.agents/skills
```

```bash
unzip legistique-fr.zip 'legistique-fr/*' -d ~/.agents/skills/
```

Redémarrez l'agent. Appel explicite : `$legistique-fr` dans Codex, `/legistique-fr` ailleurs.

## À savoir

Le dossier `references/guide/` reproduit le Guide de légistique publié sur Légifrance (licence
etalab-2.0), converti automatiquement : seule la version publiée sur Légifrance fait foi. Relisez
toujours le résultat.

Documentation complète, aide en cas de difficulté et exemples :
https://github.com/kilianvivien/skill-legistique-fr
