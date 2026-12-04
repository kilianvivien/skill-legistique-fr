---
name: version-article
description: Vérifie un article de code, de loi ou de décret sur Légifrance via OpenLegi - texte exact, état (en vigueur, abrogé, modifié), date de la version, identifiant LEGIARTI, et version à une date donnée. À utiliser pour « vérifie l'article L. 1234-1 », « quelle est la rédaction en vigueur de… », « cet article était-il en vigueur au… », « l'article a-t-il été renuméroté », et comme étape de vérification de la skill legistique-fr avant de rédiger une modification ou de relire des renvois.
argument-hint: "<article> <code ou texte> [à la date AAAA-MM-JJ]"
---

# Vérifier un article et sa version

Lire d'abord `${CLAUDE_PLUGIN_ROOT}/references/conventions-openlegi.md` (fichier `references/` à la
racine du plugin) : outils, statuts, limites du serveur, tableau de fin.

## Étapes

1. **Identifier la référence** : numéro (sans espace ni point : « L1234-1 »), code ou texte
   (`text_id` `AAAA-NUMERO` pour une loi ou un décret), date voulue (par défaut : aujourd'hui).
   Si le nom du code est incertain, appeler `lister_codes_juridiques`.
2. **Lire la version en vigueur** : `rechercher_code` avec `champ: "NUM_ARTICLE"`, ou
   `rechercher_dans_texte_legal` avec `text_id` et `champ: "NUM_ARTICLE"`. Relever : texte intégral,
   état, « Date début vigueur », « Identifiant article » (LEGIARTI) et lien. La rubrique « ARTICLES
   CITÉS » liste des textes qui citent l'article, pas son dernier texte modificatif.
3. **Contrôles** :
   - troncature (« … » final, alinéa manquant) → statut « repérée », le dire ;
   - objet de l'article conforme à celui attendu par l'utilisateur (renumérotation) ;
   - préfixe exact (« L. », « R. », « R*. », « D. ») : il fixe le niveau du texte qui peut le modifier ;
   - pour une insertion « après l'article X », chercher aussi X-1, X-2 (numéro déjà pris ?) ;
   - article introuvable → « absent du code en vigueur », chercher le dernier article de la série.
4. **Version à une autre date** : le serveur ne la donne pas. Si un navigateur est disponible,
   ouvrir `https://www.legifrance.gouv.fr/codes/article_lc/<LEGIARTI>/<AAAA-MM-JJ>` et lire la
   mention « Version en vigueur du … au … ». Sinon, statut « à vérifier » pour cette date, en
   donnant l'adresse à ouvrir.
5. **Compter les alinéas** : le serveur renvoie le texte sur une seule ligne, sans séparer les
   alinéas. Les compter seulement sur la page Légifrance de l'article (navigateur), et numéroter
   « premier alinéa », « deuxième alinéa »… comme le fait la légistique. Sans navigateur, écrire
   « alinéas : à vérifier sur Légifrance » et donner le lien.

## Livrable

```
### Article L. … du code de …
**Statut** : vérifiée / repérée / à vérifier / absent du code en vigueur
**Version lue** : en vigueur depuis le … (mode d'accès) — identifiant LEGIARTI… — lien
**Dernière modification** : … (seulement si lue sur Légifrance)

> texte cité à l'identique (alinéas séparés seulement s'ils ont été lus sur Légifrance)

**Alinéas** : n (lus sur Légifrance) ou « à vérifier » — **Observations** : troncature, renumérotation, préfixe, écart de version
```

Puis le tableau « Références citées ». Si la vérification sert une rédaction ou une relecture,
passer la main à `legistique-fr` comme indiqué dans le fichier de conventions.
