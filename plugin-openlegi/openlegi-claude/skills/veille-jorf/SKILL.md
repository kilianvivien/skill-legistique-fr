---
name: veille-jorf
description: Produit une veille du Journal officiel (JORF) sur une période - par défaut les 7 derniers jours - filtrée par thèmes, ministères ou natures de textes (lois, ordonnances, décrets, arrêtés), avec résumé et lien de chaque texte. À utiliser pour « veille JO », « qu'est-ce qui est paru au JO cette semaine sur… », « derniers décrets sur… », « revue du Journal officiel ». Signale les textes qui modifient un code ou une loi suivie et propose la vérification ou l'analyse avec version-article et legistique-fr.
argument-hint: "[nombre de jours] [thèmes] [ministères] [natures]"
---

# Veille du Journal officiel

Lire d'abord `${CLAUDE_PLUGIN_ROOT}/references/conventions-openlegi.md` (fichier `references/` à la
racine du plugin).

## Paramètres

- **Période** : nombre de jours donné par l'utilisateur, 7 par défaut, jusqu'à la date du jour.
  Calculer `date_publication: ["AAAA-MM-JJ", "AAAA-MM-JJ"]` à partir de la date du jour.
- **Thèmes** : mots-clés de l'utilisateur. Sans thème, partir de `dernier_journal_officiel` puis
  couvrir la période par natures de textes.
- **Ministères et natures** : valider les valeurs avec `lister_emetteurs_jorf` et
  `lister_natures_textes_jorf` avant de filtrer ; ne pas inventer de libellé.

## Étapes

1. Lancer `recherche_journal_officiel` pour chaque thème (une requête par thème, pas une requête
   fourre-tout), avec la période, `sort: "PUBLI_DATE_DESC"` et un `max_results` suffisant
   (20 à 50). Ajouter les filtres de nature ou de ministère demandés.
2. Dédoublonner (même JORFTEXT), écarter ce qui est hors sujet, et garder la trace du nombre de
   résultats écartés.
3. Pour chaque texte retenu : nature, numéro, date, intitulé exact, ministère, objet en une ou deux
   phrases tirées du texte (pas de supposition), entrée en vigueur si elle est indiquée, textes
   modifiés (codes, lois, décrets).
4. Pour lire un texte en entier (entrée en vigueur, textes modifiés), relancer la recherche ciblée
   sur son NOR (`champ: "NOR"`) avec `full_text: true`.
5. Rappeler que les derniers numéros peuvent apparaître avec quelques heures de retard.

## Livrable

```
# Veille JORF — du JJ/MM/AAAA au JJ/MM/AAAA
**Périmètre** : thèmes, filtres — **n** textes retenus sur **m** résultats

## À retenir
3 à 5 lignes : textes les plus structurants.

## Textes par nature
### Lois et ordonnances
- **[Intitulé exact]** (JO du …, NOR …) — objet. Entrée en vigueur : … Modifie : … [lien JORFTEXT]
### Décrets
### Arrêtés
### Autres (décisions, avis)

## Textes qui modifient le droit suivi
liste des articles de codes ou de textes modifiés, à vérifier avec `version-article`

## Références citées
```

Si un texte relevé appelle une analyse (portée, conformité, incidence sur un projet en cours),
proposer en une ligne de la conduire avec `legistique-fr`.
