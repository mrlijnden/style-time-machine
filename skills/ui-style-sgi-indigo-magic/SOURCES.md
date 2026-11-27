# Sources

Primary source: **Indigo Magic™ User Interface Guidelines** (Silicon Graphics, Inc., Document Number 007-2167-001, 1994, 318 pages), PDF mirror at
<https://aresluna.org/ui-style-guides/SGI/Indigo%20Magic%20User%20Interface%20Guidelines%20(1994).pdf>.

Companion color reference: **IRIX® Interactive Desktop User Interface Guidelines** (Silicon Graphics, Inc., Document Number 007-2167-006, 2001 HTML edition) on aresluna.org — specifically the full-color scheme and widget comparison figures (`ch01.deskoverview-1.gif`, `ch03.windows-4.gif`, `ch03.windows-5.gif`, `ch03.windows-6.gif`), plus the aresluna.org SGI Indigo Magic screenshot plates (`sgi-indigo/1`–`9`).

Silicon Graphics, IRIS, IRIX, and Indigo Magic are trademarks of Silicon Graphics, Inc. (now part of Hewlett Packard Enterprise). All guidance in this skill is paraphrased in original wording. Not affiliated with or endorsed by Silicon Graphics, Inc. or HPE.

Legend: **stated** = written explicitly in the 1994 guidelines text.
**observed** = measured or pixel-sampled from the 1994 PDF figures, aresluna.org SGI Indigo Magic plates, and official SGI color GIF figures.
**adapted** = adjusted for modern web typography, responsive viewports, and WCAG AA contrast.

## Visual style, colour & components

| Value / rule | Status | Source location |
|---|---|---|
| "Burnished aluminum" smooth-shaded neutral chrome, `1px` black outlines around standalone widgets, flat arrow decals, integrated scrollbars with 3-groove slider grip, locate highlight on hover, and wedge-stroked menu mnemonics | stated / observed | Ch. 3, *Enhanced Graphics in the Indigo Magic Look*, pp. 38–40 (PDF pp. 64–66), Figure 3-1A–D; color figure `ch03.windows-4.gif` |
| Neutral gray default `IndigoMagic` color scheme paired with Helvetica font so color stays reserved for application content | stated / observed | Ch. 3, *Schemes for Colors and Fonts*, p. 41 (PDF p. 67), Figure 3-2 (`Color Scheme Control Panel`); color figure `ch03.windows-5.gif` |
| Pixel-sampled official SGI IndigoMagic colors: neutral chrome `#c0c0c0` (adapted to `#c2c5ca`), recessed track/read-only well `#989899` (`#a9aeb6`), Icon Catalog/canvas teal-slate `#5f8088` (`#5d7e89`), editable text field rose-clay `#b98e8e` (lightened to `#d2b2b2` for 10.6:1 contrast), red checkmark `#e80202` (`#dc1414`), blue radio triangle `#385fb7`/`#193a7c` (`#274da6`), solid `#000000` list selection highlight | observed / adapted | Color figures `ch03.windows-4.gif`, `ch03.windows-5.gif`, `ch03.windows-6.gif`, and `ch01.deskoverview-1.gif` |
| Active 4Dwm window frame & titlebar in terracotta-rose (`#b78787`, bevels `#e2c2c2`/`#6e4545`), inactive slate (`#98a0aa`), mitered corner resize cuts, left horizontal-bar window menu button, right minimize dot + maximize square | stated / observed | Ch. 3, *Window Decorations and the Window Menu*, pp. 44–47 (PDF pp. 70–73), Figure 3-3, Table 3-1; plates `sgi-indigo/1`, `sgi-indigo/3`, `sgi-indigo/5` |
| Floating Toolchest launcher (`Main` header, stacked beveled bold-oblique rows with vertical roll/cascade glyph on right), minimized workstation tiles, Desks Overview strip, and sloped binder notebook tabs | observed | Plates `sgi-indigo/1`, `sgi-indigo/3` (`Icon Catalog`), `sgi-indigo/4` (`Desks Overview`) |
| Window title bar naming (`AppName : Filename`, `AppName : Function`, spaces around `:`, no version numbers) | stated | Ch. 3, *Rules for Labeling the Title Bar*, pp. 48–49 (PDF pp. 74–75), Figure 3-5 |
| Menu bar single-word Title Case titles, `Help` far-right, ellipsis strictly for dialog-opening entries, mnemonic selection & `Ctrl+` accelerators | stated / observed | Ch. 8, *The Menu Bar and Pull-Down Menus*, pp. 158–174 (PDF pp. 184–200), plate `sgi-indigo/7` |
| Pushbuttons with `1px` black outline and recessed bevel moat on default actions; Option buttons with horizontal bar decal (`▭`) and bold-oblique current value | stated / observed | Ch. 9, *Pushbuttons* & *Option Buttons*, pp. 184–187 (PDF pp. 210–213), Figures 9-1 & 9-2; plate `sgi-indigo/5` |
| Checkboxes: rounded square well + red check mark, indented below colon group label; Radio buttons: rounded 45° diamond + blue right-pointing triangle | stated / observed | Ch. 3 p. 39–40 (Fig 3-1A); Ch. 9, *Checkboxes* & *Radio Buttons*, pp. 187–190 (PDF pp. 213–216), Figures 9-3 & 9-4 |
| Editable vs. non-editable text fields distinguished by background color; enhanced error selection tint | stated / observed | Ch. 9, *Text Fields*, pp. 192–194 (PDF pp. 218–220); color figures `ch03.windows-5.gif` & `ch03.windows-6.gif` |
| Indigo Magic Scales (interactive slider with ridged thumb & display-only progress bar with slanted right bevel) and Thumbwheels (ridged cylindrical drum + square home button) | stated / observed | Ch. 9, *Indigo Magic Scales* & *Thumbwheels*, pp. 197–201 (PDF pp. 223–227), Figures 9-7 & 9-9; plates `sgi-indigo/1`, `sgi-indigo/5`, `sgi-indigo/9` |
| Dialog layout (no menu bar, no Minimize button), icon + framed message area, standard response button order (`Yes`/`No`/`OK`/`Apply`/`Reset`/`Cancel`/`Help`), specific action verbs replacing `Yes`/`No`, naming affected entity in error messages | stated / observed | Ch. 10, *Designing Dialogs*, pp. 211–218 (PDF pp. 237–244), Figures 10-3, 10-4, 10-5 |

## Web adaptations

| Change | Original | Reason |
|---|---|---|
| **Arimo** (Apache 2.0) + **IBM Plex Mono** (SIL OFL) | Helvetica / Bold Oblique + X11 screen monospace | Freely licensed metric-compatible web fonts matching Helvetica Bold Oblique proportions |
| Lightened editable rose well (`#d2b2b2`) and active titlebar (`#b78787`) | Sampled `#b98e8e` rose field | Ensures ≥ 6.3:1 contrast on active title bars and ≥ 10.6:1 contrast in form inputs |
| Horizontal wrapping Toolchest at `≤ 780px` with `36px` touch targets | Fixed vertical X11 Toolchest | Mobile usability without losing the Toolchest visual identity |
| Enforced `14px` bottom margin on `.sgi-option-group` and native `<dialog>`/`<fieldset>` semantics | Motif RowColumn spacing | Guarantees unambiguous field separation and full keyboard/screen-reader accessibility |
