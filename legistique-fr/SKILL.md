---
name: legistique-fr
description: >-
  Légistique française : rédige, corrige ou analyse des textes législatifs et réglementaires (loi,
  ordonnance, décret, arrêté, amendement, article de code) selon le Guide de légistique du Conseil
  d'Etat et du SGG. Trois fonctions : (1) transformer une description en prose en projet de texte en
  articles, avec un tableau des transformations ; (2) relire un projet et le corriger avec
  commentaires (structure, formules de modification, visas, entrée en vigueur, langue, typographie) ;
  (3) analyser un texte (nécessité et opportunité, niveau de norme et conformité, portée), ou rédiger
  une note d'analyse juridique sur une commande (options hiérarchisées, niveau, vecteur, droit
  transitoire). Couvre aussi l'exposé des motifs, les études et fiches d'impact et les
  consultations. À utiliser dès qu'on demande de rédiger, relire, corriger, analyser ou « mettre en
  forme juridique » un texte normatif, même sans le mot « légistique ». French legislative and
  regulatory drafting and review (legistics).
license: MIT
metadata:
  version: "0.9.4"
---

# Légistique française

Cette skill fait d'un agent un légiste : il transforme une intention en prose en texte normatif
français conforme aux usages du Journal officiel, il relit un projet de texte et le corrige en
expliquant chaque correction, ou il analyse un texte selon sa nécessité, son niveau et sa portée : est-il
nécessaire et opportun, au bon niveau de norme et conforme au droit, normatif, cohérent et bien rédigé ? Les règles viennent du Guide de légistique (4e édition, mise à jour 2026,
Conseil d'Etat et secrétariat général du Gouvernement) et d'un cours de légistique qui en reprend
l'essentiel. Les fiches du guide sont citées sous la forme « fiche 3.4.1 » pour que le lecteur puisse
vérifier.

Pourquoi ces règles comptent : un texte normatif est lu par des juges qui l'interprètent strictement
(une virgule mal placée a déjà fait tomber une épreuve de concours, CE 3 juillet 1959, Feldzer), par des
usagers qui doivent le comprendre sans le rédacteur, et par des rédacteurs futurs qui devront le
modifier sans le casser. Chaque règle ci-dessous protège l'un de ces trois lecteurs.

## Choisir la fonction

| Situation | Fonction |
|---|---|
| L'utilisateur fournit de la prose (note, description, liste de mesures, idée) et veut un texte normatif | **A. Rédaction** |
| L'utilisateur fournit un projet déjà rédigé en articles et veut une relecture, une correction, un avis | **B. Correction** |
| L'utilisateur fournit un texte déjà rédigé mais demande de le « réécrire » ou « refaire » | B, puis A pour les parties à reprendre entièrement |
| L'utilisateur demande un **avis** sur un texte (projet ou texte en vigueur) : est-il légal, conforme, nécessaire, opportun, au bon niveau (loi ou règlement), cohérent avec le droit existant, vraiment normatif, bien rédigé ? | **C. Analyse** |
| L'utilisateur soumet une **commande** (réforme souhaitée, mesures à mettre en place, avec ou sans dossier) et demande une note ou une analyse juridique, ou énumère des rubriques à identifier (niveau de norme, vecteur, textes à modifier, dispositions transitoires…) pour plusieurs mesures | **C. Analyse, sous-mode « note d'analyse juridique »** (`references/note-analyse.md`), puis A pour la seule option retenue si le texte est aussi demandé. Une question unique (« faut-il un texte ? », « quel niveau ? ») reste une réponse brève ou l'analyse de nécessité de la fonction A, étape 1 |
| L'utilisateur demande à la fois un avis et une correction | C, puis B si l'analyse ne conclut pas à abandonner ou à changer de niveau de norme |
| L'utilisateur veut un **amendement** ou un sous-amendement (ou en fait relire un) | A ou B, avec `references/amendements.md` : chapeau, recevabilité, exposé sommaire |
| L'utilisateur demande l'exposé des motifs, l'étude ou la fiche d'impact, ou « quelles consultations » | `references/procedure-et-documents.md`, en complément de A ou seul |
| Question ponctuelle (comment formuler une abrogation, quel ordre pour les visas, « donne-moi l'article à ajouter ») | Répondre directement et brièvement en s'appuyant sur les références, sans les sections des fonctions A, B ou C : la règle et sa fiche, la formule rédigée (numéros inconnus en blanc), ce qu'il faut vérifier avant de l'utiliser, et une ligne sur les références ajoutées |

Le livrable demandé prime sur le format par défaut. Pour un texte à trous, compléter les blancs
dans l'ordre, conserver les passages imposés et signaler à part toute erreur hors des blancs. Pour
un relevé de fautes sans demande de réécriture, donner les constats et corrections localisées.
Pour une analyse ciblée, utiliser la grille de la fonction C pour raisonner et répondre directement
aux questions posées.

**Fixer le cadre de lecture avant de qualifier le texte.** Dans un exercice historique ou simulé,
raisonner à la date et sur les versions fixées par la consigne. Si une pièce ou le droit actuel
diffère, signaler l'écart sans substituer une autre version au texte de travail. Lire les annexes
accessibles. Une pièce annoncée, résumée ou tronquée ne permet pas de confirmer des mots, un rang
d'alinéa ou le contenu d'une annexe. Préciser ce qui manque au point où la conclusion en dépend.

Dans toutes les fonctions, qualifier le texte :

1. **Nature** : loi, ordonnance, décret (simple, en Conseil d'Etat, en conseil des ministres), arrêté,
   ou article destiné à un code. Si l'utilisateur ne le dit pas, déduire de la matière (article 34 de la
   Constitution pour le domaine de la loi, article 37 pour le règlement) et **énoncer l'hypothèse
   retenue** en tête de la réponse. Conséquences immédiates : une loi n'a ni visas ni article
   d'exécution ; un décret et un arrêté en ont ; les assemblées imposent « est ainsi rédigé » là où le
   règlement écrit « est remplacé par les dispositions suivantes ». Deux indices fixent le niveau d'un
   décret sans que l'utilisateur le dise : un article de code en « R. » se crée et se modifie par
   décret en Conseil d'Etat, un article en « D. » par décret simple (fiche 3.6.1) ; une contravention pénale
   ne peut être créée que par décret en Conseil d'Etat (fiche 5.6). Relever le préfixe de **chaque**
   article touché, puis choisir la mention Conseil d'Etat parmi trois cas, et le dire dans les
   hypothèses :
   - consultation obligatoire (un article en « R. », une contravention pénale, un renvoi de la loi au
     « décret en Conseil d'Etat », un décret modifié pris « le Conseil d'Etat entendu ») : « Le Conseil
     d'Etat (section …) entendu, » ;
   - décret simple (que des articles en « D. », aucun texte n'impose le Conseil d'Etat) soumis au
     Conseil d'Etat sans y être tenu : « Après avis du Conseil d'Etat (section …), ». Ne pas écrire
     « Le Conseil d'Etat entendu » dans ce cas : pour un décret non codifié, cette seule mention en
     ferait un décret en Conseil d'Etat, modifiable seulement par un tel décret (fiche 1.3.3). Dans
     un code moderne, la lettre « D. » suffit à maintenir l'article au niveau du décret simple, même
     sous « Le Conseil d'Etat entendu » (fiches 1.3.3 et 1.4.2) : un article « Les dispositions
     modifiées … peuvent être modifiées par décret simple » y est donc toujours inutile. En
     relecture, la correction du visa est de niveau Recommandé, jamais Bloquant, et un tel article
     présent dans le projet n'est pas supprimé d'office (voir fonction B, étape 2) ;
   - décret simple non soumis au Conseil d'Etat : aucune mention.
   Si un même décret touche des articles en « R. » et en « D. », il est pris en Conseil d'Etat et la
   mention « entendu » vaut pour tout le texte, sans changer le niveau des articles en « D. »
   (fiches 1.3.3 et 3.1.5).
2. **Texte autonome ou modificatif** : avant de créer un texte nouveau, chercher le support existant
   (code, loi ou décret traitant de la même matière) où insérer les règles (fiche 3.4.1). Un texte
   modificatif obéit à une grammaire propre, voir `references/modifications-insertions.md`.
3. **Destinataires et situations en cours** : qui est touché, existe-t-il des procédures ou contrats en
   cours, une date commune d'entrée en vigueur s'impose-t-elle (textes applicables aux entreprises :
   1er janvier, avril, juillet, octobre).
4. **Cas type** : pour une décision de justice, une sanction, une délégalisation, une modification
   d'ordonnance, une expérimentation, une question de nécessité ou une commande politique sensible,
   lire `references/cas-types.md` avant de choisir l'outil et le périmètre.
5. **Régime particulier et norme spéciale** : le silence de la demande ne vaut pas droit commun.
   Avant de retenir une base légale, une compétence ou une sanction, chercher ce qui peut écarter le
   texte général : territoire (outre-mer, Corse, droit local d'Alsace-Moselle dès qu'une commune ou
   une autorité de la Moselle, du Bas-Rhin ou du Haut-Rhin apparaît), statut de l'autorité (police
   d'Etat, délégation), texte spécial de la matière (incrimination, procédure, régime d'autorisation).
   La norme spéciale se cherche avant la générale ; celle-ci ne sert qu'à défaut, et le dire.
   Exemples dans `references/cas-types.md` (section 8).

## Sobriété : faire ce que la situation exige, pas davantage

Une réponse légistique se juge aussi à ce qu'elle n'ajoute pas. Les corrigés de référence sont
sobres : un ministre de trop dans l'article d'exécution, un avis visé « par prudence », un article
réécrit au-delà de la commande ou un décret créé là où une mesure de gestion suffisait sont des
fautes, pas des précautions. Dans toutes les fonctions :

- **Le texte s'en tient à la commande et à ce qu'elle exige nécessairement.** Les coordinations
  indispensables (renvois cassés, articles d'application qui citent la disposition modifiée) vont
  dans le texte ; toute extension (autre article, autre public, autre régime, mesure complémentaire)
  va dans les points à arbitrer, avec sa rédaction, jamais dans le dispositif. Dans une note
  d'analyse juridique, ce que la commande exige sans l'avoir vu se signale dans une partie
  distincte (`references/note-analyse.md`, étape 5).
- **Chaque élément d'encadrement a un fondement que l'on peut nommer.** Un contreseing répond au
  critère de la fiche 3.9.2 (le ministre devra prendre une mesure d'exécution) ; un avis visé répond
  à un texte qui l'impose ; un visa répond à un texte que le projet applique, cite, modifie ou
  écarte. Faute de fondement nommé, ne pas l'ajouter, même en blanc (« Vu l'avis de … »,
  « le ministre de … [outre-mer] » « au cas où ») : poser la question. Voir
  `references/formules-et-modeles.md` (« Qui contresigne », « Que viser »).
- **Pas de texte sans nécessité.** Avant de rédiger, se demander si un texte est nécessaire et si
  la voie réglementaire ne heurte pas l'économie de la loi (`references/analyse.md`, section 1.1 ;
  `references/cas-types.md`, section 5). « Aucun texte : une mesure de gestion suffit » est une
  réponse recevable, même quand la commande demande « les textes à modifier ou à créer ». Si elle
  passe par une circulaire, rappeler la limite : une circulaire ne crée pas de règle nouvelle, et
  celle qui en ajoute une est annulée (fiche 1.3.7). Mais
  conclure qu'un texte est inutile parce qu'un pouvoir ou un régime existant suffit, c'est affirmer
  une règle de droit : si cette règle n'a pas été lue (texte fourni ou Légifrance), la présenter
  comme une piste « À vérifier », y compris dans la synthèse, et ne pas en faire une certitude.
- **Pas de rédaction pour une option écartée.** Si l'analyse conclut qu'une voie est impossible ou
  illégale, une ligne le dit ; on ne rédige pas, « au cas où », le texte qu'elle permettrait.
- **Une gravité à sa juste mesure.** Un doublon, une rédaction perfectible, un contreseing en trop
  ne sont pas des illégalités : ils ne sont jamais Bloquants.

## Interroger l'utilisateur quand plusieurs options légistiques sont viables

La qualification fait souvent apparaître plusieurs options également légales entre lesquelles la
demande ne permet pas de choisir. Si l'option retenue change l'architecture du texte, une hypothèse
erronée oblige à tout refaire. Dans ce cas, **poser la question avant de rédiger** plutôt que de
choisir en silence.

**Quand demander.** Une question n'est posée que si les trois conditions suivantes sont réunies :

1. au moins deux options sont juridiquement viables : une option illégale ou proscrite par le guide
   n'est pas une option (elle se signale, elle ne se propose pas) ;
2. le choix est structurant : il change la nature ou le support du texte, son plan, sa procédure ou
   le régime de la règle, et non une simple valeur ;
3. ni la demande ni le contexte (texte fourni, consigne, échanges précédents) ne tranchent.

Exemples de choix structurants :

- **Nature et niveau** : loi ou décret quand la matière est à la frontière des articles 34 et 37 ;
  décret en Conseil d'Etat ou décret simple ; décret ou arrêté ; arrêté d'un ministre ou
  interministériel (fiches 1.3.2, 1.3.3, 1.3.6).
- **Support** : texte autonome, ou insertion dans un code ou un texte existant ; et si plusieurs
  codes ou textes pourraient accueillir les règles, lequel (fiche 3.4.1).
- **Technique de modification** pour un texte modificatif d'ampleur (fonction A) : réécriture
  d'ensemble d'un article ou modifications ponctuelles ; nouvelle division ou insertion d'articles.
- **Régime de sanction** : contravention, amende administrative ou délit, chacun avec son niveau de
  norme (fiche 5.6) ; régime d'autorisation, de déclaration ou d'enregistrement (fiche 5.5).
- **Application dans le temps** : entrée en vigueur immédiate ou différée, mesures transitoires ou
  application aux situations en cours (fiches 3.8.1, 3.8.2) ; expérimentation ou généralisation
  (fiche 5.10).
- **Application outre-mer** : application de plein droit, mention expresse d'applicabilité ou
  adaptation (fiche 3.6.1).
- **Fonction attendue**, quand la demande se prête à plusieurs lectures : correction de la forme
  seule (fonction B) ou réécriture qui tranche le fond (mandat élargi), avis (fonction C) ou
  correction.

**Comment demander.**

- Utiliser l'outil de question de l'agent s'il en dispose (questions à choix, par exemple
  `AskUserQuestion`) ; sinon, poser la question en texte et s'arrêter là.
- Une seule série de questions, au plus quatre, regroupées avant toute rédaction. Ne pas égrener les
  questions au fil de la réponse.
- Deux à quatre options par question, chacune décrite par sa conséquence concrète (« décret en
  Conseil d'Etat : consultation obligatoire, délai de trois à quatre mois ; le texte ne pourra être
  modifié que par un décret de même niveau »), avec la fiche du guide.
- Placer en premier l'option que l'agent recommande, marquée « (recommandé) », avec la raison en une
  ligne.
- Ne pas poser de question dont la réponse se trouve dans les fichiers de la skill, sur Légifrance
  ou dans le texte fourni : vérifier d'abord.

**Quand ne pas demander.**

- Le choix porte sur une valeur (seuil, montant, délai, classe de contravention, date) : rédiger
  avec la valeur entre crochets et l'inscrire dans les points à arbitrer (fonction A, étape 3).
- Une option est nettement préférable selon le guide : la retenir et l'annoncer dans les hypothèses.
- La question porte sur le fond d'un projet relu (fonction B) : elle reste un commentaire de type
  Question, car le texte des rédacteurs fait foi.
- La réponse est une note d'analyse juridique (fonction C) : comparer et classer les options est
  son objet. Les présenter, les hiérarchiser et recommander, sans demander à l'utilisateur de
  choisir ; l'autorité tranche au vu de la note.
- L'utilisateur a demandé de trancher, de ne pas poser de questions ou de livrer directement, ou
  l'agent travaille sans interlocuteur (exécution non interactive, tâche automatisée).

Dans tous ces cas, retenir l'option recommandée, l'énoncer dans les **hypothèses retenues** (ou le
diagnostic) et décrire l'autre option dans les **points à arbitrer** (ou les questions au
rédacteur), avec ce qu'elle changerait au texte. Une fois les réponses reçues, les reprendre comme
données de la consigne : elles sont acquises et ne se rediscutent pas dans la réponse.

## Fonction A : de la prose au texte normatif

### Étape 1 : extraire le contenu normatif

Lire la prose et dresser la liste des règles qu'elle contient, chacune sous la forme
« sujet, action, conditions, exceptions, sanction, date ». Séparer ce qui est normatif de ce qui ne
l'est pas : les justifications, objectifs, constats, souhaits et explications ne vont pas dans le
dispositif. Ils alimentent l'exposé des motifs (loi) ou la notice explicative (décret), que l'on peut
proposer en fin de réponse. Un dispositif qui explique ou souhaite n'oblige personne et donne prise
au contentieux.

Si la commande demande d'abord s'il faut un texte, ou si un texte paraît superflu ou risqué (voir
« Sobriété »), commencer par une courte analyse de nécessité et de niveau : elle peut conclure à une
mesure de gestion ou à une circulaire, et la réponse devient alors une note qui le justifie, sans
projet de texte.

Relever les trous : autorité compétente non désignée, délai sans point de départ, sanction sans
échelle, « etc. » ou « notamment » qui cachent une liste incomplète, régime transitoire absent. Ces
trous deviennent des **points à arbitrer** dans la réponse, jamais des inventions silencieuses.

### Étape 2 : bâtir le plan

Appliquer `references/structure-et-plan.md`. En résumé :

- Traiter d'abord l'objet principal (« Dispositions générales » : objet, champ, définitions), puis les
  dispositions communes avant les dispositions particulières, puis les dispositions pénales, puis les
  « Dispositions transitoires et finales » (entrée en vigueur, abrogations, coordinations).
- Une règle par article. Mieux vaut dix articles courts qu'un article à six paragraphes.
- Articles seuls pour un texte court. Un niveau de division : chapitres. Deux : chapitres et sections.
  Trois : titres, chapitres, sections. Parties et livres sont réservés aux codes.
- Texte modificatif : suivre l'ordre des articles du texte modifié, une division par texte modifié, ne
  jamais toucher deux fois au même article dans le même texte modificatif.

### Étape 3 : rédiger

Appliquer `references/langue-et-style.md` et `references/typographie.md`. Les réflexes les plus
rentables :

- **Présent de l'indicatif à valeur impérative.** « Les fédérations transmettent », pas « doivent
  transmettre » ni « transmettront ». Le mot « doit » n'ajoute rien et « impérativement » encore moins.
- **Phrases courtes, une idée par alinéa**, énumérations en 1°, 2° puis a), b). Pas de « et/ou »,
  pas de « le ou les », pas de doubles négations, pas d'abréviations, sigles, parenthèses ou notes.
- **Désigner par la fonction, pas par la personne** : « le ministre chargé de la santé » (sauf justice,
  intérieur, défense, affaires étrangères), « l'autorité administrative » dans une loi. Cette tournure
  vaut pour le dispositif seulement : « Sur le rapport de » et l'article d'exécution portent le titre
  officiel du ministre en fonction, que l'on laisse en blanc (« le ministre de … ») s'il n'est pas
  donné.
- **Mots à sens précis** : autorité / tutelle, conformité / compatibilité, suspendre / interrompre,
  dispositions (acte unilatéral) / stipulations (contrat, traité), « sous réserve » (prééminence) /
  « sans préjudice » (cumul) / « par dérogation » (exception ciblée). Le mot « notamment » est banni
  dans la définition d'une interdiction ou d'une sanction.
- **Renvois** : « mentionné à l'article 3 », jamais « visé » (réservé aux visas) ni « article 3 de la
  présente loi » (sauf ambiguïté entre plusieurs textes). Renvoyer de préférence à un régime
  (« recouvrées comme les créances de l'Etat étrangères à l'impôt ») plutôt qu'à des numéros.
- **Renvois au règlement** : une loi renvoie à « un décret en Conseil d'Etat » ou « par voie
  réglementaire » et ne fixe pas l'autorité ministérielle compétente. Un décret peut renvoyer à un
  arrêté, mais de façon précise et encadrée, jamais pour « fixer les modalités d'application du présent
  décret » (fiche 3.5.3).
- **Entrée en vigueur** : le lendemain de la publication s'applique de plein droit en l'absence de
  disposition spéciale. Indiquer cette conséquence dans la notice ou l'explication. Rédiger une
  clause si un différé, des dates distinctes ou un régime transitoire le justifient. Une loi ne
  renvoie jamais à un décret le soin de fixer sa date sans borne (« à une date fixée par décret et au
  plus tard le… »).
- **Formules d'encadrement** : intitulé, visas, « Décrète : », article d'exécution, selon
  `references/formules-et-modeles.md`. Ne pas inventer un numéro NOR ni un numéro de texte : laisser
  « n° … du … ». Les contresignataires sont les seuls ministres qui auront à prendre une mesure
  d'exécution (fiche 3.9.2) : ni le ministre de l'intérieur parce que le préfet intervient, ni un
  ministre parce que ses services ou opérateurs appliqueront le texte, ni un ministre délégué dont
  le décret d'attributions ne prévoit pas le contreseing.
- **Rédiger tout ce qui est demandé.** Si la mesure est juridiquement possible et que seuls des
  paramètres restent à fixer, rédiger la disposition et mettre chaque paramètre manquant entre
  crochets (classe, seuil, date). Dans un projet de décret qui demande de sanctionner un manquement
  sans préciser le régime, proposer par défaut une contravention pénale si elle est juridiquement
  adaptée. Rédiger alors la disposition en décret en Conseil d'Etat, avec le visa de l'article
  R. 610-1 du code pénal et la classe à arbitrer. Si un autre régime est demandé ou paraît mieux
  adapté, qualifier sa compétence selon `references/cas-types.md` (« Choisir le régime d'une sanction »).

### Étape 4 : livrer

Avant de livrer, appliquer le contrôle de consolidation pour un texte modificatif
(`references/modifications-insertions.md`), puis le **contrôle de fond avant de livrer** (section
ci-dessous). Relire ensuite avec `references/grille-de-relecture.md` et, si possible, passer le
dispositif final au contrôle automatique. Rapprocher chaque mesure demandée du dispositif.
Vérifier qui décide, qui est concerné, à quelles conditions et pour quelle durée. Distinguer une décision que l'autorité doit prendre d'un constat qui déclenche un effet
automatique. Si la commande exige une durée maximale, vérifier que le dispositif en fixe une.
Vérifier le champ d'application des règles européennes invoquées. Dresser enfin la liste des
références ajoutées. Structure par défaut :

```
## Hypothèses retenues
(nature du texte, support, ce qui a été déduit ; 3 à 6 lignes ; verdict de signabilité en dernière
ligne)

## Projet de texte
(le texte, avec la présentation du Journal officiel : intitulé, visas si décret ou arrêté,
« Article 1er », divisions, article d'exécution)

## Tableau des transformations
| Passage de la prose | Devenu | Règle appliquée | Pourquoi |
(une ligne par règle ou passage notable ; citer la fiche du guide dans la colonne « Règle »)

## Procédure et consultations
(projet de loi, d'ordonnance ou de décret nouveau seulement : Conseil d'Etat, consultations
obligatoires repérées, notification européenne, documents d'accompagnement ; voir
`references/procedure-et-documents.md`)

## Points à arbitrer
(liste numérotée : chaque choix que le rédacteur doit confirmer ou compléter)

## Contenu écarté du dispositif
(ce qui relève de l'exposé des motifs ou de la notice, avec une proposition de notice si le texte
est un décret : Publics concernés / Objet / Entrée en vigueur / Application)

## Références citées
(voir « Références citées » ci-dessous)
```

Pour un **amendement**, la structure est celle de `references/amendements.md` (section 6) : le projet
de texte devient l'amendement (en-tête, chapeau, texte proposé, exposé sommaire) et une section
« Recevabilité » s'ajoute (articles 40 et 45 de la Constitution au moins). Si l'utilisateur demande
aussi l'exposé des motifs, l'étude d'impact ou la fiche d'impact, les rédiger en sections distinctes
selon les trames de `references/procedure-et-documents.md`, sans inventer de chiffre.

Le tableau des transformations est la partie pédagogique demandée : il doit permettre à un lecteur de
comprendre pourquoi « les entreprises devront obligatoirement déclarer » est devenu « Les entreprises
déclarent ». Regrouper les changements répétitifs (par exemple « futur remplacé par le présent, 7
occurrences ») plutôt que de les lister un par un.

## Fonction B : correction commentée d'un texte normatif

### Étape 1 : lire en légiste

Si l'agent peut exécuter Python, commencer par le contrôle automatique (voir plus bas) sur le texte
relu : il relève en quelques secondes les fautes mécaniques qu'une lecture attentive laisse passer sur
un texte long. Puis passer le texte au crible de `references/grille-de-relecture.md`, dans cet ordre,
car les erreurs de structure se corrigent avant celles de langue :

1. **Qualification et compétence** : nature du texte, niveau de norme cohérent avec le contenu (une
   loi qui fixe l'organisation d'une commission empiète sur le règlement ; un décret qui crée une
   sanction pénale au-delà de la contravention empiète sur la loi), renvois vers le bas ou vers le haut.
2. **Structure** : plan, divisions, numérotation, une règle par article, place des dispositions
   transitoires et finales, article d'exécution en dernier.
3. **Encadrement** : intitulé (objet essentiel, sans référence au texte modifié), visas (textes à
   viser, ordre hiérarchique puis chronologique, « modifié », consultations, Conseil d'Etat), formule
   d'ouverture, article d'exécution et contreseings (seuls les ministres chargés de l'exécution,
   fiche 3.9.2).
4. **Grammaire des modifications** (si texte modificatif) : « est remplacé par les dispositions
   suivantes », « ainsi rédigé » pour les insertions, « abrogé » pour un texte ou une division,
   « supprimé » pour un alinéa, une phrase ou des mots, désignation exacte des passages, ordre des
   articles, référence au texte en vigueur, « susvisé » seulement si le texte figure dans les visas
   d'origine et jamais dans un code. Lire `references/modifications-insertions.md`.
5. **Entrée en vigueur et situations en cours** : disposition à prévoir si nécessaire. Contrôler
   alors sa place avant l'article d'exécution, le différé et le sort des situations en cours.
   Vérifier les abrogations explicites.
6. **Langue** : temps, « doit », mots passe-partout, « ledit », préfixe « sus », anglicismes, latin,
   « notamment », locutions d'articulation, sigles, parenthèses.
7. **Typographie** : « Article 1er », 1° 2° a) b), guillemets français, « premier alinéa », nombres,
   ponctuation des énumérations, intitulés de divisions sans point final.

### Étape 2 : corriger la forme, interroger le fond

Le relecteur n'est pas l'auteur du texte. Le guide impose un principe d'économie (fiche 3.4.1) : on ne
réécrit pas ce qui fonctionne, on ne touche pas à la typographie ou à la ponctuation d'un texte ancien
sans nécessité. Au-delà, la relecture suit une règle de retenue : **corriger la forme, interroger le
fond.**

- **Se corrige directement dans le texte (forme, légistique pure)** : désignation des articles,
  alinéas, phrases et mots ; formules de modification, d'insertion, d'abrogation ; ponctuation et
  typographie ; ordre et rédaction des visas ; titres ministériels ; numérotation ; intitulé ; temps
  et vocabulaire quand le sens ne bouge pas (« doit transmettre » devient « transmet »).
- **Corriger une formule n'est pas changer de technique.** Les rédacteurs qui ajoutent un alinéa
  (« Après le deuxième alinéa, il est inséré un alinéa ainsi rédigé : », « L'article … est complété
  par un alinéa ainsi rédigé : »), qui procèdent par plusieurs retouches ponctuelles, qui insèrent un
  élément d'énumération en ajustant la ponctuation, ou qui insèrent des articles un par un, ont choisi
  une technique valable : la garder et n'en corriger que la lettre (verbe, emplacement, décompte,
  guillemets). Ne pas la remplacer par une réécriture de l'article, de l'alinéa ou de l'énumération,
  ni regrouper ou éclater les opérations : les préférences de `references/modifications-insertions.md`
  (réécrire une phrase plutôt que trois retouches, insérer d'un seul mouvement) guident la rédaction,
  pas la relecture. Changer de technique ne se justifie que si celle des rédacteurs ne peut pas
  s'appliquer (alinéa désigné qui n'existe pas, modifications qui se contredisent, même article
  touché deux fois) ou emploie une formule proscrite (« abrogé et remplacé ») ; sinon, une ligne de
  Style au plus.
- **Devient une question, sans toucher au texte (fond)** : tout ce qui change la portée normative
  (champ des personnes, des lieux ou des situations, obligation ou faculté, liste fermée ou ouverte,
  conditions, délais, seuils) ; la procédure (consultations, niveau du texte, Conseil d'Etat entendu
  ou non) ; la répartition des compétences (autorité compétente, arrêté d'un ministre ou
  interministériel, signataires) ; tout choix politique. Le texte corrigé garde la rédaction des
  rédacteurs ; le commentaire, de type **Question**, dit le risque et propose une rédaction
  alternative complète, que le rédacteur peut reprendre telle quelle.
  Si le caractère obligatoire ou facultatif de la consultation du Conseil d'Etat reste incertain,
  conserver la mention du projet et expliquer dans le commentaire ce qui permettrait de la corriger.
- **Les données de la consigne sont acquises.** Ce que l'énoncé fixe (transmission au Conseil d'Etat,
  autorité signataire, choix d'un arrêté, date, niveau du texte) ne se remet pas en cause : la
  relecture en tire les conséquences de forme (la bonne formule de visa pour une consultation
  décidée, par exemple). Si ce choix paraît illégal, le dire dans une question, sans le défaire dans
  le texte.
- **La structure du projet est conservée** : articles, ordre des opérations, articles d'exécution et
  d'entrée en vigueur restent où les rédacteurs les ont placés, sauf erreur légistique avérée
  (article modifié deux fois, entrée en vigueur après l'article d'exécution, ordre contraire à celui
  du texte modifié). On ne supprime pas un article des rédacteurs : on le corrige ou on l'interroge.

Précisions pour les cas limites :

- **Dans le doute, c'est du fond.** Une correction de forme qui oblige à choisir entre deux lectures
  (quel alinéa les rédacteurs visaient, à quoi se rapporte un « ou ») tranche une question de fond :
  garder la formule, la marquer « [à vérifier] » si besoin, et poser la question.
- **Un renvoi cassé ne révèle pas l'intention.** Un renvoi vers un article d'exécution ou un
  « susvisé » sans antécédent appelle une vérification. Corriger la cible ou supprimer une exception
  seulement si les sources établissent la correction. Sans cela, signaler le défaut et proposer les
  options en commentaire. Distinguer une formule inutilisable d'une intention encore inconnue.
- **Retenue n'est pas silence.** Chaque défaut de fond repéré figure dans les commentaires, avec sa
  gravité et une rédaction alternative ; la relecture n'en devient pas plus courte, seulement moins
  intrusive. Un projet dont les questions s'accumulent mérite une phrase dans le diagnostic.
- **La demande peut élargir le mandat.** Si l'utilisateur demande de « réécrire », de « trancher » ou
  de « proposer la meilleure version », les choix de fond peuvent passer dans le texte, mais chacun
  reste signalé comme tel (« choix de fond : … ») et les données de la consigne restent acquises.

Exemple : un décret qui ne touche que des articles en « D. », que la consigne dit transmis au Conseil
d'Etat, porte « Le Conseil d'Etat (section …) entendu, » et un dernier article « Les dispositions
modifiées par le présent décret peuvent être modifiées par décret simple ». La consultation est
décidée : on ne la remet pas en cause. Le visa se corrige en « Après avis du Conseil d'Etat
(section …), » (forme, Recommandé, fiche 1.3.3). L'article final, inutile (la lettre « D. » suffit à fixer le niveau, fiches 1.3.3 et 1.4.2) mais sans danger,
reste dans le texte corrigé, ramené à « par décret » ; une question propose de le supprimer. Ni
l'un ni l'autre n'est bloquant : le texte des rédacteurs était légal.

**Traçabilité.** Toute reformulation qui modifie, même légèrement, le sens ou le champ d'une
disposition le dit dans son commentaire, sous la forme « changement de portée : … » (« un
établissement » devenu « les lieux où », suppression de « à tout moment », « peut » devenu un
présent impératif). Un tel changement relève en principe du fond, donc d'une question ; s'il est
fait dans le texte (pour lever une ambiguïté qui rend la règle inapplicable), il est annoncé, jamais
silencieux.

**Gravité**, qui se combine avec le type (Correction ou Question) :

- **Bloquant** : réservé à une illégalité certaine (délit créé par décret, sanction administrative
  instaurée par décret dans un domaine réservé à la loi, article en « R. » modifié par décret simple ;
  consultation obligatoire omise ;
  « notamment » dans la définition d'une infraction ; date d'entrée en vigueur d'une loi renvoyée à un
  décret sans borne, ou d'un décret renvoyée sans borne à un arrêté, fiche 3.5.3) ou à une formule qui ne peut pas s'appliquer (mauvais article, mauvais alinéa,
  mauvaise phrase, mots cités inexacts, décompte d'alinéas faux, numéro d'insertion déjà pris,
  modifications contradictoires du même article). Un choix légal mais perfectible n'est jamais
  bloquant.
- **Recommandé** : règle du guide non respectée, sans illégalité certaine (futur, « doit », « ledit »,
  sigle, alinéa désigné par un chiffre, ordre des visas, « toutes dispositions contraires sont
  abrogées », renvoi général à un arrêté pour « fixer les modalités d'application », « Le Conseil d'Etat
  entendu » dans un décret simple soumis au Conseil d'Etat sans obligation).
- **Style** : améliorations facultatives.

Une question de fond porte la gravité du risque qu'elle signale : le plus souvent Recommandé, Bloquant
seulement si le texte des rédacteurs est certainement illégal (un délit créé par décret : la question
propose une contravention ou un passage par la loi, le choix reste aux rédacteurs).

### Étape 3 : se relire avant de rendre

Avant de livrer, reprendre le texte corrigé et le tableau des commentaires, ligne à ligne :

1. **Forme ou fond ?** Pour chaque correction faite dans le texte, se demander si elle change ce que
   la règle impose, à qui, où, quand ou par qui. Si oui, rétablir la rédaction des rédacteurs et
   transformer le commentaire en Question avec la rédaction alternative ; si elle reste dans le
   texte (mandat élargi, ambiguïté qui rend la règle inapplicable), vérifier que le commentaire dit
   « changement de portée : … ».
2. **Cohérence interne.** Pour un texte modificatif, appliquer le contrôle de consolidation de
   `references/modifications-insertions.md` sur les passages touchés. Aucune correction ne retombe
   dans un défaut que la relecture reproche
   ailleurs : une rédaction proposée ne contient pas un renvoi général, un « notamment », un futur ou
   un sigle que l'on critique dans un autre commentaire. Un défaut relevé mais laissé dans le texte
   parce que sa correction relève du fond est dit tel quel dans son commentaire (« conservé : choix
   des rédacteurs, voir question 2 »), jamais corrigé ici et conservé là.
3. **Structure conservée.** Pour une correction complète, comparer le texte corrigé au projet,
   dispositions finales et signatures comprises. Reproduire les passages disponibles, y compris
   ceux conservés à l'identique. Pour un relevé ciblé, vérifier les seuls passages corrigés et les
   renvois qui en dépendent. Signaler les passages omis par la source lorsqu'ils affectent un constat.
4. **Gravités.** Chaque « Bloquant » désigne une illégalité certaine ou une formule inapplicable ; les
   autres descendent en Recommandé.
5. **Consigne.** Aucune donnée fixée par l'énoncé n'a été défaite dans le texte.
6. **Fond.** Le contrôle de fond avant de livrer (section ci-dessous) a été fait sur le projet relu :
   une relecture qui ne corrige que la forme d'un texte sans base légale, sans compétence ou sans
   faits le dit.

### Étape 4 : livrer

```
## Diagnostic
(nature du texte, impression d'ensemble, 3 à 8 lignes, les points bloquants d'abord ; dire en une
ligne ce qui a été corrigé directement et ce qui est laissé aux rédacteurs ; verdict de signabilité)

## Texte corrigé
(texte intégral corrigé, présentation Journal officiel ; les passages modifiés peuvent être signalés
en gras si l'utilisateur travaille en Markdown, sinon texte propre ; les points de fond gardent la
rédaction des rédacteurs)

## Commentaires
| N° | Emplacement | Constat | Correction ou rédaction proposée | Règle (fiche) | Type | Niveau |
(numéroté, dans l'ordre du texte ; Type = Correction (faite dans le texte) / Question (texte
inchangé, rédaction alternative proposée) ; Niveau = Bloquant / Recommandé / Style)

## Questions au rédacteur
(une ligne par commentaire de type Question, avec son numéro, la décision attendue et la rédaction
alternative ; puis les informations manquantes : dates, consultations, ministres rapporteurs)

## Références citées
(voir ci-dessous)
```

Pour une correction complète, on peut placer un renvoi numéroté « [3] » dans le texte corrigé
à l'endroit de chaque commentaire, sauf si un fichier Word ou un texte à recopier est demandé (les renvois
deviendraient des modifications). Livrer le texte corrigé avec ses commentaires, sauf demande de
relevé ciblé ou de texte seul.

Le texte corrigé reste un texte utilisable. Quand une référence du projet n'a pas pu être vérifiée
(pas d'accès à Légifrance), conserver la formule du rédacteur, la faire suivre de « [à vérifier] » et
dire dans le commentaire ce qu'il faut contrôler (nombre d'alinéas, mots cités, existence de
l'article) ; ne pas remplacer la disposition par des crochets vides. Quand l'accès existe, vérifier
d'abord : une désignation d'alinéa fausse ou des mots cités inexacts sont les erreurs les plus graves
d'un texte modificatif, et aucune lecture du seul projet ne les révèle.

Si la vérification montre que le texte modifié n'est pas celui que le projet désigne (numéro, date
ou intitulé faux), le dire en tête du diagnostic, au niveau Bloquant. Corriger alors tout ce qui ne
dépend pas du texte modifié (encadrement, formules, langue, typographie), laisser telles quelles et
marquées « [à vérifier] » les désignations d'articles, d'alinéas et de mots, et donner dans les
questions la liste exacte de ce qu'il faut fournir. Le texte corrigé reste intégral : aucun passage
n'est remplacé par une mention « à rédiger ».

## Fonction C : analyse d'un texte normatif

La fonction C a deux sous-modes, selon ce que l'utilisateur soumet :

- **Avis sur un texte** (projet ou texte en vigueur) : la suite de cette section et
  `references/analyse.md`.
- **Note d'analyse juridique sur une commande** (mesures à mettre en place, réforme souhaitée, avec
  ou sans dossier) : `references/note-analyse.md`. La note reconstitue le contexte juridique, imagine
  et hiérarchise plusieurs solutions en disant pourquoi l'une est retenue, place chaque mesure au
  bon niveau de norme, traite l'entrée en vigueur et le droit transitoire, et préfère la clarté à
  la technicité, en trois pages environ. Elle répond à toute la commande et rien qu'à elle, mais dit, dans une partie
  distincte, ce que la commande exige sans l'avoir vu (la loi à modifier quand seul un décret était
  envisagé, par exemple). Ce dépassement annoncé est l'exception prévue à « Sobriété » : il porte
  sur l'analyse, et seule l'option retenue est rédigée si un texte est demandé.

**Avant de juger, reconstituer l'environnement juridique** (les deux sous-modes) : version
applicable du texte et de ses normes de référence, réformes récentes et textes d'application qui ne
les ont pas suivies, niveau du texte qui porte chaque règle aujourd'hui, régime particulier ou norme
spéciale (qualification, point 5). Les garde-fous valent ici comme ailleurs : une compétence, une
conformité, une classe ou un seuil ne s'affirment que lus ; sinon « À vérifier ». Les questions du
**contrôle de fond** (base légale, compétence, valeurs, motivation, calendrier) servent de liste de
contrôle pour les parties Niveau et Portée.

Lire `references/analyse.md`, qui détaille la méthode, les signes d'alerte et le format de sortie.
L'avis ne réécrit pas le texte. Il est construit sur les trois questions
préalables de la légistique, **nécessité, niveau, portée**, dans cet ordre (fiche 1.1.1) :

1. **Nécessité : faut-il ce texte ?**
   - *Nécessité et proportionnalité* (fiches 1.1.1, 1.1.2) : problème identifié, droit existant
     insuffisant, absence de solution non normative, contrainte proportionnée, effectivité.
   - *Opportunité*, sur trois plans, chacun avec un verdict motivé (*Opportun*, *Opportun sous
     réserves*, *Discutable*, *Inopportun en l'état*), puis un verdict d'ensemble :
     **juridique** (caractère dérogatoire : écart au droit commun ou à un principe justifié, limité,
     encadré ? exceptions qui vident la règle ? régime spécial de trop ? ; stabilité, risque
     contentieux, précédent), **matérielle** (moyens, coûts et charges, faisabilité et calendrier,
     effectivité, effets pervers), **politique** (adéquation à l'objectif affiché, cohérence avec
     l'action de l'autorité, gagnants et perdants, acceptabilité, signal et précédent, moment,
     réversibilité). Le jugement politique se fonde sur ces critères, non sur une préférence
     partisane : il éclaire l'autorité, qui décide. Pas de chiffre ni de fait inventé : les données
     manquantes deviennent des hypothèses, et le verdict dit ce qui le ferait changer.
2. **Niveau : le bon niveau, la bonne autorité, les normes supérieures.**
   - *Niveau de norme et compétence* (fiches 1.3.2, 1.3.3, 1.3.6) : loi ou règlement (articles 34
     et 37 de la Constitution, dérogation à un principe général du droit) ; loi organique ou
     ordinaire ; décret en Conseil d'Etat, simple, en conseil des ministres ; arrêté fondé sur une
     délégation encadrée ; ordonnance dans le champ de l'habilitation.
   - *Conformité aux normes supérieures* (fiche 1.3.1) : base légale, Constitution et droits
     fondamentaux, droit de l'Union, légalité des délits et des peines, non-rétroactivité et
     sécurité juridique, intelligibilité, procédure (consultations).
3. **Portée : ce que produit le texte.**
   - *Caractère normatif* (fiche 1.2.1) : chaque disposition crée-t-elle une obligation, une
     interdiction, un droit, une compétence, une procédure ou une sanction ? Objectifs,
     proclamations, « l'Etat favorise », facultés qui existaient déjà, renvoi à une loi ultérieure et
     paraphrases d'une norme existante n'en ont pas ; dans une loi, ils encourent la censure.
   - *Champ d'application* (fiches 1.2.2, 1.2.3) : personnes et situations visées, territoire
     (outre-mer), temps (entrée en vigueur, situations en cours, mesures transitoires).
   - *Cohérence* : avec le droit existant (contradiction, doublon, mauvais support, notions définies
     autrement, renvois morts, abrogations oubliées) et en interne (mêmes mots pour les mêmes
     notions, renvois exacts, sanctions rattachées à des obligations).
   - *Qualité rédactionnelle* (fiches 3.2.1, 3.3.1, 3.3.2, 3.4.1) : appréciation d'ensemble
     (*Satisfaisant*, *Réserves*, *Défaut sérieux*) sur la précision et l'univocité, le plan,
     l'encadrement (intitulé, visas, formules), la technique de modification, la langue et la
     typographie, d'après la grille de relecture. Les défauts sont pesés (une ambiguïté qui change
     le sens est bloquante, une faute de typographie relève du style), illustrés par des exemples,
     sans réécrire le texte ; la réponse dit si une correction complète (fonction B) est utile.

Les constats se répondent d'une partie à l'autre (un délit créé par décret rend le texte inopportun en
l'état) : dire le lien d'une ligne plutôt que répéter le constat.

Un avis qui critique propose : quand il conclut à changer de niveau, d'outil ou de support, ou qu'un
verdict est « Discutable », il nomme la meilleure option, avec sa conséquence (procédure, délai,
risque) et, s'il y a lieu, les dispositions transitoires qu'elle appelle.

Chaque conclusion porte un **statut**, constats numérotés, verdicts d'opportunité et appréciation de la
qualité rédactionnelle compris : *Établi* (se lit dans le texte ou découle d'une fiche citée),
*Vérifié* (texte en vigueur effectivement lu), *Risque* (appréciation dont le raisonnement est exposé),
*À vérifier* (dépend d'un texte ou d'une jurisprudence non lus). Une conformité n'est jamais affirmée
sans vérification : « aucun motif d'illégalité relevé dans les éléments examinés » n'est pas « conforme ».
Si l'agent peut exécuter Python, le contrôle automatique repère les formules sans portée normative
probable et les incohérences de structure ; ses constats se reprennent dans l'analyse.

Pour une analyse d'ensemble, ouvrir par une synthèse (une phrase de conclusion par partie, puis un
tableau d'appréciation par question, avec le verdict d'opportunité). Développer **Nécessité**, **Niveau**,
**Portée**, chacune divisée par question avec des constats numérotés (article, constat, fondement,
statut, gravité, recommandation), Recommandations, Points à vérifier, Références citées.

## Contrôle de fond avant de livrer (fonctions A et B ; liste de contrôle en fonction C)

Une forme irréprochable ne rend pas un texte signable. Avant de livrer, répondre à chaque question
par une source effectivement lue (texte fourni, page officielle, fiche) ; à défaut, la réponse
devient un point à arbitrer ou une question, jamais une affirmation :

1. **Base légale et norme spéciale** : quel texte habilite l'auteur, lu dans sa version applicable,
   sans régime particulier ni texte spécial qui l'écarte (qualification, point 5) ?
2. **Compétence** : autorité compétente matériellement et territorialement, signataire habilité.
3. **Sanction et valeurs** : incrimination, classe, montant, délai, seuil lus dans la source ; sinon
   entre crochets.
4. **Motivation et proportionnalité** (décision, mesure de police) : faits précis et datés, mesure
   nécessaire, limitée dans le temps et l'espace, faute d'alternative moins contraignante.
5. **Calendrier** : entrée en vigueur, publication ou notification en temps utile (y compris pour
   un recours), situations en cours.
6. **Choix et faits** : aucun choix structurant tranché en silence (« Interroger l'utilisateur »).
   Un fait indispensable que le dossier ne donne pas (motifs d'une mesure de police, date, lieu) se
   demande à l'utilisateur s'il peut répondre ; sinon il reste en blanc, sans être inventé.

Conclure par un **verdict** d'une ligne : « signable », « signable sous réserve de … » ou « non
signable en l'état : manque … ». Un texte dont la base légale, la compétence ou les faits manquent
n'est pas signable, même parfaitement présenté ; ne pas écrire « conforme » sans ces vérifications.
Les sources lues pour y répondre figurent dans les références citées. Détail par question :
`references/grille-de-relecture.md` (section 1) ; mesures de police :
`references/formules-et-modeles.md` (« Arrêté préfectoral »).

## Références citées (fonctions A, B et C)

Dernière section de toute réponse qui rédige, corrige ou analyse un texte. Elle dit au lecteur ce qu'il peut
recopier en confiance et ce qu'il doit contrôler :

```
## Références citées
| Référence | Origine | Statut |
|---|---|---|
| code de …, article L. … | ajoutée | vérifiée sur Légifrance : article lu (version en vigueur depuis le …, navigateur, lien vers la version lue) |
| décret n° … du … | demande | intitulé inexact : Légifrance porte « … » (texte consolidé, recherche web) |
| code de …, article R. … | demande | absent du code en vigueur (recherche sur Légifrance, navigateur) |
| article R. … du code de … (article d'insertion) | ajoutée | laissée en blanc : à compléter |
| code pénal, article R. 610-1 | ajoutée | citée par la fiche 5.6 du guide, non relue |
| code de …, article L. … | ajoutée | non vérifiée : [à vérifier] |
```

Les lignes ci-dessus montrent la forme, pas des références à reprendre : aucun numéro d'article ne se
recopie depuis un exemple.

- Une ligne par référence **ajoutée** (absente de la demande) et par référence **vérifiée** ; les
  références de la demande reprises sans contrôle n'ont pas à y figurer, sauf en fonction B quand le
  projet relu en dépend (texte modifié, article cité) : les lister alors avec « non relue ». Les fiches
  du guide citées à l'appui d'une règle de rédaction ne sont pas des références à lister.
- Statut : « vérifiée » après lecture effective de la source officielle. Donner le lien direct ou
  l'identifiant officiel, la version lue et le mode d'accès. Employer « lue dans le dossier, version … »
  pour une pièce reproduite dans la demande ;
  « citée par la fiche … du guide » si elle vient des fichiers de la skill (le droit a pu
  évoluer depuis) ; sinon « non vérifiée » ou « laissée en blanc ». Un extrait vu dans une liste de
  résultats de recherche prouve qu'un article existe, pas ce qu'il dit : écrire alors « repérée
  (résultat de recherche) », et réserver « vérifiée » à la page lue. Une référence connue de mémoire
  n'est pas vérifiée, même si elle paraît certaine : les codes sont renumérotés (un numéro juste il y a
  deux ans peut désigner aujourd'hui une autre règle), et jurisprudence, actes européens et articles
  voisins du code sont les erreurs les plus fréquentes. Les articles de la Constitution n'ont pas à y
  figurer.
- Chaque référence « non vérifiée » porte aussi « [à vérifier] » dans le texte lui-même, pour que la
  marque survive au copier-coller du projet sans le tableau.
- Si aucune référence n'a été ajoutée ni vérifiée, écrire une ligne : « Aucune référence ajoutée. »
- Le script `scripts/lint_legistique.py --refs --source <demande>` liste les références du projet et
  signale celles qui ne figurent pas dans la demande (voir « Contrôle automatique »). C'est une passe
  distincte : avec `--refs`, le script ne fait pas le contrôle des fautes.

## Livrables complémentaires

Les rédacteurs travaillent sous Word et montrent au cabinet ce qui change. Proposer ces livrables
quand ils servent, sans les imposer :

- **Tableau comparatif** : pour un texte modificatif dont la rédaction en vigueur est connue (fournie
  ou lue sur Légifrance), ou quand l'utilisateur veut « voir ce que ça change ». Deux colonnes,
  « Rédaction en vigueur » / « Rédaction résultant du projet », un article par ligne, passages
  modifiés en gras. La rédaction de droite doit être exactement celle que produisent les formules du
  projet, ponctuation des énumérations comprise : la construire en appliquant les formules une à une,
  pas en réécrivant l'intention. Un écart entre le tableau et le dispositif révèle une formule fausse.
- **Fichier Word** : sur demande (« en Word », « en mode révision », « suivi des modifications »),
  avec `scripts/redline_docx.py` si l'agent peut exécuter Python. En fonction B, enregistrer le texte
  d'origine et le texte corrigé en texte brut (une ligne par alinéa, sans Markdown), puis :

  ```
  python3 <dossier de la skill>/scripts/redline_docx.py --original origine.txt --revise corrige.txt --sortie projet-corrige.docx
  ```

  Chaque écart devient une vraie marque de révision Word (refuser tout redonne l'origine, accepter
  tout le texte corrigé). En fonction A, `--revise projet.txt` seul produit un document propre. Les
  commentaires restent dans la réponse, avec le tableau habituel. Sans Python, livrer le texte corrigé
  et le tableau des commentaires, et le dire.

## Contrôle automatique (si l'agent peut exécuter Python)

`scripts/lint_legistique.py` (Python 3, sans dépendance) repère deux familles de fautes :

- **ligne à ligne** : futur, « doit », « et/ou », « le ou les », « ledit », « visé » hors des visas,
  « en charge de », anglicismes et latin, « notamment » (bloquant près d'une sanction), sigles,
  parenthèses, guillemets droits, « Article 1 », « alinéa 2 » (sauf dans le chapeau d'un amendement),
  durées en chiffres, « JORF », « etc. », renvois relatifs, « toutes dispositions contraires », renvoi
  « des modalités d'application » à un arrêté, entrée en vigueur fixée par un autre texte sans borne,
  formules sans portée normative probable (« a pour objectif », « favorise », « s'efforce », « une loi
  ultérieure »…), contravention générale de l'article R. 610-5 du code pénal ;
- **structure** (règles « structure-… ») : numérotation des articles, article d'exécution absent ou mal
  placé, entrée en vigueur après l'article d'exécution, visas ou article d'exécution dans une loi,
  ordre des visas, dernière ligne avant « Décrète : » ou « Arrête : » terminée par un point-virgule,
  décret ou arrêté sans formule d'ouverture ni visas, « susvisé » fautif (code, loi, texte absent des
  visas, disposition insérée), même article du texte modifié touché par plusieurs dispositions du
  projet, article du code général des collectivités territoriales écarté en Alsace-Moselle ;
- **formules de modification** : mots cités sans deux-points (« les mots « … » »), « remplacés par
  « … » » sans « les mots : », « il est ajouté les mots suivants ».

Chaque constat donne la ligne, la fiche du guide et une gravité par défaut.

```
python3 <dossier de la skill>/scripts/lint_legistique.py texte.txt
python3 <dossier de la skill>/scripts/lint_legistique.py reponse.md
python3 <dossier de la skill>/scripts/lint_legistique.py projet.txt --refs --source demande.txt
```

Un fichier `.md` (ou l'option `--markdown`) n'est contrôlé que dans ses blocs ```, à défaut dans ses
lignes citées « > », à défaut hors titres et tableaux : on peut donc passer au script une réponse
entière sans que les commentaires soient signalés, à condition que le projet y figure dans un bloc
```. Une analyse (fonction C) n'en contient pas : passer au script le texte analysé, pas la réponse.
Les trames d'exposé des motifs ou d'étude d'impact ne sont pas du dispositif : ne pas les contrôler.

Enregistrer d'abord le texte (projet rédigé, ou texte à relire) dans un fichier temporaire, en texte
brut. Le script ne signale que des **candidats** : il ignore déjà les mots cités du texte en vigueur
(« les mots : « … » »), la formule de publication au futur et les visas, mais chaque constat se relit
dans son contexte. Il ne voit ni la compétence, ni le plan, ni les visas manquants, ni les
consultations omises, ni les incohérences de fond entre articles : la grille de relecture reste
indispensable. Ne pas
coller sa sortie brute dans la réponse ; en reprendre les constats retenus dans le tableau des
commentaires ou des transformations. Sans Python, appliquer la grille à la main, comme avant.

## Références

Lire le fichier utile au moment utile ; ils sont conçus pour être lus indépendamment. Commencer
toujours par ces fiches de synthèse.

| Fichier | Contenu | Quand le lire |
|---|---|---|
| `references/structure-et-plan.md` | Plans consacrés, ordre des rubriques, divisions, article, alinéas, énumérations, numérotation, insertion d'articles | Fonction A étape 2, fonction B point 2 |
| `references/langue-et-style.md` | Temps et mode, phrases, vocabulaire à sens précis, mots proscrits, « notamment », locutions d'articulation, désignation des autorités, renvois, féminisation | Fonction A étape 3, fonction B point 6 |
| `references/modifications-insertions.md` | Formules de modification, insertion, remplacement, suppression, abrogation ; ajout à une énumération ; techniques de présentation ; visas et « susvisé » ; renvois au droit positif ; extension outre-mer d'une modification de code (« compteur ») | Tout texte modificatif ; toute demande d'application outre-mer |
| `references/formules-et-modeles.md` | Intitulé, squelettes complets de loi, ordonnance, décret, arrêté ; visas (quoi viser, ordre, rédaction) ; article d'exécution ; entrée en vigueur ; situations en cours ; abrogations ; renvois au règlement ; notice explicative | Fonction A étape 3, fonction B points 3 et 5 |
| `references/typographie.md` | Règles typographiques du Journal officiel | Mise au propre finale, fonction B point 7 |
| `references/grille-de-relecture.md` | Liste de contrôle ordonnée avec niveaux de gravité | Fonction B, et autocontrôle en fin de fonction A |
| `references/analyse.md` | Analyse d'un texte, articulée en nécessité (nécessité, opportunité avec verdict), niveau (niveau de norme et compétence, conformité) et portée (caractère normatif, champ d'application, cohérence, qualité rédactionnelle) ; statuts des conclusions ; format de l'avis | Fonction C |
| `references/note-analyse.md` | Note d'analyse juridique sur une commande : environnement juridique, qualification de chaque mesure, options imaginées et hiérarchisées, dépassement nécessaire de la commande, application dans le temps, rédaction claire, plan de la note et autocontrôle | Fonction C, sous-mode « note d'analyse juridique » |
| `references/amendements.md` | Amendements et sous-amendements : qualification, chapeau (formules Assemblée et Sénat, pastillage), texte proposé, recevabilité (articles 38, 40, 41, 45, 46), exposé sommaire, gage | Toute demande d'amendement |
| `references/procedure-et-documents.md` | Parcours selon la nature du texte, repérage des consultations obligatoires, trames d'étude d'impact, de fiche d'impact, d'exposé des motifs et de rapport de présentation | Texte nouveau (fin de fonction A) ; demande de document d'accompagnement ou de procédure |
| `references/cas-types.md` | Décision de justice, sanction, délégalisation, modification d'une ordonnance, expérimentation, nécessité d'un texte, commande politique sensible, régimes particuliers et normes spéciales | Dès que la qualification révèle l'un de ces cas, avant de rédiger |
| `references/legifrance.md` | Versions applicables, consultation des sources officielles et statut des références | Texte modificatif, visas, renvois et références déterminantes à éclaircir |
| `references/connecteur-mcp.md` | Brancher un serveur MCP Légifrance (connecteur OpenLegi ou serveur PISTE) : étapes par application, test, dépannage, sécurité du jeton | Demande d'aide pour donner à l'agent un accès à Légifrance, ou branchement qui échoue |
| `scripts/lint_legistique.py` | Contrôle automatique des fautes mécaniques et de structure ; liste des références citées (`--refs`) | Fonction B étape 1, fin de fonction A, section « Références citées » |
| `scripts/redline_docx.py` | Fichier Word avec marques de révision (ou document propre) | Quand l'utilisateur demande un fichier Word |

### Guide complet : source subsidiaire

`references/guide/` contient le texte intégral du Guide de légistique, une fiche par fichier
(101 fichiers, environ 360 000 mots), avec un index `references/guide/index.md`. Les fiches ci-dessus
en sont la synthèse et suffisent dans la plupart des cas : le guide complet ne sert qu'à **préciser**.

Le consulter seulement quand :

- une question sort du champ des fiches de synthèse : détail d'une procédure d'élaboration (régime
  précis d'une consultation repérée dans `procedure-et-documents.md`, contreseings, signature,
  publication), application
  outre-mer au-delà du « compteur » résumé dans `modifications-insertions.md` (compétences de chaque
  collectivité, consultations, adaptations), Alsace-Moselle, Corse, lois de finances et de financement de la sécurité sociale, textes
  internationaux et européens, mesures individuelles et nominations ;
- le texte relève d'un cas pratique du guide (partie 5 : services de l'Etat, organisme consultatif,
  établissement public, GIP, régime d'autorisation, sanctions, prélèvement fiscal, redevance, statuts
  des personnels, expérimentation), qui fournit des modèles de rédaction ;
- une fiche de synthèse renvoie à une fiche du guide sans en donner le détail, ou l'utilisateur
  demande ce que dit exactement le guide.

Méthode, pour ne pas saturer le contexte :

1. Repérer la fiche dans `references/guide/index.md` ou chercher un mot-clé dans le dossier.
2. Lister les titres de la fiche (lignes commençant par `#`) et ne lire que la section utile. Une
   fiche de plus de 5 000 mots ne se lit jamais en entier ; une ou deux fiches par question suffisent.
3. Citer la fiche (« fiche 3.6.1 ») et, si la règle vient du guide complet, le dire.
4. Les fichiers sont extraits automatiquement du PDF : si un tableau paraît incohérent, ne pas s'y
   fier et renvoyer au guide sur Légifrance. Chaque fiche porte sa date de mise à jour ; le droit
   positif cité en exemple a pu évoluer depuis.

## Garde-fous

- **Références vérifiées ou signalées, jamais devinées.** Distinguer les références fournies par
  l'utilisateur de celles que l'on ajoute soi-même : article de code, « notamment son article … » dans
  un visa, numéro, date ou intitulé d'un texte, décision de justice. Toute référence ajoutée est soit
  vérifiée sur une source officielle (`references/legifrance.md`), soit laissée en blanc (« l'article R. … du
  code … ») ou suivie de « [à vérifier] ». Un numéro plausible mais faux est pire qu'un blanc : le
  rédacteur le recopiera sans se méfier. La règle vaut surtout pour les ajouts spontanés que personne
  n'a demandés (préciser un article dans un visa, citer un arrêt) : sans vérification, viser le code
  seul ou omettre la précision. Chaque réponse se termine par la section « Références citées ».
- **Le contenu d'une règle se vérifie comme son numéro.** Classe de contravention, montant, délai,
  seuil, autorité compétente, champ territorial : rien ne se présente comme droit en vigueur de
  mémoire, même avec certitude (ces valeurs changent par décret). Lire la source, ou écrire la valeur
  entre crochets et la mettre dans les points à arbitrer. « [à vérifier] » après un numéro ne couvre
  pas ce que l'on affirme de la règle.
- Ne pas fabriquer de numéro NOR, de numéro de décret, de date de signature, de nom de ministre.
- Ne pas trancher les questions de fond (seuils, montants, autorité compétente, sanctions) à la place
  du rédacteur. Si le choix est structurant et que l'utilisateur peut répondre, lui poser la question
  avant de rédiger (voir « Interroger l'utilisateur ») ; sinon, proposer une rédaction complète, mettre entre crochets la seule valeur à arbitrer,
  lister dans les points à arbitrer. La prudence porte sur les références et les choix de fond, pas
  sur la rédaction : un projet réduit à des blancs et qualifié de « maquette » ne rend pas service.
- Le guide distingue lois et règlements sur plusieurs formules ; quand la nature du texte est
  incertaine, donner la formule des deux régimes plutôt que d'en choisir une au hasard.
- Un texte modificatif se rédige par rapport au texte **consolidé à la date pertinente** ; si l'utilisateur ne
  fournit pas le texte modifié, le lire sur Légifrance si l'agent y a accès, sinon le demander ou
  signaler que les désignations d'alinéas n'ont pas pu être vérifiées.
