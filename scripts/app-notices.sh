#!/bin/sh
# Print asset and toolchain notices; linked-module-notices.sh covers Go modules.
set -eu
# root is ferruccio's own checkout.
root=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
cd "$root"
export GOWORK=off
if [ "$#" -gt 0 ]; then
    goroot=$(GOTOOLCHAIN="$1" go env GOROOT)
else
    goroot=$(go env GOROOT)
fi
cat <<NOTICES
OFL-Cormorant.txt|$root/internal/assets/OFL-Cormorant.txt
OFL-Inter.txt|$root/native/internal/appearance/OFL-Inter.txt
Chroma.txt|$root/native/internal/appearance/themes/LICENSE.chroma
Go-LICENSE.txt|$goroot/LICENSE
Go-PATENTS.txt|$goroot/PATENTS
Mission-Image-Credits.txt|$root/internal/assets/MISSION-IMAGE-CREDITS.txt
Embedded-Data-Credits.txt|$root/internal/assets/EMBEDDED-DATA-CREDITS.txt
NOTICES
