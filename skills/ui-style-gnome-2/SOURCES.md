# Sources

Primary source (initial edition):
- **GNOME Human Interface Guidelines 1.0** (GNOME Usability Project, 2002), 141-page PDF, mirrored at
  <https://aresluna.org/ui-style-guides/GNOME/GNOME%20Human%20Interface%20Guidelines%20(1.0,%202002).pdf>
  Figures were extracted at native resolution (`pdfimages`) and pixel-sampled with PIL.

Gap filler only:
- **GNOME Human Interface Guidelines 2.0** (2004), same folder on aresluna.org — consulted for wording on panels; no values taken from it.
- aresluna.org preview plates `images/ui-style-guides/gnome-early/1–6` (Applications menu, categorized toolbox, Nautilus pop-up menu with blue row selection).

Page numbers below are the guide's printed page / PDF page.

Legend: **stated** = written in the guide; **measured** = sampled from a guide screenshot; **adapted** = changed or added for the web.

## Signature traits and where they come from

| # | Trait | Source | Status |
|---|---|---|---|
| 1 | `#D6D6D6` flat widget grey everywhere (windows, dialogs, panels, menus) | Figs 3.7, 3.8, 6.23, 4.3 (p. 16/28, 77/89, 33/45) | measured |
| 2 | 2px GTK bevel: raised = `#FFF` top/left, `#969696` inside `#000` bottom/right; sunken entries = `#969696` outside `#000` top/left, `#FFF` bottom/right | Fig 3.7 button & entry pixel rows (p. 16/28), fig 6.21 trough (p. 76/88) | measured |
| 3 | Crux frame: navy title tab `#7A7ACB→#00006B` behind the title text, ending in a pixel staircase, then grey gradient `#B1B1B1→#EFEFEF→#9C9C9C`; 3-step blue (`#4242B5`, `#000096`, `#00006B`) left & bottom border, grey right border | Figs 3.1 (p. 9/21), 3.11 (p. 19/32), 6.29 (p. 81/94) | measured |
| 4 | Top panel with **Applications** and **Actions** menus; open title prelit `#EAEAEA` with raised bevel (`#A4A4A4`/`#000` shadow) | Fig 2.1 (p. 5/17), early plate 1 | measured |
| 5 | Menus: raised box, prelit grey rows (not blue), ▸ submenu arrows, accelerators right-aligned, etched separators | Figs 4.2–4.8 (pp. 32–37/44–49) | measured |
| 6 | Frames deprecated → bold group headings, contents indented 12px, 18px between groups | Ch. 6 §18 & figs 6.29/6.30 (pp. 81–82/94–95); ch. 8 §2.2–2.3 (pp. 96–98/108–110) | stated |
| 7 | Spacing in 6px steps: 12px window border, 12px label→control, 6px checkbox→label, 18px between groups, 12px button padding | Ch. 8 §2.3 and Table 8.2 (pp. 98–100/110–112), fig 8.4 (p. 97/109) | stated |
| 8 | Alert anatomy: no title, icon top-aligned with bold larger primary text, secondary text one line below, 12px border & icon gap, 6px between buttons, affirmative bottom-right, Cancel to its left, Help bottom-left | Ch. 3 §4 and figs 3.11–3.18 (pp. 19–25/31–37) | stated |
| 9 | Default button shows an extra black ring; focus = 1px dotted rectangle inside the control | Ch. 3 §3.2 (p. 15/27); figs 3.11, 3.7, 3.20 | stated / measured |
| 10 | Notebook tabs: inactive `#C3C3C3` and shorter, selected tab same grey as page and joined to it | Figs 3.7, 3.8, 6.23 (p. 77/89) | measured |
| 11 | Toolbar with dotted handle, icons over labels, etched separators | Figs 5.1, 5.3 (pp. 58–60/70–72) | measured |
| 12 | Lists: raised column headers, zebra `#FFFFFF`/`#EEEEEE`, selection `#BCD2EE` (unfocused) | Figs 6.18, 6.19, 6.21 (pp. 73–76/85–88) | measured |
| 13 | Status bar with thin-sunken cells and navy segmented progress `#000096` | Fig 6.28 (p. 81/93) | measured |

## Colour

| Value | Status | Where |
|---|---|---|
| `#D6D6D6` surface, `#FFFFFF` base, `#000000` text | measured | figs 3.7, 6.19, 6.23 |
| `#969696` bevel shadow, `#C3C3C3` pressed/inactive tab/trough, `#888888` trough shadow | measured | figs 3.7, 6.21 |
| `#EAEAEA` prelight, `#A4A4A4` prelight shadow | measured | fig 2.1, 4.3 |
| `#EEEEEE` alternate row, `#BCD2EE` unfocused selection | measured | figs 6.18, 6.21 |
| `#757575` insensitive text with white emboss | measured | fig 3.7 ("Remove Custom Icon"), fig 5.3 ("Redo") |
| `#4B6983` focused selection | stated (palette "Blue Dark", Table 8.1 p. 93/105); early plate 6 shows the same family (`#336799` there) | stated / approximated |
| Crux frame & title gradient stops | measured | figs 3.1, 6.29 |
| `#000096` progress blocks | measured | fig 6.28 |
| `#990000` error text, `#7590AE`→`#314E6C` desktop, icon fills | stated (Table 8.1 palette) | p. 93/105 |
| `#F6E3DF` invalid-field fill | adapted (palette Red Highlight `#E0B6AF` lightened, as Table 8.1's note allows) | — |
| `#FFFFBF` tooltip | adapted (period GTK tooltip, not in HIG 1.0) | — |

## Metrics

| Value | Status | Where |
|---|---|---|
| 12px window border; 12px label→control; 6px increments; 18px between groups; 12px indent | stated | ch. 8 §2.2–2.3 |
| 6px between radio/checkbox and its label; 12px either side of a button label; widest label sets button width | stated | Table 8.2 |
| Alerts: 12px border, 12px icon gap, 6px button gap, one line (24px Glade) under text | stated | ch. 3 §4.3, fig 3.14 |
| OK/Cancel exactly 12px from the dialog's bottom-right corner | stated | ch. 8 §2.3 |
| Title bar 24px; frame border 4px (1 black + 3 colour) | measured | fig 6.29 |
| Button ~25px, entry ~23px, check/radio 13px, scrollbar 15px | measured / approximated | figs 3.7, 6.10, 6.13, 6.21 |
| 13px body text | adapted ("Sans 10" at 96 dpi; the guide says use the theme font) | ch. 8 §4 |
| Panel 26px | approximated from fig 2.1 | — |

## Copy rules

- Header vs sentence capitalisation table — Table 8.3 (p. 101/113), stated.
- Labels end with a colon; no duplicate labels in a window — ch. 8 §3.1, stated.
- Imperative button verbs; OK only past three words — ch. 3 §4.2 and §4.6, stated.
- Save-confirmation wording pattern ("…before closing?" / "If you close without saving…", buttons Close without Saving · Cancel · Save) — ch. 3 §4.6.1, paraphrased.
- Window title formats (Document Name; Application Name; "Object Name Properties"; "Application Name Preferences") — ch. 3 §2.1, §3.3–3.4, stated.
- Instant apply and default-button rules — ch. 3 §3.1–3.2, stated.

## Adapted for the web

Visible focus ring on every control, hover prelight on links and buttons, skip link, responsive stacking (760px / 560px), 16px input text on phones, semantic `<dialog>`, `<address>`, `<table>`, page `<h1>`. Icons are original SVG drawings in the spirit of ch. 9 (soft gradients, outlines, drop shadow); no GNOME artwork is reproduced. Fonts: DejaVu Sans / Bitstream Vera Sans (free) or Verdana/Tahoma system fallbacks.
