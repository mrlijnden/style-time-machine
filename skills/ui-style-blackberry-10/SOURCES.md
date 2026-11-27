# Sources

Primary source: **BlackBerry 10 UI Guidelines**, published 2015-03-23 (covers OS 10.3, including the 10.3 visual refresh), PDF mirror at
<https://aresluna.org/ui-style-guides/BlackBerry/BlackBerry%2010%20UI%20Guidelines%20(2015).pdf> (156 pages; page numbers below are the printed numbers, which match the PDF page index).

Secondary (lineage only): **BlackBerry PlayBook Tablet UI Guidelines 2.1** (2012-10-30),
<https://aresluna.org/ui-style-guides/BlackBerry/BlackBerry%20PlayBook%20Tablet%20UI%20Guidelines%20(2.1,%202012).pdf>.

Both are © BlackBerry Limited. All wording in this skill is paraphrased. BlackBerry is a trademark of BlackBerry Limited; this skill is not affiliated with BlackBerry.

Legend: **stated** = written in the guide text or printed as a label/hex value in a figure.
**observed** = measured by sampling pixels in the guide's embedded screenshots (extracted with `pdfimages`). The phone screenshots are Z10 screens (768×1280) scaled to 270×450, so 1 screenshot px ≈ 2.84 device px ≈ 0.28 du; sizes are ±1 du, colours may be shifted by JPEG compression.
**adapted** = changed for the web (accessibility or practicality); original value given.

## Visual style

| Value | Status | Page / figure |
|---|---|---|
| 10.3 refresh: black or white canvas, simplified flat components, colour for focus and signature actions, sharp squares + circles as primary shapes, whitespace to separate content | stated | p.5 |
| Action bars in 10.3: prominent signature action, more compact | stated | p.7 (before/after figure) |
| Title bar 10.3: dark bar, primary-colour rule beneath, Cancel left / Save right in primary text, title centred | observed | p.7 figure, p.33 screenshot |
| Dark palette: background `#000000`; font primary `#F0F0F0`, secondary `#969696`; neutral primary `#323232`, base `#282828` | stated (figure labels) | p.116 |
| Bright palette: background `#FFFFFF`; font primary `#323232`, secondary `#646464`; neutral primary `#F0F0F0`, base `#E6E6E6` | stated | p.116 |
| Primary accent Sky Blue `#0092CC` / base Storm Blue `#087099` (default primary) | stated | p.115–116 |
| Secondary accents: Hyper Red `#FF3333`/Brick Red `#CC3333`; Sulphur Yellow `#DCD427`/Sap Green `#B7B327`; `#779933`/`#5C7829` (unnamed) | stated | p.116 |
| Apps can be branded with one primary colour; the system computes base + highlight and gradients; base may be set explicitly as a darker version of the same hue; all core components colourised except text selection and fine cursor | stated | p.115–116 |
| Keep default (black/white) font colours on components; avoid too-dark/too-bright primaries; consider colour blindness and both themes | stated | p.116 |
| Text colours incl. tertiary: bright `#323232` / `#646464` / `#828282`; dark `#F0F0F0` / `#969696` / `#7D7D7D` | stated | p.151 |
| OLED: prefer black theme and pure black; avoid bright static bars | stated | p.148–149 |
| Font: Slate Pro; weights medium, regular, light, light italic | stated | p.149–150 |
| Type sizes: xx-small 24px (4.8pt), x-small 30, small 35, medium 40, primary 45, large 50, x-large 59, xx-large 79 | stated (figure labels) | p.150 |
| Slate Pro regular for Active Frame text at 25–35px | stated | p.121 (context only) |
| Icon sizes: large 8×8 du (focal 5.5), medium 7×7 (focal 4.5), small 6×6 (focal 4.5); indicators 5×4 and 3×3 du | stated | p.130–136, 152 |
| Icons: single colour, high contrast, subtle gradient; enabled on bright `#4F4F4F→#363636`, on dark `#E3E3E3→#D1D1D1`, selected `#3CBCE7→#01A8DF`; disabled 50% opacity | stated | p.142–143 |
| Content-icon colours: positive `#00B800`, attention `#E6B400`, warning/error `#D60000`, selection/info `#00A8DF` | stated | p.143 |
| Icon lines ≥ 4px silhouette / 2px detail; 3px gaps between objects; slightly rounded outer corners | stated | p.144 |
| Transitions: sequential, interactive, max two per element | stated | p.147 |

## Measurement

| Value | Status | Page |
|---|---|---|
| 1 du ≈ 0.69 mm; device buckets: Z30/Z3/Leap/Classic 8 px, Q10/Q5/P'9983 9 px, Z10/P'9982 10 px, Passport 12 px | stated | p.19–20 |
| Z10 768×1280 @ 356 ppi; Z30 720×1280 @ 295 ppi; Q10 720×720 @ 330 ppi; Passport 1440×1440 @ 453 ppi | stated | p.20, 38–47 |
| Touch targets ≥ 101×101 px (7.2 mm) on BlackBerry phones; target larger than the visible control; whole row for check boxes/radios | stated | p.110 |
| 1 du → 4 CSS px (phone CSS px ≈ 0.159 mm → 0.69 mm ≈ 4.35 px; Z10 10 px ÷ DPR 2.24 ≈ 4.46 px; rounded down to a 4px grid) | adapted | — |
| Type sizes in CSS px = stated px ÷ 10 (Z10 bucket) × 4; xx-small raised from 9.6 to 12 | adapted | p.150 |
| Title bar ≈ 8 du tall + ≈ 0.4 du primary rule (`#01A2E4`–`#0092CC`), bar `#282828` | observed | p.33 screenshot |
| → title bar 48px, 2px rule | adapted (fits 44px buttons) | — |
| Action bar 10.3 ≈ 12 du (`#262626→#282828`); 10.2 ≈ 14 du | observed | p.23, p.32, p.34 screenshots |
| Signature circle ≈ 11.7 du, fill `#0092CC`, rises ≈ 4 du above the bar; label below | observed | p.31, p.32, p.23 |
| → action bar 56px (14 du), circle 52px, lift 16px; labels 12px | adapted (web label size) | — |
| Slanted primary-colour stroke right of the Back button | observed | p.5, p.7, p.27, p.31 |
| Active action-bar tab marked by a primary line along its top edge | observed | p.27, p.34, p.88 |
| Action menu: panel `#1E1E1E`, rows ≈ 11 du, embossed dividers `#2C2C2C` over `#1A1A1A`, icon + label, Delete last at bottom | observed | p.36 |
| Context menu: icon-only strip on the right edge; labels shown by dragging left | stated / observed | p.80, p.36 |
| Tab menu (sidebar): `#1E1E1E`, rows ≈ 9 du, selected row filled with primary | observed | p.24 |
| List rows ≈ 9–10 du; headers small medium-weight text over a thin divider | observed | p.37 |
| Header: bold label left, count right, primary rule beneath | observed | p.105 |
| → rows 44px (menus, sidebar) / 56px (two-line list), headers 2px rule | adapted | — |

## Components and patterns

| Value | Status | Page |
|---|---|---|
| Action bar at the bottom; signature action highlighted by a theme-coloured circle, raised above the bar, stays floating while scrolling; avoid more than three actions; hide bar in immersive views | stated | p.31–32 |
| Tabs always in the action bar; ≤ 4 tabs; most-used tab in the middle; extra tabs in a tab menu that slides in from the left | stated | p.23 |
| Back: far left of the action bar; hierarchical; swipe right or peek (drag from Back) | stated | p.27 |
| Never a button to close the app | stated | p.27 |
| Title bar: top; title, segmented control or actions; only when the context isn't obvious | stated | p.33 |
| Sheet actions: positive top-right, dismissive top-left | stated | p.35, p.84–85 |
| Segmented control: 2–4 segments; most-used far left; selected segment = black with primary text, rule below | stated / observed | p.34, p.37 |
| Action menu opened from the right side of the action bar; app actions top, platform actions middle, Select more/Delete bottom | stated | p.77–79 |
| Application menu: swipe down from the top; ≤ 5 items; Help far left, Settings far right; pushes the UI down; slightly taller than the action bar | stated | p.81–82 |
| Forms: labels above fields, hint text, validate as you go, red cue for errors, disable Submit until valid, Enter submits | stated | p.82–83 |
| Text field: flat light-grey fill `#F5F5F5`/`#F4F4F4`, no border; label above in medium; light-italic hint | observed | p.106, p.33 |
| Dark field ≈ `#151515`–`#1E1E1E` on black | observed | p.24, p.37 |
| Button: square; bright fill gradient `#F0F0F0→#E6E6E6`; pressed `#CDCDCD→#C4C4C4`; medium-weight label | observed | p.106 |
| Button rules: one default button (never destructive), single-word verb labels | stated | p.106 |
| Filled "primary" button appearance | not in the guide (OS 10.3 SDK offered a primary-colour button; included as the default-button treatment) | — |
| Drop-down: neutral bar, chevron; expanded header filled with primary, white text; check mark on selected row | observed | p.5–6, p.104 |
| Picker for 2–3 linked values (dates); drop-down for one set | stated | p.103–104 |
| Check box: rounded square, checked `#0092CC→#0087BD` + white tick; unchecked light grey | observed | p.108 |
| Radio: circle, checked primary with white dot; unchecked grey | observed | p.108 |
| Toggle: pill; on = primary track, white knob with "I"; off = `#CDCDCD` track, white knob with "O" | observed | p.109 |
| Toggle labels describe state ("On") | stated | p.109 |
| Slider: primary fill, mid-grey buffered part `#D0D0D0`, light track `#E5E5E5`, white knob with grey halo; double-tap jumps | observed / stated | p.109 |
| Progress: thin primary bar on grey track, tiny caps label; paused bar amber (`#FFC100`) | observed | p.107 |
| Activity indicator: light ring with darker sweeping arc | observed | p.107 |
| Show progress after 3 s; show "2 of 7"-style state | stated | p.91, p.107 |
| Highlight: on touch only; none while scrolling; touch-and-hold = 4px border → inner gradient → 8px border (grid) / solid fill (list) | stated | p.111–113 |
| Dialogs: avoid; < half screen tall; 1–4 buttons side by side; short title; ≤ 2 sentences; confirmations as questions; single-word verbs | stated | p.86–87 |
| Dialog look: title band in primary blue, light body, grey buttons side by side | observed (10.2 screenshot) | p.86 |
| Toasts: non-modal; ≈ 3 s; close to the action (top for sheets, centre for global, bottom for action-bar actions); Undo toast only for deletes | stated | p.66, p.88 |
| Toast look: dark translucent box, thin lighter edge, slightly rounded, white text | observed | p.88 |
| Deleting: no confirmation for unimportant items, Undo toast for important, dialog only for critical | stated | p.96–97 |
| Save implicitly; don't announce success | stated | p.90, p.94–95, p.102 |
| Empty states: never blank; prompt to create or sync | stated | p.114 |
| Voice: optimistic, conversational, helpful, concise, positive | stated | p.73 |
| Accessibility: high contrast, don't rely on colour alone, respect font size, alt text, discoverable gestures | stated | p.74–75 |
| Gestures: bezel swipes (wake, notifications, Hub, minimise, keyboard, app menu); content gestures (scroll, peek, action menu, zoom, select) | stated (captions) | p.51–54 |

## Lineage (PlayBook 2.1, 2012)

| Value | Status | Page |
|---|---|---|
| 1024×600 @ 170 ppi, landscape-first | stated | PlayBook p.5–6, 14 |
| Bezel gestures; menu opened by swiping down from the top edge | stated | PlayBook p.12, 14 |
| Myriad as the default font; 21px normal text, 36px titles, ≥ 15px | stated | PlayBook p.15–16 |
| 15px margins around components | stated | PlayBook p.13 |

Used only to explain where the swipe-down app menu and the humanist font choice come from; no PlayBook values are in the tokens.

## Adaptations (not from the guide)

| Change | Original | Reason |
|---|---|---|
| `--bb-accent-text` Sky: dark `#1FA5DC`, bright `#087099`; red `#FF5555`; yellow bright `#6B6800`; green `#8FB345` | `#0092CC` etc. (4.2:1 on `#282828`, 3.5:1 on white) | 4.5:1 text |
| Text on primary fills uses the base colour (`#087099` + white = 5.5:1); yellow uses black text | white on `#0092CC` (3.5:1) | 4.5:1 |
| Yellow preset in bright theme → `#949000` / `#6B6800` | `#DCD427` (1.6:1 on white) | 3:1 for fills |
| Bright tertiary text `#767676` | `#828282` (3.8:1) | 4.5:1 |
| Error text `#FF5C5C` (dark) / `#C00000` (bright) | `#D60000` (3.9:1 on black) | 4.5:1 |
| 1px edges on buttons, drop-downs, fields, toggles | none | 3:1 non-text contrast |
| Visible labels always (hint text only as an example) | guide prefers hint text over labels | WCAG labels |
| 44px minimum targets; 48px title bar; 56px action bar | ≈ 10 du target, 8 du title bar, 12 du action bar | web touch + 12px labels |
| Focus outline 2px primary | trackpad highlight (look not specified) | keyboard users |
| Hover wash on pointer devices | none | mouse users |
| Sidebar docked on ≥1024px | phones only | desktop layouts |

## Not determinable from the guide

- Exact du values for title bar, action bar, list rows, header rule and signature circle (measured only, ±1 du).
- The 10.3 dark-theme colours for text fields, dialogs and toggles in their off state (most component figures are bright-theme or 10.2).
- The colour-derivation algorithm that turns a primary into base and highlight.
- Whether 10.3 dialogs keep the coloured title band shown in the 10.2-era figure.
- Letter-spacing and line-heights for Slate Pro (not stated).
- Exact motion durations and easing (not stated).
