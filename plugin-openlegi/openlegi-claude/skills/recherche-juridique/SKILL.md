---
name: recherche-juridique
description: Rédige une note de recherche juridique sourcée en droit français à partir des sources officielles interrogées via OpenLegi (codes, lois et décrets consolidés, JORF, jurisprudence judiciaire et administrative, Conseil constitutionnel, CNIL, conventions collectives), avec liens Légifrance et statut de chaque référence. À utiliser pour « quel est le droit applicable à… », « fais une recherche sur… », « quels textes encadrent… », « y a-t-il de la jurisprudence sur… », ou pour préparer le dossier d'une note d'analyse ou d'un projet de texte avec la skill legistique-fr.
argument-hint: "<question juridique> [périmètre, date]"
---

# Note de recherche juridique

Lire d'abord `${CLAUDE_PLUGIN_ROOT}/references/conventions-openlegi.md` (fichier `references/` à la
racine du plugin).

## Étapes

1. **Cadrer la question** : matière, territoire (outre-mer, Alsace-Moselle), date d'appréciation,
   public visé. Énoncer en tête les hypothèses retenues plutôt que de poser des questions, sauf si la
   question admet deux lectures qui changent toute la recherche.
2. **Chercher la norme spéciale avant la générale** : texte propre à la matière, puis droit commun.
   Ordre habituel : code(s) concerné(s) → textes non codifiés (LODA) → jurisprudence utile →
   décisions CNIL ou conventions collectives si la matière l'appelle. Pour la jurisprudence, utiliser
   `panorama: true` pour balayer, puis lire les seules décisions retenues avec `get_decision_…`.
3. **Jurisprudence** : seulement si la question l'appelle. Privilégier les décisions publiées
   (`publication_bulletin: ["T"]` pour la Cour de cassation ; côté administratif, le filtre Lebon
   n'est pas pris en charge : repérer la mention de publication dans la décision). Donner juridiction, formation, date, numéro, et la solution en une
   phrase, sans citer longuement.
4. **Vérifier les articles décisifs** avec la méthode de la skill `version-article` (texte intégral,
   état, version). Un article seulement repéré ne fonde pas une conclusion ferme.
5. **Ne rien affirmer au-delà de ce qui a été lu** : une règle non lue reste « à vérifier », y
   compris dans la synthèse.

## Livrable

```
# [Question]
**Hypothèses** : date d'appréciation, périmètre, territoire

## Réponse courte
3 à 5 lignes, chaque affirmation rattachée à sa source.

## Droit applicable
### Textes  (article, contenu utile, statut)
### Jurisprudence  (si utile)

## Points d'incertitude
ce qui reste à vérifier, et où

## Références citées
(tableau du fichier de conventions)
```

Si l'utilisateur veut ensuite une note d'analyse, un avis sur un projet ou un texte rédigé, passer
la main à `legistique-fr` avec le tableau des références et les points à vérifier.
