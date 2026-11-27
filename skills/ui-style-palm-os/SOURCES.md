# Sources

Primary source: **Palm OS User Interface Guidelines** (Document Number 3101-001-HW, February 24, 2003, PalmSource, Inc., 186 pages), PDF mirror at
<https://aresluna.org/ui-style-guides/Palm%20OS/Palm%20OS%20User%20Interface%20Guidelines%20(2003).pdf>.

© 2003 PalmSource, Inc. All wording in this skill is paraphrased. Palm OS and Palm Powered are trademarks; this skill is not affiliated with or endorsed by PalmSource / Palm / ACCESS.

Legend: **stated** = written explicitly in the guide text.
**observed** = pixel-sampled from the guide's embedded screenshots (`palm-os/1.png`–`7.png` on aresluna.org and figures in the 2003 PDF).
**adapted** = adjusted for modern web screens and accessibility.

## Visual style & colours

| Value | Status | Page / figure |
|---|---|---|
| Color scheme: white background `#FFFFFF`, black text `#000000`; Form title is white on indigo-blue (`#330199`), Form border is `#330199`; Selected objects have `#330199` background and `#FFFFFF` text; Selected text in a field is `#000000` on yellow (`#FFE840`) | stated & observed | pp. 160–161 (Fig. 8.2), `palm-os/1.png`, `2.png`, `4.png` |
| Monochrome / grayscale scheme: black text on white (or passive LCD) background; Form title white on black `#000000`, Form border black; Selected objects and selected text invert to white on black | stated | p. 160 (Fig. 8.1) |
| Form title tab: rounded top-right `#330199` tab flush against a 2px full-width `#330199` horizontal bar; bold white title inside; right-aligned category pop-up trigger (`▾ Unfiled`) or week arrows (`◀ Week 50 ▶`) | observed | `palm-os/1.png`, `4.png`, Ch. 3 (`Forms`) |
| Modal Dialog (`Loan Book`, `Keyboard`): thick **3px `#330199` outer border** with rounded top corners, solid `#330199` header band, bold centered white title, optional circular white `ⓘ` Tips icon on top-right | observed | `palm-os/1.png`, `2.png`, Ch. 3 (`Dialogs`, `Tips Dialogs`) |
| Command buttons (`OK`, `Cancel`, `Lookup`, `Done`, `Go To`): crisp 1px `#000000` border with stepped/rounded corners (`border-radius: 6px`), white fill, regular-weight black label; inverts on tap | stated & observed | `palm-os/1.png`, `2.png`, `3.png`, `4.png`, Ch. 4 (`Command Buttons`) |
| Push buttons (segmented view/mode switcher `abc | 123 | Int'l`): abutting 1px `#000` square cells; active cell filled `#330199` with white text | observed | `palm-os/2.png`, `4.png`, Ch. 5 (`Push Buttons`) |
| Text fields: **1px dotted grey baseline** (`#777777`–`#999999`) under every line of text; right-aligned bold colon labels (`Loaned To:`, `Date:`, `Due Back:`) | observed | `palm-os/1.png`, `2.png`, Ch. 6 (`Fields`) |
| Selector triggers (`10/31/01`, `12/19/01`): value enclosed in a **1px dotted `#000000` rectangle** | observed | `palm-os/1.png`, Ch. 5 (`Selector Triggers`) |
| Checkboxes: crisp 1px `#000000` square next to bold label | observed | `palm-os/1.png`, Ch. 5 (`Check Boxes`) |
| Calendar week grid: crisp grey grid lines (`#777777`), horizontal dotted half-hour rules, bold current day, 1-bit checkerboard stippled appointment blocks outlined in `#000` | observed | `palm-os/4.png` |
| Four system fonts: **9pt regular** (control contents, body), **9pt bold** (labels, form titles), **12pt regular**, **12pt bold** | stated | pp. 35–36 (`Fonts`) |
| Menus are hidden by default until invoked from the title bar or Menu action; destructive commands belong in menus rather than prominent buttons; no tooltips on graphic buttons | stated | pp. 2, 36, 71–85 (`Executing Commands`) |

## Web adaptations

| Change | Original | Reason |
|---|---|---|
| Font: **Pixelify Sans** (9pt/12pt crisp bitmap feel, regular 400 & bold 700) | Palm OS proprietary 9pt/12pt bitmap fonts | Freely licensed (OFL), matches crisp Palm pixel geometry |
| Scale: 1× Palm 160×160 → web `15–16px` body (`~1.6×`) | 160×160 / 320×320 PDA LCD | Comfortable web readability and pointer targets |
| Contrast: `#330199` on `#FFFFFF` = 12.8:1; `#FFFFFF` on `#330199` = 12.8:1; `#000000` on `#FFE840` = 16.9:1 | Exact guide hexes | Naturally exceeds WCAG AAA! |
