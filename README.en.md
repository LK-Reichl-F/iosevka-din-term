# Iosevka DIN Term

*Deutsche Fassung: [README.md](README.md)*

A variant of the programming font [Iosevka](https://github.com/be5invis/Iosevka) in the style of the German DIN 1451 Mittelschrift, made for terminals and code editors.

![Font preview](vorschau.png)

## Original project

This font is based on **Iosevka** by Renzhi Li (Belleve Invis):

- Source code: https://github.com/be5invis/Iosevka
- Website and customizer: https://typeof.net/Iosevka/

This repository contains only the custom build configuration ([private-build-plans.toml](private-build-plans.toml)), a build script and the web fonts built from them. It is built with Iosevka 34.9.2. All glyph shapes come from Iosevka; this project only selects which of the variants offered there are used.

## Styles

- **Widths:** Normal (narrow, as usual for Iosevka) and Extended (closer to the proportions of the DIN typeface)
- **Weights:** Regular and Bold, each upright and italic. The italic is only slanted, because DIN 1451 has no true italic.
- **Monospace:** All characters have the same width, so the font also shows up in font dialogs that list only monospaced fonts, such as the one in KDE Konsole.

## What resembles DIN 1451

- square dots on i, j, umlauts and punctuation
- “l” with a short foot to the right, “t” with a flat hook, “f” with its crossbar at x-height
- “1” without a foot, “4” with a short stem, “6” and “9” with a straight diagonal stroke, “7” with a small serif at the top left
- “ß” in the Sulzbacher form, “Q” with a tail crossing the bowl, “W” with a tall middle apex

## Deliberate deviations from DIN 1451

Iosevka DIN Term is not a replica of the DIN typeface. In a few places it deviates on purpose, because similar characters must be easy to tell apart in a terminal and in code:

| Character | In DIN 1451 | In Iosevka DIN Term | Reason |
|---|---|---|---|
| 0 | oval without a dot | oval with a dot | distinguishable from “O” |
| I | plain bar | with serifs at top and bottom | distinguishable from “\|” and “l” |
| i, j | without serifs | with a serif at the top left, “i” also with a foot | fill the cell of a monospaced font better |

Other differences follow from the technology:

- **Proportions:** DIN 1451 is a proportional typeface. In a monospaced font, “M” and “W” are narrower, “i” and “l” are wider.
- **Stroke weight:** In DIN 1451 Mittelschrift the stroke is about 1/7 of the cap height. Regular is somewhat lighter, Bold somewhat heavier.
- **Quotation marks:** “ ” ‘ ’ are curved in Iosevka but straight wedges in DIN. Iosevka offers no variant for them.

All settings are listed with comments in [private-build-plans.toml](private-build-plans.toml). The variant names and cv numbers match those in the [Iosevka customizer](https://typeof.net/Iosevka/customizer).

## Installation

**Linux:** Download `IosevkaDINTerm-ttf.zip` from [Releases](https://github.com/LK-Reichl-F/iosevka-din-term/releases), then:

```bash
mkdir -p ~/.local/share/fonts/IosevkaDINTerm
unzip IosevkaDINTerm-ttf.zip -d ~/.local/share/fonts/IosevkaDINTerm
fc-cache -f
```

Then quit your terminal and editor completely and start them again.

**Windows and macOS:** Install the TTF files from the ZIP by double-clicking them.

The font is called `Iosevka DIN Term`, the wide variant `Iosevka DIN Term Extended`. Example for VS Code (`settings.json`):

```json
"editor.fontFamily": "'Iosevka DIN Term Extended', monospace"
```

### VS Code does not find the font?

On Linux, VS Code ships its own version of fontconfig. If another program such as Chrome has previously written a font cache with a newer version, VS Code reads an outdated cache and does not know about the new font. To fix this:

```bash
rm -f ~/.cache/fontconfig/*.cache-*
fc-cache -f
```

Then quit VS Code completely and start it again.

## Web font

The [web/](web/) folder contains the font as WOFF2, limited to Latin characters (about 90 KB each), plus a CSS file:

```html
<link rel="stylesheet" href="web/iosevka-din-term.css">
<style>
  code, pre { font-family: 'Iosevka DIN Term Web', monospace; }
</style>
```

Select the wide variant with `font-stretch: expanded`. A sample page is [web/demo.html](web/demo.html).

## Building it yourself

Requirements: git, Node.js 16 or later with npm, Python 3 with `fonttools`, `brotli` and `Pillow`.

```bash
./build.sh            # build the fonts, web fonts and preview image
./build.sh --install  # also install into ~/.local/share/fonts
```

On its first run the script downloads Iosevka 34.9.2 into `src/` and installs the build tools (about 600 MB). A build takes a few minutes. The finished fonts are then in `src/dist/IosevkaDINTerm/TTF-Unhinted/`.

To change a character, adjust its variant in `private-build-plans.toml` and run `./build.sh` again.

## License

Like Iosevka, the fonts are licensed under the [SIL Open Font License 1.1](LICENSE.md). Iosevka: © 2015–2026 Renzhi Li (Belleve Invis).

This is not an official DIN product and has no connection to DIN Deutsches Institut für Normung e. V. The name only describes the design's resemblance to DIN 1451.
