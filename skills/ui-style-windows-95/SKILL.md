---
name: ui-style-windows-95
description: Use when styling, theming or branding a website or web app to look like Windows 95 (Microsoft Windows, 1995–1998), e.g. "Windows 95 look", "Win95 style", "classic Windows grey bevels", "retro Windows UI", "90s desktop aesthetic", "chunky 3D buttons with navy title bars".
---

# Windows 95 UI style

## Overview

Windows 95 is a flat light-grey interface where every control is drawn with 1px bevels that suggest physical depth, lit from the upper left. Three things make it recognisable: **two-ring bevels in four greys** (white, light grey, dark grey, black), **solid navy title bars with bold white text**, and **small, plain 8pt sans-serif type** with square corners everywhere. Source: *The Windows Interface Guidelines for Software Design* (Microsoft, 1995), archived at [aresluna.org](https://aresluna.org/ui-style-guides/Windows/The%20Windows%20Interface%20Guidelines%20for%20Software%20Design%20(1995).pdf). See `SOURCES.md` for page references.

## Setup

1. Copy `tokens.css` and `components.css` into the project **in their own folder** (e.g. `css/windows-95/`). The three `ui-style-*` skills use the same file names, so never put them side by side.
2. Load Arimo, then the two files in this order: `<link href="https://fonts.googleapis.com/css2?family=Arimo:wght@400;700&display=swap" rel="stylesheet">`, `tokens.css`, `components.css`.
3. Put `class="w95"` on `<body>` (or a wrapper) to switch on base type, native-control styling and focus rectangles. Add `w95-desktop` for the teal backdrop and `w95-scroll` for Win95 scroll bars: `<body class="w95 w95-desktop w95-scroll">`.
4. **Read `example.html` before building.** It shows the markup for every pattern below (title-bar headings, menu bar, tabs with keyboard script, form, price list, status-bar footer, message box).

Files: `tokens.css` (custom properties), `components.css` (`w95-*` classes), `example.html` (a portfolio site wearing the style).

## Quick reference

| Token | Value | Use |
|---|---|---|
| `--w95-face` | `#c0c0c0` | Every surface: windows, dialogs, buttons, menus |
| `--w95-highlight` | `#ffffff` | Lit bevel edge |
| `--w95-shadow` | `#808080` | Shaded bevel edge, disabled text |
| `--w95-frame` | `#000000` | Outer dark edge, default-button ring, focus dots |
| `--w95-window` | `#ffffff` | Inside text boxes, lists, documents |
| `--w95-title` / `--w95-select` | `#000080` | Active title bar; selected item background |
| `--w95-title-inactive` | `#808080` | Inactive title bar (text `#c0c0c0`) |
| `--w95-desktop` | `#008080` | Page backdrop (optional) |
| `--w95-tooltip` | `#ffffe1` | Tooltip background, 1px black border |
| Font | MS Sans Serif 8pt → `Arimo`/Arial 11–13px | All UI text; bold only in title bars and defaults |
| Bevel | 2 × 1px rings | See the Colour section |
| Window margin | 7 DLU ≈ **11px** | Edge of window to content |
| Control gap | 4 DLU ≈ **6px** | Minimum between controls |
| Control height | 14 DLU ≈ **23px** | Buttons, text boxes, drop-downs |
| Button width | 50 DLU ≈ **75px** min | OK / Cancel / Help |
| Toolbar button | 24 × 22px (glyph 16 × 16) | 32 × 30 (glyph 24) large |
| Title bar | ~18px tall, caption buttons 16 × 14 | |
| Scroll bar | 16px | |
| Radius | `0` | Everything is square |
| Motion | none | State changes are instant |

## Typography

The guide sets **MS Sans Serif 8pt** for everything: menu bar titles, menu items, control labels, status bar and dialog text. **Title bar text is the same font in bold.** The only other uses of bold are the **default menu item** and emphasis that builds hierarchy. The guide also says to avoid italics and serif faces on screen and to keep to a small number of fonts.

8pt at 96 dpi is 10.67px. MS Sans Serif is a bitmap face, so it looks crisp and slightly wide.

| Role | Original | Web value |
|---|---|---|
| Title bar | MS Sans Serif 8pt bold | `700 13px var(--w95-font-ui)` (11px for exact chrome) |
| Menu bar / menu items | 8pt regular | `13px`, default item bold |
| Control labels, buttons | 8pt regular | `13px` |
| Status bar, small | 8pt regular | `12–13px` |
| Website body copy | (n/a) | `15px / 1.5` |
| Website headings | (n/a) | bold `20px`, at most one `28px` hero line |

**Substitutes (free):** `--w95-font-ui: "Arimo", Arial, "Liberation Sans", "Helvetica Neue", Helvetica, sans-serif`. Arimo (Google Fonts, Apache 2.0) has Arial's metrics and is the closest neutral grotesque. Monospace: `"Cousine", "Courier New", monospace`. **Never embed or ship MS Sans Serif, Microsoft Sans Serif or Tahoma.** If you want more pixel character, use a free pixel face such as *Pixelify Sans* for one heading at most. Never use it for body text.

## Colour

The guide does not list hex values. It names **system colours** that the user can change. The values below are the default Windows Standard scheme, and they are consistent with the colour figures in the scanned book (see SOURCES.md).

| Role | System colour | Hex |
|---|---|---|
| Surface | Button face | `#c0c0c0` |
| Bevel light | Button highlight | `#ffffff` |
| Bevel dark | Button shadow | `#808080` |
| Bevel darkest | Window frame | `#000000` |
| Field interior | Window | `#ffffff` |
| Text | Window text | `#000000` |
| Disabled text | Gray text (engraved: shadow + 1px highlight offset) | `#808080` |
| Selection | Highlight / highlighted text | `#000080` / `#ffffff` |
| Active caption | Active title | `#000080`, text `#ffffff` |
| Inactive caption | Inactive title | `#808080`, text `#c0c0c0` |
| Accents | 16-colour VGA set | `#800000 #008000 #808000 #800080 #008080 #ff0000 #ffff00 #0000ff` |

Colour rules from the guide: use colour only as a **secondary cue** after shape, position and text. Keep to a **small, muted set**. Use neutral light grey as the background. Design in monochrome first, then add colour.

### How the bevels are built

The light comes from the **upper left**. Each 3D edge is made of two 1px rings. Each ring paints its top and left edges in one colour and its bottom and right edges in another:

| Basic border | Top/left | Bottom/right |
|---|---|---|
| Raised outer | face | frame (black) |
| Raised inner | highlight (white) | shadow |
| Sunken outer | shadow | highlight |
| Sunken inner | frame | face |

These rings combine into six styles:

| Style | Outer ring + inner ring | Used for | Token |
|---|---|---|---|
| **Window** | raised outer + raised inner | windows, menus, scroll arrows, panels | `--w95-bevel-window` |
| **Button up** | outer TL **highlight**/BR frame + inner TL **face**/BR shadow (top-left colours swapped) | command buttons | `--w95-bevel-button` |
| **Button down** | outer TL frame/BR highlight + inner TL shadow/BR face | pressed buttons, read-only areas | `--w95-bevel-button-pressed` |
| **Field** | sunken outer + sunken inner | text boxes, check boxes, lists, drop-downs, wells | `--w95-bevel-field` |
| **Status field** | sunken outer only | status-bar panes | `--w95-bevel-status` |
| **Grouping** | sunken outer + raised inner (etched) | group boxes, menu separators | `--w95-bevel-group` |

In CSS, build each style from stacked `inset` box-shadows, outer ring first. Example for the window style: `inset -1px -1px #000, inset 1px 1px #c0c0c0, inset -2px -2px #808080, inset 2px 2px #fff`. Do not use `border-style: outset/inset`. Browsers render those with the wrong colours and only one ring.

## Layout & spacing

The guide measures layout in **dialog base units (DLU)**. One horizontal DLU is ¼ of the average character width and one vertical DLU is ⅛ of the character height of the system font. For 8pt MS Sans Serif at 96 dpi the base units are 6 × 13px, which gives **1 hDLU = 1.5px** and **1 vDLU = 1.625px**.

| Rule (guide) | DLU | CSS px |
|---|---|---|
| Margin from window edge | 7 | **11px** (`--w95-space-margin`) |
| Minimum between controls and buttons | 4 (3 in the preliminary edition) | **6px** (`--w95-space-control`) |
| Single-line control height | 14 | **23px** (`--w95-control-height`) |
| Command button width (convention, not in the guide) | 50 | **75px** min |
| Largest secondary window | 263 × 263 | ≈ 395 × 427px (`--w95-dialog-max-w`) |
| Toolbar buttons | stated in px | 24 × 22, glyph 16; large 32 × 30, glyph 24 |
| Toolbar edge inset | window border width | ~2–3px |

More layout rules:
- **Left-align** fields and labels vertically. Put labels **above or to the left** of their control. A side label lines up with the text baseline inside the box.
- Put **command buttons** in the **top-right corner** stacked vertically, or in a **row along the bottom**. Order: the default button first, OK and Cancel next to each other, Help last. Without OK, Cancel goes last but before Help.
- Give buttons in a set **one consistent width**. Make one longer only if the label needs it.
- A button inside a tab page acts on that page only. A button outside the tabs acts on the whole window.
- Group related controls with spacing or a group box. Do not use colour for grouping.
- Toolbar buttons that form an exclusive set touch each other with no gap.
- Web additions: use 16px between groups and 32px between page sections. Content width can grow beyond dialog sizes, but keep each panel's internal 11px margin.

## Components

All classes live in `components.css`. Put `class="w95"` on `<body>` or on a wrapper.

**Window / panel**: `.w95-window` (window bevel, 3px padding) with `.w95-window-body` (11px margin). Use it for each content section.
- **Title bar**: `.w95-titlebar`. Solid navy, bold white text, optional 16px icon on the left, text truncates with an ellipsis. Inactive state: `.is-inactive` (grey). **No gradient.** Gradients came with Windows 98. Caption buttons go in `.w95-titlebar-controls`, 16 × 14 with the button bevel. Only add them if they actually do something.
- **Title-bar heading rule:** the title bar holds the window's **real heading** as a direct child (`<div class="w95-titlebar"><h2 id="x">Rates</h2></div>`, styled automatically like `.w95-titlebar-text`), and the section is `aria-labelledby` it. Don't repeat that heading above or inside the window. Two exceptions: (1) the site-header window, whose title bar is the site name as plain `<span class="w95-titlebar-text">` because the page's `<h1>` sits in its body; (2) a section that groups several windows (a card grid) gets one `.w95-desktop-heading` on the backdrop, and its windows' title bars hold `<h3>`s.

**Command button**: `.w95-btn` on `<button>` or `<a>`.
- Default state: button-up bevel, 23px tall, at least 75px wide, label centred.
- Hover: **no change.** Windows 95 had no hover states on buttons.
- Pressed (`:active`): button-down bevel, and the label moves **1px right and 1px down**.
- Focus: a **dotted 1px rectangle inside the button**, about 4px in from the edge.
- Default button (`.w95-btn--default`): an extra 1px black ring outside the bevel. Use it for the primary action and only one per form or dialog.
- Option-set (toggle, `aria-pressed="true"`): sunken bevel with a white/grey **checkerboard** (`--w95-dither`).
- Unavailable (`:disabled`): **engraved** label, grey text with a 1px white copy offset down-right.
- Menu button: an ordinary button with a ▸/▾ triangle after the label.
- Unfold button: label ends in `>>`.

**Text field**: native `input` and `textarea` inside `.w95`, or `.w95-field`. Field bevel, white interior. Read-only or disabled fields get the face-colour interior. The original showed focus with the caret only. On the web, add a dotted outline 2px outside the field.

**Check box / option button**: `<label class="w95-choice"><input type="checkbox"><span>Label</span></label>`.
- Check box: 13px, field bevel, black pixel check mark.
- Option button: 12–13px circle with a sunken edge and a black dot.
- Pressed: the interior turns face grey.
- Mixed value: dithered interior.
- Focus: dotted rectangle **around the label text**, not the box.
- Unavailable: engraved label, and the mark is drawn in shadow grey.

**Date and time**: native `<input type="date|time|datetime-local">` inside `.w95` get the field bevel automatically. Keep the browser's picker.

**Drop-down list**: native `<select>` wrapped in `.w95-select-wrap`. Field bevel with a 16px raised arrow button flush right inside the field. Keep the native element so keyboard and screen-reader behaviour still work.

**Menu bar and menus**:
- `.w95-menubar` is a row of single-word titles on face grey. The tracked or current item gets the navy highlight with white text. Underline access keys with `.w95-key`.
- **Access-key underlines:** by default only in the menu bar and menus, one unique letter per item. Elsewhere (form labels, buttons) they are optional; if you add them, never reuse a letter within the window, and only add a real `accesskey` attribute when it doesn't clash with browser shortcuts. `.w95-key` alone is just the underline.
- `.w95-menu` is a drop-down with the window bevel and 3px padding. Items have about 20px left and right padding (room for a check or option mark on the left and a cascade ▸ on the right). Separators use the etched `.w95-menu-separator`. The default item is bold. Unavailable items are engraved.
- Put keyboard shortcuts in a right-aligned column.

**Scroll bar**: add `.w95-scroll` to the scroll container or `<body>`. In WebKit/Blink you get a 16px bar, a dithered track, a window-bevel thumb and bevelled arrow buttons. In Firefox you only get colours (`scrollbar-color`). Never hide scroll bars to keep the look clean.

**Dialog / message box**: `<dialog class="w95-dialog">` with a title bar, `.w95-message` (32px icon + text) and `.w95-dialog-buttons`. Message boxes centre their buttons. Dialogs right-align them, or stack them top-right. Maximum width is about 395px.

**Tabs**: `.w95-tabs` with `.w95-tab` elements and `role="tab"`, followed by `.w95-tabpanel`.
- Tabs are raised on the top, left and right, with slightly cut top corners.
- The selected tab is 2px taller and wider and merges into the panel.
- Arrow keys move between tabs.
- Keep tabs on one row and at a consistent width.

**List / table**:
- `.w95-list` is a field-bevelled white box. Selected rows use navy with white text.
- `.w95-table` inside `.w95-table-wrap`: column headers are small raised buttons in regular weight (not bold), and cells have 2px vertical and 6px horizontal padding.

**Group box**: `<fieldset class="w95-group"><legend>`. Etched frame with the label inset into the top edge. It can hold option buttons, check boxes or a `.w95-kv` list (e.g. opening hours beside the hero). Runs of check boxes/option buttons go in `.w95-choices` (2px apart); a `.w95-group` or `.w95-choices` keeps **16px before the next field** (no margin when it is the last child).

**Status bar**: `.w95-statusbar` with child panes in the status-field (shallow sunken) style. Use it for read-only, changing information, never for anything essential.

**Tooltip**: `.w95-tooltip`. Pale yellow, 1px black border, no shadow, no arrow, shows the control's name. Also expose the same text with `aria-label` or `title`.

**Well**: `.w95-well`. Field bevel around a colour, pattern or image sample. The example uses it for the project thumbnails.

**Progress**: `.w95-progress`. Status bevel filled with navy blocks.

**Icons**:
- Sizes are 16, 32 and 48px. Use a pixel-drawn style with light from the upper left and **no black outline** (the Windows 95 icon style dropped outlines).
- Anti-alias inside the icon only, never on the outer edge.
- Use nouns rather than verbs (scissors for Cut) and avoid letters, which do not translate.
- Draw your own icons with `image-rendering: pixelated` and `shape-rendering: crispEdges`. **Never reuse Microsoft's icons or the Windows logo.**

### Markup cheatsheet (the full public API)

Every `w95-*` class used in `example.html`, with minimal markup. Unprefixed classes in the example are page layout only.

| Class | Minimal markup |
|---|---|
| `.w95`, `.w95-desktop`, `.w95-scroll` | `<body class="w95 w95-desktop w95-scroll">` |
| `.w95-skip` | `<a class="w95-skip w95-btn" href="#main">Skip to Content</a>` |
| `.w95-window`, `.w95-window-body`, `.is-inactive` | `<section class="w95-window" aria-labelledby="t"><div class="w95-titlebar"><h2 id="t">Rates</h2></div><div class="w95-window-body">…</div></section>` |
| `.w95-titlebar`, `-text`, `-icon`, `-controls` | `<div class="w95-titlebar"><svg class="w95-titlebar-icon"/><span class="w95-titlebar-text">Site Name</span></div>` |
| `.w95-menubar`, `.w95-key` | `<nav><ul class="w95-menubar"><li><a href="#work"><span class="w95-key">W</span>ork</a></li></ul></nav>` |
| `.w95-menu`, `.w95-menu-separator`, `.is-default` | `<ul class="w95-menu" role="menu"><li><button role="menuitem" class="is-default">Open</button></li><li class="w95-menu-separator"></li></ul>` |
| `.w95-btn`, `--default` | `<button class="w95-btn w95-btn--default">Send</button>` |
| `.w95-toolbar`, `-group`, `-btn` | `<div class="w95-toolbar"><button class="w95-toolbar-btn" aria-label="Bold">…</button></div>` |
| `.w95-label` | `<label class="w95-label" for="n">Name:</label><input id="n">` (label above the field) |
| `.w95-field` | `<input class="w95-field">` (only needed outside `.w95`; inside it, native inputs are styled) |
| `.w95-select-wrap`, `.w95-select` | `<span class="w95-select-wrap"><select>…</select></span>` |
| `.w95-choice` | `<label class="w95-choice"><input type="checkbox"><span>Send me news</span></label>` |
| `.w95-group`, `.w95-choices` | `<fieldset class="w95-group"><legend>Budget</legend><div class="w95-choices"><label class="w95-choice">…</label></div></fieldset>` |
| `.w95-hero`, `__title`, `__lede` | `<div class="w95-window-body w95-hero"><div><h1 class="w95-hero__title">…</h1><p class="w95-hero__lede">…</p></div><fieldset class="w95-group"><legend>Opening hours</legend><dl class="w95-kv">…</dl></fieldset></div>` |
| `.w95-address` | `<address class="w95-address">Main Street 1<br>1234 AB Town<br>Phone: <a href="tel:+31101234567">010 123 4567</a></address>` |
| `.w95-required`, `.w95-error` | `<label class="w95-label" for="n">Name:<span class="w95-required" aria-hidden="true">*</span></label><input id="n" required aria-describedby="n-err"><p class="w95-error" id="n-err" hidden>Type your name.</p>` |
| `.w95-tabs`, `.w95-tab`, `.w95-tabpanel` | `<div class="w95-tabs" role="tablist"><button class="w95-tab" role="tab" aria-selected="true" aria-controls="p">Facts</button></div><div class="w95-tabpanel" role="tabpanel" id="p">…</div>` |
| `.w95-list` | `<ul class="w95-list" role="listbox"><li role="option" aria-selected="true">Item</li></ul>` |
| `.w95-table-wrap`, `.w95-table` | `<div class="w95-table-wrap"><table class="w95-table">…</table></div>` |
| `.w95-statusbar`, `.w95-status-fixed` | `<div class="w95-statusbar"><p>Ready</p><p class="w95-status-fixed">hello@example.com</p></div>` |
| `.w95-dialog`, `.w95-message`, `-icon`, `.w95-dialog-buttons`, `--right` | `<dialog class="w95-dialog"><div class="w95-titlebar"><h2>App</h2></div><div class="w95-message"><svg class="w95-message-icon"/><p>…</p></div><form method="dialog" class="w95-dialog-buttons"><button class="w95-btn w95-btn--default">OK</button></form></dialog>` |
| `.w95-tooltip` | `<span class="w95-tooltip" role="tooltip">Bold</span>` |
| `.w95-well` | `<div class="w95-well"><img src="…" alt="…"></div>` |
| `.w95-progress` | `<div class="w95-progress" role="progressbar" aria-valuenow="40"><span style="width:40%"></span></div>` |
| `.w95-icon`, `--sm`, `--lg`, `.w95-icon-label` | `<svg class="w95-icon">…</svg>` |
| `.w95-separator`, `.w95-disabled`, `.w95-visually-hidden` | `<hr class="w95-separator">` |
| `.w95-slider` | `<input class="w95-slider" type="range" min="0" max="10" value="4">` (trackbar: sunken groove, raised thumb) |
| `.w95-menu-cascade` | `<button role="menuitem" aria-haspopup="menu"><span>Send To</span><span class="w95-menu-cascade" aria-hidden="true">▶</span></button>` |
| mixed check box, static dialog | `<input type="checkbox" aria-checked="mixed">` (dithered, no script needed); `<dialog class="w95-dialog" open>` without `showModal()` stays in flow |
| `.w95-kv` | `<dl class="w95-kv"><div><dt>Monday:</dt><dd>8:00–17:00</dd></div></dl>` |
| `.w95-pricelist`, `__name`, `__price`, `__desc` | `<ul class="w95-pricelist"><li><h3 class="w95-pricelist__name">Sourdough</h3><span class="w95-pricelist__price">€4.50</span><p class="w95-pricelist__desc">800 g, baked daily.</p></li></ul>` |
| `.w95-desktop-heading` | `<h2 class="w95-desktop-heading">Selected Work</h2>` (only above a group of windows) |

### Content patterns

- **Key–value rows** (opening hours, specs, facts): `.w95-kv`. The label with its colon sits left; the value sits in a shallow status-field bevel, which reads as read-only information.
- **Price list** (item, description, price): `.w95-pricelist` inside a window body. Name (bold) and price (regular) share the first line at body size; the description wraps below; etched lines separate items. Don't shrink prices to status-bar size.
- **Hero / site header:** the header is a `.w95-window` whose title bar shows the site name as plain `.w95-titlebar-text`, with a `.w95-menubar` for nav; its body is `.w95-hero`: the page's `<h1>` (`.w95-hero__title`), a lede and a button row on the left, and side facts (opening hours) on the right as a `.w95-group` holding a `.w95-kv`. Below 720px the facts stack under the buttons, still in the header window.
- **Address / contact block:** a full address gets its own window (title bar heading "Address" or "Visit Us") whose body is `<address class="w95-address">`: one line each for street and town, then `Phone:` and `Email:` with `tel:`/`mailto:` links showing the full number and address as text. A short email-only contact may sit in the footer status bar.
- **Required fields and errors:** "Name:" then `<span class="w95-required" aria-hidden="true">*</span>`, `required` on the control (announced already; `aria-required="true"` only for custom widgets), and a note above the form ("* Required"). Inline error = `.w95-error` under the field: a small yellow "!" tile plus a maroon sentence saying what to type, linked with `aria-describedby`; `aria-invalid="true"` draws a thin maroon line around the sunken field. Reserve the message box for problems that are not about one field.
- **Footer:** either a window holding a `.w95-statusbar` (as in the example) or a bare status bar under the last window. Copyright and contact go in panes; nothing essential lives only there.

## Voice & copy

- **Book title capitalisation** for menu titles, menu items, command buttons, title bars and (in the final edition) tab labels: Save As, Go To, Always on Top.
- **Sentence capitalisation** for field labels: check boxes, option buttons, text box labels, group boxes. Examples: "Working directory", "Find whole words only". The preliminary edition also lists tabs here. Pick one convention per site.
- Field labels end with a **colon** ("Name:").
- **Ellipsis (…)** goes on a command only when it needs more input before it can run ("Save As…", "Find…"). Do not add one just because a window opens (Properties) or because a confirmation may follow.
- Menu bar titles are **single words**. Keep item names short and unique, and give each one an access key.
- Message boxes:
  - The **title bar names the object** or application. Never "Error", "Warning" or "Caution". The icon conveys the type.
  - The text says what happened, the likely cause and what to do, in two or three lines, with no jargon.
  - **Never blame the user. Avoid the word "error".** Write "Cannot find 'report.doc'.", not "Filename error".
  - Ask questions that can be answered Yes/No, or label the buttons with the actual verbs (Save, Don't Save).
  - Use **Cancel** only when it truly restores the previous state. Otherwise use **Stop**.
  - Information messages get OK only. The default button is the most frequent or least destructive choice.
- Status-bar help text is a short description of the command under the pointer.

## Interaction principles

- **The user is in control.** The user starts actions, can customise, and is not trapped in modes. If a mode is unavoidable, make it visible and easy to cancel.
- **Directness.** Use real-world metaphors and manipulate objects directly. Recognising something is easier than recalling it.
- **Consistency** within your product and with platform conventions. The same command always behaves the same way.
- **Forgiveness.** Let people explore safely, warn before destructive actions, and prefer undo to confirmation.
- **Feedback** is immediate and close to where the action happened. Press feedback appears on mouse-down. Show progress for anything longer than a few seconds.
- **Aesthetics and simplicity.** Every element competes for attention. Use progressive disclosure, but not hidden tricks.
- **3D only for interactive things.** Bevels mean you can press or type here. Do not bevel static decoration.
- **Disable rather than remove** a command that is temporarily unavailable, so the layout stays stable.
- Avoid gratuitous animation. Any animation must be interruptible and must not block input.

## Adapting to a modern website

- **Wear the style, don't emulate a desktop.** Use panels with title bars as sections and a menu bar as the nav. Skip draggable windows, taskbars, Start buttons, fake boot screens and dead caption buttons.
- **Scale type up.** 13px for UI text and 15–16px for reading copy. Keep the bevels exactly 1px, because doubling them looks wrong.
- **Responsive**:
  - Grids collapse to one column below about 720px.
  - Bottom button rows wrap, and the top-right button stack becomes a row.
  - Menu bar items wrap.
  - Keep the 11px panel margin and a 16px page gutter.
  - Use `minmax(0,1fr)` columns so long title bars truncate instead of overflowing.
- **Contrast**:
  - Black on `#c0c0c0` is 11.6:1, white on navy is 16:1, white on teal is 4.8:1, and navy links on grey are about 9:1.
  - Grey `#808080` text on face grey is **only about 2.2:1**. Use it only for genuinely disabled controls, which WCAG exempts.
  - The inactive title bar fails contrast. Do not use it for content headings.
- **Focus**:
  - Keep the dotted rectangle on every focusable element via `:focus-visible`. Never set `outline: none` without a replacement.
  - Text fields get a dotted outline outside the field.
  - In `forced-colors` mode, components.css adds real borders.
- **Semantics**: real `<button>`, `<a>`, `<label>`, `<fieldset>/<legend>`, `<dialog>`, `role="tablist"` with arrow keys, `<nav>`, and headings inside title bars. Add a skip link.
- **Motion**: the style is already static. `prefers-reduced-motion` turns off anything you add.
- **How much to apply**:
  - Full: grey panels on a teal backdrop.
  - Medium: a white page with Win95 buttons, fields and title-bar section headers.
  - Accent: buttons and dialogs only.
  - Whatever the level, keep the bevel construction and type consistent across the site.

## Common mistakes

| Mistake | Fix |
|---|---|
| A single `border: 2px outset` | Two 1px rings in four colours via inset box-shadows (`--w95-bevel-*`) |
| Same bevel for windows and buttons | Buttons swap the top-left colours: outer highlight, inner face |
| Blue-to-cyan gradient title bar | That is Windows 98. Use solid `#000080` |
| Rounded corners, drop shadows, blur, hover glows | Square corners, no shadow outside the bevel, no hover change on buttons |
| Light grey `#dfdfdf` as the inner bevel tone | The 1995 guide uses button face `#c0c0c0` for the sunken inner bottom-right |
| Pressed button only changes colour | Swap to the sunken bevel and shift the label 1px down-right |
| Default button shown with colour | A 1px black ring around the normal bevel |
| Focus as a blue glow ring | A dotted 1px rectangle inside buttons, or around the label for checks and radios |
| Disabled shown by lowering opacity | Engraved text: grey with a 1px white offset |
| Bold used everywhere | Bold only in title bars, default items and real hierarchy |
| Embedding MS Sans Serif or Tahoma | Arimo / Arial stack |
| Copying Microsoft icons, the flag logo or the Start button | Draw original pixel icons. No logos |
| "Error!" dialogs with OK/Cancel that both do the same thing | Name the object in the title, explain cause and fix, and use verb buttons |
| Ellipsis on every button that opens something | Only when more input is required |
| Every section is a draggable fake window | A plain website that wears the visual language |
| Grey-on-grey body text for a "retro" feel | Keep text black; grey is for disabled controls only |
| Emoji as icons or illustrations (⭐ 🌿 🎶) | Original 16/32px pixel icons in the 16-colour palette; emoji are modern glyphs |
| Fake taskbar, Start button, system clock, "Notepad"/"Explorer" window titles | Title bars name your own content; no OS shell chrome |

## Legal

- Paraphrase the guide. Do not paste its text.
- Do not use Microsoft logos, the Windows flag, product names as branding, original icons, cursors, sounds or system fonts.
- The bevel recipe, colour values and spacing are generic design facts and can be reused freely.
- Describe the result as "inspired by" or "in the style of" Windows 95. Never imply affiliation with or endorsement by Microsoft.
- "Windows" is a trademark of Microsoft Corporation.
