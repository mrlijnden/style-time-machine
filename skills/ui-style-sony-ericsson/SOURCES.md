# Sources

Primary source: **Sony Ericsson UI Rulebook** (Sony Ericsson Mobile Communications; document dated October 2008, PDF produced June 2009; 47 pages; for phones supporting Java Platform 8 and onwards). Mirror:
<https://aresluna.org/ui-style-guides/Sony%20Ericsson/Sony%20Ericsson%20UI%20Rulebook%20(2009).pdf>

Preview images: `https://aresluna.org/images/ui-style-guides/sony-ericsson/{cover,1,2,3,4}.avif`.

The PDF's body text uses a shifted font encoding; it was decoded locally (`pdftotext -layout` + a character-offset map) before reading. Screenshots were extracted with `pdfimages` (each handset render is ~148×296 px, the screen inside it ~120×160 px, i.e. the 240×320 screen at 0.5×) and sampled with PIL. Page numbers below are the printed page numbers (they match the PDF page index).

All wording in the skill is paraphrased. Sony Ericsson, Walkman and Cyber-shot are trademarks of their owners; this skill is not affiliated with or endorsed by them.

Legend: **stated** = written in the Rulebook. **observed** = measured or sampled from the Rulebook's screenshots. **adapted** = changed for the web (scale, contrast, input methods).

## Structure and metrics

| Value | Status | Page / figure |
|---|---|---|
| Display = status bar / content area / soft key area; indicators are system-only | stated | p. 4 |
| QVGA 240×320 portrait; 2.0–2.8″ panels | stated | p. 6 (+ G705/C905 dimension figure) |
| Font sizes: 18 Regular (LSK, RSK, secondary row); 20 Bold / 20 Regular (MSK, titles, main list) | stated | p. 6 |
| Rendered at 1.5× = 360×480 CSS px; type 24/21/18/17 px | adapted | — |
| Status bar ≈20, title ≈31, soft key bar ≈27, list row ≈28–29, two-row item ≈45 native px | observed | pp. 22–25 (Contacts, Organiser, Alarms, Sounds & alerts screens) |
| Up to 6 Option-menu items without scrolling; item-specific first, irreversible last | stated | pp. 22–23 |
| Single-row, two-row, two-row expanding, radio, multi-selection and grid lists | stated + observed | pp. 24–25 |
| Icon tabs above the title; active tab white | observed | p. 25 ("Sounds & alerts"), p. 41 |
| Highlight loops; initial highlight on the topmost item; scroll bar when content overflows | stated | p. 40 |
| Grid navigation (wrap by row; loop by column); tab navigation with left/right | stated | p. 41 |
| 3×4 icon main menu with the focused item's name in the title bar | observed on period handsets; not drawn in the Rulebook — added per brief as a recognisable trait | — |

## Colours (sampled)

| Value | Status | Page / figure |
|---|---|---|
| Highlight gel: top `#c8f080`/`#baed6c`, middle `#abe84c`, lower `#59b014`–`#72ce2f`, bottom `#7dd243`, edge `#579b2c` | observed | p. 24 Organiser "File manager" (img 427) |
| Highlight ink `#034100`–`#0a4300` | observed | p. 24 (img 427) |
| List text `#1f1f1f`–`#2e2e2e` | observed | p. 24 |
| Title bar white → `#d9d9d9`; title text ≈`#858585` (darkened to `#5c5c5c` for contrast) | observed / adapted | pp. 22–25 |
| Content gradient `#f7f7f7` → `#d4d4d4` | observed | p. 24 |
| Soft key bar white → `#eeeeee`, top rule `#b8b8b8`, label `#2f2f2f` | observed | p. 24 |
| Scroll track `#e1e1e1`, thumb `#727272` | observed | p. 24 |
| Dialogue: white panel, border ≈`#9d9f9e`, outer `#7f7f7f`; dimmed background ≈`#bec0bf` | observed | p. 33 "Could not connect video call" (img 611) |
| Inactive tabs ≈`#cccccc`, active `#ffffff` | observed | p. 25 (img 442) |
| Signal bars blue ≈`#6891bf`–`#729edb` (blurred; saturated to `#2f74c8`), battery `#67aa37`–`#92cf68` | observed / adapted | status bars on all screens |
| Amber highlight theme | observed | p. 16 camera effects screen (landscape) |
| Night theme colours, error red | adapted | — |

## Behaviour and copy

| Rule | Status | Page |
|---|---|---|
| LSK secondary/Options, MSK primary/next step, RSK negative/back; no positive+negative key with the same outcome; no destructive action on MSK/RSK | stated | pp. 7–10 |
| One positive action → MSK only, LSK empty; three or more → Options on LSK | stated | pp. 7–8 |
| Soft key labels textual or iconic, never mixed; bar may be opaque, semi-transparent or transparent | stated | p. 8 |
| Option menu: MSK `Select`, RSK `Back`, LSK only `Info`; disabled items explained via MSK | stated | pp. 22–23 |
| Empty list message ("No images") | stated | p. 24 |
| Wait indication 1–5 s, progress dialogue > 5 s; striped progress bar | stated + observed | p. 26 |
| Success notes compact; failures acknowledged | stated | p. 27 |
| Back is the preferred exit; Back never leads to an overlay | stated | p. 29 |
| Confirm deletes, name the item; Reset vs Clear wording | stated | p. 31 |
| `Cannot <verb>` for permanent, `Could not <verb>` for temporary/partial failures | stated | p. 33 |
| Short, active, neutral text; ~30% localisation room | stated | p. 34 |
| Help text ≤ two screens | stated | p. 35 |
| Soft key label table (Accept … Yes) and default placements | stated | pp. 44–46 |

## Figures inspected

Rendered/extracted and viewed: p. 4 display areas, p. 6 display sizes, pp. 8–9 soft-key screens, p. 10 hardware keys, p. 9 Bookmarks soft keys, p. 16 camera settings, p. 22 Contacts Option menu (×2), p. 23 Wi-Fi and Contacts, p. 24 Organiser and Alarms, p. 25 Sounds & alerts tabs, Message alert radio list, Writing language multi-selection, Camera album grid, p. 26 Downloading settings progress, p. 27 Contact saved, p. 28 text input and Add symbol, p. 31 delete confirmations, p. 33 error dialogues, p. 36 slider, pp. 40–41 navigation diagrams.

## Substitutions

- Handset font → **Signika** (Google Fonts, OFL).
- Phone icons and wallpapers → original inline SVG glyphs and a CSS aurora gradient.
- Handset body → generic CSS drawing based on the G705 layout (no logos; brand text replaced with the site's own name).
