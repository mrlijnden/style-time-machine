# Sources

Primary source (initial edition):
- **Microsoft Surface User Experience Guidelines — Designing for Successful Touch Experiences**, Version 1.0, June 30 2008 (Microsoft Corporation, 211 pp.), mirrored at
  <https://aresluna.org/ui-style-guides/Surface/Microsoft%20Surface%20User%20Experience%20Guidelines%20(2008,%201.0).pdf>
- aresluna.org preview plates `images/ui-style-guides/surface/1.avif`–`5.avif` (numeric keypad, Photos ScatterView with corner access points, touch-response drawing, SurfaceButton, on-screen keyboard).

The later *Surface 2.0 Design and Interaction Guide* (2011) was not used for values. ElementMenu and LibraryBar/LibraryStack belong to later SDKs; the menu here (`.srf-menu`) is an approximation built from the 1.0 control vocabulary (rounded grey SurfaceButtons, glow on press), and the 1.0 **Stack & Scroller** (pp. 150–153) stands in for LibraryStack/LibraryBar.

Page numbers below are the guide's printed numbers (they equal PDF page numbers).

Legend: **S** = stated in the text · **O** = observed/sampled with PIL from the embedded figure bitmaps · **A** = adapted for the web.

## Signature traits and where they come from

| # | Trait | Source |
|---|---|---|
| 1 | No fixed top: objects rotate freely; content near each edge faces that edge | S pp. 78–82 (§6.2.2), figs 6.4–6.6, plate 2 |
| 2 | ScatterView: freeform cards/photos; activation = slight grow, larger offset shadow, shimmer; returns to stage after 0.4 s | S pp. 140–143 (§8.3.4) |
| 3 | Access Points in all four corners, semi-transparent quarter discs, always present | S pp. 48–50, figs 4.17–4.18; O plate 2 |
| 4 | Launcher: dark screen with magenta ribbon, row of app icons, centre item becomes a preview pane with description, End session button at the bottom | S pp. 43–47, 116–118; O figs 4.9, 8.5, 8.20 |
| 5 | Ring-light lighting: shadows offset toward the screen centre, growing toward edges; no edge falloff | S p. 85, p. 86 guidelines |
| 6 | Shallow 2.5D depth: drop shadows, scale, light transparency | S pp. 82–86 (§6.2.3) |
| 7 | Rounded organic controls; cards/photos keep straight edges | S pp. 87–88 (§6.2.4), figs 6.13–6.14 |
| 8 | SurfaceButton: grey gradient, dark rim; pressed = white face + glow on the border; disabled = gradient removed, text greyed | S pp. 154–158; O state images p. 155 |
| 9 | Check box / radio / text box / list box / slider / scroll bar SDK looks and states | S + O pp. 160–189 |
| 10 | Stack (glass pod with label and magenta view-changer) ↔ Scroller (stadium row) | S pp. 150–153; O fig 8.1, plate 2 |
| 11 | Notifications slide in on one edge: preview pane, dismiss button, title, body | S p. 51, fig 4.21 |
| 12 | Session timeout: two big picture choices "Continue my activity" / "Start a new experience"; two-step end session | S pp. 47, 52; figs 4.16, 4.22 |
| 13 | Interface language: casual, concise, sentence case, no punctuation, no apologies | S pp. 126–136 (§8.2) |

## Colour

| Value | Status | Where |
|---|---|---|
| Stage `#3d414a`–`#40444d` (mean `#41454e`, σ 2.5), used `#3f434c` | O | fig 4.21 (p. 51) and fig 6.8 (p. 82) Concierge screenshots |
| Photos-app stage `#3c3c3c` | O | plate 2 / fig 8.1 (p. 140) |
| SDK control-table stage `#767c82` | O | every state image pp. 155–185 |
| Launcher ribbon `#0e0011`, `#1c0227`, `#530342`, `#830050`, `#a7014b` | O | fig 8.20 (p. 160), column samples |
| Stack view-changer magenta `#80055f` (lifted to `#c0168a` for contrast) | O / A | fig 8.1 |
| SurfaceButton rim `#474d51`/`#54585c`, face top `#b9bdc1` → `#6d7479`, base lip `#838b91` | O | p. 155 enabled state (img column at x=60) |
| Pressed: white `#ffffff` face with glow fading `#f4f4f4`→`#a6aaad`→stage over ~12px | O | p. 155 pressed state; p. 163, 166 |
| Disabled button: flat `#7c8288`, rim `#8e9398` | O | p. 155 disabled state |
| Check box face `#848b92`, highlight `#a1a7ac`, outline `#676d72`, tick `#1e1f21` | O | pp. 162–163 |
| Text box: top edge `#3e4144`, gradient `#94a0a8` → `#d6d7d9`; disabled `#9fa3a7` | O | p. 183–184 |
| List box gradient `#e0eaec` → `#a7b8c2` | O | p. 179 |
| Concierge card body `#dfe4e7`, side panel `#d1d4d9`; bands teal `#23a08e`, green `#81b31e`, blue `#4e97c0`/`#62b8e7`, orange `#bc681f`, gold `#d8ba4c` | O | fig 4.21; band colours darkened slightly for white-text contrast (A) |
| Notification band `#1f1f1f`, pinkish dismiss tab | O | fig 4.21 |
| Text never pure white, no pure black backgrounds; 90%–15% grey brightness range | S | p. 92 |
| Warm colours hold intensity better; saturated colour in small areas | S | p. 92 |
| Error colours `#9b0f45` / `#ffb3c8` | A | not in guide |

## Type

| Value | Status | Where |
|---|---|---|
| Sans serif; Segoe, Arial, Franklin Gothic, Frutiger, Helvetica, Univers render well | S | p. 93 |
| Sizes in px; ≥12px always, never <10px | S | p. 94 |
| No all caps / small caps; Title Case for content titles only | S | p. 94, pp. 128–129 |
| Serif only above 20px | S | p. 94 |
| 1px dark offset copy behind text for legibility | S | p. 94 |
| Keep text inside a shape | S | p. 94 |
| Role sizes (hero, 19px card titles, 17px buttons, 15px body) | O / A | proportioned from figs 4.21, 6.8 and p. 155 |
| Open Sans as substitute | A | free licence |

## Metrics & motion

| Value | Status | Where |
|---|---|---|
| Linework ≥ 2px | S | p. 88 |
| Icons 5/16"–1", i.e. 15–43px | S | p. 96 |
| Button targets not under 30px wide; slider/scroll thumbs ≥38px when pressed, may rest at 7px | S | pp. 157–158, 175, 178 |
| Button radius ≈9px, rim 2px | O | p. 155 (scaled) |
| Check box ≈30px with ≈7px radius | O | pp. 162–163 (scaled) |
| Activation scale 1.045 | O / A | "slight increase" p. 141 |
| Drop back to stage after 0.4 s | S | p. 141 |
| 150 ms motion intervals | S | p. 97 |
| Message time: 1 s per 5 words + 1–2 s | S | p. 127 |
| List box drag threshold 15px / fade 0.2 s | S | p. 181 (not implemented beyond native scroll) |
| 44px default target, 18px option-group gap, 16px card padding | A | |
| Access point 64px quarter disc | O / A | plate 2, scaled to web |

## Not from the guide

- The Meridian Map Room business, copy, and the generated antique-map illustrations are original.
- Hover states, keyboard focus rings, tab widget, data table, skip link and inline error strips are web additions styled with the guide's vocabulary.
- The access-point glyph is an original globe outline, not the Surface mark.

Microsoft and Surface are trademarks of Microsoft Corporation. This skill is not affiliated with or endorsed by Microsoft.
