#!/bin/sh
# Refresh the frontend's embedded producer contracts and their checksums.
set -eu
# root is ferruccio's own checkout; the contracts come from the slayer and
# manufactory checkouts beside it in the workspace.
root=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
workspace=$(CDPATH= cd -- "$root/.." && pwd)
slayer="$workspace/slayer"
manufactory="$workspace/manufactory"
assets="$root/internal/assets"
tmp=$(mktemp -d "$assets/.contracts.XXXXXXXX")
trap 'rm -rf "$tmp"' EXIT
trap 'exit 1' HUP INT TERM

cp "$slayer/door/catalogue/menu.schema.json" "$tmp/catalogue-menu.schema.json"
cp "$slayer/door/catalogue/plan.schema.json" "$tmp/catalogue.schema.json"
cp "$slayer/set/ecosystem-v2.schema.json" "$slayer/set/ecosystem.schema.json" "$tmp/"
cp "$slayer/job/job.schema.json" "$tmp/"
cp "$slayer/door/catalogue/menu.yaml" "$tmp/catalogue-menu.yaml"
cp "$manufactory/manufacture/saucer-choices.yaml" "$tmp/native-larson.yaml"
cp "$manufactory/manufacture/saucer-landed.yaml" "$tmp/native-larson-landed.yaml"
cp "$manufactory/manufacture/human-scale.yaml" "$tmp/native-human.yaml"
cp "$slayer/job/presets.yaml" "$tmp/job-presets.yaml"

(
    cd "$tmp"
    shasum -a 256 catalogue-menu.schema.json catalogue.schema.json \
        ecosystem-v2.schema.json ecosystem.schema.json job.schema.json \
        catalogue-menu.yaml
    cd "$assets"
    shasum -a 256 titan-colour.jpg titan.jpg venus.jpg CormorantGaramond-Regular.ttf
    cd "$tmp"
    shasum -a 256 native-larson.yaml native-larson-landed.yaml native-human.yaml job-presets.yaml
) > "$tmp/SHA256SUMS"

for file in "$tmp"/*; do
    target="$assets/${file##*/}"
    if ! cmp -s "$file" "$target"; then
        mv "$file" "$target"
    fi
done
