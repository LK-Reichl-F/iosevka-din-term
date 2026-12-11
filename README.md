# Iosevka DIN Term

Eine Variante der Programmierschrift [Iosevka](https://github.com/be5invis/Iosevka) im Stil der DIN 1451 Mittelschrift, gemacht für Terminal und Code-Editor.

*A monospaced variant of Iosevka modelled on the German DIN 1451 Mittelschrift, for terminals and code editors.*
**English version of this README: [README.en.md](README.en.md)**

![Vorschau der Schrift](vorschau.png)

## Original-Projekt

Grundlage ist **Iosevka** von Renzhi Li (Belleve Invis):

- Quellcode: https://github.com/be5invis/Iosevka
- Website und Customizer: https://typeof.net/Iosevka/

Dieses Repository enthält nur die eigene Build-Konfiguration ([private-build-plans.toml](private-build-plans.toml)), ein Build-Skript und die daraus gebauten Web-Schriften. Gebaut wird mit Iosevka 34.9.2. Alle Zeichenformen stammen aus Iosevka; hier ist nur ausgewählt, welche der dort angebotenen Varianten verwendet wird.

## Schnitte

- **Breiten:** Normal (schmal, wie Iosevka üblich) und Extended (näher an den Proportionen der DIN-Schrift)
- **Gewichte:** Regular und Bold, jeweils aufrecht und kursiv. Die Kursive ist nur schräggestellt, weil DIN 1451 keine echte Kursive kennt.
- **Monospace:** Alle Zeichen sind gleich breit. Dadurch erscheint die Schrift auch in Auswahldialogen, die nur Monospace-Schriften anzeigen, etwa in KDE Konsole.

## Was an DIN 1451 erinnert

- eckige Punkte auf i, j, Umlauten und Satzzeichen
- „l“ mit kurzem Fuß nach rechts, „t“ mit flachem Haken, „f“ mit Querstrich auf x-Höhe
- „1“ ohne Fuß, „4“ mit kurzem Stamm, „6“ und „9“ mit geradem Schrägstrich, „7“ mit kleiner Serife oben links
- „ß“ in der Sulzbacher Form, „Q“ mit kreuzendem Schwanz, „W“ mit hoher Mittelspitze

## Bewusste Abweichungen von DIN 1451

Iosevka DIN Term ist keine Nachbildung der DIN-Schrift. An einigen Stellen weicht sie absichtlich ab, weil im Terminal und im Code ähnliche Zeichen sicher unterscheidbar sein müssen:

| Zeichen | In DIN 1451 | In Iosevka DIN Term | Grund |
|---|---|---|---|
| 0 | Oval ohne Punkt | Oval mit Punkt | unterscheidbar von „O“ |
| I | schlichter Balken | mit Serifen oben und unten | unterscheidbar von „\|“ und „l“ |
| i, j | ohne Serifen | mit Serife oben links, „i“ zusätzlich mit Fuß | füllen die Zelle einer Monospace-Schrift besser |

Andere Unterschiede ergeben sich aus der Technik:

- **Proportionen:** DIN 1451 ist eine Proportionalschrift. In einer Monospace-Schrift sind „M“ und „W“ schmaler, „i“ und „l“ breiter.
- **Strichstärke:** In DIN 1451 Mittelschrift ist der Strich etwa 1/7 der Versalhöhe dick. Regular ist etwas dünner, Bold etwas kräftiger.
- **Anführungszeichen:** „ “ ‚ ‘ sind in Iosevka geschwungen, in DIN gerade Keile. Iosevka bietet dafür keine Variante an.

Alle Einstellungen stehen mit Kommentaren in [private-build-plans.toml](private-build-plans.toml). Die Variantennamen und cv-Nummern entsprechen denen im [Iosevka-Customizer](https://typeof.net/Iosevka/customizer).

## Installation

**Linux:** Unter [Releases](https://github.com/LK-Reichl-F/iosevka-din-term/releases) die Datei `IosevkaDINTerm-ttf.zip` herunterladen, dann:

```bash
mkdir -p ~/.local/share/fonts/IosevkaDINTerm
unzip IosevkaDINTerm-ttf.zip -d ~/.local/share/fonts/IosevkaDINTerm
fc-cache -f
```

Danach Terminal und Editor ganz beenden und neu starten.

**Windows und macOS:** Die TTF-Dateien aus dem ZIP per Doppelklick installieren.

Die Schrift heißt `Iosevka DIN Term`, die breite Variante `Iosevka DIN Term Extended`. Beispiel für VS Code (`settings.json`):

```json
"editor.fontFamily": "'Iosevka DIN Term Extended', monospace"
```

### VS Code findet die Schrift nicht?

VS Code bringt unter Linux eine eigene fontconfig-Version mit. Hat ein anderes Programm wie Chrome vorher einen Schriften-Cache mit einer neueren Version angelegt, liest VS Code einen veralteten Cache und kennt die neue Schrift nicht. Abhilfe:

```bash
rm -f ~/.cache/fontconfig/*.cache-*
fc-cache -f
```

Danach VS Code ganz beenden und neu starten.

## Webfont

Der Ordner [web/](web/) enthält die Schrift als WOFF2, beschränkt auf lateinische Zeichen (je etwa 90 KB), dazu eine CSS-Datei:

```html
<link rel="stylesheet" href="web/iosevka-din-term.css">
<style>
  code, pre { font-family: 'Iosevka DIN Term Web', monospace; }
</style>
```

Die breite Variante wählt man mit `font-stretch: expanded`. Eine Beispielseite ist [web/demo.html](web/demo.html).

## Selbst bauen

Voraussetzungen: git, Node.js ab Version 16 mit npm, Python 3 mit `fonttools`, `brotli` und `Pillow`.

```bash
./build.sh            # Schriften, Web-Schriften und Vorschaubild erzeugen
./build.sh --install  # zusätzlich nach ~/.local/share/fonts installieren
```

Beim ersten Aufruf lädt das Skript Iosevka 34.9.2 nach `src/` und installiert die Build-Werkzeuge (etwa 600 MB). Ein Build dauert einige Minuten. Die fertigen Schriften liegen danach in `src/dist/IosevkaDINTerm/TTF-Unhinted/`.

Um ein Zeichen zu ändern, die Variante in `private-build-plans.toml` anpassen und `./build.sh` erneut aufrufen.

## Lizenz

Die Schriften stehen wie Iosevka unter der [SIL Open Font License 1.1](LICENSE.md). Iosevka: © 2015–2026 Renzhi Li (Belleve Invis).

Dies ist kein offizielles DIN-Produkt und hat keine Verbindung zum DIN Deutsches Institut für Normung e. V. Der Name beschreibt nur die gestalterische Anlehnung an DIN 1451.
