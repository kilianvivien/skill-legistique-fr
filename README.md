<div align="center">

# ⚖️ legistique-fr

**Une skill pour agents IA qui rédige et corrige les textes normatifs français**<br>
loi · ordonnance · décret · arrêté · article de code

[![Version](https://img.shields.io/github/v/release/kilianvivien/skill-legistique-fr?label=version&color=1f3a93&cacheSeconds=3600)](https://github.com/kilianvivien/skill-legistique-fr/releases/latest)
[![Licence](https://img.shields.io/badge/licence-MIT-2e7d32)](LICENSE)
[![Agent Skills](https://img.shields.io/badge/standard-Agent%20Skills-8250df)](https://agentskills.io)
[![Compatible](https://img.shields.io/badge/compatible-Claude%20%C2%B7%20Codex%20%C2%B7%20Mistral%20Vibe%20%C2%B7%20Cursor%20%C2%B7%20Gemini%20CLI%20%C2%B7%20Copilot-d97757)](#-installation)
[![Guide de légistique](https://img.shields.io/badge/r%C3%A9f%C3%A9rence-Guide%20de%20l%C3%A9gistique%202026-6c757d)](https://www.legifrance.gouv.fr/contenu/menu/autour-de-la-loi/guide-de-legistique)

[Installation](#-installation) · [Utilisation](#-utilisation) · [Exemples](#-exemples) · [Fonctionnement](#-comment-ça-marche) · [Limites](#-limites-et-garde-fous)

</div>

---

## En bref

`legistique-fr` apprend à un agent IA les règles d'écriture du **Guide de légistique** (Conseil d'Etat
et secrétariat général du Gouvernement, 4e édition mise à jour en 2026). La skill fait trois choses :

<table>
<tr>
<td width="33%" valign="top">

### ✍️ A. Rédiger

Vous donnez **une note, une idée de réforme, une mesure en langage courant**.

Vous recevez **un projet de texte en articles**, présenté comme au Journal officiel, accompagné d'un
**tableau qui explique chaque transformation** et de la liste des **points à arbitrer**.

</td>
<td width="33%" valign="top">

### 🔍 B. Corriger

Vous donnez **un projet de loi, de décret, d'arrêté ou un amendement** déjà rédigé.

Vous recevez **un diagnostic, le texte corrigé en entier** et **un tableau de commentaires
numérotés**, classés *Bloquant*, *Recommandé* ou *Style*, avec le renvoi à la fiche du guide.

</td>
<td width="33%" valign="top">

### ⚖️ C. Analyser

Vous donnez **un projet ou un texte en vigueur** et demandez un avis.

Vous recevez **une analyse en trois parties, nécessité, niveau, portée** : le texte est-il
**nécessaire** et **opportun** juridiquement (est-il trop dérogatoire ?), matériellement et
politiquement ? Est-il au **bon niveau de norme** (loi ou règlement) et **conforme** aux normes
supérieures ? Quelle est sa **portée** : est-il **normatif**, son champ est-il bien délimité, est-il
**cohérent** avec le droit existant et **bien rédigé** ? Chaque conclusion dit si elle est établie, vérifiée, un risque ou à vérifier ;
l'opportunité reçoit un verdict motivé sur chaque plan.

Vous donnez **une commande** (des mesures à mettre en place, avec ou sans dossier) : vous recevez
une **note d'analyse juridique**. Elle présente le contexte, des solutions hiérarchisées, le niveau
de norme et le vecteur, le droit transitoire, et ce que la commande exige sans l'avoir prévu.

</td>
</tr>
</table>

> [!NOTE]
> Chaque correction cite sa source (« fiche 3.3.1 », « fiche 3.5.3 ») : vous pouvez vérifier dans le
> guide et apprendre la règle au passage.

> [!IMPORTANT]
> **Pas seulement pour Claude.** La skill suit le standard ouvert [Agent Skills](https://agentskills.io) :
> un dossier avec un fichier `SKILL.md` et des fiches de référence en Markdown, sans code ni
> dépendance. Elle fonctionne avec tous les agents compatibles : Claude, Codex (OpenAI), Mistral Vibe,
> Cursor, Gemini CLI, GitHub Copilot, OpenCode, Goose, Junie et
> [bien d'autres](https://agentskills.io/clients).

---

## 📦 Installation

Téléchargez **`legistique-fr.zip`** depuis la
[dernière release](https://github.com/kilianvivien/skill-legistique-fr/releases/latest). L'archive
contient le dossier de la skill et un `README.md` d'installation.

Installer la skill, c'est **copier le dossier `legistique-fr/` dans le dossier de skills de votre
agent**. Le résultat attendu est toujours le même : `<dossier de skills>/legistique-fr/SKILL.md`.

| Agent | Pour tous vos projets | Pour un seul projet |
|---|---|---|
| **Codex** (OpenAI) | `~/.agents/skills/` | `.agents/skills/` |
| **Mistral Vibe** | `~/.vibe/skills/` ou `~/.agents/skills/` | `.vibe/skills/` ou `.agents/skills/` |
| **Claude Code** | `~/.claude/skills/` | `.claude/skills/` |
| **Cursor** | `~/.cursor/skills/` ou `~/.agents/skills/` | `.cursor/skills/` ou `.agents/skills/` |
| **Gemini CLI** | `~/.gemini/skills/` ou `~/.agents/skills/` | `.gemini/skills/` ou `.agents/skills/` |
| **GitHub Copilot** | `~/.copilot/skills/` ou `~/.agents/skills/` | `.github/skills/` ou `.agents/skills/` |
| **Claude.ai** | import de l'archive dans les paramètres | — |

> [!TIP]
> **`~/.agents/skills/` est le dossier commun** du standard : une seule installation y sert à la fois
> Codex, Mistral Vibe, Cursor, Gemini CLI et GitHub Copilot.

<details open>
<summary><b>Codex (OpenAI)</b></summary>

<br>

Pour tous vos projets :

```bash
mkdir -p ~/.agents/skills
```

```bash
unzip legistique-fr.zip 'legistique-fr/*' -d ~/.agents/skills/
```

Pour un seul projet, depuis la racine du dépôt :

```bash
mkdir -p .agents/skills
```

```bash
unzip legistique-fr.zip 'legistique-fr/*' -d .agents/skills/
```

Redémarrez Codex. La skill se déclenche d'elle-même ; pour l'appeler explicitement, tapez
`$legistique-fr` dans votre message ou listez les skills avec `/skills`.
([Documentation Codex](https://developers.openai.com/codex/skills/))

</details>

<details open>
<summary><b>Mistral Vibe</b></summary>

<br>

Pour tous vos projets :

```bash
mkdir -p ~/.vibe/skills
```

```bash
unzip legistique-fr.zip 'legistique-fr/*' -d ~/.vibe/skills/
```

Pour un seul projet, depuis sa racine :

```bash
mkdir -p .vibe/skills
```

```bash
unzip legistique-fr.zip 'legistique-fr/*' -d .vibe/skills/
```

> [!NOTE]
> Vibe ne charge les skills d'un projet (`.vibe/skills/` ou `.agents/skills/`) que si le dossier du
> projet est marqué comme **dossier de confiance**. Les skills globales n'ont pas cette contrainte.

Relancez `vibe` : la skill se déclenche dès que votre demande porte sur un texte normatif.
([Documentation Mistral Vibe](https://github.com/mistralai/mistral-vibe#skills-system))

</details>

<details>
<summary><b>Claude Code</b></summary>

<br>

Pour tous vos projets :

```bash
mkdir -p ~/.claude/skills
```

```bash
unzip legistique-fr.zip 'legistique-fr/*' -d ~/.claude/skills/
```

Pour un seul projet, remplacez `~/.claude/skills/` par `.claude/skills/`. Redémarrez Claude Code ; la
skill peut aussi être appelée avec `/legistique-fr`.

</details>

<details>
<summary><b>Claude.ai et application Claude (web, bureau)</b></summary>

<br>

1. **Paramètres → Capacités** : vérifiez que l'exécution de code est activée.
2. Rubrique **Skills** → **Importer une skill** → sélectionnez `legistique-fr.zip`.
3. Activez `legistique-fr` dans la liste.

> [!TIP]
> Si l'import refuse l'archive, décompressez-la puis compressez **seulement le dossier
> `legistique-fr/`** et importez ce nouveau fichier.

</details>

<details>
<summary><b>Autres agents (Cursor, Gemini CLI, GitHub Copilot, OpenCode…)</b></summary>

<br>

Décompressez le dossier dans le dossier de skills indiqué par la documentation de votre agent (voir le
tableau ci-dessus, ou la [liste des agents compatibles](https://agentskills.io/clients)). Dans le doute,
`~/.agents/skills/` est reconnu par la plupart d'entre eux.

</details>

<details>
<summary><b>Sans l'archive, depuis ce dépôt</b></summary>

<br>

```bash
git clone https://github.com/kilianvivien/skill-legistique-fr.git
```

Puis copiez `skill-legistique-fr/legistique-fr/` dans le dossier de skills de votre agent, par exemple :

```bash
cp -R skill-legistique-fr/legistique-fr ~/.agents/skills/
```

</details>

---

## 🚀 Utilisation

**Pas de commande à retenir.** La skill se déclenche dès que vous demandez de rédiger, relire,
corriger ou « mettre en forme juridique » un texte normatif, même sans prononcer le mot
« légistique ». Pour l'appeler explicitement : `$legistique-fr` dans Codex, `/legistique-fr` dans
Claude Code ou Cursor.

### Ce que vous pouvez demander

| Vous écrivez… | La skill… |
|---|---|
| « Voici la note du cabinet, fais-en un projet de décret : … » | **rédige** (fonction A) |
| « Rédige-moi un amendement qui insère un article après l'article L. 731-1 du code de l'éducation » | **rédige** l'amendement (chapeau, texte, exposé sommaire) et en contrôle la **recevabilité** (articles 40 et 45 de la Constitution) |
| « Quelles consultations pour ce projet de décret ? » · « Fais la trame de l'étude d'impact » | **repère** les consultations obligatoires et **rédige** exposé des motifs, étude ou fiche d'impact |
| « Relis ce projet d'arrêté et dis-moi ce qui ne va pas : … » | **corrige** (fonction B) |
| « Réécris proprement ce décret » | **corrige**, puis **rédige** les parties à reprendre |
| « Ce projet de décret est-il légal ? Ne relève-t-il pas de la loi ? » · « Ce texte est-il opportun ? » · « Ce projet est-il bien rédigé ? » · « Analyse la cohérence de ce texte avec le droit existant » | **analyse** (fonction C) |
| « Voici la commande du cabinet : fais une note sur le niveau de norme, le vecteur et les dispositions transitoires » | **note d'analyse juridique** (fonction C) |
| « Dans quel ordre mettre les visas ? » · « Comment abroger un alinéa ? » | **répond** directement |

### Pour de meilleurs résultats

1. **Précisez la nature du texte** (loi, décret en Conseil d'Etat, arrêté…). Sinon, la skill la
   déduit de la matière et l'annonce en tête de réponse. Lorsque plusieurs options légistiques sont
   viables et que le choix change l'architecture du texte (loi ou décret, texte autonome ou insertion
   dans un code, contravention ou amende administrative, entrée en vigueur différée…), la skill vous
   pose d'abord une courte série de questions à choix, avec l'option recommandée en premier. Pour
   l'éviter, demandez-lui de trancher : elle retient alors l'option recommandée et décrit l'autre dans
   les points à arbitrer.
2. **Fournissez le texte modifié en vigueur** quand vous modifiez un texte existant : c'est la seule
   façon de vérifier les désignations d'alinéas.
3. **Donnez les dates et consultations** connues (avis, Conseil d'Etat, ministres rapporteurs).
4. **Lisez les « Points à arbitrer »** : la skill ne tranche jamais un choix de fond (seuil, montant,
   autorité compétente, sanction) à votre place.

### Ce que vous recevez

<table>
<tr>
<th>Fonction A : rédaction</th>
<th>Fonction B : correction</th>
<th>Fonction C : analyse</th>
</tr>
<tr>
<td valign="top">

1. **Hypothèses retenues**
2. **Projet de texte**
3. **Tableau des transformations**
4. **Procédure et consultations** (texte nouveau)
5. **Points à arbitrer**
6. **Contenu écarté du dispositif** (et proposition de notice)
7. **Références citées** : ce qui a été vérifié, ce qui reste à vérifier

Pour un amendement : l'amendement et son exposé sommaire, puis une section **Recevabilité**.

</td>
<td valign="top">

1. **Diagnostic** (les points bloquants d'abord)
2. **Texte corrigé** en entier
3. **Commentaires** numérotés avec niveau et fiche
4. **Questions au rédacteur**
5. **Références citées** : ce qui a été vérifié, ce qui reste à vérifier

</td>
<td valign="top">

1. **Synthèse** : conclusion par partie, appréciation par question
2. **Nécessité** : nécessité et proportionnalité ; opportunité juridique, matérielle et politique,
   avec verdicts motivés
3. **Niveau** : niveau de norme et compétence ; conformité aux normes supérieures
4. **Portée** : caractère normatif ; champ d'application ; cohérence ; qualité rédactionnelle
5. **Recommandations** et **points à vérifier**
6. **Références citées**

</td>
</tr>
</table>

---

## 📚 Exemples

Quatre sorties complètes, produites par la skill, sont disponibles dans [`exemples/`](exemples/).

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
| « Un arrêté précisera les modalités d'application » | l'arrêté fixe le modèle, la méthode de calcul et les modalités de transmission | Subdélégation encadrée (3.5.3) |

➡️ [Voir la sortie complète](exemples/1-prose-vers-decret.md)

### Correction : relecture d'un décret modificatif

Extrait du tableau de commentaires :

| N° | Emplacement | Constat | Niveau |
|---|---|---|---|
| 2 | Visas | La Constitution est visée en dernier, le code après le décret | 🟠 Recommandé |
| 6 | Têtes d'article | « Article 1 » au lieu de « Article 1er » | ⚪ Style |
| 7 | Art. 1er et 3 | L'article 3 du décret de 2015 est modifié deux fois, la seconde modification vise un 3° qui n'existe plus | 🔴 Bloquant |

➡️ [Voir la sortie complète](exemples/2-correction-decret.md)

### Question pointue : étendre un décret à Wallis-et-Futuna

> *« Je prépare un décret en Conseil d'Etat qui modifie plusieurs articles réglementaires du code de
> l'environnement. Le ministère veut que ces modifications s'appliquent aussi à Wallis-et-Futuna.
> Comment dois-je rédiger ça ? »*

Les fiches de synthèse ne traitent pas de l'outre-mer : la skill consulte le guide complet (fiches
3.6.1, 3.6.2 et 3.6.9, lues par section). Elle écarte la mention « le présent décret est applicable à
Wallis-et-Futuna » au profit d'un « compteur Lifou » inscrit dans le code, propose l'article pour les
trois situations possibles du code, et signale en premier point à arbitrer que plusieurs matières
environnementales relèvent de la compétence de la collectivité.

➡️ [Voir la sortie complète](exemples/3-extension-wallis-et-futuna.md)

### Vérification sur Légifrance : relecture d'un décret modificatif

Un projet de décret de quelques lignes modifie l'article R. 421-1 du CESEDA. La skill ouvre Légifrance
avec le navigateur intégré de l'agent et relève ce qu'aucune relecture « à l'aveugle » ne pouvait voir :

| Référence | Constat sur Légifrance | Niveau |
|---|---|---|
| « deuxième alinéa » de l'article R. 421-1 | l'article n'a qu'un alinéa | 🔴 Bloquant |
| « dans les conditions prévues aux articles R. 5221-1 et suivants » | le texte en vigueur dit « définies » | 🔴 Bloquant |
| « R. 5221-50 » du code du travail | le chapitre s'arrête à R. 5221-48 | 🔴 Bloquant |
| visa du décret n° 2020-1734 | intitulé inexact, visa inutile | 🟠 Recommandé |

➡️ [Voir la sortie complète](exemples/4-verification-legifrance.md)

---

## 🧠 Comment ça marche

```mermaid
flowchart LR
    U([Votre demande]) --> Q{Qualifier le texte<br/>nature · autonome ou modificatif<br/>destinataires}
    Q -->|prose| A1[Extraire les règles]
    A1 --> A2[Bâtir le plan]
    A2 --> A3[Rédiger]
    A3 --> A4[/Projet + tableau<br/>+ points à arbitrer/]
    Q -->|texte en articles| B1[Relire avec la grille]
    B1 --> B2[Corriger avec économie<br/>Bloquant · Recommandé · Style]
    B2 --> B3[/Diagnostic + texte corrigé<br/>+ commentaires/]
    Q -->|demande d'avis| C1[Nécessité : nécessaire ? opportun ?<br/>Niveau : bon niveau ? conforme ?<br/>Portée : normatif ? champ ?<br/>cohérent ? bien rédigé ?]
    C1 --> C2[/Analyse avec statut<br/>de chaque conclusion/]
```

La skill suit la méthode du guide : **on qualifie d'abord le texte**, car presque toutes les règles en
dépendent. Une loi n'a ni visas ni article d'exécution. Les assemblées écrivent « est ainsi rédigé »
là où le règlement écrit « est remplacé par les dispositions suivantes ».

L'agent ne charge pas tout le guide d'un coup. Il lit la fiche de référence utile au moment utile :

| Fichier | Contenu |
|---|---|
| [`SKILL.md`](legistique-fr/SKILL.md) | Méthode, choix de la fonction, formats de sortie, garde-fous |
| [`structure-et-plan.md`](legistique-fr/references/structure-et-plan.md) | Plans, divisions, articles, alinéas, énumérations, numérotation |
| [`langue-et-style.md`](legistique-fr/references/langue-et-style.md) | Temps, vocabulaire précis, mots proscrits, renvois, désignation des autorités |
| [`modifications-insertions.md`](legistique-fr/references/modifications-insertions.md) | Formules de modification, d'insertion, d'abrogation ; « susvisé » |
| [`formules-et-modeles.md`](legistique-fr/references/formules-et-modeles.md) | Squelettes de loi, ordonnance, décret, arrêté (y compris préfectoral) ; visas ; contreseings ; entrée en vigueur ; notice |
| [`typographie.md`](legistique-fr/references/typographie.md) | Règles typographiques du Journal officiel |
| [`grille-de-relecture.md`](legistique-fr/references/grille-de-relecture.md) | Liste de contrôle ordonnée, avec niveaux de gravité |
| [`analyse.md`](legistique-fr/references/analyse.md) | Analyse d'un texte en trois parties : nécessité (dont opportunité), niveau (norme, compétence, conformité), portée (caractère normatif, champ, cohérence, qualité rédactionnelle) |
| [`note-analyse.md`](legistique-fr/references/note-analyse.md) | Note d'analyse juridique sur une commande : contexte, options hiérarchisées, niveau de norme, dépassement nécessaire de la commande, droit transitoire, rédaction claire |
| [`amendements.md`](legistique-fr/references/amendements.md) | Amendements : chapeau (Assemblée, Sénat), pastillage, recevabilité, exposé sommaire, gage |
| [`procedure-et-documents.md`](legistique-fr/references/procedure-et-documents.md) | Parcours selon la nature du texte, consultations obligatoires, trames d'étude et de fiche d'impact, exposé des motifs |
| [`cas-types.md`](legistique-fr/references/cas-types.md) | Commandes récurrentes : conséquences d'une décision de justice, délégalisation, ordonnance, expérimentation, absence de texte nécessaire, commande sensible |
| [`legifrance.md`](legistique-fr/references/legifrance.md) | Option : vérification du droit en vigueur, si l'agent a accès à Légifrance |
| [`guide/`](legistique-fr/references/guide/index.md) | **Texte intégral du guide**, une fiche par fichier, avec un index : source subsidiaire |
| [`lint_legistique.py`](legistique-fr/scripts/lint_legistique.py) | Script : repère les fautes mécaniques (futur, « doit », sigles, « Article 1 »…) et de structure (numérotation, article d'exécution, ordre des visas, « susvisé », article modifié deux fois) ; liste les références citées |
| [`redline_docx.py`](legistique-fr/scripts/redline_docx.py) | Script : produit un fichier Word, avec marques de révision pour une correction |

Ces fiches de synthèse suffisent dans la plupart des cas. Pour un point qu'elles ne couvrent pas
(détail d'une procédure ou d'une consultation, outre-mer, lois de finances, nominations, cas pratiques de la partie 5…),
l'agent consulte le guide complet : il repère la fiche dans l'index, n'en lit que la section utile et
la cite.

Si l'agent peut exécuter Python, deux scripts sans dépendance l'épaulent : un **contrôle
automatique** des fautes mécaniques et de structure, passé sur le texte à relire et sur chaque projet avant livraison
(les constats sont des candidats, relus dans leur contexte), et la **production du fichier Word**.
Sans Python, la skill fonctionne comme avant, avec la grille de relecture.

---

## 🛡️ Limites et garde-fous

La skill est un **assistant de rédaction**, pas un substitut à l'expertise d'un légiste ni à l'examen
du Conseil d'Etat. Elle est réglée pour **signaler plutôt qu'inventer** :

- ❌ Pas de référence devinée : tout article, texte ou décision qu'elle ajoute est vérifié sur
  Légifrance, ou laissé en blanc (« l'article L. … »), ou marqué « [à vérifier] ». La section
  « Références citées » récapitule le statut de chacun.
- ❌ Pas de numéro NOR, de numéro de décret, de date de signature ni de nom de ministre fabriqués.
- ❌ Pas de choix de fond tranché à votre place : les propositions sont entre crochets et listées.
- ⚠️ Pas d'accès au droit en vigueur si votre agent ne peut pas consulter Légifrance (voir
  l'[option Légifrance](#-option--vérifier-sur-légifrance)) : vérifiez toujours les textes cités sur
  [Légifrance](https://www.legifrance.gouv.fr).

> [!WARNING]
> Relisez toujours le résultat. Un texte normatif engage ceux qui l'appliquent.

### 🔌 Option : vérifier sur Légifrance

Quand votre agent peut consulter Légifrance, la skill s'en sert pour lire la rédaction en vigueur des
articles qu'un texte modifie, vérifier les visas et les renvois, contrôler les références d'un projet
relu ou éclaircir un point précis. Elle ajoute alors un tableau « Vérifications sur Légifrance » à sa
réponse. Sans accès, elle fonctionne comme avant. Les consignes sont dans
[`legifrance.md`](legistique-fr/references/legifrance.md) ; la skill n'installe rien.

La skill utilise le premier accès disponible, dans cet ordre :

| Accès | Ce qu'il faut | Pour quoi |
|---|---|---|
| **1. Navigateur de l'agent** (à privilégier) | Un agent qui pilote un navigateur : navigateur intégré de Claude Desktop ou de Codex, extension de navigateur | Lire le texte intégral d'un article ou d'un décret, y compris sa version à une date |
| **2. Recherche web** | Un agent qui fait des recherches web (limitées à `site:legifrance.gouv.fr`) | Retrouver un intitulé, une date, une adresse |
| **3. API Légifrance** (facultatif) | Un serveur MCP Légifrance déjà configuré | Nombreuses références, ou agent sans navigateur ni accès web |

Les deux premiers accès ne demandent aucune installation : il suffit que votre agent dispose de ces
outils et que vous l'autorisiez à consulter legifrance.gouv.fr.

<details>
<summary><b>Brancher l'API Légifrance (facultatif)</b></summary>

<br>

1. Créez un compte sur [PISTE](https://piste.gouv.fr) et abonnez-vous à l'API Légifrance (gratuit) pour
   obtenir un identifiant et un secret.
2. Installez un serveur MCP Légifrance, par exemple
   [mcp-legifrance](https://github.com/Ktulu-Analog/mcp-legifrance) (Python ou Docker), en suivant sa
   documentation. D'autres serveurs existent ; la skill n'en impose aucun.
3. Déclarez le serveur dans votre agent. Pour Claude Code, avec le serveur lancé en local :

```bash
claude mcp add --transport http legifrance http://localhost:6502/mcp
```

> [!NOTE]
> Ces serveurs sont des projets tiers, non officiels, soumis à leur propre licence et aux conditions
> d'utilisation de l'API Légifrance. Un serveur local n'est pas joignable depuis Claude.ai sur le web.

</details>

---

## 🗂️ Structure du dépôt

```
skill-legistique-fr/
├── legistique-fr/            la skill
│   ├── SKILL.md
│   ├── references/           fiches thématiques chargées à la demande
│   │   └── guide/            texte intégral du guide (101 fiches + index)
│   ├── scripts/              contrôle automatique et fichier Word (Python, sans dépendance)
│   └── evals/
│       ├── evals.json        cas de test, avec leurs critères de réussite
│       └── declenchement.json  requêtes qui doivent (ou non) déclencher la skill
├── tests/                    tests des scripts et de la cohérence de la skill
├── exemples/                 sorties complètes produites par la skill
├── distribution/
│   ├── README.md             README d'installation inclus dans l'archive
│   └── notes/                notes de chaque release (vX.Y.Z.md)
├── .github/workflows/        intégration continue (tests, archive) et publication des releases
└── scripts/
    ├── build-zip.sh          construit legistique-fr.zip et legistique-fr.skill
    ├── run_evals.py          lance les evals et les fait noter par un juge
    ├── evals_agents.py       evals par sous-agents Claude Code, notées par Codex
    └── convert-guide.py      régénère references/guide/ depuis le PDF du guide
```

## 🤝 Contribuer

Les retours de légistes et de rédacteurs sont les bienvenus : ouvrez une
[issue](https://github.com/kilianvivien/skill-legistique-fr/issues) avec le texte soumis, la réponse
obtenue et la règle qui n'a pas été respectée (avec la fiche du guide si possible).

Avant de proposer une modification, lancez les tests (Python 3.8 ou plus, sans dépendance ; ils
tournent aussi à chaque push qui ne modifie pas que la documentation) :

```bash
python3 -m unittest discover tests
```

Une règle du contrôle automatique se teste sur un texte de `tests/fixtures/` : les constats attendus,
relus un par un, sont consignés dans `tests/fixtures/attendu.json`.

Pour mesurer l'effet d'une modification de `SKILL.md` ou des fiches, lancez les evals. Chacune exécute
un prompt dans Claude Code (`claude -p`) avec la skill installée, puis un juge (Claude Opus 5.5, via
l'API Anthropic) note chaque critère. Les campagnes sont payantes : le script annonce le nombre
d'appels et demande confirmation.

```bash
pip install anthropic                                   # pour le juge
python3 scripts/run_evals.py --simulation               # vérifie la mécanique, sans appel payant
python3 scripts/run_evals.py --ids 2,10                 # quelques evals
python3 scripts/run_evals.py                            # toutes, puis comparer avec --reference
python3 scripts/run_evals.py --sans-skill               # même prompts sans la skill
python3 scripts/run_evals.py --declenchement            # la skill se déclenche-t-elle à bon escient ?
```

Résultats et rapport dans `legistique-fr-workspace/evals/<horodatage>/` (non versionné).

**Evals par agents.** Depuis Claude Code, une variante compare plusieurs versions de la skill sans
`claude -p` ni clé API : des sous-agents (Sonnet par défaut) exécutent les cas, puis un modèle
indépendant (GPT 6.1 Sol, via la CLI Codex) les note avec la même consigne de juge. La procédure
est décrite dans la skill de projet `.claude/skills/evals-par-agents/` : demandez simplement à
Claude Code de « lancer les evals par agents » sur quelques cas.

```bash
python3 scripts/evals_agents.py preparer --ids 1,2,16 --versions v0.5.3,courante   # copies, énoncés, consignes
# … Claude Code lance un sous-agent par tâche de consignes.json …
python3 scripts/evals_agents.py noter legistique-fr-workspace/evals-agents/<horodatage>
```

Le rapport (`rapport.md`) compare les scores par cas et par version, avec la justification du juge
pour chaque attente manquée.

Pour reconstruire les archives après une modification :

```bash
./scripts/build-zip.sh
```

Pour publier une version : mettez à jour `version` dans `legistique-fr/SKILL.md`, rédigez
`distribution/notes/vX.Y.Z.md` (première ligne `# titre de la release`, puis les notes), fusionnez dans
`main`, puis poussez l'étiquette. Le workflow `release.yml` vérifie que l'étiquette correspond à la
version, construit les deux archives et publie la release. Il ne relance pas les tests : attendez
qu'ils passent sur `main` avant de pousser l'étiquette.

```bash
git tag vX.Y.Z && git push origin vX.Y.Z
```

Sans pousser d'étiquette, lancez le workflow à la main (onglet Actions, « Release », « Run workflow »
sur `main`) : il crée l'étiquette d'après la version de `SKILL.md` et refuse une version déjà publiée.

À chaque nouvelle version du guide, téléchargez le PDF depuis
[Légifrance](https://www.legifrance.gouv.fr/contenu/menu/autour-de-la-loi/guide-de-legistique) dans
`Source/guide_legistique_2026.pdf` (ou passez son chemin en argument), puis régénérez les fiches.
Le script demande Python 3.9 ou plus et [PyMuPDF](https://pypi.org/project/PyMuPDF/) :

```bash
pip install pymupdf
```

```bash
python3 scripts/convert-guide.py
```

Relisez ensuite les fiches à tableaux (1.3.2, 2.1.4, 3.6.1, 4.1.3, 4.2.4) et l'annexe typographique.

## 📖 Sources

- [*Guide de légistique*](https://www.legifrance.gouv.fr/contenu/menu/autour-de-la-loi/guide-de-legistique), Conseil d'Etat et secrétariat général du Gouvernement, 4e édition, mise à
  jour 2026.
- Un cours de légistique reprenant l'essentiel du guide.

Les fichiers PDF sources ne sont pas redistribués dans ce dépôt. Le texte du guide est repris sous
forme Markdown dans `legistique-fr/references/guide/` (voir ci-dessous).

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
