# Sources

Primary source: **iPhone Human Interface Guidelines**, Apple Inc., User Experience, dated 2008-11-21 (118 pages; the first public edition), PDF mirror at
<https://aresluna.org/ui-style-guides/Apple%20iPhone/iPhone%20Human%20Interface%20Guidelines%20(2008).pdf>.
Supporting previews: aresluna.org's "Apple iPhone (early)" gallery images (`/images/ui-style-guides/apple-iphone-early/1–10.avif`), used only to confirm the bar and list rendering.

Page numbers below are the guide's printed page numbers (they match the PDF page index). Figures were extracted at native resolution with `pdfimages` — most are true 320×480 device screenshots, so colours were sampled pixel-exact with Python/PIL.

Legend: **stated** = written in the guide · **measured** = sampled or counted from the guide's embedded screenshots · **adapted** = changed for the web or accessibility.

## Signature traits (what makes it recognisable)

| # | Trait | Where |
|---|---|---|
| 1 | 320×480 portrait screen of stacked bars: 20px status bar, 44px nav bar, 49px tab bar | p. 15 (stated size); Figs 5-1, 6-1…6-10 (bar assets 320×44, 320×49) |
| 2 | Blue-gray glossy navigation bar with a hard gloss step at mid-height, embossed bold white title | Fig 6-3/6-6 (p. 63–64), sampled |
| 3 | Bordered bar buttons (Cancel, Edit, Save) and the arrow-shaped back button; blue Done/Save variant | pp. 63–64 ("bordered style"), Table 10-2 p. 108 |
| 4 | Black tab bar, equal-width tabs, selected tab lightens and its glyph turns glossy blue; red badge oval | p. 66, Fig 6-10 |
| 5 | Grouped tables: white rounded groups inset on the blue pinstripe background, letterpressed headers/footers | p. 78 (stated "blue-striped"), Figs 8-6, 8-9, 5-2 |
| 6 | Plain tables: edge-to-edge white rows, gradient gray-blue section headers, index on the right | Figs 8-2, 8-3, 8-4 (pp. 80–82) |
| 7 | Disclosure chevron, detail disclosure button, checkmark for the selected option, delete control | p. 84, Figs 8-7, 8-8 |
| 8 | ON/OFF switch: blue ON, white OFF, sliding knob | p. 85–86, Fig 8-9 |
| 9 | Alerts: translucent navy glass with curved shine; light button right, dark left | pp. 72–73, Figs 7-1, 7-2 |
| 10 | Action sheets: glass slab with fat glossy buttons, red destructive at top, dark Cancel last | pp. 73–75, Figs 7-3, 7-4 |
| 11 | Segmented controls, picker wheels with translucent selection bar, rounded-rect buttons, search bar | Ch. 9 Figs 9-2, 9-7, 9-9, 9-10, 9-11 (pp. 89–104) |
| 12 | Helvetica, bold for everything tappable; 44×44px hit regions | pp. 38, 64, 65, 66, 94, 100 |

## Values

| Value | Status | Source |
|---|---|---|
| Screen 320×480 px | stated | p. 15 |
| Hit region 44×44 px; ≤ 5 toolbar items and tabs | stated | pp. 38, 65, 66, 100 |
| Status bar styles: gray (default), opaque black, translucent black alpha 0.5 | stated | p. 62 |
| Status bar 20px; gray gradient `#edf5f7 → #bdc5c9`, top `#dae1e4`, bottom rule `#5c6368` | measured | Fig 6-3 screenshot (e-063) |
| Nav bar 44px; `#b0bccd → #889bb3 │ #8195af → #6d84a2`, top highlight `#cdd5df`, bottom rule `#2d3642` | measured | 320×44 asset on p. 63 |
| Bordered button 30px tall, r ≈ 5px; `#8ea4c1 → #5877a2 │ #476999 → #4a6c9b`; border `#30363e`/`#375073` | measured | Figs 6-4/6-6 (Cancel) |
| Done/Save: `#7b9eea → #376fe0 │ #2260dd → #2463de`, border `#1947b2` | measured | Fig 6-6 (Save) |
| Controls in nav bars must use the bordered style; keep the system font | stated | p. 64 |
| Toolbar plain vs bordered, never mixed | stated | p. 65 |
| Tab bar 49px; `#494949 → #353535 │ #252525`; selected tab lighter, black background tabs | stated (black, lightens) / measured (values) | p. 66, 320×49 asset |
| Badge: red oval, white text, near upper right of the tab | stated | p. 66 |
| Pinstripes `#c5ccd4` with 2px `#cbd2da` stripes, 7px period | measured | Figs 8-6, 8-9 |
| Group border `#a9abae`–`#abaeb2`, separator `#aaaaaa`, inset 10px, radius ≈ 9px, row 44px | measured | Figs 5-2, 8-9 |
| Group header/footer ink ≈ `#4c566c` with white shadow | measured | Fig 8-9 footer text |
| Value blue `#324f85`; rounded-rect button ink `#516691`, border `#aaadb0` | measured | Figs 8-7, 9-9 |
| Plain separator `#e0e0e0`; section header `#90a0aa → #b7c0c8`, top `#a7b3bb`, bottom `#999fa3` | measured | Figs 8-2, 8-4, 9-10 |
| Row tap highlight `#5f98db → #3869d2`; detail text blue ≈ `#2f55c2` | measured | Fig 6-9 (Voicemail) |
| Switch 94×27; ON `#2858aa → #3978e0 │ #5695f2 → #70aafc`; OFF `#b5b5b5 → #fff` | measured | Fig 8-9 |
| Segmented control 44px; off `#fcfcfc → #c8c8c8`; selected = ON blue | measured | Fig 9-11 |
| Action sheet: `#9fa5ad` gloss fading to `#515762` over 22px; white buttons `#fefefe → #cfd0d2 │ #b9babd → #bdbfc2`, border `#2c2f34`, 46px, 7px gaps | measured | Figs 7-3, 7-4 |
| Destructive red `#e2858b → #c9454c │ #b50e18 → #cd2115` | measured (de-tinted; the figure is translucent over yellow) | Fig 7-4 |
| Default action-sheet background "blue", coordinates with bars; translucent black for black bars | stated | p. 73 |
| Alert glass ≈ `#152754` at ~86% opacity, 2px light rim, radius ≈ 10px; button tops `#d6d9df`/`#8791a5` | measured | Figs 7-1, 7-2 |
| Alert button order and colour rules; no "Error" titles | stated | p. 72 |
| Destructive button red and at the top; Cancel at the bottom | stated | pp. 73–74 |
| Green big button `#9ccf94 → #1ca326`-ish gloss | measured | Fig 6-9 (Call Back) |
| App icon 57×57, system adds rounded corners and shine; settings icon 29×29; launch image 320×480 | stated | pp. 111–113 |
| Type sizes (20 / 17 / 14 / 12 / 10 px) | measured | cap heights in the 320×480 figures |
| Arimo as Helvetica substitute | adapted | free, metric-compatible with Arial |
| `--iph-sub` `#707070` (sampled `#7f7f7f`), `--iph-error` `#9e0f08`, inline error text, focus ring | adapted | WCAG AA; the guide has no inline-error pattern |
| Handset bezel around the screen on desktop | adapted | presentation only |

© 2008 Apple Inc. All wording in this skill is paraphrased. iPhone and iPod touch are trademarks of Apple Inc.; this skill is not affiliated with or endorsed by Apple.
