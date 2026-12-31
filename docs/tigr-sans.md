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
| Greek, Cyrillic, Hangul, icons, everything else | unchanged from `fonts/app/TigrUI-*.ttf` |

Advances, kerning and the character map are those of TigrUI, so measured widths do
not change. Semibold and Bold are the same drawings with every edge pushed
outwards. Ink that would not fit its advance (`w`, `ŵ`) is condensed.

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
