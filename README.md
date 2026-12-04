<div align="center">

# ⚖️ legistique-fr

**Un assistant de légistique pour Claude, ChatGPT ou Mistral Vibe**<br>
rédiger · corriger · analyser une loi, un décret, un arrêté ou un amendement

[![Version](https://img.shields.io/github/v/release/kilianvivien/skill-legistique-fr?label=version&color=1f3a93&cacheSeconds=3600)](https://github.com/kilianvivien/skill-legistique-fr/releases/latest)
[![Licence](https://img.shields.io/badge/licence-MIT-2e7d32)](LICENSE)
[![Compatible](https://img.shields.io/badge/compatible-Claude%20%C2%B7%20ChatGPT%20%C2%B7%20Mistral%20Vibe%20%C2%B7%20Codex%20%C2%B7%20Cursor-d97757)](#-installation)
[![Guide de légistique](https://img.shields.io/badge/r%C3%A9f%C3%A9rence-Guide%20de%20l%C3%A9gistique%202026-6c757d)](https://www.legifrance.gouv.fr/contenu/menu/autour-de-la-loi/guide-de-legistique)

[Installation](#-installation) · [Utilisation](#-utilisation) · [Exemples](#-exemples) · [Fonctionnement](#-comment-ça-marche) · [Limites](#-limites-et-garde-fous)

</div>

---

## En bref

Une **skill** est un module que l'on ajoute à son assistant IA pour lui apprendre un métier.
Celle-ci lui apprend les règles du **Guide de légistique** du Conseil d'Etat et du secrétariat
général du Gouvernement (édition 2026). Une fois installée, il suffit de parler normalement à
l'assistant : la skill s'active d'elle-même quand la demande porte sur un texte normatif.

| Vous donnez… | Vous recevez… |
|---|---|
| ✍️ **une note, une idée de réforme**, une mesure en langage courant | **un projet de texte en articles**, présenté comme au Journal officiel, avec l'explication de chaque choix et la liste des **points à arbitrer** |
| 🔍 **un projet de loi, de décret, d'arrêté** ou un amendement | **le texte corrigé** et des **commentaires numérotés** (*Bloquant*, *Recommandé*, *Style*), chacun avec la fiche du guide qui le fonde |
| ⚖️ **un texte**, en projet ou en vigueur, et une demande d'avis | **une analyse** : le texte est-il nécessaire et opportun ? au bon niveau (loi ou règlement) ? bien rédigé et cohérent avec le droit existant ? |
| 📝 **une commande** (des mesures à mettre en place) | **une note d'analyse juridique** d'environ trois pages : contexte, solutions classées, niveau de norme, entrée en vigueur et dispositions transitoires |

> [!NOTE]
> Chaque correction cite sa source (« fiche 3.3.1 », « fiche 3.5.3 ») : vous pouvez vérifier dans le
> guide et apprendre la règle au passage.

---

## 📦 Installation

Comptez trois minutes. Aucune connaissance technique n'est nécessaire.

### Étape 1 : télécharger la skill

👉 **[Télécharger `legistique-fr.zip`](https://github.com/kilianvivien/skill-legistique-fr/releases/latest/download/legistique-fr.zip)**
(dernière version, environ 900 Ko).

Le fichier arrive dans votre dossier *Téléchargements*. Ne le décompressez pas, sauf pour Mistral
Vibe (voir plus bas).

### Étape 2 : l'ajouter à votre assistant

<details open>
<summary><b>Claude</b> (claude.ai, application de bureau) · toutes les offres, gratuite comprise</summary>

<br>

1. Ouvrez **Paramètres → Capacités** et activez **Exécution de code et création de fichiers**
   (parfois appelé **Créer et modifier des fichiers**). Les skills en ont besoin.
2. Dans la barre latérale, ouvrez **Personnaliser → Skills**.
3. Cliquez sur **+**, puis sur **Créer une skill**, puis sur **Importer une skill**.
4. Sélectionnez `legistique-fr.zip`.
5. La skill apparaît dans la liste : vérifiez que son interrupteur est activé.

Dans une offre Team ou Enterprise, si la rubrique Skills est absente ou grisée, c'est
l'administrateur de votre organisation qui doit autoriser les skills.

[Aide officielle d'Anthropic](https://support.claude.com/en/articles/12512180-use-skills-in-claude)

</details>

<details open>
<summary><b>ChatGPT</b> · offres Business, Enterprise et Edu</summary>

<br>

1. Dans la barre latérale, ouvrez **Plugins**.
2. Passez sur l'onglet **Skills**.
3. Cliquez sur **Ajouter** (ou **Créer**), puis sur **Importer depuis votre ordinateur**.
4. Sélectionnez `legistique-fr.zip`.

ChatGPT examine la skill avant de l'installer. Les offres gratuite, Plus et Pro ne permettent pas,
à ce jour, d'importer une skill. Dans une organisation, l'administrateur peut avoir désactivé
l'import.

[Aide officielle d'OpenAI](https://help.openai.com/articles/20001066-skills-in-chatgpt)

</details>

<details open>
<summary><b>Mistral Vibe</b> (chat.mistral.ai, onglet Work)</summary>

<br>

1. Double-cliquez sur `legistique-fr.zip` pour le décompresser : un dossier `legistique-fr`
   apparaît.
2. Dans Vibe, ouvrez **Contexte → Skills**.
3. Cliquez sur **Importer**, puis sur **Importer un dossier de skill**, et choisissez le dossier
   `legistique-fr`.
4. Activez la skill dans la liste.

Si le bouton **Importer** n'apparaît pas : cliquez sur **Nouveau skill**, collez dans le champ
`SKILL.md` le contenu du fichier `legistique-fr/SKILL.md` (ouvert avec un éditeur de texte), puis
ajoutez le dossier `references`.

[Aide officielle de Mistral](https://docs.mistral.ai/vibe/work/web/skills)

</details>

<details>
<summary><b>Microsoft 365 Copilot</b> · variante allégée</summary>

<br>

Copilot refuse les skills dont les instructions dépassent 30 000 caractères : celles de la skill
complète sont plus longues. Une variante allégée lui est réservée.

1. Téléchargez **[`legistique-fr-copilot.zip`](https://github.com/kilianvivien/skill-legistique-fr/releases/latest/download/legistique-fr-copilot.zip)**
   au lieu de `legistique-fr.zip`.
2. Dans Copilot, ouvrez la page des plug-ins, puis **Charger la compétence**.
3. Sélectionnez `legistique-fr-copilot.zip` et cliquez sur **Charger**.

La variante condense les consignes et renvoie, pour le détail, aux instructions complètes jointes
dans l'archive. Les résultats peuvent être un peu moins fins qu'avec la skill complète ; cette
variante n'a pas été passée aux évaluations.

</details>

### Étape 3 : vérifier que ça marche

Ouvrez une nouvelle conversation et écrivez par exemple :

> *Utilise la skill legistique-fr : dans quel ordre mettre les visas d'un décret ?*

La réponse doit citer des fiches du guide. Ensuite, inutile de nommer la skill : elle s'active
d'elle-même.

> [!TIP]
> Les menus des assistants changent souvent. Ces étapes ont été vérifiées le 3 décembre 2026 ; en cas
> d'écart, suivez le lien d'aide officielle sous chaque assistant.

<details>
<summary><b>Utilisateurs avancés : Claude Code, Codex, Vibe en ligne de commande, Cursor, Gemini CLI, Copilot…</b></summary>

<br>

La skill suit le standard ouvert [Agent Skills](https://agentskills.io) : elle fonctionne avec tout
agent compatible ([liste](https://agentskills.io/clients)). Installer la skill, c'est copier le
dossier `legistique-fr/` dans le dossier de skills de l'agent, pour obtenir
`<dossier de skills>/legistique-fr/SKILL.md`.

| Agent | Pour tous vos projets | Pour un seul projet |
|---|---|---|
| **Codex** (OpenAI) | `~/.agents/skills/` | `.agents/skills/` |
| **Mistral Vibe** (CLI) | `~/.vibe/skills/` ou `~/.agents/skills/` | `.vibe/skills/` ou `.agents/skills/` |
| **Claude Code** | `~/.claude/skills/` | `.claude/skills/` |
| **Cursor** | `~/.cursor/skills/` ou `~/.agents/skills/` | `.cursor/skills/` ou `.agents/skills/` |
| **Gemini CLI** | `~/.gemini/skills/` ou `~/.agents/skills/` | `.gemini/skills/` ou `.agents/skills/` |
| **GitHub Copilot** | `~/.copilot/skills/` ou `~/.agents/skills/` | `.github/skills/` ou `.agents/skills/` |

`~/.agents/skills/` est le dossier commun du standard : une seule installation y sert à Codex,
Mistral Vibe, Cursor, Gemini CLI et GitHub Copilot. Depuis le dossier où se trouve l'archive :

```bash
mkdir -p ~/.agents/skills
```

```bash
unzip legistique-fr.zip 'legistique-fr/*' -d ~/.agents/skills/
```

Pour Claude Code, remplacez `~/.agents/skills` par `~/.claude/skills`. Une skill importée dans
l'application Claude est aussi disponible dans Claude Code connecté au même compte.

Redémarrez ensuite l'agent. Appel explicite : `$legistique-fr` dans Codex, `/legistique-fr` dans
Claude Code, Cursor ou Vibe. Vibe ne charge les skills d'un projet que si son dossier est marqué
comme dossier de confiance.

Sans l'archive, depuis ce dépôt :

```bash
git clone https://github.com/kilianvivien/skill-legistique-fr.git
```

```bash
cp -R skill-legistique-fr/legistique-fr ~/.agents/skills/
```

</details>

---

## 🚀 Utilisation

**Pas de commande à retenir** : écrivez comme à un collègue. La skill s'active dès que vous demandez
de rédiger, relire, corriger, analyser ou « mettre en forme juridique » un texte normatif. Pour la
forcer, nommez-la : « Utilise la skill legistique-fr ».

### Ce que vous pouvez demander

| Vous écrivez… | La skill… |
|---|---|
| « Voici la note du cabinet, fais-en un projet de décret : … » | **rédige** le texte |
| « Rédige un amendement qui insère un article après l'article L. 731-1 du code de l'éducation » | **rédige** l'amendement et vérifie sa **recevabilité** |
| « Quelles consultations pour ce projet de décret ? » · « Fais la trame de l'étude d'impact » | **repère** les consultations et **rédige** les documents d'accompagnement |
| « Relis ce projet d'arrêté et dis-moi ce qui ne va pas : … » | **corrige** |
| « Ce projet de décret est-il légal ? Ne relève-t-il pas de la loi ? » | **analyse** |
| « Voici la commande du cabinet : fais une note sur le niveau de norme et les dispositions transitoires » | rédige une **note d'analyse juridique** |
| « Dans quel ordre mettre les visas ? » · « Comment abroger un alinéa ? » | **répond** directement |

### Pour de meilleurs résultats

1. **Dites de quel texte il s'agit** (loi, décret en Conseil d'Etat, arrêté…). Sinon, la skill le
   déduit et l'annonce. Quand plusieurs options sont possibles, elle vous pose d'abord quelques
   questions à choix ; dites-lui de trancher si vous préférez.
2. **Joignez le texte en vigueur** quand vous en modifiez un : c'est la seule façon de vérifier
   les numéros d'alinéas.
3. **Lisez les « Points à arbitrer »** : la skill ne tranche jamais un choix de fond (seuil,
   montant, autorité compétente, sanction) à votre place.

---

## 📚 Exemples

Quatre réponses complètes, produites par la skill, sont dans le dossier [`exemples/`](exemples/).

### Rédaction : d'une note de cabinet à un projet de décret

> *« On veut que toutes les entreprises de plus de 50 salariés qui utilisent des véhicules de fonction
> publient chaque année un bilan de leurs émissions […]. Le bilan devra impérativement être transmis à
> l'ADEME avant le 31 mars et/ou mis en ligne sur leur site. Les entreprises qui ne le font pas
> pourront être sanctionnées. Un arrêté précisera les modalités d'application. »*

Extrait du tableau des transformations :

| Passage de la prose | Devenu | Règle appliquée |
|---|---|---|
| « devra impérativement être transmis » | « transmet … au plus tard le 31 mars » | Ni futur, ni « devra », ni « impérativement » (3.3.1) |
| « à l'ADEME » | « à l'Agence de l'environnement et de la maîtrise de l'énergie » | Sigles proscrits (3.3.1) |
| « avant le 31 mars » | « au plus tard le 31 mars de l'année qui suit » | Délais sans ambiguïté : « avant » exclut le 31 (3.3.1) |
| « et/ou mis en ligne » | double obligation : publie **et** transmet | « et/ou » proscrit, choix signalé à arbitrer (3.3.1) |

➡️ [Voir la réponse complète](exemples/1-prose-vers-decret.md)

### Correction : relecture d'un décret modificatif

| N° | Emplacement | Constat | Niveau |
|---|---|---|---|
| 2 | Visas | La Constitution est visée en dernier, le code après le décret | 🟠 Recommandé |
| 6 | Têtes d'article | « Article 1 » au lieu de « Article 1er » | ⚪ Style |
| 7 | Art. 1er et 3 | L'article 3 du décret de 2015 est modifié deux fois, la seconde modification vise un 3° qui n'existe plus | 🔴 Bloquant |

➡️ [Voir la réponse complète](exemples/2-correction-decret.md)

### Question pointue : étendre un décret à Wallis-et-Futuna

La skill consulte le guide complet (fiches 3.6.1, 3.6.2 et 3.6.9), écarte la mention « le présent
décret est applicable à Wallis-et-Futuna » au profit d'un « compteur Lifou » inscrit dans le code, et
signale que plusieurs matières environnementales relèvent de la collectivité.

➡️ [Voir la réponse complète](exemples/3-extension-wallis-et-futuna.md)

### Vérification sur Légifrance

Un projet de décret de quelques lignes modifie l'article R. 421-1 du CESEDA. La skill ouvre Légifrance
et relève ce qu'aucune relecture « à l'aveugle » ne pouvait voir : un « deuxième alinéa » qui n'existe
pas, une citation inexacte du texte en vigueur, un renvoi à un article du code du travail inexistant.

➡️ [Voir la réponse complète](exemples/4-verification-legifrance.md)

---

## 🧠 Comment ça marche

La skill suit la méthode du guide : **elle qualifie d'abord le texte** (loi, décret, arrêté ; texte
nouveau ou modificatif), car presque toutes les règles en dépendent. Elle choisit ensuite entre
rédiger, corriger ou analyser.

Elle contient des fiches de synthèse sur chaque sujet (plan, style, formules de modification,
visas, typographie, amendements, consultations…) et le **texte intégral du guide**. L'assistant ne
lit que la fiche utile au moment utile, puis la cite.

Le détail des fichiers, les tests et la publication des versions sont décrits dans
[CONTRIBUTING.md](CONTRIBUTING.md).

---

## 🛡️ Limites et garde-fous

La skill est un **assistant de rédaction**, pas un substitut à l'expertise d'un légiste ni à l'examen
du Conseil d'Etat. Elle est réglée pour **signaler plutôt qu'inventer** :

- ❌ Pas de référence devinée : tout article, texte ou décision qu'elle ajoute est vérifié sur
  Légifrance, ou laissé en blanc (« l'article L. … »), ou marqué « [à vérifier] ».
- ❌ Pas de numéro NOR, de numéro de décret, de date de signature ni de nom de ministre fabriqués.
- ❌ Pas de choix de fond tranché à votre place : les propositions sont entre crochets et listées.
- ⚠️ Si votre assistant ne peut pas consulter Légifrance, vérifiez vous-même les textes cités sur
  [Légifrance](https://www.legifrance.gouv.fr).

> [!WARNING]
> Relisez toujours le résultat. Un texte normatif engage ceux qui l'appliquent.

### 🔌 Option : vérifier sur Légifrance

Si votre assistant peut naviguer sur le web ou faire des recherches, la skill s'en sert pour lire la
rédaction en vigueur des articles modifiés et vérifier visas et renvois. Rien à installer : autorisez
simplement l'assistant à consulter legifrance.gouv.fr. Elle ajoute alors un tableau « Vérifications
sur Légifrance » à sa réponse.

Pour un accès plus complet, vous pouvez brancher le connecteur [OpenLegi](https://www.openlegi.fr),
qui donne à l'assistant un accès direct à la base Légifrance (détails ci-dessous). Demandez-lui de
vous guider : la skill connaît les étapes.

Pour Claude, un **plugin OpenLegi non officiel**, écrit pour ce dépôt (il n'est ni publié ni validé
par OpenLegi), branche ce connecteur et ajoute trois outils qui alimentent la skill : une note de
recherche juridique sourcée, une veille du Journal officiel et la vérification d'un article (texte
exact, état, version).
👉 **[Télécharger `openlegi-claude.zip`](https://github.com/kilianvivien/skill-legistique-fr/releases/latest/download/openlegi-claude.zip)**,
ou, dans Claude Code :

```
/plugin install openlegi --marketplace kilianvivien/skill-legistique-fr
```

Il demande un compte OpenLegi ; le jeton se place dans la variable d'environnement
`OPENLEGI_TOKEN`, jamais dans les fichiers du plugin. Voir le [README du plugin](plugin-openlegi/openlegi-claude/README.md).

<details>
<summary><b>Pour les développeurs : brancher l'API Légifrance (facultatif)</b></summary>

<br>

La skill utilise le premier accès disponible : navigateur de l'agent, puis recherche web limitée à
`site:legifrance.gouv.fr`, puis un serveur MCP Légifrance s'il est déjà configuré. Deux façons de
brancher ce dernier :

**A. Connecteur hébergé [OpenLegi](https://www.openlegi.fr)** (rien à installer, fonctionne aussi
depuis Claude.ai sur le web et ChatGPT) :

1. Créez un compte OpenLegi (l'accès de base à Légifrance est gratuit, avec un quota partagé).
2. Ajoutez un connecteur personnalisé à l'adresse `https://mcp.openlegi.fr/legifrance/mcp` et
   connectez-vous lorsque l'application le demande (OAuth). Suivez la
   [documentation d'OpenLegi](https://www.openlegi.fr/documentation/) pour votre application.
3. Pour Claude Code, avec le plugin non officiel de ce dépôt (ci-dessus) ou, sans plugin, avec le jeton personnel
   de votre tableau de bord OpenLegi :

```bash
claude mcp add --transport http openlegi https://mcp.openlegi.fr/legifrance/mcp --header "Authorization: Bearer VOTRE_JETON"
```

**B. Serveur installé par vous, avec vos clés PISTE** :

1. Créez un compte sur [PISTE](https://piste.gouv.fr) et abonnez-vous à l'API Légifrance (gratuit).
2. Installez un serveur MCP Légifrance, par exemple
   [mcp-legifrance](https://github.com/Ktulu-Analog/mcp-legifrance), en suivant sa documentation.
3. Déclarez-le dans votre agent. Pour Claude Code, avec le serveur lancé en local :

```bash
claude mcp add --transport http legifrance http://localhost:6502/mcp
```

Ces serveurs sont des projets tiers, non officiels : seul le texte publié sur Légifrance fait foi.
Ils ne donnent que la version en vigueur, et la skill y ouvre la page Légifrance pour une version
datée ou une citation décisive. Un serveur local n'est pas joignable depuis Claude.ai sur le web.
Les consignes de la skill sont dans [`legifrance.md`](legistique-fr/references/legifrance.md).
Vous pouvez aussi demander à l'assistant de vous guider pas à pas : il suit alors
[`connecteur-mcp.md`](legistique-fr/references/connecteur-mcp.md) (étapes par application, test et
dépannage).

</details>

---

## 🤝 Contribuer

Une réponse vous paraît fausse ? Ouvrez une
[issue](https://github.com/kilianvivien/skill-legistique-fr/issues) avec le texte soumis, la réponse
obtenue et la règle non respectée (avec la fiche du guide si possible). Pour modifier la skill, voir
[CONTRIBUTING.md](CONTRIBUTING.md).

## 📖 Sources

- [*Guide de légistique*](https://www.legifrance.gouv.fr/contenu/menu/autour-de-la-loi/guide-de-legistique), Conseil d'Etat et secrétariat général du Gouvernement, 4e édition, mise à
  jour 2026.
- Un cours de légistique reprenant l'essentiel du guide.

Les fichiers PDF sources ne sont pas redistribués dans ce dépôt.

## 🙏 Crédits

La vérification sur Légifrance s'appuie, quand ils sont branchés, sur des services tiers que ce
dépôt ne redistribue pas et qui ne sont pas affiliés à la skill :

- [**OpenLegi**](https://www.openlegi.fr) : serveur MCP hébergé donnant aux assistants un accès aux
  sources juridiques françaises par l'API Légifrance
  ([documentation](https://www.openlegi.fr/documentation/),
  [liste des outils](https://www.openlegi.fr/documentation/outils/liste-des-outils/),
  [limitations connues](https://www.openlegi.fr/documentation/demarrage-rapide/limitations-connues/)).
  Les consignes de la skill sur ses outils et ses limites reprennent sa documentation.
- [**mcp-legifrance**](https://github.com/Ktulu-Analog/mcp-legifrance) : serveur MCP à installer
  soi-même avec ses clés PISTE.
- [**PISTE**](https://piste.gouv.fr) : plateforme de l'État qui donne accès à l'API Légifrance de la
  [DILA](https://www.dila.premier-ministre.gouv.fr).
- [**Légifrance**](https://www.legifrance.gouv.fr) : seule source qui fait foi pour les textes cités.

Ces services relèvent de leurs propres conditions d'utilisation ; OpenLegi et mcp-legifrance ne sont
pas des services officiels.

Le [plugin OpenLegi pour Claude](plugin-openlegi/openlegi-claude/README.md) est un projet
indépendant, écrit pour ce dépôt et distribué sous la même licence MIT. Il utilise le serveur
OpenLegi, mais n'est ni publié, ni validé, ni maintenu par OpenLegi ; son nom désigne le service
qu'il interroge, pas son auteur.

## Licence

Copyright 2026 Kilian Vivien — distribué sous licence [MIT](LICENSE).

La licence couvre uniquement le contenu original de ce dépôt : la skill, ses fiches de synthèse, les
exemples, les scripts et la documentation.

Elle ne couvre pas le dossier `legistique-fr/references/guide/`. Ce dossier reproduit le texte du
*Guide de légistique* (Conseil d'Etat et secrétariat général du Gouvernement, 4e édition, mise à jour
2026), converti automatiquement depuis le PDF publié sur Légifrance, dont les contenus sont diffusés
sous [licence etalab-2.0](https://www.etalab.gouv.fr/licence-ouverte-open-licence/) sauf mention
contraire. La conversion peut comporter des erreurs, notamment dans les tableaux : seule la version
publiée sur Légifrance fait foi.

Le cours de légistique ayant servi de source n'est pas redistribué ; ses règles sont reformulées et
citées à titre de référence.
