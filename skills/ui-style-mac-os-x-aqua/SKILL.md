---
name: ui-style-mac-os-x-aqua
description: Use when styling, theming or branding a website/app to look like Mac OS X Aqua (Apple Mac OS X 10.0–10.1, 2001; optional 10.2 brushed metal) — e.g. "Aqua look", "Mac OS X Cheetah/Puma style", "lickable gel buttons", "pinstripe windows", "traffic-light window buttons", "blue pill default button", "sheets dropping from the title bar", "brushed metal window", "early-2000s Mac UI", "retro Mac OS X look".
---

# Mac OS X Aqua (Apple, 2001)

## Overview

Aqua is the first Mac OS X interface: translucent, glossy and pinstriped, designed to look "lickable". You know it from a screenshot because of its **gel capsules**: pill-shaped push buttons with a white highlight over the top half and a glow at the bottom, and a **pulsing blue default button**. Other giveaways are the **fine horizontal pinstripes** on every window and menu, the **red/yellow/green "traffic-light" gel buttons** at the top left of each title bar, **blue gel scrollers** with both arrows together at the bottom, **tabs sitting on a blue accent bar**, and **sheets** that drop out of a window's title bar. All text is set in 13 px Lucida Grande. This skill follows the first full edition of the guide, [Aqua Human Interface Guidelines (Oct 2001)](https://aresluna.org/ui-style-guides/Apple%20Mac/Aqua%20Human%20Interface%20Guidelines%20(2001).pdf). The optional brushed-metal "textured" window comes from the [June 2002 edition](https://aresluna.org/ui-style-guides/Apple%20Mac/Aqua%20Human%20Interface%20Guidelines%20(2002).pdf).

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `css/aqua/`). Every style skill ships files with these names, so don't mix them in one folder.
2. Link `tokens.css` first, then `components.css`. No web fonts are loaded. The font stack is `"Lucida Grande", "Lucida Sans Unicode", "Lucida Sans", Geneva, Verdana, system-ui`, so Macs that still have Lucida Grande use it and everything else falls back to a close humanist sans.
3. Put `class="aqua"` on `<body>`. Body carries the desktop picture (soft blue swirl); add `aqua--plain` for the flat 10.1 `#cadaea` desktop. There is no dark mode (`color-scheme: light`); Aqua had none.
4. Structure: `.aqua-desktop` > `nav.aqua-menubar` (sticky) + your window layout + `nav.aqua-dock` (fixed to the bottom edge; `.aqua-desktop` reserves 84 px for it). Each window is a `section.aqua-window`. Add `aqua-window--inactive` to every window except the frontmost. Only one window is active at a time.
5. Read `example.html` before building. It shows the menu-bar, window activation, sheet, tab and validation scripts.

## Quick reference

| Token | Value | Use |
|---|---|---|
| `--aqua-font` | Lucida Grande stack | every piece of UI text |
| `--aqua-size-system` / `-small` / `-label` | 13 / 11 / 10 px | body & controls / informative text / icon & toolbar labels |
| menu bar & menus | 14 px (`font-size` on `.aqua-menubar`, `.aqua-menu`) | menu titles, app name bold |
| `--aqua-desktop` | `#cadaea` | 10.1 desktop blue (measured) |
| `--aqua-pinstripe` | 4 px rhythm `#fff / #f0f0f0 / #e6e6e6 / #efefef` | window, sheet and dialog backgrounds |
| `--aqua-highlight` | `#3875d7` (+ `--aqua-highlight-gel`) | open menu title, menu item, selected row |
| `--aqua-blue-gel` / `--aqua-clear-gel` | layered gradients | default button, scroller, checked boxes / all other buttons |
| `--aqua-gloss` | white 97% → 38% | top-half highlight on every gel |
| traffic lights | red `#c0392e`, yellow `#d4941c`, green `#5f9e36`, off `#c9c9c9` | close, minimize, zoom |
| `--aqua-selection` | `#b5d5ff` | text selection |
| `--aqua-btn-h` / `-small` | 20 / 17 px, end caps 14 / 10 px, min width 69 px | push buttons |
| `--aqua-field-h` | 22 px (small 19) | text fields |
| `--aqua-tab-h`, `--aqua-tab-accent` | 23 px, 6 px | tabs, blue accent bar |
| `--aqua-menubar-h`, `--aqua-titlebar-h` | 22 px each | menu bar, title bar |
| spacing | 8 / 12 / 16 / 20 / 24 px, all on a 2 px grid | see Layout |

## Typography

| Role | Original | Web |
|---|---|---|
| Menu bar titles, menu items | 14 pt Lucida Grande; app menu title **bold** | `.aqua-menubar` / `.aqua-menu` 14px |
| Window title | 13 pt regular, centred, grey when inactive | `.aqua-window__title` |
| Controls, body, labels | system font, 13 pt regular | `--aqua-size-system` |
| Emphasized (alert message, group titles) | 13 pt **bold**, 16 pt leading | `.aqua-h2`, `.aqua-sheet__msg`, `.aqua-group__title` |
| Informative/small text | 11 pt regular, 13 pt leading | `.aqua-small`, `.aqua-sheet__info` |
| Icon, toolbar, version labels | label font, 10 pt | `.aqua-label-text`, `.aqua-about__fine` |
| Lists | 12 pt, 19 pt baseline-to-baseline | `.aqua-table` |
| About-box app name | 14 pt bold | `.aqua-about__name` |
| Page `<h1>` | *(none in Aqua)* 24 px bold, web addition | `.aqua-h1` |

Substitutes: Lucida Grande is referenced only, never embedded. On systems without it, `Lucida Sans Unicode` (Windows) or Verdana keep the wide, open humanist feel. Don't swap in Helvetica or Inter: their narrower letters change Aqua's density. Use Monaco/Menlo for code.

## Colour

- **Surfaces:** window background = pinstripe (`--aqua-pinstripe`). Document content (lists, text, tables) = pure white `#ffffff`. Tab panes and group boxes = pinstripe darkened 3–4 % with a `#a8a8a8` edge.
- **Ink:** black text everywhere, including on gel buttons, even the blue default button. Inactive titles and dimmed menu items use `#808080`. Disabled labels use `#9a9a9a`.
- **Highlight:** `#3875d7` blue gel behind white text for open menu titles, menu items under the pointer and selected rows. Inactive windows show their selection in grey `#d4d4d4`.
- **Gel construction:** each gel is (1) a vertical base gradient that is darker just above the middle and glows bright at the bottom edge, (2) a separate white highlight shape (`::before`) inset 4 px from each side and covering the top half, (3) a 1 px edge that is darker at the top, and (4) a soft 2–3 px drop shadow. Blue gel marks the *default* or *selected* state; clear (white-grey) gel is the normal state; pressing any button turns it dark blue.
- **Colour means "active":** in a window that isn't frontmost, controls lose their colour. Traffic lights turn grey, the scroller turns white-grey, the default button stops pulsing and goes clear, and the selected tab goes white (guide p. 78).
- **Traffic lights:** close red, minimize yellow, zoom green. Each is a 14 px sphere with a dark ring, a white highlight at the top and a light glow at the bottom.
- **Brushed metal (10.2 only):** grey `#d6d6d6 → #b3b3b3` with faint horizontal streaks, all four corners rounded, and an inset LCD panel (`#e9eed8 → #d7dfbf`).

## Layout & spacing

All values come from chapter 8 of the guide ("Layout Guidelines") and the control specs in chapter 7:
- Everything sits on a **2 px grid** (2, 4, 6, 8…).
- **20 px** between a window's left, right and bottom edges and its controls (`.aqua-window__body` padding). Top spacing depends on the top control: 14 px above radio buttons, 12 px above a tab control.
- **20 px** between groups of controls and **16 px** between subgroups. Inside a group box, keep everything **16 px** from the edges.
- Push buttons: **12 px** apart (8 px for small ones). Text fields: **12 px** apart when stacked. Checkboxes and radio buttons: **8 px** apart when stacked, with **8 px** from the "Label:" colon to the control.
- Layout is **centre-biased**: right-aligned `Label:` text in a column, controls to their right (`.aqua-form-row`). Mac OS 9's left-heavy layout is out.
- Alerts (Fig 8-4): 64 px app icon 24 px from the left edge, text 16 px to its right, 15 px top inset, 8 px between message and informative text, buttons 10 px below the text and 20 px from the bottom.
- Lists and document views run edge to edge in a window, with no padding next to the scroll bars.
- Minimum target screen was 800×600. On the web, windows stack into one column below 1000 px (see example).

## Components

| Component | Look | States | Classes |
|---|---|---|---|
| Menu bar | 22 px translucent white pinstripe, drop shadow, gel orb at left (no vendor logo), bold app name, clock at right | open title = blue gel + white text | `.aqua-menubar`, `__list`, `__item`, `__item--wide` (hidden <700px), `__title`, `__title--app`, `__orb`, `__status` |
| Menu | translucent pinstripe, square top and rounded bottom corners, 14 px items, ⌘ shortcuts right-aligned, groups separated by **blank space** | hover/focus = blue gel; dimmed = grey; `aria-checked` = ✓ | `.aqua-menu`, `--end`, `__item`, `__key`, `__gap` |
| Window | pinstripe, rounded top corners, big soft shadow; 22 px title bar with traffic lights, proxy icon + centred title, toolbar pill at right | `--inactive`: grey lights, grey title, smaller shadow | `.aqua-window`, `--inactive`, `__titlebar`, `__controls`, `__light` `--close/--min/--zoom`, `__title`, `__proxy`, `__pill` |
| Toolbar | pinstripe band, 32 px icons with 11 px labels underneath | pressed icon darkens | `.aqua-window__toolbar`, `.aqua-tool`, `.aqua-tool__sep` |
| Window body / footer | body padded 20 px; `--content` = white document area; status strip with diagonal resize grip | — | `__body`, `__body--content`, `__body--flush`, `__status`, `__grip` |
| Textured window | brushed metal, 4 rounded corners, content inset 10 px, LCD panel | same lights logic | `.aqua-window--textured`, `.aqua-lcd` |
| Scroll bar | 15 px track, blue pinstriped gel scroller, both arrows at the bottom/right | inactive = white-grey scroller; Firefox gets `scrollbar-color` | `.aqua-scroll` (WebKit/Blink pseudo-elements) |
| Push button | 20 px pill, 14 px end caps, black 13 px text, gloss on top half | default = blue + slow pulse; `:active` = dark blue; disabled = faded; `--small` 17 px | `.aqua-btn`, `--default`, `--small` |
| Button row | right-aligned by default, 12 px gaps; default button furthest right, Cancel to its left, alternate (Don't Save) pushed to the far left | `--start`, `--center` | `.aqua-buttons`, `__alt` |
| Text field | white, darker top edge + 2 px inner shadow; also `type=date/time/datetime-local`, `textarea` | focus = soft blue halo; `aria-invalid` = red halo | `.aqua-field` |
| Checkbox / radio | 14 px gel square (3 px radius) / circle | checked = blue gel + dark check / dot; mixed = dash; disabled faded | `.aqua-check`, `.aqua-radio`, `.aqua-option`, `.aqua-options` (`--inline`) |
| Pop-up menu | 20 px rounded white body + blue gel cap with ▴▾ double triangle | focus halo | `.aqua-popup` (on `<select>`) |
| Tabs | 23 px rounded-top gel tabs, centred and touching, on a 6 px blue accent bar that runs across the pane | selected = blue; inactive window = white | `.aqua-check[aria-checked="mixed"]` | `<input class="aqua-check" type="checkbox" aria-checked="mixed">` *(static mixed dash without JS; `:indeterminate` also works)* |
| `.aqua-slider`, `__ticks` | `<input class="aqua-slider" type="range" min="0" max="100" value="40" aria-label="Size"><div class="aqua-slider__ticks" aria-hidden="true"><span>Small</span><span>Large</span></div>` |
| `.aqua-tabs`, `.aqua-tab`, `.aqua-tabpane` |
| Group box | title above in bold, darker pinstripe box, 16 px inset | — | `.aqua-group`, `__title`, `__box`, `.aqua-separator` |
| List / table | white list in an inset frame, 12 px text, 19 px rows, gel column headers, sort column in light blue | selected row blue (grey when inactive) | `.aqua-listbox`, `.aqua-table-wrap`, `.aqua-table` |
| Progress bar | 16 px rounded track; blue striped fill; indeterminate = moving barber pole | inactive = grey | `.aqua-progress`, `__fill` (`--value`), `--indeterminate`, `--small` |
| Sheet | translucent pinstripe panel that drops down from under the title bar, app icon left, bold message, small informative text | one sheet per window; blocks only its window | `.aqua-sheet-host`, `.aqua-sheet`, `__icon`, `__msg`, `__info` |
| Alert / About | `<dialog>`: alerts have an empty title bar, icon, text and buttons; About is centred (64 px icon, 14 pt bold name, 10 pt version) | close is the only active light | `.aqua-alert`, `--untitled`, `__body`, `.aqua-about`, `__icon`, `__name`, `__desc`, `__fine` |
| Dock | translucent shelf at the bottom, 48 px photo-like icons, ▲ under running items, bold name appears above on hover, bounce on launch | doubles as mobile navigation | `.aqua-dock`, `__shelf`, `__item` (`.is-running`), `__btn` (`.is-bouncing`), `__label`, `__running`, `__divider` |
| Desktop icon | 48 px icon, white bold label with dark shadow | hover = blue label pill | `.aqua-dock--inline` | `<nav class="aqua-dock aqua-dock--inline">…</nav>` *(Dock in normal flow instead of fixed, for previews)* |
| `.aqua-alert__icon`, `__msg`, `__info` | `<div class="aqua-alert__body"><svg class="aqua-alert__icon">…</svg><p class="aqua-alert__msg">Quit?</p><p class="aqua-alert__info">…</p><div class="aqua-buttons">…</div></div>` *(same layout as the sheet parts)* |
| `.aqua-desktop-icon` |
| Icons | full-colour, photo-illustrative SVG with gradients and a soft shadow; toolbar icons shown straight-on (Figs 11-16…11-23). Draw your own glyphs and never use Apple artwork | — | inline `<svg>` + `<use>` |
| Mobile navigation | menu bar keeps orb + app menu + **Go** + Help; the Dock stays fixed at the bottom | — | `.aqua-menubar__item--wide`, `.aqua-dock` |

**Heading rule:** title-bar text is a window *label*, never a heading. Use `<span class="aqua-window__title" id>` and point the window's `aria-labelledby` at it. Real headings live only in window bodies: one `<h1 class="aqua-h1">` in the main window's hero, `<h2 class="aqua-h2">` for sections, `<h3>` for group titles.

### Markup cheatsheet (public API)

Unprefixed classes in `example.html` (`.desk-grid`, `.side-stack`, `.two-col`, `.cam-*`, …) handle page layout only.

| Class | Minimal markup |
|---|---|
| `.aqua`, `.aqua-desktop` | `<body class="aqua"><div class="aqua-desktop">…</div></body>` |
| `.aqua-skip` | `<a class="aqua-skip" href="#main-content">Skip to content</a>` |
| `.aqua-menubar` | `<nav class="aqua-menubar"><ul class="aqua-menubar__list"><li class="aqua-menubar__item"><button class="aqua-menubar__title aqua-menubar__title--app" aria-haspopup="menu" aria-expanded="false" aria-controls="m1">Shop</button><ul class="aqua-menu" id="m1" role="menu" hidden>…</ul></li></ul><div class="aqua-menubar__status"><svg class="aqua-menubar__extra">…</svg><span>Fri 9:41 AM</span></div></nav>` · orb: `<button class="aqua-menubar__title" aria-label="Shop menu"><span class="aqua-menubar__orb"></span></button>` *(`aqua-menubar__extra` hides below 700px)* |
| `.aqua-menu__item`, `__key`, `__gap`, `.aqua-menu--end` (right-anchored) | `<li role="none"><button class="aqua-menu__item" role="menuitem">Print…<span class="aqua-menu__key">⌘P</span></button></li><li class="aqua-menu__gap" role="separator"></li>` |
| `.aqua-menu__item--sub` | `<button class="aqua-menu__item aqua-menu__item--sub" role="menuitem" aria-haspopup="menu">Open Recent</button>` *(submenu triangle at the right edge)* |
| `.aqua-menu--popup` | `<ul class="aqua-menu aqua-menu--popup" role="listbox"><li role="none"><span class="aqua-menu__item" role="option" aria-checked="true" aria-selected="true">Road</span></li></ul>` *(open pop-up list, in flow, all corners rounded; current item checked)* |
| `.aqua-window` | `<section class="aqua-window" aria-labelledby="t"><div class="aqua-window__titlebar"><div class="aqua-window__controls"><button class="aqua-window__light aqua-window__light--close" aria-label="Close window"></button><button class="aqua-window__light aqua-window__light--min" aria-label="Minimize window"></button><button class="aqua-window__light aqua-window__light--zoom" aria-label="Zoom window"></button></div><span class="aqua-window__title" id="t">Name</span></div><div class="aqua-window__body">…</div></section>` |
| `__proxy`, `__pill` | `<span class="aqua-window__title"><svg class="aqua-window__proxy">…</svg>Doc</span><button class="aqua-window__pill" aria-pressed="true" aria-label="Hide toolbar"></button>` |
| `.aqua-window__toolbar`, `.aqua-tool` | `<nav class="aqua-window__toolbar"><a class="aqua-tool" href="#x"><svg>…</svg>Hours</a><span class="aqua-tool__sep"></span></nav>` |
| `__body--content`, `__status`, `__grip` | `<div class="aqua-window__body aqua-window__body--content aqua-scroll">…</div><footer class="aqua-window__status aqua-footer">© 2026 …<span class="aqua-window__grip"></span></footer>` |
| `.aqua-window--textured`, `.aqua-lcd` | `<section class="aqua-window aqua-window--textured">…<div class="aqua-lcd"><strong>Now playing</strong>Detail</div></section>` |
| `.aqua-btn`, `.aqua-buttons` | `<div class="aqua-buttons"><button class="aqua-btn aqua-buttons__alt">Don’t Save</button><button class="aqua-btn">Cancel</button><button class="aqua-btn aqua-btn--default">Save</button></div>` *(right-aligned by default; `.aqua-buttons--start` / `.aqua-buttons--center` to change)* |
| `.aqua-btn.is-pressed` | `<button class="aqua-btn is-pressed">Cancel</button>` *(static pressed state = dark blue, same as `:active`)* |
| `.aqua-form`, `.aqua-form-row`, `.aqua-label` | `<form class="aqua-form"><div class="aqua-form-row"><label class="aqua-label" for="n">Name:</label><input class="aqua-field" id="n"></div></form>` *(use `.aqua-form-row--top` when the control is a stacked option group)* |
| `.aqua-legend`, `.aqua-req`, `.aqua-error` | `<p class="aqua-legend">Fields marked <span class="aqua-req">*</span> are required.</p>` · `<input class="aqua-field" required aria-invalid="true" aria-describedby="e"><p class="aqua-error" id="e">Enter an email address.</p>` |
| `.aqua-options`, `.aqua-option`, `.aqua-check`, `.aqua-radio` | `<div class="aqua-options" role="radiogroup" aria-label="Service"><label class="aqua-option"><input class="aqua-radio" type="radio" name="s">Tune-up</label></div>` *(16 px gap after the group)* |
| `.aqua-popup` | `<select class="aqua-popup"><option>Road</option></select>` |
| `.aqua-tabs`, `.aqua-tab`, `.aqua-tabpane` | `<div class="aqua-tabs" role="tablist"><button class="aqua-tab" role="tab" aria-selected="true" aria-controls="p1">Repairs</button></div><div class="aqua-tabpane" role="tabpanel" id="p1">…</div>` |
| `.aqua-group`, `.aqua-separator` | `<div class="aqua-group"><h3 class="aqua-group__title">Address</h3><div class="aqua-group__box">…</div></div>` · `<hr class="aqua-separator">` |
| `.aqua-listbox`, `.aqua-table` | `<div class="aqua-table-wrap aqua-listbox aqua-scroll"><table class="aqua-table"><thead><tr><th aria-sort="ascending">Ready</th></tr></thead><tbody><tr aria-selected="true"><td>Today</td></tr></tbody></table></div>` |
| `.aqua-progress` | `<div class="aqua-progress" role="progressbar" aria-valuenow="60"><span class="aqua-progress__fill" style="--value:60%"></span></div>` · add `aqua-progress--indeterminate` |
| `.aqua-sheet` | `<div class="aqua-sheet-host" hidden><div class="aqua-sheet" role="alertdialog" aria-modal="true"><svg class="aqua-sheet__icon">…</svg><p class="aqua-sheet__msg">Save changes?</p><p class="aqua-sheet__info">…</p><div class="aqua-buttons">…</div></div></div>` *(inside the `.aqua-window`)* |
| `.aqua-alert`, `.aqua-about` | `<dialog class="aqua-alert aqua-alert--untitled"><div class="aqua-window__titlebar"></div><form method="dialog" class="aqua-alert__body">…</form></dialog>` · `<div class="aqua-about"><svg class="aqua-about__icon"/><h2 class="aqua-about__name">App</h2><p class="aqua-about__fine">Version 1.0</p><p class="aqua-about__desc">What it does</p></div>` |
| `.aqua-dock` | `<nav class="aqua-dock"><ul class="aqua-dock__shelf"><li class="aqua-dock__item is-running"><button class="aqua-dock__btn" aria-label="App"><svg>…</svg></button><span class="aqua-dock__label">App</span><span class="aqua-dock__running"></span></li><li class="aqua-dock__divider"></li></ul></nav>` |
| `.aqua-desktop-icon` | `<a class="aqua-desktop-icon" href="#x"><svg>…</svg><span>Folder</span></a>` |
| `.aqua-hero`, `.aqua-kv` | `<div class="aqua-hero"><div><p class="aqua-hero__kicker">Kicker</p><h1 class="aqua-h1">Name</h1><p class="aqua-hero__lead">…</p></div><div class="aqua-hero__facts aqua-group">…<dl class="aqua-kv"><dt>Saturday</dt><dd>9–4</dd></dl></div></div>` *(`.aqua-kv--small` = 11 px)* |
| `.aqua-pricelist` | `<ul class="aqua-pricelist aqua-listbox"><li class="aqua-pricelist__row"><span class="aqua-pricelist__name">Tune-Up</span><span class="aqua-pricelist__price">$85</span><span class="aqua-pricelist__desc">Detail</span></li></ul>` |
| `.aqua-address` | `<address class="aqua-address"><span>418 Seabright Ave</span><a href="tel:+18315550142">+1 (831) 555-0142</a></address>` |
| text helpers | `.aqua-h1`, `.aqua-h2`, `.aqua-h3`, `.aqua-small`, `.aqua-muted`, `.aqua-label-text` |

### Content patterns

- **(a) Key–value rows (`.aqua-kv`):** this is Finder's Get Info layout. A right-aligned grey label column gets an automatic colon, with the value 8 px to the right at the same size. `--small` switches to 11 px.
- **(b) Price list (`.aqua-pricelist`):** a white list in the inset list frame. The bold 13 px name sits left and the price sits right at **13 px body size**, never smaller, with tabular figures. An 11 px grey description goes under the name, and rows are split by 1 px `#e3e3e3` lines.
- **(c) Hero (`.aqua-hero`):** the page `<h1>` lives in the **body of the main window**, never in the title bar. The facts (opening hours) sit to the right in a group box. Below 700 px it becomes one column: headline, intro, buttons, then the facts, before any other section.
- **(d) Address (`.aqua-address`):** a semantic `<address>` inside a group box in a "Visit" section of the main window. Phone and email are `tel:`/`mailto:` links whose visible text is the full number or address. The footer repeats the street address.
- **(e) Required & errors:** a bold `*` after the label colon plus `required`, and a legend line "Fields marked * are required." at the top of the form. On error, set `aria-invalid="true"` (red halo shaped like the focus ring) and show an 11 px red `.aqua-error` with a small yellow caution triangle, linked by `aria-describedby`. Focus the first invalid field. Use `aria-required` only on custom widgets.
- **(f) Option groups (`.aqua-options`):** 8 px between stacked items and a **16 px** subgroup gap enforced below every group, so the next field never touches it.
- **Footer:** the main window's bottom `.aqua-window__status` strip (11 px grey on a light gradient, resize grip at right). Aqua had no web-style footer.

## Voice & copy

- **Capitalisation (guide ch. 14):** *title style* for menu titles, menu items, push buttons, tab labels, group/list headings and window titles ("Book a Service…", "Don't Save", "Frame Building"). *Sentence style* for checkbox and radio labels, dialog messages and body text ("I need a loaner bike"). Page headings in content (`h1`–`h3`) use title style too.
- **Ellipsis:** add "…" only to a command (menu item or button) that needs more input before it acts, or that opens a settings window: "Book a Service…", "Print…", "Preferences…". Leave it off commands that act at once ("Quit", "Clear"), commands that open informational or tool windows ("Bench Cam", "About Halcyon"), and plain in-page links ("See Prices"). Use the real `…` character.
- **Button labels are verbs** for the action ("Request Booking", "Save", "Keep"), not "Yes/No". The default button goes lower right, Cancel to its left, and a destructive alternate goes far left.
- **Alerts:** a short bold message, often a question ("Do you want to save the changes you made…?"), then one or two sentences in small type on the consequence and how to recover. Alerts have no title and always show the app icon. Periods go only after full sentences.
- **Windows:** a new document is called "untitled" (lower case, no number). Use document names exactly as they appear.
- **Menus:** commands are verbs, attributes are adjectives. A toggle names the action it will take ("Hide Toolbar" / "Show Toolbar"), not an ambiguous state ("Use Toolbar").

## Interaction principles

- **One active window.** Clicking a window brings it to the front and gives it colour. Every other window loses colour (grey lights, grey title, clear default button, white scroller).
- **Sheets for document-modal questions.** A dialog about one window drops out of that window's title bar, blocks only that window, and only one sheet can be open at a time. Use an application-modal alert only when the whole app must stop (Quit).
- **The default button pulses** and answers Return. Pressing any other button turns it blue for the moment it's held.
- **Sticky menus:** a click opens a menu and it stays open until you choose an item, click elsewhere or press Escape. While one menu is open, moving across the bar opens the next.
- **The Dock shows what's running** with a triangle under each open item. Minimised windows go there, and launching an item makes its icon bounce.
- **Close, Minimize, Zoom:** only Close is required. Utility and About windows show Close active and the other two dimmed.
- **Group with space, not boxes.** The guide tells you to drop group boxes where whitespace and a heading do the job. Use one box for the hero facts and the address at most.
- **Forgiveness:** closing a window with unsaved input asks first with a "Don't Save / Cancel / Save" sheet.

## Adapting to a modern website

- **Responsive:** at ≥1000 px, show a desktop: windows side by side and slightly overlapping, desktop icons at ≥1240 px, and the main window's body scrolling inside it so the gel scroller is visible. Below 1000 px the windows stack in one column (main first). At ≤700 px the menu bar drops File/Edit/View/Window (`--wide`) and keeps Go as the site menu, labels sit above fields, and the Dock stays as a fixed bottom navigation bar. Verified at 390 px without horizontal scrolling.
- **Accessibility:** use real `<button>`, `<a>`, `<select>`, `<dialog>`, `role="menu"`/`tab`/`tabpanel`, plus arrow-key support in menus, tabs and lists. The soft blue halo focus ring is authentic Aqua; keep it on every focusable element. Black text on pinstripe passes AA easily. Grey inactive titles (`#808080`) are decorative and repeat the window's accessible name. 11 px small text is part of the style; keep it for secondary information and never for primary copy or prices.
- **Motion:** the default-button pulse, barber-pole progress, sheet drop and Dock bounce all stop under `prefers-reduced-motion`.
- **Web additions (bounded):** a large `<h1>` (24 px bold; Aqua had no display type), underlined in-content links, very faint alternate row tint in tables, and Dock labels on focus as well as hover. Keyboard shortcuts appear in menus but browser-reserved ones (⌘N, ⌘W, ⌘Q) are not bound.
- **How much to apply:** the full desktop metaphor suits a playful or retro brand site. For a lighter touch, keep a single pinstripe `.aqua-window` with the traffic-light title bar, the gel buttons and the blue tabs on a plain page.

## Common mistakes

- **Flat blue rounded rectangles as "Aqua buttons."** Without the separate white highlight on the top half and the bright glow at the bottom, it's just iOS 7. Use `.aqua-btn`, whose `::before` provides the highlight.
- **Making every button blue.** Only the *default* button (one per window) is blue. All others are clear, and inactive windows have no blue at all.
- **White text on gel buttons.** Aqua button text is black. White text belongs only on the blue *menu/list highlight*.
- **Solid grey or white window backgrounds.** The pinstripe is the signature; keep the 4 px rhythm and don't scale it up into visible stripes.
- **Brushed metal everywhere.** Metal arrived in 10.2, only for device-like main windows (camera, iTunes), never for dialogs or preferences. Sheets on metal windows stay pinstriped.
- **Lines between menu groups, or a coloured menu bar.** The 2001 guide uses blank space for separators. The menu bar is near-white pinstripe with an orb at left, not an Apple logo.
- **Putting the `<h1>` in the title bar** or making the title text a heading. The title bar is a label; headings go in the body.
- **Modal overlays in the middle of the page** for questions about one window. Use a sheet attached to that window.
- **Wrong metrics:** 32 px buttons, 8 px gaps, 16 px body text. Aqua is 20 px buttons, 12 px gaps, 13 px text and 20 px window margins.
- **Traffic lights on the right, or flat circles.** They go top left in the order close, minimize, zoom, as gel spheres, and turn grey when the window is inactive.
- **Inventing a dark mode.** There was none. Keep `color-scheme: light`.

## Legal

This is an original re-creation of the *look and feel* described in Apple's public 2001–2002 developer guidelines, written in my own words. Don't copy text or figures from the guide. Don't use the Apple logo, Apple product icons (Finder face, iTunes, Mail), or Apple's wording as branding. Draw your own icons, as in `example.html`. Lucida Grande, Aqua and Mac OS X are Apple trademarks or proprietary assets: reference the font through the visitor's local stack only and never embed or redistribute it. Describe your site as "inspired by Mac OS X Aqua" and never suggest affiliation with or endorsement by Apple.
