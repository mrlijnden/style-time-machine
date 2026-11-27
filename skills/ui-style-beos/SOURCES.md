# Sources

Primary source: **BeOS User Interface Guidelines** (*The Be Book*, for BeOS Release 4.5 "Genki", Be, Inc., April–June 1999), HTML mirror at
<https://aresluna.org/ui-style-guides/BeOS/BeOS%20User%20Interface%20Guidelines%20(1999)/index.html>.

Chapters consulted:
- [Windows: Introduction](https://aresluna.org/ui-style-guides/BeOS/BeOS%20User%20Interface%20Guidelines%20(1999)/Windows/WindowsIntro.html)
- [Windows: Creating a Window](https://aresluna.org/ui-style-guides/BeOS/BeOS%20User%20Interface%20Guidelines%20(1999)/Windows/WindowsCreation.html)
- [Windows: Fine-Tuning a Window](https://aresluna.org/ui-style-guides/BeOS/BeOS%20User%20Interface%20Guidelines%20(1999)/Windows/WindowsUse.html)
- [Drag and Drop](https://aresluna.org/ui-style-guides/BeOS/BeOS%20User%20Interface%20Guidelines%20(1999)/DragNDrop/Drag.html)

BeOS is a trademark historically held by Be, Inc. (later acquired by Palm, Inc. / Access Co.). All descriptions in this skill are paraphrased in original wording. Not affiliated with or endorsed by Be, Inc., Access Co., or Haiku, Inc.

Legend:
- **stated** = explicitly specified in the 1999 BeOS User Interface Guidelines text.
- **observed** = directly pixel-sampled or measured from the official Be Inc. figures (`Windows/art/*.gif` and showcase plates `images/ui-style-guides/beos/1.avif`–`5.avif` on aresluna.org).
- **adapted** = adjusted for modern web screens, freely licensed fonts, and WCAG accessibility.

## Visual style, measurements & palette

| Value / Rule | Status | Source figure / section |
|---|---|---|
| Active window title tab fill `#f8c800`, bright top/left bevel `#f8f850`, warm amber shadow `#b08000` / `#986000` | observed | `DocumentLook.gif`, `WindowParts.gif`, `4.avif` (`Large` / `Small` tabs) |
| Inactive window title tab fill `#e8e8e8`, `#f8f8f8` highlight, `#505050` bold text, greyscale close/zoom boxes | observed | `FloaterSubOn.gif` (`Out` inactive window behind `In` + `Floater`) |
| Partial-width title tab projecting above top-left of window frame; Shift-draggable along top edge; close box left, double-square zoom box right | stated / observed | `WindowsCreation.html` (§1.1.2 Title Tab), `4.avif`, `FloaterSubOn.gif` |
| Window border thickness: thick `5px` (`#989898` / `#f8f8f8` / `#d8d8d8` / `#888888` / `#606060`), thin `3px` (`#989898` / `#d8d8d8` / `#989898`), line `1px`, or none | stated / observed | `WindowsCreation.html` (§1.1.1 Border), `Borders.gif`, `DocumentLook.gif`, `FloatingLook.gif` |
| Six window looks (`B_DOCUMENT_WINDOW_LOOK`, `B_TITLED_WINDOW_LOOK`, `B_FLOATING_WINDOW_LOOK`, `B_MODAL_WINDOW_LOOK`, `B_BORDERED_WINDOW_LOOK`, `B_NO_BORDER_WINDOW_LOOK`) and three feels (Normal, Floating, Modal) with subset/app/all scopes | stated | `WindowsCreation.html` (§1.2 The Looks, §2 Window Feels, §4 Window Types) |
| Resize controls: Document look uses a bottom-right square `resize box` with triangular dot stipple; Titled/Floating use a subtle `resize corner`; Modal/Bordered omit it | stated / observed | `WindowsCreation.html` (§1.1.3 Resize Control), `Resize.gif`, `DocumentLook.gif` |
| Panel background `#d8d8d8` (`B_PANEL_BACKGROUND_COLOR`), toolbar `#e0e0e0`, document/input interior `#ffffff` / `#f8f8f8` | observed | `1.avif`, `3.avif`, `5.avif`, `FilePanelParts.gif` |
| Electric cobalt blue active text-field focus border `#0000e0` / `#0000e5` (`B_KEYBOARD_NAVIGATION_COLOR`) | observed | `FilePanelParts.gif` (`Untitled 1` focused filename field) |
| Standard button: `#e8e8e8` face, `1px #606060` outer border with `1–2px` beveled corners, `#ffffff` top-left highlight, `#b8b8b8` bottom-right shadow; disabled button `#989898` border and `#808080` ink | observed | `1.avif` (`Cancel`, `Don't Save`), `5.avif` (`Defaults`, `Revert`) |
| Default button: wrapped in a recessed rectangular double-frame groove (`3px` padding around button) | observed | `1.avif` (`Save`), `FilePanelParts.gif` (`Save`) |
| `BAlert` modal window: thick modal frame, no title tab, `#b8b8b8` left vertical stripe with isometric golden `!` alert icon straddling the seam, concise question, right-aligned buttons | stated / observed | `WindowsIntro.html`, `Alert.gif`, `1.avif` |
| `BBox` group boxes (etched grey/white bevel border with bold legend), square white inset checkboxes, `BSlider` (dark `#505050` groove, tick marks underneath, beveled rectangular thumb with 3 vertical dots) | observed | `3.avif` (`Text`, `Pen`), `5.avif` (`Keyboard` preference panel) |
| Tracker-style file list: beveled `#d8d8d8` column headers with sorted column underlined, paired double-arrow scrollbars (`▲▼` at both ends) with 3-dimple thumb, and item-count status strip | observed | `FilePanelParts.gif`, `3.avif` |
| Window titling rules (leaf filename, `Untitled N`, single-window app name, concrete palette noun) and closing last window quits app | stated | `WindowsUse.html` (§1 Window Titles, §2 Opening and Closing Windows) |
| Classic BeOS R4 blue-teal desktop backdrop `#336698` and top-right Deskbar with clock and running normal-window list | stated / observed | `WindowsCreation.html` (§2.3 Deskbar window list) & BeOS R4 system defaults |

## Web adaptations

| Change | Original (BeOS R4) | Reason |
|---|---|---|
| Typography: **Arimo** (Apache 2.0) + **IBM Plex Mono** (SIL OFL) | Bitstream Swis721 BT & Courier10 BT | Freely licensed web fonts matching Swiss grotesque proportions and crisp monospace legibility |
| Abstract 4-tile geometric Deskbar mark | Trademarked Be leaf logo | Avoid vendor trademarks per legal requirements while honoring the Deskbar corner badge silhouette |
| Subtle hover feedback + `2px solid #0000e5` `:focus-visible` outlines | Pointer click states & `1px` cobalt border | Modern keyboard accessibility and clear interactive affordance |
| Muted text `#4a4a4a` (`6.1:1` on `#d8d8d8`) and error red `#b00020` (`5.6:1` on `#d8d8d8`) | Lighter `#808080` grey captions | Meets WCAG AA contrast across both white and `#d8d8d8` panel surfaces |
| Mobile top Deskbar strip (`.beos-mobilenav`) & `16px` mobile inputs below `760px` | Fixed desktop CRT monitor (`800×600`+) | Responsive usability and preventing iOS Safari input zoom |
