# Sources

All three documents are archived by Marcin Wichary at aresluna.org.

| Key | Document | Link |
|---|---|---|
| **HIG8** (primary) | *Mac OS 8 Human Interface Guidelines*, Apple Developer Note, 9/2/1997, 142 pp. PDF page numbers = printed page numbers. Figures are embedded as native 72-dpi screen bitmaps, so colours and pixel structure can be read exactly. | https://aresluna.org/ui-style-guides/Apple%20historic/Mac%20OS%208%20Human%20Interface%20Guidelines%20(1997).pdf |
| **WWDC96** | *Human Interface Guidelines for Mac OS 8*, WWDC Release (draft), May 1996, 33 pp. This is the earlier "Copland" draft; its visuals differ and were used only for text rules. | https://aresluna.org/ui-style-guides/Apple%20historic/Human%20Interface%20Guidelines%20for%20Mac%20OS%208%20(WWDC%20Release,%201996).pdf |
| **HIG92** (secondary) | *Macintosh Human Interface Guidelines*, Addison-Wesley, 1992. HIG8 says it extends this book. Used for voice, copy and general principles. PDF page = printed page + 24. | https://aresluna.org/ui-style-guides/Apple%20historic/Macintosh%20Human%20Interface%20Guidelines%20(1992).pdf |

**Method.** Text came from `pdftotext`; HIG8 has a text layer, so no OCR was needed. Figure bitmaps were pulled losslessly with `pdfimages -png` and read pixel by pixel (exact hex, column and row cross-sections). Pages were also rendered with `pdftoppm` to see each figure in context.

- **S = stated** in the guide text.
- **O = observed** in the guide's screenshots.
- **A = approximation** or web adaptation, not from the guide.

## Typography

| Value | Kind | Source |
|---|---|---|
| Default system font is Charcoal; Chicago is its metric basis; lay out with Chicago 12 | S | HIG8 p.17, p.69 |
| Chicago 12 line = 16px; static text fields 16px tall | S | HIG8 p.70, p.84 |
| Small system font laid out on Geneva 10; emphasized small font for headings and group-box titles | S | HIG8 p.69 |
| Big system font replaces Chicago 12; small replaces Geneva 10/9; stop using Geneva 9 | S | WWDC96 pp.31–32 |
| Alert headline in the bold system font, narrative in the plain small font | S | HIG8 p.61 |
| 12pt Chicago: standard glyph has 2px left side-bearing; align on a capital "M" | S | HIG8 p.70 |
| Web substitutes: Chivo 700 (Google Fonts, OFL) for Charcoal; Geneva/Verdana system stack for the small font; Pixelify Sans as an optional display font | A | Picked by rendering candidates side by side against the HIG8 p.91 menu bar figure |
| `--scale: 1.25` (12px → 15px) | A | for modern pixel densities |

## Colour

All hex values below are **O**. They are exact pixel values from HIG8 figure bitmaps, not estimates. Default accent "lavender" for the focus ring is **S** (HIG8 p.66).

| Token | Hex | Where it was read |
|---|---|---|
| surface `#DDDDDD` | DDDDDD | dialog/menu/button face: Fig 2-3 (p.23), Fig 4-1 (p.91), Fig 3-5 (p.62) |
| pane `#EEEEEE` | EEEEEE | tab pane and group-box background, Fig 2-32 (p.44); empty scroll track, Fig 5-1 (p.100) |
| frame `#CCCCCC` | CCCCCC | window frame and title bar, Fig 5-1; inactive tab, Fig 2-32 |
| `#999999` | 999999 | inner frame shadow (Fig 5-1); menu bar bottom shade (Fig 4-1) |
| `#888888` | 888888 | etched separators (Fig 2-42 p.50), group boxes (Fig 2-32), edit-text outer edge (Fig 2-28 p.41), disabled menu text (Fig 4-1) |
| `#777777` | 777777 | title-bar pinstripe dark line (Fig 5-1); push-button bottom shadow (Fig 2-3) |
| `#AAAAAA` | AAAAAA | push-button lower bevel (Fig 2-3); scroll track (Fig 2-26 p.40) |
| `#666666` | 666666 | pressed push-button face; inactive window title text (Fig 2-3, Fig 5-1) |
| `#555555` | 555555 | inactive window outline (Fig 5-1) |
| `#222222` | 222222 | close-box outline (Fig 5-1); menu drop shadow (Fig 4-1) |
| focus `#6666CC` | 6666CC | 2px ring, Fig 3-11 (p.66), Fig 2-32 (p.44) |
| highlight `#333399` | 333399 | open menu title and highlighted item, Fig 4-1 |
| `#CCCCFF` | CCCCFF | light lavender tint, Fig 2-32 |
| progress ramp `#4948A9 #7E7DD6 #ADACFF #D7D7FF #F1F1F1 #0E0C68`, track `#C7C7C7` | — | Fig 2-45 (p.52), vertical cross-section |
| alert `#FF6666` stripes, `#FFCCCC` frame, `#FF9999` edge | — | movable alert, Fig 3-5/3-6 (p.62); red highlights stated on p.61 (S) |
| scroll box lavender `#9999FF / #CCCCFF / #6666CC / #333399` | A | The guide's scroll-bar figure uses a green accent (`#33CC66 #66FF99 #006633 #339966`, Fig 2-26). The same light/face/grip/shadow structure was mapped onto the lavender ramp. |
| `--desktop #5B6B94` | A | Not in the guide; chosen for AA contrast with white text. |
| `--text-dim #555555` for secondary text | A | `#666` on `#DDD` is only 4.2:1, so the tokens use `#555`. |

### Pixel structures (O)

- **Active window frame**, outside → in (Fig 5-1): `#000`, `#FFF`, `#CCC`, `#CCC`, `#999`, `#000` content line. The order is mirrored on the right and bottom, which makes the frame raised and the content recessed. There is a 1px black drop shadow right and bottom.
- **Title bar** (Fig 5-1, column through the stripes): white bevel, 2px `#CCC`, then **6 pairs of `#FFF`/`#777` 1px lines** (12px), 4px `#CCC`, `#999`, black. That is 19px between the frame bevel and the content line, which matches the stated minimum of 19px (S, p.103). The tokens use 7 pairs at 1.25×.
- **Inactive window** (Fig 5-1): `#555` outline, flat `#DDD` title bar, no stripes, `#666` title.
- **Close box** (Fig 5-1): 11px, `#222` outline, interior shading from `#999` to `#CCC`, `#888` etched edge outside.
- **Push button** (Fig 2-3): black outline, rounded corners (≈3–4px radius), `#DDD` face, 2px white top highlight, `#AAA`,`#AAA`,`#777` bottom shadow. Pressed: `#666` face, `#444`/`#555` top, `#777`/`#888` bottom, white label. Disabled: `#888` outline and label, flat.
- **Default ring** (Fig 2-3): black outer line with grey (`#DDD`/`#AAA`) inside, wrapping the button.
- **Edit text frame** (Fig 2-28): `#888` top-left outer line, `#FFF` bottom-right outer line, black 1px line, white fill, 22px tall.
- **Checkbox** (Fig 2-8 p.28): black outline, white top-left bevel, `#DDD` face, `#888` bottom-right; the check mark overshoots the top-right corner. Pressed: darker `#777` face.
- **Radio** (Fig 2-5 p.25): shaded sphere with a pixel-stepped black ring. Selected = recessed and dark with a black dot. *In the figure the "On"/"Off" row labels appear swapped compared with the text (p.24 says the dot means on).*
- **Menu bar** (Fig 4-1): 20px tall: `#FFF` top line, `#DDD` fill, `#999` shade, black bottom line.
- **Menu** (Fig 4-1): black outline, white inner left edge, `#999` inner right edge, `#222` 1px shadow; item pitch ≈16px; separators `#888` + `#FFF`.
- **Scroll bar** (Fig 2-26, Fig 5-1): 16px including lines. Arrow buttons are `#DDD` with a white highlight and `#AAA` shadow. The track is `#AAA` with a `#777`/`#888` inner top shadow.
- **Tabs** (Fig 2-32): slanted sides with rounded tops. Inactive tab `#CCC`; the selected tab is `#EEE` and merges into the `#EEE` pane, whose top edge is black then `#CCC`/`#FFF`.
- **Group box** (Fig 2-32): `#888` line plus a `#FFF` line (etched), on `#EEE`.

## Layout & sizes

| Value | Kind | Source |
|---|---|---|
| ≥4px between clickable items; 6px preferred for focus rings; ≥4px to the window edge (utility windows 1px) | S | HIG8 p.71 |
| 16px between groups of controls (14px from a Geneva-10 baseline) | S | HIG8 p.71 |
| Push button 20px tall; OK/Cancel 58×20; ≥8px text inset each side; default ring outset 3px and not counted | S | HIG8 pp.72–73 |
| Buttons 10px apart stacked, 12px apart side by side, 12px from the dialog edge | S | HIG8 p.74 |
| Bevel buttons ≥12px apart; title 6px below | S | HIG8 pp.74–75 |
| Bevel widths: small 2px, medium 3px, large 4px | S | HIG8 p.29 |
| Checkbox/radio 12×12, 5px to label, bottom 2px below baseline, control height 18px, ≥12px apart horizontally | S | HIG8 pp.75–76 |
| Pop-up 20px tall (18 with small font), 6px apart vertically, 4px to a paired field | S | HIG8 pp.78–79 |
| Group box: 2px border (white + dark grey), 10px sides/bottom, 12px top, 10px/12px to neighbours, ≥3px around the title | S | HIG8 pp.80–82 |
| Edit text 22px (20 when aligned with a pop-up), 6px apart | S | HIG8 pp.82–83 |
| Progress bar 12px tall | S | HIG8 p.83 |
| Disclosure triangle 5px to its text | S | HIG8 p.84 |
| Static text 16px tall, 5px to its item, 6px from baseline to the next item | S | HIG8 pp.84–85 |
| List box title baseline 6px above the list | S | HIG8 p.86 |
| Help button 20×21 bevel button, bottom-left of the dialog | S | HIG8 p.86 |
| Title bar ≥19px; tool palette buttons 22×22 for 16px icons | S | HIG8 p.103 |
| Grid-menu cells ≥8px, icon cells 18px, bevel between cells 3px | S | WWDC96 p.25 |
| Keyboard-activated button flash: 8 ticks ≈ ⅛ s | S | HIG8 p.22 |
| Focus ring lavender, one at a time | S | HIG8 p.66 |
| List box frame 2px; edit text frame 2px; image well 2px recessed with a white fill; separator 2px etched | S | HIG8 pp.39, 41, 47, 50 |
| Primary group box 2px etched; secondary 1px | S | HIG8 p.47 |
| Menu bar: beveled edges, anti-aliased corners, etched dividers | S | HIG8 p.91 |
| Accent colour applies to scroll indicators, progress, sliders and focus rings | S | HIG8 p.100 |
| Inactive windows: flat light grey frame; active window darker with colour | S | HIG8 p.99 |
| Menu bar 20px, menu item 16px, scroll bar 16px, button radius ≈4px | O | Fig 4-1, Fig 5-1, Fig 2-3 |
| Section spacing 40px, max width 1040px, `--scale` 1.25 | A | web adaptation |

## Behaviour, voice & copy

| Rule | Kind | Source |
|---|---|---|
| Default button = most likely action; consider Cancel as default when destructive; Return/Enter activates it; Esc and ⌘-period map to Cancel | S | HIG8 pp.22–23 |
| Radio groups of 2 to ~7, never dynamic; radios never start an action | S | HIG8 p.24 |
| Avoid negatively worded checkboxes | S | HIG8 p.28 |
| Don't use scroll bars as sliders | S | HIG8 pp.35, 40 |
| Alerts: icon, text, buttons only (≤4 buttons); note/caution/stop levels and their button sets; prefer movable alerts | S | HIG8 pp.60–64 |
| Drop the ellipsis from the title of the window a command opens | S | HIG8 p.64 |
| Contextual menus never contain commands missing from the menu bar; no default item | S | HIG8 pp.93–95 |
| Preferences at the bottom of the Edit menu; Help menu last | S | HIG8 pp.91–92 |
| Appearance can change, layout must not | S | HIG8 p.16 |
| Button names are verbs, 1 word ideally, ≤3 words, title case | S | HIG92 p.206 (PDF p.230) |
| Ellipsis only when the command needs more information | S | HIG92 p.67 (PDF p.91) |
| Caps/lowercase for labels; consistent menu titles | S | HIG92 pp.309–310 (PDF pp.333–334) |
| Alert messages: say what went wrong, why, and what to do, in the user's vocabulary; descriptive, not evaluative | S | HIG92 pp.310–311 (PDF pp.334–335) |
| Colon rules for lists and labels; "click", not "click on" | S | HIG92 pp.308, 312 |
| Design principles (direct manipulation, see-and-point, consistency, user control, feedback, forgiveness, perceived stability, aesthetic integrity, modelessness) | S | HIG92 pp.5–12 |

## Could not be determined from the sources

- **Exact Charcoal glyph metrics.** The guide shows Charcoal only in bitmaps. Chivo is a visual approximation, not a metric match.
- **Pinstripe count at other title-bar heights.** Only the standard 19px bar is shown (6 pairs). 7 pairs at 1.25× is an extrapolation.
- **The lavender scroll-box colours.** Every scroll-bar figure uses the green accent, so the lavender values are mapped from the lavender ramp.
- **Indeterminate progress stripe geometry and its animation** were not reproduced.
- **Exact push-button corner radius.** It is drawn as stepped pixels (≈3–4px), so 4px is the web approximation.
- **Desktop pattern / page background colour.** Not covered by the guide.
- **Menu-bar corner radius.** Stated as "anti-aliased corners" without a number. 6px was estimated from Fig 4-1.
