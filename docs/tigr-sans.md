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
| Latin letters TigrUI lacks (European, Turkic, Pinyin, African), combining marks, punctuation, currency, superscripts | `data/outline/extra_latin.txt`, `compose_extra_latin.txt` |
| Thai (U+0E01-0E5B, U+25CC and the positioned forms U+F700-F71A) | `data/outline/extra_thai.txt` |
| Hiragana, Katakana, Japanese punctuation | `data/outline/extra_kana.txt` |
| Armenian | `data/outline/extra_armenian.txt` |
| Georgian Mkhedruli | `data/outline/extra_georgian.txt` |
| Hangul, icons, everything else | unchanged from `fonts/app/TigrUI-*.ttf` |

The build reads every `data/outline/extra_*.txt` and `compose*.txt`. A character that
TigrUI has keeps its glyph, advance and kerning; one it lacks is appended as a new
glyph (without kerning). TigrUI's character map has no U+03BC (μ); Tigr Sans adds it,
pointing at the glyph of the micro sign U+00B5. U+0400, U+040D, U+0450 and U+045D are
in neither face and come from the application's fallback. The Cyrillic small letters
are drawn wide because TigrUI gives most of them the advances of the capitals.

Semibold and Bold are the same drawings with every edge pushed outwards. The tilde
and the accent beside a Greek capital stop at 12 units so their gaps stay open; dense
letters take only a share of the weight (`G`). Thai is drawn thinner than Latin (edges
moved 8 units in, marks 4, plus three quarters of the weight growth) so its loops stay open.
Ink that would not fit its advance (`w`, `ŵ`) is condensed. The accent of Ή and Ί
hangs left of the advance.

## Thai and combining marks

Tigr Sans has no GPOS. Thai marks have no advance and are drawn back over the
consonant; DaoMaiUI substitutes the U+F700-F71A forms for tall consonants, stacked
tones and lower vowels. A renderer that does neither shows tones high and marks of
tall consonants touching the ascender. The Latin combining marks U+0300-0331 are
placed for a lower-case letter of average width: over a capital they collide, and on
`i` or `l` they sit off centre. U+030D-030E, 0310, 0312-031A, 031C-0322, 032A-032C and
032E-032F (phonetic notation) are not drawn. No Thai reader has reviewed the letters.

## Licence

Tigr Sans is MIT ([LICENSE](../LICENSE)): the outlines in `data/outline` and the
shapes inherited from TigrUI are drawn in this repository. Advances and side
bearings follow Segoe UI's measurements (`src/fit.tg`); no outline is taken from it.
The OFL (Noto, Selawik, Lato and others) and Lucide parts of other packages are not
in these files. The application package (`app-fonts.zip`) carries them as
`fonts/sans/` next to those parts; `NOTICE-package.txt` in it lists each licence.

## Editing a letter

Each line is `<character> <commands>`: `M x y`, `L x y`, `C x1 y1 x2 y2 x y`,
`Z`, `O cx cy rx ry` (ellipse), `X cx cy rx ry` (elliptical counter), `H` (the
next contour is a counter), `U name dx dy` (include another drawing). Units are
1000 per em, y up, x-height 500, capitals 700. A name is the character itself,
`uniXXXX` for a code point, or a word for a part; a name belongs to one file.

More commands:

| Command | Draws |
|---|---|
| `G n` | this glyph takes `n` per cent of the weight growth |
| `W n` (first) | advance `n`; x positions are kept as written (no centring or condensing) |
| `S w M ... E` | the path as a stroke `w` wide with flat ends; ending in `Z` it is a ring |
| `P cx cy ro ri` | a round loop; its counter shrinks less in the heavier weights |
| `F name x` | `name` mirrored about the vertical line at `x` |
| `R name x y` | `name` turned half a circle about `(x, y)` |
| `V name dx dy pct` | `name` scaled to `pct` per cent, then moved, slightly emboldened |

Without `W`, a new character takes the advance of the letter it starts from (`U x`
first, or the base of a composed letter) and is centred like it.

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
![Added Latin letters and signs, drawn by DaoMaiUI](../preview/sans/extra-latin.png)
![Thai, drawn by DaoMaiUI](../preview/sans/thai.png)
![Before (left) and after the small-size polish](../preview/sans/polish.png)
