#!/bin/sh
# Writes the manifests of the app and the command for the latest published release of Mockaw.
# To try files that are not published: VERSION=1.2.3 BASE=https://… SUMS=SHA256SUMS ./update.sh
set -eu
cd "$(dirname "$0")"
repo=itsmeyaw/mockaw
if [ -z "${VERSION:-}" ]; then
    # Drafts and prereleases are never the latest release.
    tag=$(gh api "repos/$repo/releases/latest" --jq .tag_name)
    VERSION=${tag#v}
    BASE=https://github.com/$repo/releases/download/$tag
    SUMS=$(mktemp)
    trap 'rm -f "$SUMS"' EXIT
    curl -fsSL --retry 3 "$BASE/SHA256SUMS" -o "$SUMS"
fi
printf '%s\n' "$VERSION" | grep -qxE '[0-9]+\.[0-9]+\.[0-9]+' || { echo "$VERSION is no version" >&2; exit 1; }

# manifest FILE FOLDER DESCRIPTION EXTRA: the manifest for a .zip of the release. FOLDER is the one inside it.
manifest() {
    sum=$(awk -v name="$1" '$2 == name { print $1 }' "$SUMS")
    printf '%s\n' "$sum" | grep -qxE '[0-9a-f]{64}' || { echo "No checksum for $1" >&2; exit 1; }
    jq -n --indent 4 --arg version "$VERSION" --arg url "$BASE/$1" --arg hash "$sum" --arg folder "$2" \
        --arg description "$3" --arg home "https://github.com/$repo" --argjson extra "$4" \
        '{version: $version, description: $description, homepage: $home, license: "Apache-2.0",
          architecture: {"64bit": {url: $url, hash: $hash, extract_dir: $folder}}} + $extra'
}
mkdir -p bucket
manifest "Mockaw-$VERSION-windows-x64.zip" mockaw-desktop-windows-x86_64 \
    "Mock HTTP APIs on your own computer" \
    '{"shortcuts": [["mockaw-desktop.exe", "Mockaw"]],
      "notes": "Mockaw is not signed. Windows does not warn about it, because Scoop does not mark its downloads."}' \
    >bucket/mockaw.json.new
manifest "mockaw-cli-$VERSION-windows-x64.zip" "mockaw-cli-$VERSION-windows-x64" \
    "Mock HTTP APIs from the command line" '{"bin": "mockaw.exe"}' >bucket/mockaw-cli.json.new
for name in mockaw mockaw-cli; do mv "bucket/$name.json.new" "bucket/$name.json"; done
