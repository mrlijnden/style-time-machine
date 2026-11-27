# Sources

Primary source (initial edition): **Palm webOS User Interface Design Guidelines v0.9** (Palm, Inc., 2009; 37 pages, PDF dated July 2009), archived at
<https://aresluna.org/ui-style-guides/webOS/Palm%20webOS%20User%20Interface%20Design%20Guidelines%20v0.9.pdf>.
Preview images: `https://aresluna.org/images/ui-style-guides/webos/1–6.avif` (Email inbox, Email folders with collapsible dividers, Music file picker, Music player, segmented buttons, delete dialog).

Page numbers below are the guide's own "n of 37" footers. All wording in the skill is paraphrased.

Legend: **stated** = written in the guide text. **observed** = measured or colour-sampled with Python PIL from the screenshots embedded in the PDF (extracted with `pdfimages`; they are 200 px wide copies of the 320 px screen, so sizes were divided by 0.625). **adapted** = changed for the web or for accessibility.

## Signature traits and where they come from

| # | Trait | Source |
|---|---|---|
| 1 | 320×480 Pre screen; status bar 28px, notification bar 28px, fixed header / view menu 50px, command menu 50px, 320×374 content area | stated, pp. 7, 12–13 (annotated scene diagram p. 12) |
| 2 | Black status bar with the Application Menu as a grey tab "App ▼" in the top-left corner, bold time centred, radio icons right | stated p. 12; observed pp. 12, 17–25 |
| 3 | Fixed header: dark glossy capsule (`#787978 → #2b2b2b`, hard mid-line) with white title and white count badge, sitting in a light band; scene corners rounded against the black | observed pp. 12, 18, 24, 35 |
| 4 | Scrolling header (palm-page-header): light gradient band, large light title, grey date line | observed pp. 12, 17 |
| 5 | Light grey scene `#e9e9e8`; rows separated by a dark/light etched line pair | stated p. 33 ("light gray background"); observed pp. 21–24 |
| 6 | Dividers: blue caps label + thick blue rule (`#b8cce0`/`#99b9d0`), letter bubbles, collapsible round arrow button; drawers | observed pp. 12, 24–26 |
| 7 | Group box: rounded box with grey title bar (`#c4c4c0`) and white caps title, blue caps field labels (PHONE NUMBER, BATTERY) | observed pp. 20, 23–24 |
| 8 | Push buttons: full-width rounded grey gradient; primary darker grey; red destructive (`#d85140`), green constructive | stated p. 34 (colour meaning), p. 21; observed pp. 21, 29 |
| 9 | Checkbox rows with oversized light-blue tick; segmented buttons with dark inset selection and caps labels; ON/OFF pill toggle | observed pp. 21–22, 24 |
| 10 | Command menu: round dark glossy buttons at the corners, pill command group with blue selected segment (Calendar day/week/month) | stated p. 18; observed pp. 12, 18, 22, 27 |
| 11 | App menu: translucent dark rounded sheet, 18px white items, Edit ▸ submenu shown as a drawer with Cut/Copy/Paste | stated pp. 18–19, 26, 28; observed p. 19 |
| 12 | Notifications: banner in the black bar minimising to dashboard summary icons; dashboard items; pop-up notification sliding up with green Dismiss / yellow Snooze; dialog panel rising from the bottom | stated pp. 4, 13, 29, 31–33; observed pp. 4, 29, 32 |
| 13 | Card view (flick a card up to quit, press & drag to reorder), back gesture (right-to-left half swipe in the gesture area), centre button | stated pp. 3–4, 9, 14–15 |
| 14 | palm-dark style (Music, Videos): blue-teal backdrop (`#215d77`–`#4380a0`), white text, green "ALBUM SONGS" divider | stated pp. 5, 34; observed p. 35 |

## Values

| Value | Status | Page |
|---|---|---|
| Screen 320×480, status 28, notification 28, header 50, command menu 50, max 5 command items | stated | 7, 13, 18 |
| Command icon art 24×24 in 32×64 PNG (normal + pressed) | stated | 18 |
| App icons 64×64 (56 image) / 48×48 (42 image), no glossy shine | stated | 37 |
| Up to 4 scene commands in the app menu; order Edit → scene commands → Preferences/Accounts → Help | stated | 18–19, 28 |
| Ellipsis only when further input is needed; Title Case for commands | stated | 18, 28 |
| Font sizes fixed by Palm; recolour only | stated | 34 |
| Progress/activity indicator after 2 seconds | stated | 30 |
| Error copy: no "please", no negative or technical phrases; destructive style + Cancel | stated | 31 |
| Pop-up notification ≤ half the screen height | stated | 33 |
| Scene `#e9e9e8`, header band `#f2f2f1→#d6d6d3`, row line `#cdcdcb` | observed | 21–24 |
| Blue label `#4b83a2` (used darkened `#2f6a8f`), divider rule `#b3cbe0` | observed / adapted | 12, 24–26 |
| Header capsule gradient `#787978 → #4a4b4a | #2b2b2b` | observed | 18 |
| Group title bar `#c4c4c0` (used darkened `#8f8f8b → #7a7a76` for contrast) | observed / adapted | 24 |
| Primary button `#a0a09e` (used `#8e8e8b → #686865`), destructive `#d85140`, Snooze yellow, Dismiss green | observed / adapted | 21, 29, 4 |
| Row pitch ≈52px, button height ≈46px, command buttons ≈42px, group inset ≈8px, radius ≈10px | observed (approx.) | 21, 12, 24 |
| Type roles 13 / 18 / 16 / 13 / 12px | observed (approx.) | 12, 17–24 |
| Gesture-area light bar, device body, wallpaper | adapted (not drawn in the guide) | — |
| Prelude → Source Sans 3 | adapted (free substitute) | — |

Palm, Pre, webOS and Prelude are trademarks of their respective owners. Not affiliated with or endorsed by Palm, HP or LG.
