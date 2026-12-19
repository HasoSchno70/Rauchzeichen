#!/usr/bin/env bash
# Release-Entwurf zu einem Tag v<fassung>, aufgerufen vom Workflow Installer.
#
#   installer/entwurf.sh <tag> <ordner mit dem Installer>
#
# Gibt es zum Tag noch kein Release, legt es einen Entwurf an (Text aus
# installer/notizen/<tag>.md, sonst aus den Commits). Gibt es schon einen Entwurf -- das Tag wurde vor dem
# Veroeffentlichen neu gesetzt --, ersetzt es nur dessen Dateien: der von
# Hand geschriebene Text bleibt, und es entsteht kein zweiter Entwurf
# gleichen Namens. Ein Entwurf, der beim Loeschen eines anderen vom Tag
# gefallen ist (untagged-...), wird am Titel erkannt und wieder angehaengt.
# Ist das Release schon veroeffentlicht, bricht es ab: dann gehoert eine
# neue FASSUNG in main.dh, kein neues Tag auf die alte.
#
# Braucht gh (angemeldet oder GH_TOKEN), curl und sha256sum.

set -euo pipefail

tag="${1:?Tag fehlt}"
dist="${2:?Ordner fehlt}"
repo="${GITHUB_REPOSITORY:?GITHUB_REPOSITORY fehlt}"
titel="Rauchzeichen ${tag#v}"

(cd "$dist" && rm -f SHA256SUMS.txt && sha256sum *.exe > SHA256SUMS.txt)

# id, Entwurf?, Tag -- je Zeile ein Release zu diesem Tag
liste=$(gh api --paginate "repos/$repo/releases?per_page=100" --jq \
  ".[] | select(.tag_name == \"$tag\" or (.draft and .name == \"$titel\")) | \"\(.id) \(.draft) \(.tag_name)\"")

if [ -z "$liste" ]; then
  text=(--generate-notes)
  notizen="$(dirname "$0")/notizen/$tag.md"
  if [ -f "$notizen" ]; then text=(--notes-file "$notizen"); fi
  gh release create "$tag" "$dist"/* -R "$repo" --draft --title "$titel" "${text[@]}"
  echo "Neuer Entwurf zu $tag."
  exit 0
fi

if echo "$liste" | grep -q ' false '; then
  echo "::error::$tag ist schon veroeffentlicht -- fuer einen neuen Installer die FASSUNG in main.dh erhoehen und neu taggen."
  exit 1
fi

# Der juengste Entwurf (groesste id) wird aufgefrischt, weitere bleiben liegen.
id=$(echo "$liste" | sort -k1,1nr | head -n 1 | cut -d ' ' -f 1)
anzahl=$(echo "$liste" | wc -l)
if [ "$anzahl" -gt 1 ]; then
  echo "::warning::$anzahl Entwuerfe zu $tag -- aufgefrischt wird $id, die anderen bitte von Hand loeschen."
fi

gh api -X PATCH "repos/$repo/releases/$id" -f tag_name="$tag" -f name="$titel" --silent

token="${GH_TOKEN:-$(gh auth token)}"
for datei in "$dist"/*; do
  name=$(basename "$datei")
  for alt in $(gh api "repos/$repo/releases/$id/assets?per_page=100" --jq ".[] | select(.name == \"$name\") | .id"); do
    gh api -X DELETE "repos/$repo/releases/assets/$alt" --silent
  done
  curl -sSf -o /dev/null -X POST \
    -H "Authorization: Bearer $token" \
    -H "Content-Type: application/octet-stream" \
    --data-binary "@$datei" \
    "https://uploads.github.com/repos/$repo/releases/$id/assets?name=$name"
  echo "hochgeladen $name"
done
echo "Entwurf $id zu $tag aufgefrischt, der Text ist geblieben."
