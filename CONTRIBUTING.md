# Contribuer à legistique-fr

Les retours de légistes et de rédacteurs sont les bienvenus : ouvrez une
[issue](https://github.com/kilianvivien/skill-legistique-fr/issues) avec le texte soumis, la réponse
obtenue et la règle qui n'a pas été respectée (avec la fiche du guide si possible).

Cette page s'adresse à ceux qui modifient la skill. Pour l'installer et l'utiliser, voir le
[README](README.md).

## Fichiers de la skill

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
| [`connecteur-mcp.md`](legistique-fr/references/connecteur-mcp.md) | Option : aide pour brancher un serveur MCP Légifrance (OpenLegi ou PISTE) |
| [`guide/`](legistique-fr/references/guide/index.md) | **Texte intégral du guide**, une fiche par fichier, avec un index : source subsidiaire |
| [`lint_legistique.py`](legistique-fr/scripts/lint_legistique.py) | Script : repère les fautes mécaniques (futur, « doit », sigles, « Article 1 »…) et de structure (numérotation, article d'exécution, ordre des visas, « susvisé », article modifié deux fois) ; liste les références citées |
| [`redline_docx.py`](legistique-fr/scripts/redline_docx.py) | Script : produit un fichier Word, avec marques de révision pour une correction |

Les fiches de synthèse suffisent dans la plupart des cas. Pour un point qu'elles ne couvrent pas
(détail d'une procédure ou d'une consultation, outre-mer, lois de finances, nominations, cas
pratiques de la partie 5…), l'agent consulte le guide complet : il repère la fiche dans l'index, n'en
lit que la section utile et la cite.

Si l'agent peut exécuter Python, les deux scripts (sans dépendance) contrôlent les fautes mécaniques
et produisent le fichier Word. Sans Python, la skill fonctionne avec la grille de relecture.

## Structure du dépôt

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
├── plugin-openlegi/
│   └── openlegi-claude/      plugin Claude OpenLegi (serveur MCP + trois skills)
├── .claude-plugin/
│   └── marketplace.json      catalogue de plugins (installation par /plugin install)
├── tests/                    tests des scripts et de la cohérence de la skill
├── exemples/                 sorties complètes produites par la skill
├── distribution/
│   ├── README.md             README d'installation inclus dans l'archive
│   ├── copilot/SKILL.md      SKILL.md allégé de la variante Microsoft 365 Copilot
│   └── notes/                notes de chaque release (vX.Y.Z.md)
├── .github/workflows/        intégration continue (tests, archive) et publication des releases
└── scripts/
    ├── build-zip.sh          construit les archives (.zip, .skill, variante Copilot, plugin OpenLegi)
    ├── run_evals.py          lance les evals et les fait noter par un juge
    ├── evals_agents.py       evals par sous-agents Claude Code, notées par Codex
    └── convert-guide.py      régénère references/guide/ depuis le PDF du guide
```

## Tests

Avant de proposer une modification, lancez les tests (Python 3.8 ou plus, sans dépendance ; ils
tournent aussi à chaque push qui ne modifie pas que la documentation) :

```bash
python3 -m unittest discover tests
```

Une règle du contrôle automatique se teste sur un texte de `tests/fixtures/` : les constats attendus,
relus un par un, sont consignés dans `tests/fixtures/attendu.json`.

## Evals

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
indépendant les note via la CLI Codex, avec la même consigne de juge (GPT 6.1 Sol par défaut ;
`--modele gpt-6.2-sol` pour le plus récent). La procédure est décrite dans la skill de projet
`.claude/skills/evals-par-agents/` : demandez simplement à Claude Code de « lancer les evals par
agents » sur quelques cas.

```bash
python3 scripts/evals_agents.py preparer --ids 1,2,16 --versions v0.8.0,courante   # copies, énoncés, consignes
# … Claude Code lance un sous-agent par tâche de consignes.json …
python3 scripts/evals_agents.py noter legistique-fr-workspace/evals-agents/<horodatage> --modele gpt-6.2-sol
```

Le rapport (`rapport.md`) compare les scores par cas et par version, avec la justification du juge
pour chaque attente manquée.

## Archives et publication

Pour reconstruire les archives après une modification :

```bash
./scripts/build-zip.sh
```

**Variante Copilot.** Microsoft 365 Copilot refuse une skill dont les instructions dépassent
30 000 caractères. `build-zip.sh` construit donc aussi `legistique-fr-copilot.zip` : le SKILL.md
allégé de `distribution/copilot/SKILL.md` remplace celui de la skill, dont le texte intégral devient
`references/instructions-completes.md`. Quand une règle importante change dans
`legistique-fr/SKILL.md`, reportez-la dans la version allégée si elle doit s'appliquer sans lecture
du fichier complet ; les tests vérifient la taille, la version et les chemins cités.

Pour publier une version : mettez à jour `version` dans `legistique-fr/SKILL.md` et dans
`distribution/copilot/SKILL.md`, rédigez
`distribution/notes/vX.Y.Z.md` (première ligne `# titre de la release`, puis les notes), fusionnez dans
`main`, puis poussez l'étiquette. Le workflow `release.yml` vérifie que l'étiquette correspond à la
version, construit les archives et publie la release. Il ne relance pas les tests : attendez
qu'ils passent sur `main` avant de pousser l'étiquette.

```bash
git tag vX.Y.Z && git push origin vX.Y.Z
```

Sans pousser d'étiquette, lancez le workflow à la main (onglet Actions, « Release », « Run workflow »
sur `main`) : il crée l'étiquette d'après la version de `SKILL.md` et refuse une version déjà publiée.

## Nouvelle version du guide

Téléchargez le PDF depuis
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
