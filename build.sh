#!/usr/bin/env bash
# Baut Iosevka DIN Term aus private-build-plans.toml.
#
#   ./build.sh            Schriften bauen, Web-Schriften und Vorschaubild erzeugen
#   ./build.sh --install  zusätzlich nach ~/.local/share/fonts/IosevkaDINTerm installieren
#
# Voraussetzungen: git, Node.js (>= 16) mit npm, Python 3 mit fontTools, brotli und Pillow.
set -euo pipefail

IOSEVKA_VERSION=v34.9.2
PLAN=IosevkaDINTerm

cd "$(dirname "$0")"
INSTALL=0
[[ "${1:-}" == "--install" ]] && INSTALL=1

# 1. Iosevka-Quellen holen (nur beim ersten Mal)
if [[ ! -d src ]]; then
	git clone --depth 1 --branch "$IOSEVKA_VERSION" https://github.com/be5invis/Iosevka.git src
fi
if [[ ! -d src/node_modules ]]; then
	(cd src && npm ci)
fi
# Iosevka liest den Bauplan aus src/; die Datei selbst liegt in diesem Repository.
ln -sfn ../private-build-plans.toml src/private-build-plans.toml

# 2. Schriften bauen (ttfautohint wird für "unhinted" nicht gebraucht)
(cd src && npm run build -- "ttf-unhinted::$PLAN")
TTF="src/dist/$PLAN/TTF-Unhinted"

# 3. Web-Schriften: lateinische Teilmenge als WOFF2
UNICODES="U+0020-007E,U+00A0-00FF,U+0131,U+0152-0153,U+02C6,U+02DA,U+02DC,U+1E9E,U+2010-2027,U+2030-203A,U+20AC,U+2122,U+2190-2199,U+2212,U+2500-259F"
mkdir -p web/fonts
for f in "$TTF"/*.ttf; do
	python3 -m fontTools.subset "$f" --unicodes="$UNICODES" --layout-features='*' \
		--flavor=woff2 --output-file="web/fonts/$(basename "$f" .ttf).woff2"
done
cp src/LICENSE.md web/fonts/LICENSE.md

# 4. Vorschaubild für die README
python3 scripts/vorschau.py "$TTF" vorschau.png

# 5. Installieren
if (( INSTALL )); then
	DEST="$HOME/.local/share/fonts/$PLAN"
	mkdir -p "$DEST"
	cp "$TTF"/*.ttf "$DEST"/
	touch "$DEST"
	# Programme wie VS Code und Chrome bringen eigene fontconfig-Versionen mit und legen
	# eigene Caches an. Ein veralteter Cache führt dazu, dass VS Code die Schrift nicht
	# findet. Darum alle Caches im Benutzerordner löschen und neu aufbauen.
	rm -f "$HOME"/.cache/fontconfig/*.cache-*
	fc-cache -f
	echo "Installiert nach $DEST. Terminal und Editor ganz beenden und neu starten."
fi
