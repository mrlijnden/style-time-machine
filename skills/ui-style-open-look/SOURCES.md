# Sources

Primary source: **OPEN LOOK Graphical User Interface Application Style Guidelines** (Sun Microsystems, Inc., Addison-Wesley, 1990, ISBN 0-201-52364-7), PDF mirror at
<https://aresluna.org/ui-style-guides/OPEN%20LOOK/Open%20Look%20Graphical%20User%20Interface%20Application%20Style%20Guidelines%20(1990).pdf> (418 pages), along with the companion **OPEN LOOK Graphical User Interface Functional Specification** (1989).

OPEN LOOK is a trademark of AT&T; originally developed by Sun Microsystems and AT&T. All wording in this skill is paraphrased. Not affiliated with or endorsed by Sun Microsystems, Oracle, or AT&T.

Legend: **stated** = written in the guide text.
**observed** = inspected from the guide's reference plates (`open-look-guidelines/1.png`–`5.png` on aresluna.org and scanned figures in the 1990 book).
**adapted** = adjusted for modern web screens and accessibility.

## Visual style & components

| Value | Status | Plate / section |
|---|---|---|
| Stippled 50% grey workspace background with crisp 1-bit monochrome / light-grey windows | observed | Plate 1 (`Base windows`, `Workspace`) |
| Base windows: 1px solid `#000` frame, **L-shaped corner resize handles** at all four corners, square window menu button `[▾]` at top-left, centered bold title, control area bar below with pill-shaped buttons (`File ▾`, `View ▾`, `Edit ▾`, `Props ▾`) | observed / stated | Plate 1, Ch. 3 (`Base Windows`, `Controls`) |
| Command & menu buttons: **pill-shaped rounded caps** (`border-radius: 999px`), 1px black border with reinforced 2px bottom/right weight; menu buttons include a hollow downward triangle `▾`; **default button** displays an inner pill ring inside the outer pill border (`Apply`, `Save`) | observed / stated | Plates 1, 3, 5 (`Buttons`, `Notices`) |
| Pop-up / Property windows: solid `#000` inverted titlebar with white title text when active (or stippled header while a notice is open), plus a **pushpin** on the left that visually pins into a circular hole to keep the window open | observed / stated | Plates 1, 2, 3, 5 (`Pop-up Windows`, `Property Windows`) |
| Pop-up menus: 1px black border, **stippled halftone drop shadow** right & bottom, optional pushpin + bold title over a horizontal rule, pill outline around the default item, solid inverted black pill when selected, hollow `▷` mark for pull-right submenus | observed / stated | Plates 2, 3 (`Workspace`, `Button menu group`) |
| Exclusive settings: abutting crisp rectangular cells (`8 | 10 | 12`); chosen setting gets a **2px solid black border** | observed / stated | Plate 1 (`Size: 8 10 12`), Ch. 3 (`Exclusive Settings`) |
| Non-exclusive settings: separated rectangular tiles (`Bold`, `Italic`); active choices get a **2px solid black border** | observed / stated | Plate 1 (`Look: Bold Italic`), Ch. 3 (`Nonexclusive Settings`) |
| Abbreviated menu button: small square `[▾]` box beside the current setting value (`Font: [▾] Roman`) | observed / stated | Plate 1, Ch. 3 (`Abbreviated Buttons`) |
| Scrolling cable-and-elevator scrollbar: rectangular top/bottom **cable anchors**, vertical proportional **cable** (thick black bar + stippled lower track), and 3-part **elevator box** (`▲` | drag box | `▼`) | observed / stated | Plates 1, 4 (`Scrolling`, `Scrolling Lists`) |
| Text fields: bold right-aligned label with colon + crisp single 1px bottom underline (`File Name: Document1`) | observed / stated | Plate 5 (`Text Fields`) |
| Notices: double-bordered white modal box (`1px` outer + `2px` gap + `1px` inner) with dramatic **stippled drop shadow**, concise message, and pill action buttons (`Save` double-ringed default, `Discard`) | observed / stated | Plate 5 (`Notices`) |
| Hierarchical scrolling list: bold parent header with diamond bullet `◆`, horizontal rule, bulleted child items, vertical cable-and-elevator scrollbar on the right | observed | Plate 4 (`Hierarchical Scrolling Lists`) |

## Web adaptations

| Change | Original | Reason |
|---|---|---|
| Font: **IBM Plex Sans** (UI/headings) + **IBM Plex Mono** (code/document pane) | Lucida Sans / Sun bitmap Lucida | Freely licensed (OFL), crisp geometric humanist clarity matching Lucida's open counters |
| Interactive pushpin toggles `aria-pressed` (visually inserting the pin into the hole) and keeps property panels docked | X11/OpenWindows window manager pin | Authentic interactive homage on the web |
| Keyboard focus ring (`2px solid #000` with `2px` white halo) | Pointer-follows-focus or click-to-type | WCAG keyboard visibility |
| Optional 3D Sun OpenWindows 2.0 steel-grey tint (`data-theme="3d"`) alongside authentic 1989 monochrome (`default`) | 1-bit monochrome & 3D OPEN LOOK color spec | Honors both the 1989 monochrome plates and Sun's 1990 3D grey workstation look |
