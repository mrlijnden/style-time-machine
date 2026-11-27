# Sources

Primary source: **XUI Style Guide** (Digital Equipment Corporation, order number `AA-MG20A-TE`, VMS Version 5.1, December 1988), HTML Bookreader conversion mirrored at
<https://aresluna.org/ui-style-guides/X%20User%20Interface/XUI%20Style%20Guide%20(1988)/index.html>, along with preview plates `images/ui-style-guides/xui/1.avif`–`6.avif` on `aresluna.org`.

DECwindows, DEC, VAXstation, VMS, ULTRIX, and XUI are historical trademarks of Digital Equipment Corporation. All wording in this skill is paraphrased in original prose; no vendor logos, trademarked artwork, or proprietary fonts are bundled. Not affiliated with or endorsed by Digital Equipment Corporation, Compaq, or HPE.

Legend: **stated** = written explicitly in the 1988 guide text.
**observed** = inspected from the guide's embedded figures (`figure-002.png`–`figure-039.png`) and the `aresluna.org` XUI preview images (`xui/1.avif`–`6.avif`).
**adapted** = adjusted for modern responsive web browsers and WCAG accessibility.

## Visual style, measurements & components

| Value / rule | Status | Chapter / figure |
|---|---|---|
| High-contrast 1-bit `#FFFFFF` window surfaces and `#000000` 1px/2px chrome (`#ffffff` 72–94%, `#000000` 6–28% sampled across `xui/1.png`–`6.png`) | observed | `xui/1.avif`–`6.avif`; Figs. 2-1 – 6-13 |
| Window anatomy: Title Bar (full width), Menu Bar directly beneath, Work Area below; `2px` outer border | stated / observed | Ch. 2 (`2 Windows`), Fig. 2-1 (`ZK-0070A-GE`) |
| Active title bar: solid `#000000` fill with bold `#FFFFFF` left-aligned `Application: FILENAME` title; inactive title bar: `#FFFFFF` fill with bold `#000000` title and `2px` bottom border | stated / observed | Sec. 2.1, 2.1.2, 7.1; Fig. 2-2 (`ZK-0028A-GE`) |
| Title bar buttons: Shrink-to-Icon square button on left; Push-to-Back (overlapping rectangles) and Resize (nested corner squares) on right | stated / observed | Sec. 2.1.1, 2.1.3, 2.1.4; Fig. 2-2 (`ZK-0028A-GE`) |
| Icon Box: horizontal window displaying graphic icon + text label to right; icons of open windows appear dimmed/dotted, shrunken windows appear solid double-framed | stated / observed | Sec. 2.1.1; Fig. 2-3 (`ZK-0029A-GE`) |
| Menu Bar: left-aligned bold menu names (`File`, `Edit`, …), `Help` always flush right; open menu name inverts solid black with white text | stated / observed | Sec. 2.2, 6.1; Figs. 2-4 (`ZK-0030A-GE`), 4-1 (`ZK-0039A-GE`), 6-1 (`ZK-0049A-GE`) |
| Pull-down, submenu, and pop-up menus: `1px` border + `2px` solid black drop shadow, dotted horizontal separators, `1px` rectangular outline on hovered item, solid black fill on submenu-open parent, `■` toggle mark, `●` radio mark, `[→` submenu icon, right-aligned `Alt/X` / `Ctrl/X` / `F6` accelerators, dimmed disabled items | stated / observed | Ch. 4 (`4.1`–`4.4`), Sec. 6.1.6; `xui/3.avif`, `xui/4.avif`, Figs. 4-1, 4-2, 4-3, 4-5, 6-1 |
| Paned windows: work area split by horizontal double-line sash border, independent scrollbars per pane | stated / observed | Sec. 3.1; Fig. 3-1 (`ZK-0031A-GE`) |
| Scroll bars: right/bottom strip with pentagonal hollow stepping arrows, elongated inner scroll region, wider outline slider; minimum slider `10×10px`, continuous step ~30 ms | stated / observed | Sec. 3.2, 3.2.1, 3.2.3; Figs. 3-2 (`ZK-0032A-GE`), 5-6 (`ZK-0048A-GE`) |
| Control panels & Radio Icons: double-bordered frames inside work area; chosen radio icon indicated by color inversion, thick border, appearance change, or separate area | stated / observed | Sec. 3.4, 3.4.1.3; `xui/2.avif` (`ZK-0037A-GE`), Fig. 3-5 (`ZK-0035A-GE`) |
| Toggle button (square) & Radio button (circle): `1px` outline off, `2px` border on MB1 press, **solid filled inner square / inner dot inside white gap** when on | stated / observed | Sec. 3.4.1.1, 3.4.1.2; `xui/1.avif` (`ZK-0036A-GE`) |
| Push button & Default push button: sharp `0px` rectangular `1px` box with `3px` stepped 45° extruded solid black shadow; MB1 press fills solid black; Default adds double rectangular inner border | stated / observed | Sec. 3.4.1.4, 5.4.1.1; `xui/1.avif`, Fig. 5-4 (`ZK-0046A-GE`, pixel-measured) |
| Scales: tick-marked range bar with slightly longer endpoint ticks, boxed directional pointer arrow, optional numeric readout | stated / observed | Sec. 3.4.1.5; Fig. 3-8 (`ZK-0038A-GE`) |
| Modal vs Modeless dialog boxes: Modal uses double-line outer frame with no title bar; Modeless uses standard title bar with Push-to-Back button only | stated / observed | Sec. 5.1–5.3; Figs. 5-1 (`ZK-0044A-GE`), 5-2 (`ZK-0045A-GE`) |
| Text entry fields: open-top horizontal underline with left baseline tick; selected text displays in reverse video (pending delete) | stated / observed | Sec. 5.4.2, 8.1.2; Figs. 5-1, 5-2, 5-4, 6-13 (`ZK-0056A-GE`), `xui/6.avif` |
| Option menus: bold left label + rectangular `1px` active box; popup menu overlays box and highlights label in reverse video | stated / observed | Sec. 5.4.3; Fig. 5-5 (`ZK-0047A-GE`) |
| List boxes: bordered scrolling list with solid black reverse-video selection row | stated / observed | Sec. 5.4.4; Figs. 5-6 (`ZK-0048A-GE`), 6-13 |
| Message & Caution dialog boxes: top-left solid black square icon badge (`✳` starburst for Message, `!` for Caution, wristwatch for Work in Progress); Message centers primary text and aligns instructions flush left with `Acknowledged` button; Caution phrases question and makes least destructive button default | stated / observed | Sec. 6.2.1–6.2.3; Figs. 6-9 (`ZK-0052A-GE`), 6-10 (`ZK-0053A-GE`), 6-11 (`ZK-0054A-GE`) |
| Push button order in dialogs: `OK, Cancel`, `Yes, No, Cancel`, `OK, Apply, Reset, Options..., Cancel` | stated | Sec. 5.4.1.2 |
| Capitalisation & labeling rules: Title Case for 1–3 word menu/dialog labels (articles/prepositions < 5 chars lowercase); Sentence case for 4+ words; Title Case push buttons (`OK` sole all-caps exception); avoid ALL-CAPS | stated | Appendix A (`Guidelines for Labeling Screen Objects`) |
| Color & cursor guidance: color must remain redundant and user-customizable; Select cursor black-on-yellow, Inactive cursor red-on-white | stated / observed | Sec. 1.4.3 (`Use Color Judiciously`); `xui/5.avif` / Fig. 7-2 (`ZK-0062A-GE`) |

## Web adaptations

| Adaptation | Original 1988 XUI | Reason |
|---|---|---|
| **IBM Plex Sans** (UI/headings) + **IBM Plex Mono** (paths/specs) | Linotype Helvetica / Courier / DEC bitmap fonts | Freely licensed (SIL OFL); crisp neo-grotesque proportions matching 1988 X11 Helvetica bitmaps |
| `16px` input font size, `38px` mobile button height, `14px` minimum scrollbar slider | `12pt` fixed workstation font, `10px` minimum slider | Prevents mobile Safari zoom and improves touch ergonomics |
| Subtle `#F5F5F5` hover fill on push buttons/table rows + `2px` `:focus-visible` outline | Pointer hover highlight on menus only; click-to-focus title bar | Modern web affordance and WCAG 2.2 keyboard focus visibility |
| Native `<dialog>`, `<select>`, `<input type="range">`, `<fieldset>`, `<address>` | XUI Toolkit widgets (`Dwt*`) on X11/VMS | Full semantic HTML, screen-reader support, and keyboard accessibility |
| Optional `data-theme="color"` slate-blue VAXstation GPX palette | User-customizable workstation color resources (Sec. 1.4.3) | Preserves pure 1-bit 1988 monochrome by default while supporting classic DECwindows color desktops |
