# Sources

Primary sources:
- **NeXTSTEP 3.0 User Interface Guidelines** (NeXT Computer, Inc., Release 3.0, 1992), 92-page digital PDF rebuilt from the original NeXTSTEP RTFD documentation with original vector EPS line art and uninterpolated 2-bit TIFF screen captures, mirrored at
  <https://aresluna.org/ui-style-guides/NeXT/NeXTSTEP%203.0%20User%20Interface%20Guidelines%20(1992).pdf>
- **NeXTSTEP User Interface Guidelines** (NeXT Computer, Inc. / Addison-Wesley, 1993, ISBN 0-201-63250-0), print edition mirrored at
  <https://aresluna.org/ui-style-guides/NeXT/NeXTSTEP%20User%20Interface%20Guidelines%20(1993).pdf>
- Supplementary early reference plates: **NeXTstep Concepts** (1990) screenshots (`nextstep-concepts/1.avif`–`8.avif`) on <https://aresluna.org>.

NeXTSTEP is a trademark historically owned by NeXT Computer, Inc. (acquired by Apple Inc.). All prose in this skill is paraphrased in original language. Not affiliated with or endorsed by NeXT or Apple.

Legend:
- **stated** = explicitly specified in the guideline prose.
- **observed** = sampled or measured directly from the uninterpolated 2-bit TIFF captures in the 1992 PDF (`nextstep30.pdf`) and `nextstep-concepts` plates.
- **adapted** = modified for modern web browsers, responsive viewports, or WCAG accessibility.

## Colour & shading

| Value | Status | Page / figure |
|---|---|---|
| 4-shade MegaPixel grayscale palette: `#000000` (pure black), `#555555` (33% dark gray), `#aaaaaa` (67% light gray), `#ffffff` (pure white) | observed / stated | Ch. 1, pp. 3–8 (pixel-sampled from 2-bit TIFFs on pp. 3, 5, 6, 7, 8) |
| Workspace backdrop filled in `#555555` dark gray | observed | Ch. 1, p. 3 (`A Visual Guide to the User Interface`), p. 6 (`Application Icons`) |
| Window chrome, panels, buttons, menu commands, Dock tiles, and unselected browser lists filled in `#aaaaaa` light gray | observed | Ch. 1, pp. 4–8; Ch. 6, p. 56; Ch. 7, pp. 76–78 |
| Key window title bar: solid `#000000` with centered bold `#ffffff` title; Main window (when a panel is key): solid `#555555` with `#ffffff` title; Inactive/other windows: `#aaaaaa` with `#000000` title | stated / observed | Ch. 1, pp. 3–4; Ch. 4, p. 35 (`The Key Window`, `The Main Window`) |
| Active/pressed buttons, active/attached menu commands, and selected browser/list rows highlight in solid `#ffffff` with `#000000` ink | observed | Ch. 1, pp. 5–8; Ch. 6, p. 58; Ch. 7, p. 77 (`Changing the Button's Appearance during a Click`) |
| Disabled menu commands and disabled buttons dimmed in `#555555` gray text and unresponsive to clicks | stated / observed | Ch. 6, pp. 56, 61–62; Ch. 7, p. 76 |
| High-contrast crimson inline error (`#7a0000` on `#ffffff` callout) | adapted | Modern WCAG AA/AAA form error visibility |

## Windows, menus, controls & Dock

| Value | Status | Page / figure |
|---|---|---|
| Standard window parts: `~24px` title bar, left miniaturize button, right close (`×`) button, white content area, `8px` three-segment notched bottom resize bar | stated / observed | Ch. 1, p. 4 (`Standard Windows`); Ch. 4, pp. 32, 39 |
| Floating vertical Main Menu at top-left (no horizontal top menu bar); black title bar with left-aligned bold app name; right-pointing triangle (`▸`) for submenus or single-char keyboard alternative; attached submenus open flush right; torn-off submenus gain a close button | stated / observed | Ch. 1, p. 5 (`Menus`); Ch. 6, pp. 56–58 (`How Menus Work`, `Keeping a Submenu Attached`, `Tearing Off an Attached Submenu`) |
| Menus never display checkmarks or arbitrary state glyphs; toggle commands flip their verb (`Show Ruler` ↔ `Hide Ruler`) | stated | Ch. 6, pp. 60, 62 (`Graphical Devices in Menu Commands`) |
| Three ASCII periods (`...`, not the ellipsis character) only on commands that always open a non-warning panel; omitted on warning panels and standard-window commands | stated | Ch. 6, p. 60 (`Commands that Bring Up Panels`); Ch. 7, p. 76 |
| Left-side vertical scroller with 2-bit dithered track (`bar`), raised beveled `knob` with centered circular dimple, and paired `▲ ▼` `scroll buttons` grouped at the bottom; bottom horizontal scroller with `◀ ▶` grouped at the left | stated / observed | Ch. 1, pp. 4, 8 (`Scrollers`); Ch. 7, pp. 82–84 (`How Scrollers Work`) |
| Action buttons: sharp rectangular 2px beveled gray face; default action button carries the bent Return symbol on the right, which disappears when its window is not the key window | stated / observed | Ch. 1, p. 6 (`Buttons`); Ch. 7, pp. 75–77 (`Making the Return Symbol Disappear`) |
| Switches (square beveled checkboxes), circular recessed radio buttons (filling bright white when selected), graphical radio buttons (no push-in when abutting), sliders with recessed track | stated / observed | Ch. 1, p. 7; Ch. 7, pp. 77–78, 86; `NeXTstep Concepts` Fig. 7 (`Window Inspector`) |
| Pop-up lists (stacked-square icon, label changes to chosen state, wrapped in a titled grooved box) vs. pull-down lists (downward triangle `▽`, label fixed, initiates actions, no grooved box needed) | stated / observed | Ch. 1, p. 7; Ch. 7, pp. 76, 78 (`Implementing Pop-Up and Pull-Down Lists`) |
| Multi-column hierarchical browser with dark-gray (`#555555`) headers, left mini-scrollers, `#aaaaaa` panes, `▸` branch markers, `#ffffff` selection, and bottom horizontal scroller | stated / observed | Ch. 1, pp. 6, 8 (`Browsers and Selection Lists`); Ch. 7, p. 85 |
| Attention Panels: empty solid black title bar (no title/close/miniaturize), `48×48px` app icon at upper left beside large bold title (`18px`), etched horizontal groove divider, explicit verb buttons along lower right with default Return button in lower-right corner (never `Cancel`, avoid `Yes`/`No` and generic `OK`) | stated / observed | Ch. 1, p. 5; Ch. 5, pp. 47–48 (`Implementing Attention Panels`, `Naming Buttons in an Attention Panel`); Ch. 7, p. 77 |
| Multiform & Inspector panels switch forms via a top pop-up list or graphical radio tabs | stated / observed | Ch. 5, pp. 45–46 (`Multiform Panels`, `Inspector Panels`) |
| Application Dock: `64×64px` square beveled tiles along the right edge; three lower-left dots (`...`) when not running, dots vanish when running, tile highlights white while launching; Miniwindows carry a miniature black title stripe | stated / observed | Ch. 1, pp. 5–6 (`Miniwindows`, `Application Icons`); `NeXTstep Concepts` Fig. 2 |

## Web adaptations

| Adaptation | Original | Reason |
|---|---|---|
| Fonts: **Arimo** (Apache-2.0) + **IBM Plex Mono** (SIL OFL) | Display PostScript Helvetica + Ohlfs / Courier | Freely licensed web fonts with matching neo-grotesque proportions and crisp monospace clarity |
| Subtle hover feedback (`#bcbcbc` buttons, `#ffffff` menu cells) & `2px solid #000` `:focus-visible` rings | No pointer hover highlight on buttons; click-to-focus | Modern web affordance and WCAG 2.4.7 keyboard focus visibility |
| Responsive collapse below `860px` (`.next-mobile-bar` drawer + horizontal Dock strip) and `16px` mobile inputs | Fixed `1120×832` MegaPixel Display | Prevents horizontal overflow and iOS input zoom on phones while preserving NeXTSTEP chrome |
| Optional `data-theme="color"` slate tint (`#4a5564` workspace, `#b4b4b4` chrome) | NeXTSTEP 3.0 Color Workstation palette | Honors NeXTstation Color alongside the default 4-shade monochrome MegaPixel display |
