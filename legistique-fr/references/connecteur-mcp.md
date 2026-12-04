# Brancher un serveur MCP Légifrance

Fiche à suivre quand l'utilisateur demande comment donner à son assistant un accès à Légifrance, ou
quand un branchement échoue. Ne pas la dérouler d'office : pour une vérification ponctuelle, le
navigateur ou la recherche web suffisent (`references/legifrance.md`). La proposer en une phrase
seulement si l'utilisateur relit ou rédige régulièrement des textes et n'a aucun accès à Légifrance.

Deux voies, qui interrogent la même base (API Légifrance de la DILA) :

| | A. Connecteur hébergé OpenLegi | B. Serveur installé avec ses clés PISTE |
|---|---|---|
| Installation | aucune : une adresse à déclarer | installer et lancer un serveur sur son poste |
| Compte | compte OpenLegi (accès de base gratuit, quota partagé) | compte PISTE et abonnement à l'API Légifrance (gratuits) |
| Claude.ai sur le web, ChatGPT | oui | non (serveur local injoignable) |
| Pour qui | la plupart des utilisateurs | développeurs, usage intensif, données qui ne doivent pas passer par un tiers |

Recommander la voie A sauf demande contraire. Les deux serveurs sont des projets tiers, non
officiels : le dire, et rappeler que seul le texte publié sur Légifrance fait foi.

Les menus des applications changent : donner les étapes ci-dessous comme repères et renvoyer à la
documentation de l'application et à celle d'OpenLegi (https://www.openlegi.fr/documentation/) en cas
d'écart. Ne pas inventer d'intitulé de menu.

## Voie A : OpenLegi

1. **Créer un compte** sur https://www.openlegi.fr. Le jeton personnel, utile pour les configurations
   locales, se trouve dans le tableau de bord (https://auth.openlegi.fr/users/dashboard/).
2. **Déclarer le connecteur** à l'adresse `https://mcp.openlegi.fr/legifrance/mcp`, selon
   l'application :
   - **Claude (claude.ai, Claude Desktop), ChatGPT, Mistral** : ajouter un connecteur personnalisé
     avec cette adresse, sans jeton, puis se connecter à OpenLegi quand l'application l'ouvre (OAuth).
     Si l'application demande un identifiant client, prendre celui que la documentation d'OpenLegi
     indique pour cette application, et laisser le secret vide. Les connecteurs personnalisés de
     Claude demandent un abonnement payant.
   - **Claude Code, avec le plugin OpenLegi du dépôt skill-legistique-fr** (non officiel : ni publié
     ni validé par OpenLegi ; déclare le serveur et ajoute trois skills : recherche juridique, veille
     du Journal officiel, vérification d'article) :

     ```
     /plugin install openlegi --marketplace kilianvivien/skill-legistique-fr
     ```

     Placer ensuite le jeton dans la variable d'environnement `OPENLEGI_TOKEN` (par exemple
     `export OPENLEGI_TOKEN="…"` dans `~/.zshrc`, saisi par l'utilisateur lui-même) et relancer
     Claude Code. Le plugin existe aussi en archive (`openlegi-claude.zip`) sur la page des
     versions du dépôt, pour les applications qui importent un plugin.
   - **Claude Code, sans plugin** :

     ```bash
     claude mcp add --transport http openlegi https://mcp.openlegi.fr/legifrance/mcp --header "Authorization: Bearer VOTRE_JETON"
     ```

   - **Claude Desktop par fichier de configuration** (si l'ajout de connecteur n'est pas disponible) :
     dans `claude_desktop_config.json` (macOS : `~/Library/Application Support/Claude/` ; Windows :
     `%APPDATA%\Claude\` ; Linux : `~/.config/Claude/`) :

     ```json
     {
       "mcpServers": {
         "OpenLegi": {
           "type": "streamable-http",
           "url": "https://mcp.openlegi.fr/legifrance/mcp",
           "headers": { "Authorization": "Bearer VOTRE_JETON" }
         }
       }
     }
     ```

     Fusionner avec les serveurs déjà déclarés au lieu de remplacer le fichier, puis quitter
     complètement l'application et la relancer.
   - **Autres outils** (VS Code, Cursor, Copilot Studio…) : déclarer un serveur MCP « HTTP »
     ou « streamable HTTP » avec la même adresse et l'en-tête `Authorization: Bearer VOTRE_JETON`.
3. **Activer** le connecteur dans la conversation si l'application le demande.

## Voie B : serveur avec ses clés PISTE

1. Créer un compte sur https://piste.gouv.fr, créer une application et l'abonner à l'API Légifrance.
2. Installer un serveur MCP Légifrance (par exemple https://github.com/Ktulu-Analog/mcp-legifrance)
   en suivant sa documentation, avec les identifiants de l'application PISTE.
3. Le déclarer dans l'agent. Pour Claude Code, serveur lancé en local (port selon la documentation
   du serveur) :

   ```bash
   claude mcp add --transport http legifrance http://localhost:6502/mcp
   ```

Variante : un compte OpenLegi peut aussi utiliser ses propres clés PISTE, déclarées dans le tableau
de bord, pour ne plus dépendre du quota partagé.

## Vérifier que le branchement fonctionne

Après redémarrage, dans une nouvelle conversation :

1. Les outils du serveur apparaissent dans la liste des outils de l'agent (pour Claude Code :
   `claude mcp list`).
2. Faire un essai sur un article connu (par exemple un article du code civil, avec `rechercher_code`
   et `champ: "NUM_ARTICLE"`) : le résultat doit montrer l'article, son état et un lien vers
   Légifrance.
3. Si l'essai réussit, le signaler et reprendre la tâche ; la vérification des références suit alors
   `references/legifrance.md`.

## Dépannage

| Symptôme | Que vérifier |
|---|---|
| Aucun outil visible | Application non relancée complètement ; connecteur non activé dans la conversation ; fichier de configuration mal formé (virgule, accolade) |
| Erreur 401 ou « non autorisé » | Jeton absent, mal copié (sans « Bearer ») ou régénéré depuis ; avec le plugin, variable `OPENLEGI_TOKEN` non définie dans l'environnement de l'application ; reconnecter le connecteur OAuth |
| Le serveur ne répond pas | État du service : https://mcp.openlegi.fr/health ; serveur local (voie B) non lancé ou autre port |
| Résultats vides | Nom du code inexact (lister les codes avec `lister_codes_juridiques`) ; mode de recherche trop strict (moins de mots, ou `type_recherche: "UN_DES_MOTS"`) |
| Erreur de quota | Quota partagé atteint : attendre, ou déclarer ses propres clés PISTE |
| Claude.ai sur le web ne voit pas le serveur | Un serveur local (voie B) n'est pas joignable depuis le web : utiliser la voie A |

## Sécurité

- Le jeton personnel est un secret permanent. Ne jamais demander à l'utilisateur de le coller dans
  la conversation : il le saisit lui-même dans la commande ou le fichier. S'il l'a divulgué, lui
  conseiller de le régénérer depuis le tableau de bord.
- Préférer l'en-tête `Authorization` à un jeton placé dans l'adresse.
- L'agent ne crée pas de compte et ne saisit aucun identifiant à la place de l'utilisateur.
