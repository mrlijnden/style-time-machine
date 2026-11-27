# Sources

Primary source: **Common Desktop Environment: Style Guide and Certification Checklist** (CDE 1.0, The Open Group / SunSoft / HP / IBM / Novell, Addison-Wesley, 1996), PDF mirror at
<https://aresluna.org/ui-style-guides/OSF%20Motif%20and%20CDE/Common%20Desktop%20Environment%20Style%20Guide%20and%20Certification%20Checklist%20(1996).pdf> (324 PDF pages).

Companion source: **Motif and CDE 2.1 Style Guide** (First Edition, October 1997, The Open Group), HTML mirror at
<https://aresluna.org/ui-style-guides/OSF%20Motif%20and%20CDE/Motif%20and%20CDE%202.1%20Style%20Guide%20(1997)/toc.htm>.

CDE, OSF, and Motif are trademarks of The Open Group. All rules in this skill are paraphrased in original words; no vendor logos, bitmaps, or proprietary fonts are copied. Not affiliated with or endorsed by The Open Group.

Legend: **stated** = explicitly written in the guide text or certification checklist.
**observed** = measured or color-sampled from the primary reference screenshots on aresluna.org (`common-desktop/1.avif`, `4.avif`; `osf-motif/1.avif`–`7.avif`) and figures rendered from the 1996 PDF.
**adapted** = adjusted for modern web browsers, responsive viewports, and WCAG accessibility.

## Visual palette & dynamic color model

| Value | Status | Source plate / page |
|---|---|---|
| Pervasive color philosophy ("virtually everything is drawn with colors, with a notable absence of black lines") and 22-color icon palette (8 static grays, 8 static colors, 5 dynamic colors: Foreground, Background, TopShadow, BottomShadow, Select + Transparent) | stated | 1996 PDF Ch. 4 (`Color Philosophy`, p. 41 / PDF p. 69; `Icon Color Palette`, p. 48 / PDF p. 76; Rule `ez`) |
| Slate teal-blue (`#5e888c` / `#5d8a8d`), dusty terracotta-mauve (`#8c515d`), inactive frame gray (`#969696`), TopShadow (`#90cbd1`), BottomShadow (`#2a3e41`), Select (`#45666b`), Foreground (`#ffffff`) | observed | Pixel-sampled from `common-desktop/1.avif` (CDE Icon Editor, Figure 4-7, p. 49 / PDF p. 77) |
| Warm putty-stone Front Panel and Motif dialog interiors (`#c2c0bc` harmonizing `#d8d8d8`/`#c8c8c8` and `#b4b4b4` Motif gray), with 2px chiseled bevels lighted from top-left | observed / stated | `common-desktop/4.avif` (Figure 4-4, p. 46 / PDF p. 74), `osf-motif/2.avif`, 1996 PDF Figure 4-18 (`lighted from the top left edge`, p. 64) |
| Editable text fields and scrolling lists use crisp light backgrounds (`#f5f4f0` / `#ffffff`) inside 2px recessed bevels | observed | 1996 PDF Figure 7-1 (p. 105 / PDF p. 133) and Figure 7-2 (p. 110 / PDF p. 138) |

## Windows, controls & layout

| Value | Status | Source plate / page |
|---|---|---|
| Primary window decorations: outer resize border with corner handles, top-left Window Menu button `[—]`, centered Title, top-right Minimize `[▪]` and Maximize `[□]` | stated / observed | 1996 PDF Ch. 5 (`Window Decorations`, Rule `ad`, Figure 5-1, p. 71 / PDF p. 99); `osf-motif/3.avif` |
| Secondary windows omit Minimize, Maximize, and resize handles unless resizing is genuinely useful | stated / observed | 1996 PDF Ch. 5 Figure 5-2 (p. 72 / PDF p. 100); Ch. 7 Rule `cv` (p. 101 / PDF p. 129) |
| Menu Bar holds cascading buttons in order `File Edit View Options Help`, with `Help` strictly right-justified and underlined keyboard mnemonics | stated / observed | 1996 PDF Ch. 6 (`Menu Bar Layout`, Rules `6-5`, `bn`, pp. 78–80 / PDF pp. 107–108; Figure 5-1; Figure 6-1, p. 94 / PDF p. 122); `osf-motif/7.avif` |
| Tool bars appear only with a Menu Bar, contain only redundant menu actions, and dim when corresponding menu items dim | stated / observed | 1996 PDF Ch. 6 (`Tool Bar Guidelines`, Rules `fd`, `fe`, `ff`, Figure 6-1, p. 94 / PDF p. 122) |
| CDE Front Panel: left/right ribbed drag handles, clock, app icons with subpanel drawer buttons (`▲`/`▼`) perched above them, central Lock + 2×2 workspace switcher (`One`, `Two`, `Three`, `Four`) + Exit, and slide-up Subpanel with `Install Icon` drop zone | observed / stated | `common-desktop/4.avif`, 1996 PDF Figure 4-4 (`Front Panel and Subpanels`, p. 46 / PDF p. 74) |
| Diamond-shaped Motif radio buttons, square recessed checkboxes, Motif option menu with raised horizontal bar indicator, and recessed moat around default push button | observed | `osf-motif/2.avif` (`Xed` dialog), 1996 PDF Figure 7-1 (p. 105 / PDF p. 133), Figure 7-2 (p. 110 / PDF p. 138), Figure 8-1 (p. 132 / PDF p. 160) |
| Motif scrollbar: recessed trough, raised proportional slider thumb, beveled `▲`/`▼` arrow buttons | observed | `osf-motif/4.avif`, `osf-motif/6.avif`, 1996 PDF Figure 7-2 (p. 110 / PDF p. 138) |
| Left-to-right, top-down dialog layout; right-aligned labels beside stacked text fields; global dialog buttons in a single row at the bottom separated by an etched horizontal rule | stated / observed | 1996 PDF Ch. 7 Rules `dl`, `dm`, `dn` (pp. 105–106 / PDF pp. 133–134); Motif 2.1 `Designing Controls Within Windows` (`motifsn0.htm`) |

## Voice, copy & interaction rules

| Value | Status | Source plate / page |
|---|---|---|
| Window title capitalization (initial capitals), spaced colon (`App : Dialog`) for pop-ups, spaced hyphen (`App - File`) for loaded files | stated | 1996 PDF Ch. 6 Rules `bg`, `bh`, `bi`, `bj` (p. 96 / PDF p. 124) |
| Standard dialog button labels (`OK`, `<command>`, `Apply`, `Retry`, `Reset`, `Cancel`, `Help`), dimmed unavailable controls, non-destructive default button | stated | 1996 PDF Ch. 7 Rules `cq`, `cr`, `cs`, `6-18` (pp. 102–108 / PDF pp. 130–136) |
| Three-part ErrorDialog copy (what happened, why, how to recover) in plain non-Unix terms, plus lower-margin informational status messages | stated / observed | 1996 PDF Ch. 8 (`Error Messages`, Rules `gc`, `gd`, Figure 8-1, pp. 132–133 / PDF pp. 160–161; Figure 8-2, p. 136) |
| Single focused control per active window; hide text cursor in unfocused fields | stated | Motif & CDE 2.1 Style Guide (`CDE Application Design Guidelines`, `motifsj2.htm`) |

## Web adaptations

| Change | Original | Reason |
|---|---|---|
| **Arimo** (Apache 2.0) + **IBM Plex Mono** (SIL OFL) | X11 Helvetica / Lucida Sans + Lucida Typewriter | Freely licensed metric equivalents without proprietary system fonts |
| High-contrast `#000000` ink on `#c2c0bc` putty (`11.5:1`), `#ffffff` on `#8c515d` mauve (`6.1:1`), `#7b1d2e` error ink on `#f4e2e5` (`8.1:1`) | Dynamic X11 color pairs tuned for 1996 CRT displays | Meets WCAG AA+ contrast on modern HiDPI screens |
| `30px` minimum control height, `16px` mobile input font size, responsive menu toggle & wrapping Front Panel | Fixed-pixel X11 workstation geometry (1024×768+) | Prevents mobile zoom and horizontal overflow at `390px` |
| Native `<dialog>`, `<fieldset>`, `<select>`, `<input type="date|time">`, `:focus-visible` outlines, and `prefers-reduced-motion` | XmDialogShell / XmForm X11 widgets | Full keyboard, touch, and screen-reader accessibility |
