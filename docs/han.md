# Tigr Sans Han (partial set)

759 simplified Chinese and Japanese characters of software interfaces, composed
from hand-written stroke skeletons. Since v0.16.0 they are part of the upright and
italic Tigr Sans faces (Light to Bold and Semibold Tabular). In the italic faces
they stay upright, as kana and Hangul do. Tigr Sans Mono has none.

This is not a complete Chinese or Japanese font: text outside these 759
characters needs a fallback face such as TigrCJK-SC or TigrCJK-JP, and the two
styles will then show side by side.

![UI phrases at 14, 16, 32 and 64 px](../preview/han/ui.png)

## Source and licence

`data/han` was written by hand for this repository and is MIT, like the rest of
Tigr Sans. No stroke data, decomposition table or outline of another project or
font (cjkvi-ids, Make Me a Hanzi, KanjiVG, AOSP, Noto or any other) was copied
or traced; the character list was also written by hand. The shapes come from the
author's knowledge of how the characters are written.

## Files

| File | Holds |
|---|---|
| `data/han/parts.txt` | `name = stroke ; stroke`: points `x,y` on a 100x100 square, y down; `qx,y` bends the next piece |
| `data/han/chars.txt` | one character a line and its layout; `= name layout` is a shared layout that is not drawn |
| `data/han/phrases.txt` | interface phrases for the preview |
| `tools/han_compose.tg` | composes outline lines; draws previews |

Layouts: `H(a b)` side by side, `V(a b)` top to bottom, `A(a b)` on top of each
other, `name:weight`, `name@x0,y0,x1,y1` (per cent of the box). The stroke width
follows the density of the character (72 units down to 44).

## Building

`tools/build-sans.ps1` runs `han_compose build data/han data/outline/extra_han.txt`,
which writes lines in the syntax of [tigr-sans.md](tigr-sans.md);
`tools/outline_font.tg` then reads the file with the other `extra_*.txt`. The file
is generated and not committed. The other commands are
`han_compose text <face.ttf> <lines.txt> <out.bmp> <px,...>` (also names missing
characters) and `han_compose sheet <face.ttf> data/han <out.bmp> <px> <per row>`.

## Simplified and Japanese forms

Characters with their own code points (设/設, 门/門) have both forms. Where both
languages share a code point there is one drawing, in the simplified Chinese or
common form: 直 置 真 写 步 单 画 角 and the one-dot walking radical 辶. A Japanese
reader may find some of these unusual.

## Left out

Not drawn because the structure was not certain, or not done yet:
属 藏 鼠 离 検 覧 履 観 隠 挿 購 曜 機 幾 既 概 质 演 液 拖 随 降 馈.
This is not a complete list of what interfaces need.

## Quality

Checked by eye at 80-128 px; wrong forms found that way were fixed or removed.
No native reader has reviewed them, and no stroke-by-stroke check against a
reference was made, so errors are to be expected. The joints and curves are
plain (square ends, even width) and several compositions are uneven: narrow
left parts, crowded 器 警 護 態 操. At 32 px and above the text reads well; at
16 px it is usable but light, and at 14 px dense characters blur. Light, Medium,
Semibold and Bold take the same weight change as the rest of the face and were
only spot-checked on interface phrases: in Bold, dense characters fill in below
16 px. Each upright face grows by about 220 KB.

![All characters at 64 px](../preview/han/all-64.png)
![All characters at 32 px](../preview/han/all-32.png)
![All characters at 16 px](../preview/han/all-16.png)
![All characters at 14 px](../preview/han/all-14.png)
