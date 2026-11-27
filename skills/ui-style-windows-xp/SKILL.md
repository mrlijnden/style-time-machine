---
name: ui-style-windows-xp
description: Use when styling, theming or branding a website or web app to look like Windows XP "Luna" (Microsoft Windows XP default blue theme, 2001–2004), e.g. "Windows XP look", "XP style", "Luna blue", "blue gradient title bars with a red close button", "2000s Windows UI", "Y2K desktop aesthetic", "glossy plastic buttons with orange hover".
---

# Windows XP "Luna" UI style

## Overview

Windows XP's default Blue scheme replaced Windows grey with a "fresh, desirable, colourful, simple" look: soft curves, subtle gradients and a plastic, lit-from-above feel. Three traits make it recognisable: **a vivid blue gradient title bar with rounded top corners and a red Close button**, **warm cream (`#ece9d8`) dialog surfaces with rounded, navy-outlined buttons that light up orange on hover**, and **Tahoma 8pt UI text with Trebuchet bold titles**, plus blue gradient **task panes** down the left side of folders. Sources: *Windows XP Visual Guidelines* (Microsoft, 2001), archived at [aresluna.org](https://aresluna.org/ui-style-guides/Windows/Windows%20XP%20Visual%20Guidelines%20(2001)/default.htm), and *User Experience – Official Guidelines for User Interface Developers and Designers* (Microsoft, 2001, [PDF](https://aresluna.org/ui-style-guides/Windows/User%20Experience%20%E2%80%93%20Official%20Guidelines%20for%20User%20Interface%20Developers%20and%20Designers%20(2001).pdf)) for layout and writing. See `SOURCES.md`.

## Setup

1. Copy `tokens.css` and `components.css` into the project **in their own folder** (e.g. `css/windows-xp/`). Every `ui-style-*` skill ships files with these names, so never put two side by side.
2. Load the free fonts, then the two files, in this order:
   `<link href="https://fonts.googleapis.com/css2?family=Fira+Sans:wght@700&family=Libre+Franklin:wght@500&family=Noto+Sans:wght@400;700&display=swap" rel="stylesheet">`, `tokens.css`, `components.css`.
3. Put `class="xp"` on `<body>` (or a wrapper) to switch on base type, the cream surface and native-control styling. Add `xp-backdrop` for the rich-blue letterbox background, `xp-scroll` for Luna scroll bars, and `xp-shell` so the footer band sits at the bottom of the viewport on short pages: `<body class="xp xp-backdrop xp-scroll xp-shell">` with the footer as `<footer class="xp-band xp-footer">`, the last child of `<body>`. The style is light-only; set `<meta name="color-scheme" content="light">` if the host site has a dark mode.
4. **Read `example.html` before building.** It shows every pattern below: title-bar headings, menu-bar nav, task pane with collapsible task boxes, tabs with keyboard script, form with date field, price list, band headings and footer, message box.

## Quick reference

| Token | Value | Use |
|---|---|---|
| `--xp-face` | `#ece9d8` | Window bodies, dialogs, menu bar, status bar |
| `--xp-window` | `#ffffff` | Fields, lists, menus, documents |
| `--xp-title` | gradient `#0058ee → #3e97ff → #0054e3 → #026aff → #0043cf` | Active title bar (30px) |
| `--xp-frame` | `#0055e5` (+ `#0831d9` / `#00138c` edges) | 3px window frame |
| `--xp-select` | `#316ac5` / white text | Menu highlight, selection |
| `--xp-btn-border` | `#003c74` | Button outline, 3px radius |
| `--xp-rim-hot` | orange `#f2c977 → #e68b2c` | Button hover rim |
| `--xp-rim-default` | blue `#cee7ff → #6982ee` | Default and focused button rim |
| `--xp-field-border` | `#7f9db9` (web: `#6a87a8`) | Text boxes, drop-downs, lists |
| `--xp-check-border` | `#1c5180` | 13px check boxes and option buttons |
| `--xp-tab-border` | `#919b9c` | Tabs, tab panel |
| `--xp-group-title` | `#0046d5` | Group box title |
| `--xp-text-disabled` | `#a1a192` | Disabled labels |
| `--xp-taskpane` | `#7ba2e7 → #6375d6` | Blue side panel |
| `--xp-taskbox-fill` / `-text` | `#d7def8` / `#215dc6` | Task boxes |
| `--xp-band` | `#003399` | Letterbox strips, headings on the backdrop |
| Fonts | Tahoma → Noto Sans; Trebuchet MS → Fira Sans; Franklin Gothic → Libre Franklin | UI / title bars / big headings |
| Sizes | 13px UI, 15px body, 15px title bars, 19/28px Franklin headings | Web scale |
| Margin | 7 DLU = **11px** | Window edge to content, unrelated controls |
| Gaps | 4 DLU = **6px** related; 3 DLU = **5px** label→control | |
| Control | **75 × 23px** button; 23px fields | |
| Radius | 8px top corners on windows; 3px on controls; square fields | |

## Typography

The visual guidelines assign four faces:

| Role | Original | Web value |
|---|---|---|
| Everything in controls, menus, labels, body text | **Tahoma 8, 9 or 11pt** (the system font) | `var(--xp-font-ui)`: 13px for controls, 15px (= 11pt) for reading copy |
| Window title bars | **Trebuchet MS Bold 10pt** (13.3px), white with a 1px dark-navy drop | `var(--xp-font-title)` 700, 15px on the web (13px faithful) |
| Tool-palette and task-box titles | **Verdana Bold 8pt** (task boxes in the folder figures use Tahoma Bold 8pt) | Bold UI font at 13px |
| Headings over 14pt only | **Franklin Gothic Medium**, e.g. 21pt page titles in Control Panel; never body text | `var(--xp-font-display)` 500 at 19px (14pt) or 28px (21pt) |

The 2001 UX guidelines add: avoid bold and italic in interface text except title bars; in menus, bold marks the default command.

**Substitutes (free):** `--xp-font-ui: Tahoma, "Noto Sans", "DejaVu Sans", Verdana, Geneva, sans-serif`. Visitors who have Tahoma get it; everyone else gets Noto Sans (OFL), a humanist sans with similar open shapes. `--xp-font-title: "Trebuchet MS", "Fira Sans", …` (Fira Sans Bold, OFL, has Trebuchet's humanist warmth). `--xp-font-display: "Franklin Gothic Medium", "Libre Franklin", …` (Libre Franklin, OFL, is a revival of Franklin Gothic). **Never embed or self-host Tahoma, Trebuchet MS, Verdana or Franklin Gothic**; list them only as local fonts in the stack.

## Colour

The guide gives hex values for a base palette and many control states; the gradients were read from its screenshots.

| Role | Hex |
|---|---|
| Surface (dialog face) | `#ece9d8` |
| Field/list/menu interior | `#ffffff` |
| Text | `#000000`; disabled `#a1a192` |
| Selection / menu highlight | `#316ac5`, text white |
| Base blues | `#003399` deep, `#5a7edc` rich, `#6487dc`, `#8caae6` soft, `#d6dff5` pale |
| Display / heading text (`.xp-display`, `.xp-heading`) | deep blue `#003399` (`--xp-blue-deep`), only on cream `#ece9d8` or white (≈ 10–12:1). On the blue backdrop put headings in an `.xp-band` (white text) instead |
| Accents | Start green `#31a431` (`#5edb5e` light, `#008d00` dark), orange `#ff9933`, amber `#ffcc00`, red `#de5c2f` |
| Hover orange (controls) | `#f2c977`, `#e68b2c` |
| Control greys | `#c9c7ba` disabled border, `#ebebe4` disabled field, `#c7c5b2` status separator |

**Colour carries meaning.** The guide colours navigation buttons by severity: **blue** neutral (Minimise), **green** start or go, **red** high impact (Close, Shut Down), **yellow** less severe but still serious (Log Off). Keep that mapping if you colour your own action buttons (`.xp-navbtn--go|--danger|--caution`).

**How the depth is built.** XP does not use bevels. Depth comes from:
- **vertical gradients** that are bright near the top and darker toward the bottom (title bar, buttons, caption buttons, column headers),
- **1px outlines** in a darker shade of the control colour (navy `#003c74` around buttons, `#1c5180` around check boxes),
- **coloured inner rims** that change by state: orange when hot, blue when default or focused,
- **rounded corners**: 8px on the top of windows, about 3px on buttons, tabs, caption buttons and group boxes. Text boxes and drop-downs stay square.

## Layout & spacing

Measurements are in dialog units (DLU): ¼ of the average character width and ⅛ of the character height of the system font. Tahoma 8pt at 96 dpi gives base units of 6 × 13px, so **1 hDLU = 1.5px, 1 vDLU = 1.625px**.

| Rule | DLU | CSS px |
|---|---|---|
| Dialog margin, all sides | 7 | **11px** (`--xp-space-margin`) |
| Between paragraphs; between unrelated controls | 7 | 11px |
| Between related controls; between stacked buttons | 4 | **6px** (`--xp-space-related`) |
| Label to its control | 3 | **5px** (`--xp-space-label`) |
| Smallest gap | 2 | 3px |
| First control below a group-box top / from its left edge | 11 / 9 | 18px / 14px |
| Last control to group-box bottom | 7 | 11px |
| Command button | 50 × 14 | **75 × 23px** (also stated in px) |
| Text box, drop-down height | 14 | 23px |
| Check box / option button | — | 13px (16 / 25px at high DPI) |
| Largest dialog | 263 × 263 | ≈ 395 × 427px |

Observed sizes: title bar **30px**, frame **3px**, caption buttons **21px**, scroll bar **17px**, tab row 21px, task box header 25px, task pane about 210px wide with 12px gaps.

More rules:
- Read order is left to right, top to bottom; put the most important thing top left.
- Labels sit **above or to the left** of their control; side labels share the control's text baseline. Left-align stacked fields.
- Command buttons go **top-right stacked** or **in a bottom row**; the default button comes first, OK and Cancel sit together, Cancel is last before Help when there is no OK. Keep one width for a set.
- Group with spacing, separators or group boxes, **not with colour**. Use a group box only when there is more than one group.
- Buttons inside a tab page act on that page; buttons outside the tabs act on the whole window.
- Web additions: 16px between groups, 28px between page sections; each window keeps its 11px inner margin.

## Components

All classes live in `components.css`. Put `class="xp"` on `<body>` or a wrapper.

**Window**: `.xp-window` is a 3px blue frame with 8px rounded top corners; `.xp-window-body` is the cream content area with an 11px margin (`--white` for a white document area). No outer drop shadow.
- **Title bar** `.xp-titlebar`: 30px blue gradient, 16px icon at the left, Trebuchet-style bold white text with a navy drop, ellipsis on overflow. `.is-inactive` on the window (or bar) turns it pale periwinkle with faded text. `.xp-titlebar--compact` (25px, 13px text) for dialogs.
- **Caption buttons** `.xp-caption` > `button` (`.xp-close` for the red one): 21px rounded squares, white 1px rim, white glyph. Hot = brighter, pressed = darker. Add them only when they work (a dialog's Close). Minimise/maximise on a web page are dead chrome.
- **Title-bar heading rule:** the title bar holds the section's **real heading** as a direct child (`<div class="xp-titlebar"><h2 id="x">Rates</h2></div>`), and the section is `aria-labelledby` it; never repeat it in the body. Two exceptions: (1) the site-header window shows the site name as a plain `<span class="xp-titlebar-text">` because the page `<h1>` sits in its body; (2) a group of windows (card grid) gets one `.xp-band` heading above it, and each window's title bar holds an `<h3>`.

**Command button** `.xp-btn` on `<button>` or `<a>`:
- Default state: navy `#003c74` 1px outline, 3px radius, white-to-cream vertical gradient, 23px tall, at least 75px wide.
- **Hover (hot): orange inner rim**, light gold at the top and deeper orange at the bottom. XP *does* have this; it is a defining trait.
- Pressed: flatter, darker cream-grey fill; the rim disappears.
- Default button `.xp-btn--default`: blue inner rim. A focused button also gets the blue rim **plus a dotted 1px rectangle** about 4px inside.
- Disabled: pale outline `#c9c7ba`, flat `#f5f4ea` fill, text `#a1a192`.

**Navigation button** `.xp-navbtn` (+ `--go`, `--danger`, `--caution`): 21px coloured square with a white sign (arrow, ×, !). Use only for navigation or system-level actions, never as a command button.

**Text field**: native `input`/`textarea` inside `.xp`, or `.xp-field`. Square, white, 1px blue-grey border. Disabled: `#ebebe4` fill, grey text. Read-only: same fill, black text. XP showed focus with the caret only; on the web a 2px selection-blue outline is added.

**Date and time**: native `<input type="date|time|datetime-local|month">` get the field style automatically. Keep the browser's picker.

**Drop-down** `select` inside `.xp` (or `.xp-select`): text-box border with a 17px light-blue button flush right containing a dark chevron; the button brightens on hover. Disabled fill `#c9c7ba`.

**Check box / option button** `<label class="xp-choice"><input type="checkbox"><span>Label</span></label>`:
- 13px, `#1c5180` outline, interior shaded from grey (top left) to white (bottom right).
- Check mark and radio dot are **green**. Hot: peach inner rim. Pressed: grey interior. Mixed: green square.
- Focus: dotted rectangle around the label. Disabled: pale outline, grey text.

**Group box** `<fieldset class="xp-group"><legend>`: 1px `#d0d0bf` border with 3px corners; the title is **blue `#0046d5`**, not black.

**Tabs** `.xp-tabs` (`role="tablist"`) with `.xp-tab` (`role="tab"`) and `.xp-tabpanel`:
- Tabs are grey-outlined with a white-to-cream gradient and slightly rounded tops.
- **Hover puts an orange line along the top of the tab** (stated rollover state). The selected tab keeps that orange top, turns white, is 2px taller and merges into the near-white panel.
- One row, similar widths, arrow keys move between tabs.

**Menu bar and menus**:
- `.xp-menubar`: plain words on the cream face; the hovered or current item turns `#316ac5` with white text. Access-key underlines via `.xp-key` (menu bar and menus only by default; one unique letter each).
- `.xp-menu`: **white** drop-down with a 1px grey `#808080` border and a soft shadow; items highlight in `#316ac5`; separators are 1px grey; default item bold; unavailable items grey `#808080`.

**Scroll bar**: `.xp-scroll` on `<body>` or a scroller. In WebKit/Blink you get a 17px bar with a cream track and a light-blue rounded thumb and arrow buttons; Firefox gets matching colours via `scrollbar-color`. Never hide scroll bars.

**Dialog / message box**: `<dialog class="xp-dialog">` containing an `.xp-window` with a compact title bar and a working red Close, then `.xp-message` (32px icon + text) and `.xp-dialog-buttons` (centred for message boxes; `--right` for dialogs). Max width ≈ 400px.

**List / table**: `.xp-list` (white, blue-grey border, `#316ac5` selection). `.xp-table` inside `.xp-table-wrap`: column headers in regular weight on a white-to-cream gradient with a 3px bottom edge that **turns orange on hover**; a sorted column gets a light grey wash (`td.is-sorted`); selected rows use `#316ac5`.

**Task pane** (XP's folder "webview"): `.xp-taskpane` is the blue gradient side panel; each `.xp-taskbox` is a `<details>` with a white-to-blue header (`#215dc6` bold text) and a round chevron toggle, over a `#d7def8` body. `.xp-taskbox--special` (dark blue header, white text, `#eff3ff` body) is for the one most important box. Links inside go in `.xp-tasklist` with 16px icons. This is the best home for secondary navigation, quick actions and facts.
- **Accessible name:** a task pane is a landmark named after what it holds, never "Task pane" or "Sidebar". Facts → `<aside class="xp-taskpane" aria-label="Opening hours and address">`; links → `<nav class="xp-taskpane xp-taskpane--links" aria-label="Quick links">`. A pane with a single box may use `aria-labelledby` pointing at the `<span>` in its `<summary>`.
- **Facts vs links:** split them into two panes inside `.xp-layout`: the facts pane **before** `<main class="xp-layout__main">` in the source, the links pane (`--links`) **after** it. On wide screens both stack in the left column; below 820px the facts (hours, address, phone) land **above** the main content and pure navigation links **below** it, so the information people came for is never at the bottom of a long page.

**Status bar** `.xp-statusbar`: cream strip; panes separated by a two-tone line (`#c7c5b2` + white). `.xp-status-fixed` for a pane that sizes to content. Read-only information only.

**Progress** `.xp-progress`: rounded grey track filled with **green blocks** (8px blocks, 2px gaps).

**Tooltip** `.xp-tooltip`: pale yellow `#ffffe1`, 1px black border, soft shadow. Mirror the text in `aria-label`/`title`.

**Band** `.xp-band`: a dark-blue `#003399` strip with a white-glow line on top and an orange-glow line below, taken from the guide's letterbox layouts. Use it for headings set on the blue backdrop and for the footer.

**Icons** (the guide's icon chapter, summarised):
- **Sizes**: 16, 32 and 48px (24px for toolbars). Toolbar icons have no drop shadow and get slightly more saturated on hover.
- **Look**: rich, saturated colour from the icon palette (`--xp-icon-palette`: golds, oranges, sky and royal blues, greens), soft rounded corners, gradients for volume, a **thin darker outline** for definition, and **light from the upper left** plus some ambient fill.
- **Perspective**: objects sit at a slight angle on a shared perspective grid, seen a little from above. Documents, symbols (warning, info) and single tools like a magnifier stay straight-on, especially at 16px.
- **Shadow**: a soft drop shadow down-right (stated as 135°, distance 2, size 2, black 75%) → `filter: var(--xp-icon-shadow)`.
- **Content**: at most three objects per icon; modern consumer-style objects; no letters, words, hands or faces (show people generically).
- Draw your own as SVG with gradients. **Never reuse Microsoft icons or the Windows flag** (the guide itself forbids the flag in third-party icons).

**Mobile navigation**: the `.xp-menubar` wraps onto two lines below ~400px; it stays the primary nav. Below 820px the facts task pane sits above the content and the links task pane below it (see Task pane); boxes can be collapsed with the native `<details>` toggle, but keep the facts box `open` by default.

### Markup cheatsheet (the full public API)

Every `xp-*` class used in `example.html`, with minimal markup. Unprefixed classes in the example are page layout only.

| Class | Minimal markup |
|---|---|
| `.xp`, `.xp-backdrop`, `.xp-scroll`, `.xp-shell`, `.xp-footer` | `<body class="xp xp-backdrop xp-scroll xp-shell">…<footer class="xp-band xp-footer">…</footer></body>` (footer pinned to the viewport bottom on short pages) |
| `.xp-hero`, `__lede`, `__facts` | `<div class="xp-window-body xp-hero"><div><h1 class="xp-display">…</h1><p class="xp-hero__lede">…</p></div><div class="xp-hero__facts"><h2>Opening hours</h2><dl class="xp-kv">…</dl></div></div>` |
| `.xp-layout`, `__main`, `.xp-taskpane--links` | `<div class="xp-layout"><aside class="xp-taskpane" aria-label="Opening hours and address">…</aside><main class="xp-layout__main">…</main><nav class="xp-taskpane xp-taskpane--links" aria-label="Quick links">…</nav></div>` |
| `.xp-address` | `<address class="xp-address">Main Street 1<br>1234 AB Town<br><a href="tel:+31101234567">010 123 4567</a></address>` |
| `.xp-required`, `.xp-error`, `.xp-choices` | `<label class="xp-label" for="e">Email address:<span class="xp-required" aria-hidden="true">*</span></label><input id="e" type="email" required aria-describedby="e-err"><p class="xp-error" id="e-err" hidden>Type an address like name@example.com.</p>` |
| `.xp-skip` | `<a class="xp-skip xp-btn" href="#main">Skip to Content</a>` |
| `.xp-window`, `.xp-window-body`, `--white`, `.is-inactive` | `<section class="xp-window" aria-labelledby="t"><div class="xp-titlebar"><h2 id="t">Rates</h2></div><div class="xp-window-body">…</div></section>` |
| `.xp-titlebar`, `-text`, `-icon`, `--compact` | `<div class="xp-titlebar"><svg class="xp-titlebar-icon"/><span class="xp-titlebar-text">Site Name</span></div>` |
| `.xp-caption`, `.xp-close` | `<div class="xp-caption"><button class="xp-close" aria-label="Close"><svg/></button></div>` (last child of a title bar) |
| `.xp-menubar`, `.xp-key` | `<nav><ul class="xp-menubar"><li><a href="#work"><span class="xp-key">W</span>ork</a></li></ul></nav>` |
| `.xp-menu-shortcut`, `.has-submenu` | `<li><button role="menuitem">Save<span class="xp-menu-shortcut">Ctrl+S</span></button></li><li><button role="menuitem" class="has-submenu" aria-haspopup="menu">Send To</button></li>` (shortcut right-aligned; ▸ arrow at the right edge) |
| `.xp-menu`, `.xp-menu-separator`, `.is-default` | `<ul class="xp-menu" role="menu"><li><button role="menuitem" class="is-default">Open</button></li><li class="xp-menu-separator"></li></ul>` |
| `.xp-display`, `.xp-heading` | `<h1 class="xp-display">Big Franklin heading</h1>` (deep blue `#003399`; cream/white surfaces only) |
| `.xp-btn`, `--default` | `<button class="xp-btn xp-btn--default">Send</button>` |
| `.xp-btn.is-hot`, `.is-pressed` | `<button class="xp-btn is-hot">Hot</button>` (static orange-rim / pressed states for previews; real UI uses `:hover`/`:active`) |
| `.xp-navbtn`, `--go`, `--danger`, `--caution` | `<button class="xp-navbtn xp-navbtn--go" aria-label="Go"><svg/></button>` |
| `.xp-label` | `<label class="xp-label" for="n">Name:</label><input id="n">` (label above) |
| `.xp-field`, `.xp-select` | only needed outside `.xp`; inside it native `input`/`select` are styled |
| `.xp-choice` | `<label class="xp-choice"><input type="checkbox"><span>Send me news</span></label>` |
| `.xp-group` | `<fieldset class="xp-group"><legend>Budget</legend>…</fieldset>` |
| `.xp-tabs`, `.xp-tab`, `.xp-tabpanel` | `<div class="xp-tabs" role="tablist"><button class="xp-tab" role="tab" aria-selected="true" aria-controls="p">Facts</button></div><div class="xp-tabpanel" role="tabpanel" id="p">…</div>` |
| `.xp-list--dropdown` | `<select aria-label="Size">…</select><ul class="xp-list xp-list--dropdown" role="listbox"><li role="option" aria-selected="true">Medium</li></ul>` (open drop-down list drawn statically, black 1px border) |
| `.xp-slider`, `.xp-slider-labels` | `<input class="xp-slider" type="range" min="0" max="10" value="4" aria-label="Volume"><div class="xp-slider-labels" aria-hidden="true"><span>Low</span><span>High</span></div>` (sunken groove, cream thumb with green edge, orange when hot) |
| `.xp-toolbar`, `.xp-toolbar-btn`, `.xp-toolbar-sep` | `<div class="xp-toolbar" role="toolbar" aria-label="Standard buttons"><button class="xp-toolbar-btn"><svg/>Back</button><span class="xp-toolbar-sep"></span></div>` (24px icons + text, flat until hot; `aria-pressed="true"` = sunken) |
| `.xp input[aria-checked="mixed"]` | `<input type="checkbox" aria-checked="mixed">` (static mixed state = green square; `:indeterminate` works too) |
| `.xp-list` | `<ul class="xp-list" role="listbox"><li role="option" aria-selected="true">Item</li></ul>` |
| `.xp-table-wrap`, `.xp-table`, `.is-sorted` | `<div class="xp-table-wrap"><table class="xp-table">…</table></div>` |
| `.xp-taskpane`, `.xp-taskbox`, `--special`, `.xp-taskbox-body`, `.xp-tasklist` | `<aside class="xp-taskpane" aria-label="Quick links"><details class="xp-taskbox" open><summary><span>Details</span></summary><div class="xp-taskbox-body"><ul class="xp-tasklist"><li><a href="#c"><svg/>Start a project</a></li></ul></div></details></aside>` |
| `.xp-statusbar`, `.xp-status-fixed` | `<div class="xp-statusbar"><p>Ready</p><p class="xp-status-fixed">hello@example.com</p></div>` |
| `.xp-dialog`, `.xp-message`, `-icon`, `.xp-dialog-buttons`, `--right` | `<dialog class="xp-dialog"><div class="xp-window"><div class="xp-titlebar xp-titlebar--compact"><h2>App</h2></div><div class="xp-window-body"><div class="xp-message"><svg class="xp-message-icon"/><p>…</p></div><form method="dialog" class="xp-dialog-buttons"><button class="xp-btn xp-btn--default">OK</button></form></div></div></dialog>` |
| `.xp-band`, `.xp-band-title` | `<div class="xp-band"><h2>Selected Work</h2></div>` (use `<p class="xp-band-title">` when the text is not a heading); also `<footer class="xp-band">` |
| `.xp-thumb` | `<div class="xp-thumb"><img src="…" alt="…"></div>` (white mat, grey edge) |
| `.xp-kv` | `<dl class="xp-kv"><div><dt>Location:</dt><dd>Rotterdam</dd></div></dl>` |
| `.xp-pricelist`, `__name`, `__price`, `__desc` | `<ul class="xp-pricelist"><li><h3 class="xp-pricelist__name">Spread</h3><span class="xp-pricelist__price">€900</span><p class="xp-pricelist__desc">…</p></li></ul>` |
| `.xp-tooltip`, `.xp-progress`, `.xp-icon` (`--sm`, `--lg`, `--flat`), `.xp-separator`, `.xp-visually-hidden` | `<div class="xp-progress" role="progressbar" aria-valuenow="40"><span style="width:40%"></span></div>` |

### Content patterns

- **Key–value rows** (opening hours, specs, facts): `.xp-kv`. Label with colon in dark grey on the left, value in bold on the right, thin `#c7c5b2` rules between rows, like XP's "Details" task box. Works inside a window body or a task box.
- **Price list**: `.xp-pricelist` in a window body. Name (bold) and price (bold, deep blue) share the first line at **body size (15px)**; the description wraps below at UI size; etched rules separate items. Never shrink prices to caption size.
- **Hero / site header:** a header `.xp-window` whose title bar shows the site name as plain `.xp-titlebar-text` (decoration), a `.xp-menubar` for nav, and a body with `.xp-hero`: the real `<h1 class="xp-display">`, a `.xp-hero__lede` and a button row on the left, and side facts (opening hours as `.xp-kv`, with a small blue `<h2>`) in `.xp-hero__facts` on the right. Below 640px the facts stack under the buttons. If the page already has a facts task pane, keep hours in one place only.
- **Address / contact block:** inside a task box titled "Visit us" (in the facts pane) or a window body: `<address class="xp-address">` with one line each for street, town, then phone and email as `tel:`/`mailto:` links showing the full number and address as text. Never only in the footer band or the status bar.
- **Required fields and errors:** label with colon, then `<span class="xp-required" aria-hidden="true">*</span>`; `required` on the control (enough for assistive tech; `aria-required="true"` only on custom widgets); a one-line note "* Required" above the form. Inline error = `.xp-error`, styled as XP's **notification balloon** (pale yellow `#ffffe1`, black outline, warning badge, tail pointing up at the field) under the field, linked with `aria-describedby`; `aria-invalid="true"` gives the field a red border. Words: what to type, not "Invalid". The status bar may echo a submit-time summary but never carries the only copy.
- **Option groups:** a run of check boxes or option buttons goes in `.xp-choices` (4px apart), usually inside a `.xp-group`; both keep 16px before the next field.
- **Footer**: a full-width `.xp-band xp-footer` (dark-blue letterbox strip with the white and orange glow lines), or a `.xp-statusbar` at the bottom of the last window. With `xp-shell` on `<body>` the band sits at the viewport bottom on short pages instead of leaving an empty blue field under it. Nothing essential lives only there.

## Voice & copy

From the 2001 UX guidelines:
- **Book title capitalisation** for title bars, menu titles and items, command buttons, tab labels and toolbar button text: "Save As", "View Work", "Ask About This".
- **Sentence capitalisation** for field labels, check boxes, option buttons, group boxes, list items and status-bar text: "Email address:", "Send me occasional news".
- **Page headings and body copy** on the website: sentence case, normal punctuation (the guide doesn't cover web prose).
- Labels that name another control end with a **colon**; check box and option labels don't.
- **Ellipsis (…)** only on a command that needs more input before it can finish ("Save As…"). A link or button that just opens a page, section or window gets no ellipsis. Tab labels never take one.
- Tab labels: short nouns of similar length.
- Message boxes:
  - The **title names the source** (the document or application). Never "Error", "Warning" or "Caution"; the icon carries the type.
  - Types: Information (OK only), Warning (needs a decision), Critical (must be fixed first). The guide retires the question-mark icon.
  - Say what happened, why, and what to do. Don't blame the user or say "error".
  - Use verb buttons or Yes/No; Cancel only if it really undoes.
- Tone: friendly and plain, which is how the XP guide itself describes the look.

## Interaction principles

- **User in control**: users start actions and can change settings; avoid modes, or make them obvious and easy to leave.
- **Directness**: show objects and let people act on them; recognising beats remembering.
- **Consistency**: same control, same behaviour, everywhere on the site.
- **Forgiveness**: make exploration safe, warn before destructive actions, prefer undo.
- **Feedback**: immediate and near the action. XP made this visual: **controls light up on hover** (orange rims, brighter caption buttons) and change on press. Show progress for anything slow.
- **Simplicity and hierarchy**: the guide sells XP as simpler than its predecessors: clearer type sizes, coloured cues for important actions, task-based panels.
- **Colour as signal**: green to start or go, red for high-impact actions, blue for neutral. Don't use red or green decoratively near controls.
- Keep animation minimal and never let it block input; the guides say nothing in favour of decorative motion.

## Adapting to a modern website

- **Wear the style, don't emulate a desktop.** Windows become content sections, the menu bar is the nav, the task pane holds quick links and facts. No taskbar, Start button, clock, tray, Bliss-style hill wallpaper, fake Explorer windows or dead caption buttons.
- **Scale type up**: 13px UI, 15px reading copy (= Tahoma 11pt), 15px title bars, Franklin substitute only at 19px+.
- **Responsive**:
  - Below ~820px the task pane leaves its side column; below ~640px grids, form columns and button stacks collapse to one column/row.
  - Title bars truncate with an ellipsis; use `minmax(0,1fr)` columns.
  - Keep 16px page gutters and each window's 11px inner margin; works down to 375px.
- **Contrast** (checked):
  - White on the title-bar gradient's body is 4.7–6.2:1. Only the 2px highlight at the very top (`#3e97ff`) is lighter; text sits in the middle, so keep the bar padding.
  - Black on cream 17:1; `#316ac5` selection with white 5.3:1; group title `#0046d5` on cream 6.1:1; task-box text `#215dc6` on `#d7def8` 4.6:1; white on the `#003399` band 10.9:1.
  - **Fails, use with care:** white on the backdrop blue `#5a7edc` is 3.9:1 (large text only, so headings on the backdrop sit in a `.xp-band`); the stated field border `#7f9db9` is 2.3:1 on cream, so components use `--xp-field-border-web` (`#6a87a8`, 3:1); XP's lighter hover link colour `#428eff` is 2.4:1, so task links underline on hover instead; the inactive title bar is about 2.3:1, never for content; disabled `#a1a192` is exempt only on genuinely disabled controls; white on Start green `#31a431` is 3.2:1, so only large bold text goes on it.
- **Focus**: buttons get the blue rim plus a dotted rectangle; check boxes outline their label; fields and selects get a 2px `#316ac5` outline (web addition); links get a dotted outline. Never remove focus without a replacement. `forced-colors` mode swaps gradients for system colours.
- **Hover**: XP really did light controls up on hover, so hover states are authentic. Keep them **instant** (no transitions) and never make hover the only cue.
- **Semantics**: real `<button>`, `<a>`, `<label>`, `<fieldset>/<legend>`, `<details>/<summary>` for task boxes, `<dialog>`, `role="tablist"` with arrow keys, headings inside title bars, a skip link. Don't put headings inside `<summary>`.
- **Motion**: none needed; `prefers-reduced-motion` disables anything you add.
- **How much to apply**:
  - Full: blue backdrop, framed windows, task pane, bands.
  - Medium: plain cream or white page with XP title-bar section headers, buttons, fields and tabs.
  - Accent: buttons, form controls and one task pane.
  - Whatever the level, keep the colours, radii and type roles consistent.

## Common mistakes

| Mistake | Fix |
|---|---|
| Grey `#c0c0c0` surfaces and 2-ring bevels | That's Windows 95/2000. XP uses cream `#ece9d8` and gradients with 1px outlines |
| Flat blue or two-stop title bar | Multi-stop gradient: bright 2px top highlight, mid `#0054e3`, lighter `#026aff` near the bottom, dark bottom edge (`--xp-title`) |
| Fully rounded windows or 12px+ radii | 8px on the **top** corners only; 3px on buttons; text fields square |
| Grey Close button, or every caption button red | Only Close is red; Minimise/Maximise are blue |
| Buttons with no hover, or a blue hover | Orange inner rim on hover; blue rim means default/focus |
| Pill-shaped buttons with drop shadows | 3px radius, navy 1px outline, no outer shadow |
| Black group-box titles, grey check marks | Group titles blue `#0046d5`; check marks and radio dots green |
| Arial or Segoe UI everywhere | Tahoma → Noto Sans for UI; Trebuchet → Fira Sans bold for title bars; Franklin → Libre Franklin for big headings only |
| Franklin Gothic for body text or small headings | Only 19px (14pt) and up |
| Embedding Tahoma/Trebuchet/Franklin font files | Local names in the stack, free web fonts as fallback |
| Bliss hill wallpaper, Start button, taskbar, tray clock | Plain rich-blue letterbox backdrop; green only as an accent colour |
| White text on light blue (`#7ba2e7`, `#8caae6`) | Put backdrop headings on a `#003399` band; task pane text sits on the pale boxes |
| Emoji or clip-art as icons | Original SVG icons: palette colours, gradients, thin outline, upper-left light, soft down-right shadow |
| Copying XP icons or the Windows flag | Draw your own; no Microsoft logos |
| "Error!" message boxes | Title = source; icon = type; explain cause and fix with verb buttons |
| Fake windows with dead minimise/maximise buttons | Title bars are section headers; add caption buttons only when they do something |
| Window titled "… - Internet Explorer" or a browser-in-a-window frame | Title bars name your own content |
| Short page leaves a big empty blue area under the footer | `xp-shell` on `<body>`, footer as `.xp-band.xp-footer` last child |
| Task pane with hours and address dropped below a long page on mobile | Split facts (before `<main>`) and links (after) with `.xp-layout` |
| Big green glossy pill as the main call-to-action | Standard `.xp-btn` (default = blue rim); green only for a genuine "go/start" nav button, never as a brand pill |

## Legal

- Paraphrase the guides; don't paste their text or screenshots.
- No Microsoft logos, the Windows flag, the Start button wording or artwork, Bliss, original icons, cursors, sounds, theme bitmaps or system fonts. The guide's own FAQ says theme bitmaps must not be reused.
- Colour values, gradients, radii and spacing are design facts and can be reused.
- Describe the result as "inspired by" or "in the style of" Windows XP. Never imply affiliation with or endorsement by Microsoft.
- "Windows" and "Windows XP" are trademarks of Microsoft Corporation.
