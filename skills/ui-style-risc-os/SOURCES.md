# Sources — RISC OS 3 (Acorn, 1993)

## Primary source
- **RISC OS 3 Style Guide** (Issue 1, July 1993, Acorn Computers Limited, ISBN 1 85250 148 0, Part No. 0470,296)
  - Archived PDF: <https://aresluna.org/ui-style-guides/RISC%20OS/RISC%20OS%20Style%20Guide%20(1993,%20v1).pdf>
- **Reference colour screenshots** (aresluna.org RISC OS gallery):
  - `https://aresluna.org/images/ui-style-guides/risc-os/cover.avif` (Guide cover)
  - `https://aresluna.org/images/ui-style-guides/risc-os/1.avif` (`Resources:$.Apps` directory window — inactive grey title bar, 3D gadgets, scrollbar, pixel app sprites)
  - `https://aresluna.org/images/ui-style-guides/risc-os/2.avif` (`Save as` dialogue — active warm cream `#eeeeaa` title bar, red caret, writable field, option button, recessed cream-trough default `Save` button)
  - `https://aresluna.org/images/ui-style-guides/risc-os/3.avif` (`Type style` dialogue — etched group boxes `Font`/`Size`, slabbed display fields + blue-arrow pop-up menu buttons, adjuster arrows `▽ △`, cream-trough `Apply` default button)
  - `https://aresluna.org/images/ui-style-guides/risc-os/4.avif` (`Draw` floating menu over bottom Icon Bar & Wimp 4 grey desktop backdrop)

## Stated values from the 1993 Style Guide
- **Window anatomy & terminology** (Chapter 7, *Parts of a window*, p. 27 / PDF p. 36): Back icon, Close icon, Title bar, Toggle size icon, scroll bar, slider, scroll arrows, Adjust size icon; capitalisation rules for chrome terms.
- **Window cascade & colours** (Chapter 16, *Windows*, p. 95 / PDF p. 104): First window centred; subsequent windows offset `48 OS units` downward; Wimp 7 (black) on Wimp 2 (grey) for inactive title, Wimp 7 on Wimp 12 (cream) for active title with input focus; scroll bar outer Wimp 3, inner Wimp 1.
- **Icon bar layout & sprite geometry** (Chapter 3, p. 10 / PDF p. 19; Chapter 5, pp. 17–18; Chapter 16, *Sprites*, pp. 93–94 / PDF pp. 102–103): Large icons `68×68 OS units`, small icons `34×34 OS units`, file icons square with `4 OS unit` black border (Wimp 7), irregular outlines for application icons; devices/filing systems on left of icon bar, applications on right.
- **Menu rules, sizes & colours** (Chapter 8, pp. 35–45 / PDF pp. 44–54; Chapter 16, pp. 95–96 / PDF pp. 104–105): No per-window menu bars; floating menus opened via Menu button; `44 OS units` item height; icon bar menu opens `96 OS units` above screen base; Wimp 7 on Wimp 2 title, Wimp 7 on Wimp 0 body, Wimp 2 on Wimp 0 shaded items; dotted horizontal group dividers; sentence case (`Set type`, not `Set Type`); ticks (`✓`) for toggles; ellipsis `…` for persistent dialogue boxes (never combined with submenu arrow).
- **Dialogue box controls & exact OS unit measurements** (Chapter 9, pp. 47–65 / PDF pp. 56–74; Chapter 16, *Dialogue boxes*, pp. 97–101 / PDF pp. 106–110):
  - Action button (`R5,3`): `52 OS units` tall (`13px` in Mode 12), equal width in rows.
  - Default action button (`R6,3`): `68 OS units` tall (`17px` in Mode 12), always bottom-right, one per dialogue box.
  - Writable field: `52 OS units` tall, black (7) on white (0), pressing Return triggers default action.
  - Display field (`R2`): `52 OS units` tall, black (7) on grey (1), recessed slab.
  - Option button (`soptoff,opton`) & Radio button (`sradiooff,radioon`): `44 OS units` tall, text to right.
  - Adjuster arrows (`sdown`/`sup`): `32 OS units` square, `0` gap between them, down on left / up on right, `8 OS units` to right of field.
  - Slider: 3 stacked icons — `R2` recessed well, white (0) background track, dark grey (5) value bar.
  - Pop-up menu icon (`R5;sgright,pgright`): `44 OS units` square, to right of display value; opens menu immediately to right.
  - Text labels: right-aligned when abutting controls on the right; **never terminated with a colon (`:`)** (p. 100).
  - Group box (`R4`): label overlaid on top rule `16px` from left; `8px` horizontal / `4px` vertical clearance (p. 101).
  - Minimum gap between sibling components: `8 OS units` (p. 97).
- **Standard dialogue boxes & copy** (Chapter 9, pp. 44, 52, 56–64 / PDF pp. 53, 61, 65–73): Info box (`About this program`, p. 44), `Save as` (p. 57), `Type style` (p. 60), modified file warning (`Discard` / `Cancel` / `Save`, p. 61), plain-English errors (`Please fill in the Value field`, p. 64), `Upright`/`Sideways` orientation labels (p. 56).
- **Colour & monochrome/greyscale guidance** (Chapter 12, pp. 79–80 / PDF pp. 88–89): Design must remain usable on monochrome/greyscale displays (Acorn A4 portable); blue is low-salience and suits gridlines/guides; reverse text out of background for selection.

## Sampled / observed & web-adapted values
- **Exact sampled RGB hex values** (measured via Python PIL from `1.png`–`4.png`):
  - `#ffffff` (Wimp 0), `#dddddd` (Wimp 1), `#bbbbbb` (Wimp 2), `#999999` (Wimp 3), `#777777` (Wimp 4), `#555555` (Wimp 5), `#000000` (Wimp 7), `#004499` / `#004486` (Wimp 8), `#00cc00` / `#00cb00` (Wimp 10), `#eeeeaa` / `#eeeda9` (Wimp 12 active title bar & cream default-button trough), `#dd0000` (red I-beam caret observed in `2.png` and `3.png`).
- **Web adaptations (explicitly marked):**
  - Mode 12 OS unit heights scaled to comfortable web tap/reading targets (`30px` buttons, `32px` fields, `16px` input text to prevent iOS zoom, `38px` mobile buttons).
  - Inline error copy darkened from Wimp 11 `#dd0000` to `#aa0000` to exceed WCAG AA (`5.4:1` on `#dddddd`), while preserving `#dd0000` for the caret.
  - Added subtle hover tint (`#e4e4e4`) on buttons, `:focus-visible` outlines, and `Menu ▾` toolpane trigger for touch/keyboard discoverability.
  - Free fonts: Arimo (Apache 2.0, for Acorn Homerton), Tinos (Apache 2.0, for Acorn Trinity), IBM Plex Mono (SIL OFL, for Acorn Corpus).
