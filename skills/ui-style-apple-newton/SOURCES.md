# Sources

Primary source: **Newton 2.0 User Interface Guidelines** (Apple Computer, Inc., April 1996, 307 pages), PDF mirror at
<https://aresluna.org/ui-style-guides/Apple%20Newton/Newton%202.0%20User%20Interface%20Guidelines%20(1996).pdf>.

Companion screenshots inspected from the aresluna.org archive:
`images/ui-style-guides/newton/cover.avif` and `1.avif`–`7.avif`.

© 1996 Apple Computer, Inc. All guidance in this skill is paraphrased in original words. Apple, Newton, and MessagePad are trademarks of Apple Inc.; this skill is inspired by Apple Newton 2.0 and is not affiliated with or endorsed by Apple.

Legend: **stated** = explicitly specified in the 1996 HIG text.
**observed** = pixel-sampled or visually measured from `newton/1.png`–`7.png` and figures in the 1996 PDF.
**adapted** = scaled or extended for modern web browsers, typography, and accessibility.

## Visual style, borders & colours

| Value | Status | Page / figure |
|---|---|---|
| Pure 1-bit monochrome screen: `#FFFFFF` white view fill (default for container views) and `#000000` black ink; 50% checkerboard dither for gray surfaces | stated & observed | p. 2-9 (`View Fill`), `newton/1.png`–`7.png` (PIL pixel histogram: 100% `#ffffff` & `#000000`) |
| Matte border (movable views & slips): 5px gray checkerboard band edged by 1px black outer line, 5px corner roundness, 1px inner inset, plus top-center semicircular white drag handle notch | stated & observed | p. 2-6 (Fig. 2-4), p. 2-15 (Fig. 2-14), `newton/1.png`, `2.png`, `4.png`, `7.png` |
| Striped "airmail" border (Routing Slips): square corners, pairs of short 45° right-slanting lines framed in 1px black; postage-stamp transport badge top-right; thin stippled seam shadow separating top envelope from slide-out lower panel | stated & observed | p. 2-7 (Fig. 2-5), p. 2-8 (Fig. 2-8), pp. 7-12–7-13 (Fig. 7-8) |
| Wavy border (Notification & Confirmation Alerts): heavy black scalloped/wavy frame; Notification Alert has circled `i` top-left + Close box bottom-right; Confirmation Alert has `OK`/`Cancel` (or specific verbs) and no Close box | stated & observed | p. 2-7 (Fig. 2-6), pp. 2-17–2-19 (Fig. 2-16, 2-18) |
| Plain border (stationary views & pop-up pickers): medium-weight 2px solid black rounded rectangle | stated & observed | p. 2-8 (Fig. 2-7), `newton/1.png` (May 1955 date picker) |
| Drop shadows prohibited on views (except the functional routing-slip seam shadow) | stated | pp. 2-8–2-9 (Fig. 2-8) |
| Top Folder Tab bar: solid black header bar with white clock/date on left and white rounded-top folder-tab cutout (`◆ Folder`) seamlessly opening into the white canvas below | stated & observed | p. 2-10 (Fig. 2-9), `newton/1.png`, `2.png`, `4.png`, `5.png` |
| View title: centered 10pt bold System font + optional icon ≤11px tall + triple underline; never clickable, never ends with a colon | stated & observed | pp. 2-4–2-5 (Fig. 2-3), `newton/1.png` |
| Separator bar: left Item Info icon + 9–10pt bold item title + 2px heavy black line + right folder name + Filing & Action picture buttons | stated & observed | pp. 2-11–2-12 (Fig. 2-11), `newton/1.png`, `2.png` |
| Status bar: 2px black horizontal line inset 2px from left/right edges at the bottom of the main view, anchoring left-grouped (`i`, `◆ New`, `◆ Show`) and right-grouped (Filing, Action, large Close box) buttons | stated & observed | p. 2-11 (Fig. 2-10), p. 3-12 (Fig. 3-12), p. A-1, `newton/2.png`, `4.png`, `5.png` |
| Overview & hardware bar: round black Overview button centered between Universal Scroll Arrows; Overview displays checkbox column + vertical gray divider + summary lines with inverted selection | stated & observed | pp. 2-44–2-47 (Fig. 2-37, 2-38, 2-39) |

## Controls, typography & copy

| Value | Status | Page / figure |
|---|---|---|
| Text buttons: 13px inner height + 2px black rounded border, 9pt bold System font, 3–4px side margins, 3px gap between adjacent buttons (min 2px), 4px gap to view border; `◆` prefix when button pops up a picker | stated & observed | pp. 3-3–3-4 (Fig. 3-3), p. 3-13 (Fig. 3-13), pp. A-2–A-3 |
| Close boxes: always bottom-right; regular small Close box when alone, large Close box (same height as text buttons) on status bars or beside action buttons | stated & observed | pp. 3-14–3-16 (Fig. 3-14, 3-15, 3-16), p. A-2 |
| Radio buttons: dotted oval/circle when off, solid filled black circle when on (2–7 per cluster) | stated & observed | pp. 3-16–3-18 (Fig. 3-17), `newton/4.png` |
| Checkboxes: small dotted square box when off, bold check mark (`✓`) when on | stated & observed | pp. 3-18–3-19 (Fig. 3-18), p. 2-7 (Fig. 2-5) |
| Sliders & progress: filled black left track + dotted right track + diamond-shaped knob; barber-pole diagonal stripe progress bar inside dotted frame | stated & observed | p. 3-20 (Fig. 3-20), `newton/5.png`, `newton/7.png` |
| List pickers: triggered by `◆` label/button (kept inverted while open), `✓` marks active state/value (never commands), dotted separator lines between general groups, solid separator reserved for storage stores | stated & observed | pp. 4-2–4-9 (Fig. 4-1, 4-4, 4-5, 4-6), p. A-2 |
| Input lines: dotted horizontal writing baselines (no enclosing box), optional `◆` picker label on left | stated & observed | pp. 6-9–6-12 (Fig. 6-7, 6-8), `newton/1.png`, `2.png`, `4.png` |
| System vs User fonts: bold System font (9–10pt) for application voice; Casual (10–12pt) for user-editable values | stated | p. A-4 (`Fonts`) |
| Capitalization & punctuation: book-title case for titles/buttons/radios, sentence case for checkboxes/labels/picker items; no colons on titles/headings/labels; no ellipses (`...`) on buttons or picker items | stated | pp. A-3–A-4 (`Capitalization`, `Punctuation to Avoid`), pp. 2-5, 3-4, 4-3 |

## Web adaptations

| Change | Original | Reason |
|---|---|---|
| Fonts: **IBM Plex Sans** (System UI), **Kalam** (Casual user values), **IBM Plex Mono** (numeric fees/dimensions) | Proprietary Espy Sans / Simple & Casual | Freely licensed (OFL), preserves Newton's strict system-vs-user voice contrast |
| ~2× pixel scaling (`13px`→`28px` buttons, `3px`→`6px` button gap, `9–10pt`→`13–15px`) | 240×320 MessagePad 120 LCD | Modern high-DPI legibility and accessible pointer/touch target sizes |
| Optional `data-theme="lcd"` (`#C8D0C4` / `#111711`) | Physical reflective passive-matrix MessagePad LCD | Lets sites evoke hardware patina while keeping the 1-bit HIG white default |
| Hover underline + `2px` `:focus-visible` outlines | Pen-only tap inversion (no hover) | Keyboard accessibility and desktop cursor affordance without breaking 1-bit aesthetic |
