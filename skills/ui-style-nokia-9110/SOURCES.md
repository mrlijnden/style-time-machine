# Sources

Primary source (initial guide):
- **The User Interface of the Nokia 9110 Communicator** (Nokia Mobile Phones, Customer Application Development group, Issue 1, November 1999; 73-page PDF), mirrored at
  <https://aresluna.org/ui-style-guides/Nokia/The%20User%20Interface%20of%20the%20Nokia%209110%20Communicator%20(1999).pdf>
- aresluna.org preview plates `images/ui-style-guides/nokia-9110/1–7.avif` (Contacts three-pane diagram, new-contacts note, SMS directory, About this product, icon details).

Page numbers below are the guide's printed page numbers (PDF page = printed page + 3). The PDF's text layer uses a shifted glyph encoding. It was decoded (+29 code points) to read the exact measurements.

Legend: **stated** = given in the guide's text; **observed** = measured or pixel-sampled from the guide's screen captures; **adapted** = changed for the web.

## Screen structure

| Value | Status | Where |
|---|---|---|
| Three-pane approach: indicator / application / commands | stated | ch. 4 "Three pane approach", p. 3, Fig. 2 |
| Display 640 × 200 px; app icon and title always centred; title ≤ 70 px per line, may wrap to 2 lines | stated | p. 4 |
| Command Button Area 80–130 px wide; application area min. 404 px | stated | p. 4, Fig. 3; preview plate 1 |
| Indicator area 80 px wide; lower 90 × 80 block holds the status slots; icon 64 × 50; name in Systemfont 16 bold | stated | 5.2 p. 9; ch. 16 p. 56, Fig. 52 |
| Indicator sub-areas: connection/profile, inbox/outbox, field strength, battery | stated | ch. 16 p. 56 |
| App frame: 2-px line + 4-px light-grey shadow; 8 px from indicator; inner margins 6/6/5/4 | stated | 5.2 p. 9 |
| Frame drawn as black line, grey band and outer black rule | observed | Fig. 36 (p. 45), preview plates 1 and 3 |
| Title: Systemfont 20 bold above a 1-px title line, 2-px gap before first item; list 18 normal, 7 lines | stated | 5.2 p. 9 |
| Selection bar light grey, 22 px high, length of title line | stated | 5.2 p. 9 |
| Focused pane in two-window views has heavy right/bottom edge | observed | Fig. 31 (p. 41), preview plate 1 |
| Demo screen 720 × 272 instead of 640 × 200 | adapted | for web reading |

## Commands, menu, keys

| Value | Status | Where |
|---|---|---|
| Four command buttons right of the display, labels beside keys; order Action / Options-New-Add / Delete-Clear / Close-Cancel-Back-Settings | stated | 5.3.1 p. 9 |
| Commands use initial capital; only OK is all-caps; CBA font Systemfont 20 bold; right margin 3 px; may wrap | stated | 5.2, 5.3.1 p. 9 |
| "More" (▶) and "Black" arrow icons in the CBA, 25 × 18 | stated | Table 2 p. 20; Fig. 32 "Fields ▶" |
| Menu key left of display; menu holds commands not on CBA; Settings last; 7 visible items; "No menu available" flashing note | stated | 5.3.2 pp. 9–10, Figs. 8–9 |
| Zoom key: normal / 120 % / 150 %, affects only the middle area | stated | 5.3.3 pp. 10–11, Fig. 10 |
| Application buttons switch apps; previous app keeps state; data saved on exit unless Cancel exists | stated | "Fundamental functionality rules" p. 4 |
| Esc = Cancel, Enter opens, Tab moves field to field, arrow keys scroll; Ctrl shortcuts | stated | 5.3.5–5.3.7 pp. 12–13 |

## Notes, bubbles, fields

| Value | Status | Where |
|---|---|---|
| Six note types; Information note: icon + "Note:", OK removes it; 198 px high, 270–440 px wide, 22-px margins; title bold-italic 18, text italic 18 | stated | 5.4, 5.4.1 p. 13, Fig. 11 |
| Confirmation note: "Confirm:", operation-named button + Cancel | stated | 5.4.2 p. 14, Fig. 12 |
| Flashing note: no buttons, 1 or 3 s, 0.3 s input lock, ~183 × 270 px, starts x = 220, 33-px margins, italic text, no title | stated | 5.4.3 p. 14, Fig. 13 |
| Cancel note: shown during long operations, Cancel terminates, 33-px margins | stated | 5.4.4 p. 15, Fig. 14 |
| Bubble: underlined bold 20 title, items normal 18; title at 24 px, items at 38 px from frame; arrow points at the setting | stated | 5.1.4 pp. 7–8, Fig. 6 |
| Input/search box width = title line; magnifier only in search boxes; icon or text on the right | stated | 5.4.6 p. 16, Fig. 17 |
| Input box look: white field in light-grey band with black outline | observed | Fig. 17 (p. 17), preview plates 1 and 3 |
| Settings rows: right-aligned label, black ▶ arrow, value; grey arrow = unavailable | observed / stated (icons) | Figs. 6, 11; Table 2 |
| Contact card: right-aligned "Label:" with dotted leader lines | observed | Fig. 32 p. 42 |
| Calendar month view with "Wk" column, selected day dark grey | observed | Fig. 36 p. 45 |
| Multiselection, incremental search in name lists | stated | 5.1.5 p. 8; 5.4.7 p. 17 |

## Greys, type, icons

| Value | Status | Where |
|---|---|---|
| 16 linear grey levels; bitmaps should use black, dark grey, light grey, white | stated | 5.5.1 p. 17, Fig. 18 |
| Light grey `#b2b2b2` (sampled 177–182) for indicator area and selection bar | observed | preview plates 1 and 3 (PIL sampling) |
| Dark grey `#555555`, mid `#808080` | adapted | 4-level mapping of Fig. 18 |
| System font sizes 14/16/18/20/21/26 and their roles; terminal font 7 × 8 / 7 × 15 | stated | 5.5.2 pp. 18–19, Table 1 |
| Roboto Condensed / Roboto Mono substitutes | adapted | free Google Fonts approximating the narrow GEOS bitmap face |
| Icon sizes: list/settings/CBA 25 × 18, note icons 32 × 20, search 31 × 23, flashing-note icons 64 × 50 | stated | Table 2 p. 20 |
| Icon drawing style: grey fills, black outline, soft grey offset shadow | observed | preview plates 1–6; all app icons in the example are original drawings |

## Web adaptations

| Adaptation | Reason |
|---|---|
| Plastic shell, physical keys and application-key row drawn in CSS (not in the guide's screen captures) | gives the screen its device context |
| Hover tints, dotted 1-px focus outline, visible field labels, `tel:`/`mailto:` links | web affordances and WCAG 2.4.7 |
| Inline field errors with hatched surround in addition to the Information note | form accessibility (`aria-invalid`, `aria-describedby`) |
| ≤ 820 px: stacked panes, sticky indicator strip, sticky 4-cell CBA bar | phones without horizontal scroll |
| `--nk-group-gap` 14 px under option groups | the guide gives no form spacing; derived from the 22-px row rhythm |
