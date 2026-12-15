#!/bin/sh
# Downloads the screenshots and icon from the app repos into img/, so each image has one home:
# the desktop repo's docs/screenshots (also used by its README) and the Android repo's. The
# desktop ones come from its latest release, like the docs, so they show the app players can
# install.
set -eu
cd "$(dirname "$0")/.."
raw=https://raw.githubusercontent.com/looting-glass
# releases/latest redirects to the release's page, .../releases/tag/v0.12.0.
desktop=$(curl -fsSLI --retry 3 --retry-all-errors -o /dev/null -w '%{url_effective}' \
  https://github.com/looting-glass/desktop/releases/latest)
desktop=${desktop##*/}
mkdir -p img/desktop img/android
for f in poe1-currency poe2-rare item-pane settings-custom-theme settings-shortcuts manual-check currency-window map-check; do
  curl -fsSL --retry 3 --retry-all-errors -o "img/desktop/$f.png" "$raw/desktop/$desktop/docs/screenshots/$f.png"
done
for f in item filters listings; do
  curl -fsSL --retry 3 --retry-all-errors -o "img/android/$f.png" "$raw/android/main/docs/screenshots/$f.png"
done
curl -fsSL --retry 3 --retry-all-errors -o img/icon.svg "$raw/desktop/$desktop/data/icons/dev.lootingglass.LootingGlass.svg"
