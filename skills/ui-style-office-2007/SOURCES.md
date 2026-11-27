# Sources

Primary source:
- **2007 Microsoft Office System User Interface Design Guidelines — Guidelines for Licensing the 2007 Microsoft Office System User Interface** (Microsoft Corporation, 2006; 119 pages), mirrored at
  <https://aresluna.org/ui-style-guides/Windows%20Office/2007%20Microsoft%20Office%20System%20User%20Interface%20Design%20Guidelines%20(2006).pdf>
- aresluna.org preview plates for the section (`images/ui-style-guides/windows-office/cover, 1–6.avif`): Application Menu (1, 2), collapsed Ribbon groups (3), KeyTips (4), gallery (5), Mini Toolbar + colour gallery (6).

The PDF embeds its screenshots as lossless 1:1 bitmaps; these were extracted with `pdfimages` and pixel-sampled with PIL. Page numbers below are the PDF's printed page numbers.

Legend: **stated** = number or rule given in the guide text · **observed** = sampled/measured from the embedded screenshots · **adapted** = changed for the web.

## Metrics

| Value | Status | Page |
|---|---|---|
| Application Button round, ~36px, upper-left, top half in title bar, drop shadow, glassy gradient, orange hover that fades out, dark-orange pressed | stated | pp. 55–58 |
| QAT ~22px tall, 6–10px from the button, border of dark + light line ("carved"), convex left curve concentric with the button, rounded right end, own gradient | stated | pp. 58–60 |
| Customize QAT arrow: bar over down-arrow, ~5px from QAT, flat, no border; normal/hover/pressed | stated | pp. 61–62 |
| Title bar ~30px, beveled gradient, border line at base, dark outline in restored state, centred "Document – Application", app name blue, monochrome caption buttons | stated | pp. 63–65 |
| Tab background 23px, flat; labels sit low; selected tab rounded top, curved feet into the Ribbon, side highlights, right shadow, gradient continues from Ribbon; four tab states | stated | pp. 65–68 |
| Ribbon ~91px, beveled gradient, ~5px from window sides, drop shadow, rounded corners | stated | pp. 69–70 |
| Groups: carved dark+light border, rounded, same gradient as Ribbon, ~2px apart, 15px flat label strip full width, hover brighter (only that group), fade in/out | stated | pp. 71–74 |
| Dialog Box Launcher ~15×15, lower-right, diagonal-arrow icon, own hover | stated | pp. 26–27, 74 |
| Scrollbar track ~17px, bordered, sunken gradient; thumb ~15px, beveled, four grip lines; arrows flat until the bar is hovered | stated | pp. 74–78 |
| Status bar ≤23px, beveled, left = status, right = view controls, two visibly different halves, one row, text vertically centred | stated | pp. 78–79 |
| Large icons 32×32, small 16×16; three stacked / two distributed / button groups; large labels up to two lines with arrow below; small labels one line | stated | pp. 29–32 |
| Six control states: disabled, normal, hover, pressed, selected, hover-selected | stated | p. 32 |
| ScreenTips: 900ms delay, 20s timeout, 5px below the Ribbon, left-aligned with control, 210 / 318px widths, ≥50px tall, bold name + (shortcut), description 8px indented, "Press F1 for more help." | stated | pp. 115–118 |
| Mini Toolbar ~11px above the pointer; opacity rises as the pointer nears; dismiss at 44px (176px once entered); fade distance 11 → 22 / 44px | stated | pp. 107–111 |
| Application Menu: two panes, recent list right, submenus open after 300ms over the right pane | stated | pp. 11–16 |
| KeyTips on Alt for Application Button, QAT and tabs; tab letter selects; Esc backs out | stated | pp. 80–87 |
| Contextual tab label in title bar, coloured per object, "[Object] Tools", not auto-selected | stated | pp. 89–93 |
| Small controls 22px tall; large-control area ≈66px | observed | p. 17 figure |
| A4 page width 794px, document padding, 14px gap above page | adapted | — |

## Colours

| Value | Status | Source |
|---|---|---|
| Tab strip `#bfdbff` | observed | p. 17 and p. 9 screenshots |
| Ribbon gradient `#dbe6f4 → #cfddef → #c9d9ed → #e7f2ff`, Ribbon outline `#8db2e3` | observed | p. 9 empty-Ribbon screenshot (column samples) |
| Group border `#9ebfdb` / `#9dbddb` + light `#f1f7fd`; label strip `#c1d8f1` | observed | p. 17 |
| Group label + app-name text `#3e6aaa` → used `#2e5c9a` | observed → adapted (contrast 3.7 → 4.6:1) | pp. 17, 100 |
| Tab text `#15428b` | observed (ClearType core ≈ `#142c5a`) | p. 89 |
| Document-name text `#696f79` → used `#4d5560` | observed → adapted | p. 100 |
| Title bar `#dbeafd`/`#cfdff6`/`#e0f1ff` band | observed | p. 9 |
| Workspace gradient `#a0bfe9 … #547cb0 … #6590cb` | observed | p. 9 |
| Hover border `#dbce99`, fill `#fffbdf → #ffe37d/#ffd94d` | observed | p. 117 ScreenTip figure (Watermark button) |
| Pressed `#fcba78/#f79b1b/#f9ab2d`, border `#937d5a` | observed | p. 52 (Customize QAT arrow pressed) |
| Application Button normal/hover/pressed gradients | observed | pp. 56–58 state bitmaps |
| Menu `#fafafa`, icon gutter `#e9eeee`, border `#868686`, separator `#c5c5c5`, heading strip `#dde7ee`, menu text `#00156e` | observed | p. 52 |
| Application Menu frame `#d1e0f5 → #b6c8e0`, right pane `#e8eaed` | observed | preview plate 1 |
| ScreenTip gradient `#fefeff → #e4ecf7 → #cadaf0`, border `#767676`, text `#4c4c4c` | observed | p. 117 |
| Combo border `#abc1de`, rest fill `#eaf2fb`; checkbox inner `#a2acb9`, tick `#4a6b96`; launcher glyph `#668bb4` | observed | pp. 17, 100 |
| Status bar halves | observed (p. 9, p. 79), right half lightened (adapted) for 4.5:1 text |
| Office theme accents `#4f81bd #c0504d #9bbb59 #8064a2 #4bacc6 #f79646`, text 2 `#1f497d`, "Title"/"Heading" styles | convention (default 2007 Office theme, visible in the guide's Word screenshots, e.g. p. 56 Styles gallery) |
| Contextual label colour (green) | approximated — guide shows red Picture Tools and yellow Table Tools (p. 93); a third hue was chosen |
| Caption-button hover colours, dialog frame | approximated — guide shows states only as small figures (p. 65) and does not cover dialogs |

## Fonts

Segoe UI (chrome) and Calibri/Cambria (document) are visible throughout the screenshots. Substitutes: Open Sans (Apache 2.0), Carlito (OFL, Calibri-metric), Caladea (Apache 2.0, Cambria-metric) via Google Fonts.

## Signature traits reproduced (and where they come from)

1. Round glassy Application Button half in the title bar, orange hover / dark-orange pressed — pp. 55–58.
2. Quick Access Toolbar carved around the button with a separate bar-over-arrow customize glyph — pp. 58–62.
3. Flat 23px `#bfdbff` tab strip; selected tab white, rounded, fused into the Ribbon with curved feet — pp. 65–68.
4. 91px rounded, shadowed Ribbon inset from the window sides — pp. 69–70.
5. Carved groups with a flat caption strip at the bottom and a 15px diagonal-arrow launcher — pp. 71–74.
6. Large (32px, label below) and small (16px, three stacked) flat controls with yellow → orange states — pp. 29–32.
7. In-Ribbon gallery with stacked up/down/more arrows and live preview — pp. 94–101.
8. Contextual tab with a coloured "… Tools" label in the title bar — pp. 89–93.
9. Enhanced ScreenTips, KeyTips and the fading Mini Toolbar — pp. 80–87, 107–118.
10. Two-pane Application Menu — pp. 11–16.
11. Two-tone status bar with view buttons and zoom slider; themed scrollbars with grip lines — pp. 74–79.
12. White Word page on the blue gradient workspace — p. 9 and p. 17 screenshots.
