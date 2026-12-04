#!/usr/bin/env bash
# Construit, à la racine du dépôt :
# - legistique-fr.zip : skill + README d'installation ;
# - legistique-fr.skill : dossier de la skill seul, à importer tel quel ;
# - legistique-fr-copilot.zip : variante allégée pour Microsoft 365 Copilot (instructions limitées
#   à 30 000 caractères) : SKILL.md condensé (distribution/copilot/SKILL.md) et instructions
#   complètes déplacées dans references/instructions-completes.md ;
# - openlegi-claude.zip : plugin OpenLegi (plugin-openlegi/openlegi-claude), à la racine de l'archive.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
out="$root/legistique-fr.zip"
skill="$root/legistique-fr.skill"
copilot="$root/legistique-fr-copilot.zip"
plugin="$root/openlegi-claude.zip"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

cp -R "$root/legistique-fr" "$tmp/legistique-fr"
rm -rf "$tmp/legistique-fr/evals"
cp "$root/distribution/README.md" "$tmp/README.md"

# Variante Copilot
lite="$tmp/copilot/legistique-fr"
mkdir -p "$tmp/copilot"
cp -R "$tmp/legistique-fr" "$lite"
cp "$root/distribution/copilot/SKILL.md" "$lite/SKILL.md"
{
  echo "> Instructions complètes de la skill legistique-fr, dont SKILL.md est la version allégée."
  echo "> Les chemins cités (references/…, scripts/…) sont relatifs au dossier de la skill."
  # Corps de SKILL.md, sans l'en-tête YAML
  awk 'n>=2{print; next} /^---$/{n++}' "$root/legistique-fr/SKILL.md"
} > "$lite/references/instructions-completes.md"

exclus=(-x '*.DS_Store' -x '*__pycache__*' -x '*.pyc')
rm -f "$out" "$skill" "$copilot" "$plugin"
(cd "$tmp" && zip -rqX "$out" README.md legistique-fr "${exclus[@]}")
(cd "$tmp" && zip -rqX "$skill" legistique-fr "${exclus[@]}")
(cd "$tmp/copilot" && zip -rqX "$copilot" legistique-fr "${exclus[@]}")
(cd "$root/plugin-openlegi/openlegi-claude" && zip -rqX "$plugin" . "${exclus[@]}")
unzip -tq "$out"
unzip -tq "$skill"
unzip -tq "$copilot"
unzip -tq "$plugin"
echo "Archive : $out"
echo "Skill : $skill"
echo "Copilot : $copilot"
echo "Plugin OpenLegi : $plugin"
