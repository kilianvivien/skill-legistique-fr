# Plugin OpenLegi

Accès aux sources officielles du droit français (Légifrance) via le serveur MCP OpenLegi, et trois
skills qui alimentent la skill `legistique-fr`.

| Skill | Commande | Rôle |
|---|---|---|
| Note de recherche juridique | `/openlegi:recherche-juridique` | question → textes, jurisprudence, statut de chaque référence |
| Veille JORF | `/openlegi:veille-jorf [jours] [thèmes]` | revue du Journal officiel sur une période (7 jours par défaut) |
| Vérification d'article | `/openlegi:version-article <article> <code> [date]` | texte exact, état, version, identifiant, version à une date |

Les trois skills appliquent les conventions de `legistique-fr` (statuts *vérifiée*, *repérée*,
*à vérifier*, tableau « Références citées ») et lui passent la main dès qu'il faut rédiger, relire
ou analyser un texte normatif (`references/conventions-openlegi.md`).

## Installation

- **Claude Code** :

  ```
  /plugin install openlegi --marketplace kilianvivien/skill-legistique-fr
  ```

  (sur une version plus ancienne : `/plugin marketplace add kilianvivien/skill-legistique-fr`, puis
  `/plugin install openlegi@skill-legistique-fr`).
- **Autres applications Claude** : importer l'archive `openlegi-claude.zip` (page des releases de
  https://github.com/kilianvivien/skill-legistique-fr) là où l'application permet d'ajouter un plugin.

Installer aussi la skill `legistique-fr` (même dépôt), à laquelle les trois skills passent la main.

## Configuration

Le plugin déclare le serveur `openlegi-legifrance` (`https://mcp.openlegi.fr/legifrance/mcp`), avec
le jeton personnel dans l'en-tête `Authorization: Bearer`.

1. Copier le jeton depuis le tableau de bord OpenLegi (https://auth.openlegi.fr/users/dashboard/).
2. Le placer dans la variable d'environnement `OPENLEGI_TOKEN` (jamais en dur dans `.mcp.json`).
   Par exemple, dans `~/.zshrc` ou `~/.bashrc` : `export OPENLEGI_TOKEN="…"`. Une application de
   bureau lancée hors du terminal ne lit pas toujours ces fichiers.
3. Relancer l'application. État du service : https://mcp.openlegi.fr/health

Si la variable d'environnement n'est pas prise en compte dans votre application, ajouter plutôt
OpenLegi comme connecteur personnalisé (adresse ci-dessus, connexion OAuth) : les skills utilisent
les outils OpenLegi quel que soit le branchement.

Services supplémentaires (sur abonnement OpenLegi) à ajouter dans `.mcp.json` si besoin :
`/eurlex/mcp`, `/rne/mcp`, `/bodacc/mcp`, `/bofip/mcp`.

## Limites

- Le serveur renvoie la version **en vigueur** ; une version à une autre date se lit sur
  Légifrance (navigateur, `/AAAA-MM-JJ`).
- OpenLegi est un service tiers non officiel ; seule la publication au Journal officiel fait foi.
- Ce plugin est écrit pour le dépôt skill-legistique-fr (licence MIT). Il utilise le serveur
  OpenLegi, mais n'est ni publié ni validé par OpenLegi.
