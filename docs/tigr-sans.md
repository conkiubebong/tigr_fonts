# Tigr Sans

Scalable faces (Regular, Semibold, Bold) whose letters are drawn as closed Bezier
outlines, so they stay clean at any size.

```powershell
.\tools\build-sans.ps1      # writes fonts\sans\TigrSans-{Regular,Semibold,Bold}.ttf
```

## What is drawn

| Part | Source |
|---|---|
| Latin capitals, small letters, figures, punctuation | `data/outline/latin.txt`, `latin2.txt` |
| Accented Latin and Vietnamese | composed by `data/outline/compose.txt` |
| Modern Greek, Cyrillic (Russian, Ukrainian, Bulgarian, Serbian, Macedonian) | `data/outline/greek.txt`, `cyrillic.txt`, `compose_greek_cyrillic.txt` |
| Hangul, icons, everything else | unchanged from `fonts/app/TigrUI-*.ttf` |

TigrUI's character map has no U+03BC (μ); Tigr Sans adds it, pointing at the glyph
of the micro sign U+00B5. U+0400, U+040D, U+0450 and U+045D are in neither face and
come from the application's fallback. The Cyrillic small letters are drawn wide
because TigrUI gives most of them the advances of the capitals.

Advances, kerning and the rest of the character map are those of TigrUI, so measured
widths do not change. Semibold and Bold are the same drawings with every edge pushed
outwards. Ink that would not fit its advance (`w`, `ŵ`) is condensed.

## Licence

Tigr Sans is MIT ([LICENSE](../LICENSE)): the outlines in `data/outline` and the
shapes inherited from TigrUI are drawn in this repository. Advances and side
bearings follow Segoe UI's measurements (`src/fit.tg`); no outline is taken from it.
The OFL (Noto, Selawik, Lato and others) and Lucide parts of other packages are not
in these files.

## Editing a letter

Each line is `<character> <commands>`: `M x y`, `L x y`, `C x1 y1 x2 y2 x y`,
`Z`, `O cx cy rx ry` (ellipse), `X cx cy rx ry` (elliptical counter), `H` (the
next contour is a counter), `U name dx dy` (include another drawing). Units are
1000 per em, y up, x-height 500, capitals 700.

## Limits

The design follows the proportions of humanist interface faces; no outline is
traced from another font. It has no hinting instructions: the renderer's own
grid fitting applies at small sizes, and stacked Vietnamese accents are still
light below 12 px. No native-speaker review has been done.

![Glyphs](../preview/sans/glyphs.png)
![Segoe UI, TigrUI, Tigr Sans](../preview/sans/compare.png)
![Greek](../preview/sans/greek-glyphs.png)
![Cyrillic](../preview/sans/cyrillic-glyphs.png)
![Greek and Cyrillic text, Regular, Semibold and Bold](../preview/sans/greek-cyrillic-text.png)
