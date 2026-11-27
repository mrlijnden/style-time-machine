# Sources

Primary source: **The Gear UI Design Guidelines**, draft D21A, dated 8 May 2015, Samsung Electronics (62 pages). PDF mirror on aresluna.org:
<https://aresluna.org/ui-style-guides/Samsung/The%20Gear%20UI%20Design%20Guidelines%20(draft,%202015).pdf>
Preview images: `https://aresluna.org/images/ui-style-guides/samsung-gear/1–5.avif` (switches, stacked-cards diagram, watch-face icon grid, rectangular Gear "Call menu", round flight-mode pop-up).

Page numbers below are the printed numbers, which match the PDF page index. All wording in this skill is paraphrased. Samsung, Gear and Tizen are trademarks of their owners; this skill is not affiliated with or endorsed by Samsung.

Legend: **stated** = written in the guide text or tables. **measured** = sampled with PIL from pages rendered at 220 dpi (`pdftoppm`). **approx.** = estimated by eye from the figures. **adapted** = a web addition.

## Signature traits and where they come from

| # | Trait | Page / figure |
|---|---|---|
| 1 | 360×360 px round screen, 1:1 ratio, 305 ppi | p. 34 table (stated) |
| 2 | Rotating bezel as input: scrolls lists, flips pages, changes values; 24 steps of 15° | pp. 7, 20–23 (stated) |
| 3 | List type: the row in focus sits mid-screen, larger, inside a capsule; the others shrink | p. 8 text + figure; p. 50 "Basic ListView" (stated/measured) |
| 4 | Arc-shaped circular scroll bar on the right rim, shown while scrolling | pp. 8–9, 43 "Circular scroll bar", "Scroll bar for vertical scrolling" |
| 5 | Text-only centred title that scrolls with the content | pp. 40–41 (stated) |
| 6 | Single bottom arc button (footer) | p. 40 "Page structure", p. 47 "Single button at the bottom", p. 58 (one button on Next Gear) |
| 7 | Visual cue on the right edge → Circular More Menu (big white centre disc, side discs, curved label); bottom cue for Apps on Home screens | p. 49 |
| 8 | Pop-ups with lens-shaped ✕ / ✓ panels on both sides; info pop-up with bottom ✓; toast ≤3 lines; graphic toast ≤2 lines; 2 s | pp. 44–45 |
| 9 | Circular page indicator dots on the top arc; circular slider; rim progress with a % pill | pp. 42–43, 45, 53 |
| 10 | Green disc checkbox / radio dot / switch (bar = on, ring = off) | pp. 50, 52, 55 |
| 11 | Pickers: black screen, rim ticks, orange marker, large light numerals, "Set" arc | p. 56 |
| 12 | GridView centre thumbnail 202×202, edge 164×164 | p. 52 (stated) |

## Colours

| Value | Status | Source |
|---|---|---|
| Point `#0096ff`, background `#000000`, button normal `#002d4c`, pressed `#004a80`, list focus pressed `#0096ff`, white text | stated | p. 26 "Blue / Dark" swatch table |
| Light theme: point `#368cc9`, background `#fafafa`, button `#5eb0d5`, pressed `#aad5e5` | stated | p. 26 "Blue / Light" |
| Group index `255:144:0` (`#ff9000`), sub-text `0:150:255`, pop-up title `0:150:255`, no-item at 60% white, list text `51:51:51` on light | stated | pp. 29–30 font tables |
| Screen glow `#0a3a52 → #03263a → #01131d → #00070b` | measured | p. 50 ListView figures (centre `#0c3a53`/`#032433`, rim `#00090e`) |
| Focus capsule ≈ `rgba(120,175,210,.13)` | measured | p. 50 (`#0a2430` capsule over `#000f15`) |
| Dimmed list row `#738087` → token `#8a979e` (lightened for contrast) | measured/adapted | p. 50 "List 02" |
| Lens buttons `#03395a` (samples `#043c5d`, `#003d62`) | measured | p. 45 confirmation pop-up |
| Green `#74be10`, small/unfocused `#467915` | measured | p. 50 checkbox figures |
| Picker marker `#f97b2f` | measured | p. 56 date/number picker |
| Rim progress track `#00243d`, % pill `#00243c` | measured | p. 45 progress pop-up |
| Switch off disc `#56636b` | approx. | p. 55 |
| More-menu side discs `#4a4864` | approx. | p. 49 |
| Error colour = guide orange `#ff9000` | adapted | the guide does not define form errors |

Note: the p. 29 table gives the group index colour as orange, but the Next Gear ListView figure on p. 50 draws "Available device" in blue between hairlines. The kit follows the figure by default and keeps the stated orange as `.gear-group-index--orange`.

## Typography

| Value | Status | Source |
|---|---|---|
| System face Samsung Condensed (Regular/Medium/Bold); Samsung Sans; SamsungNeoNum3L/3T numerals | stated | p. 28 |
| Sizes Tiny 24, Small 28, Medium 32, Large 36 (Next Gear) | stated | p. 29 |
| Title 30 Medium; list 1-line 36 Light; sub 24 Light; button 32 Light; body 32 Light; pop-up title 32 Medium; toast 32 Regular; no-item 24 centred | stated | p. 29 table |
| Substitute Open Sans at `font-stretch: 80%` | adapted | chosen by matching glyph widths against p. 45/50 figures |

## Metrics

| Value | Status | Source |
|---|---|---|
| List item height 130 px | stated | p. 50 |
| Focus capsule ≈108 px tall, 4 px from the rim | measured | p. 50 |
| Title baseline area ≈56–90 px from the top | measured | p. 50 |
| Bottom arc button ≈86 px tall, convex top | measured | pp. 47, 56 |
| Lens buttons ≈64 px deep at mid-height | measured | p. 44 |
| Toast 2 s, ≤3 lines; graphic ≤2 lines | stated | p. 45 |
| Bezel 24 × 15° | stated | p. 22 |
| Max one bottom button on Next Gear; button text ≤ two 10-character words | stated | p. 58 |
| Option-group gap 28 px | adapted | the guide gives no value |

## Behaviour

| Rule | Source |
|---|---|
| Back = swipe down from the top edge, Back key, or turning the bezel counter-clockwise; back from the main page closes the app with no confirmation | pp. 17, 59 |
| One rotary-controlled element per screen; navigate in one direction only | p. 20 |
| Use page indicators instead of tabs on Next Gear | p. 42 |
| Whole rows tappable for radios and checkboxes | p. 53 |
| Writing rules (reduced grammar, positive, no "Sorry", On/Off, short forms, no commas, digits) | pp. 31–33 |
