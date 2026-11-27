---
name: ui-style-windows-31
description: Use when styling, theming or branding a website or web app to look like Windows 3.1 (Microsoft Windows, 1992–1994), e.g. "Windows 3.1 look", "Win 3.x style", "Program Manager era", "early 90s Windows", "white windows with navy title bars and grey rounded buttons", "retro 16-bit Windows UI".
---

# Windows 3.1 UI style

## Overview

Windows 3.1 is a flat, mostly white interface drawn with 1px black lines. Only the things you press (push buttons, title-bar arrows, scroll arrows) are grey and 3D. Four things make it recognisable: **white windows and dialogs framed by single black lines**, **a solid navy title bar with centred bold white text, a control-menu box at the left and down/up arrow buttons at the right**, **grey push buttons with a rounded black outline and a thick bottom-right shadow**, and **bold sans-serif type everywhere** (the System font). Source: *The Windows Interface: An Application Design Guide* (Microsoft, 1992), archived at [aresluna.org](https://aresluna.org/ui-style-guides/Windows/The%20Windows%20Interface%20%E2%80%93%20An%20Application%20Design%20Guide%20(1992).pdf). See `SOURCES.md` for page references.

## Setup

1. Copy `tokens.css` and `components.css` into the project **in their own folder** (e.g. `css/windows-31/`). Every `ui-style-*` skill uses the same file names, so never put two styles side by side.
2. Load Arimo, then the two files in this order: `<link href="https://fonts.googleapis.com/css2?family=Arimo:wght@400;700&display=swap" rel="stylesheet">`, `tokens.css`, `components.css`.
3. Put `class="w31"` on `<body>` (or a wrapper) to switch on the base type, native-control styling and dotted focus boxes. Add `w31-desktop` for the grey desktop backdrop and `w31-scroll` for 3.1 scroll bars: `<body class="w31 w31-desktop w31-scroll">`. The style is light only; set `<meta name="color-scheme" content="light">` if your site otherwise follows the OS theme.
4. **Read `example.html` before building.** It shows the markup for every pattern below (title-bar headings, control-menu box, working minimise button, menu bar, value-set tabs, form, price list, status-bar footer, message dialog).

Files: `tokens.css` (custom properties), `components.css` (`w31-*` classes), `example.html` (a portfolio site wearing the style).

## Quick reference

| Token | Value | Use |
|---|---|---|
| `--w31-window` | `#ffffff` | Window, dialog, field, list and menu backgrounds |
| `--w31-frame` | `#000000` | Every outline, separator, frame line and all text |
| `--w31-title` | `#000080` | Active title bar **and** the thick frame of modal dialogs |
| `--w31-title-inactive` | `#ffffff` | Inactive title bar (black text) |
| `--w31-border` | `#c0c0c0` | Thick sizing border between the two black frame lines |
| `--w31-face` | `#c0c0c0` | Push buttons, caption buttons, scroll arrows, status bar |
| `--w31-btn-highlight` / `--w31-btn-shadow` | `#ffffff` / `#808080` | Button lit edge (1px) / shaded edge (2px) |
| `--w31-select` | `#000080` | Selected text, list rows, open menu title (text white) |
| `--w31-gray-text` | `#808080` | Dimmed (unavailable) labels |
| `--w31-desktop` | `#c0c0c0` | Page backdrop |
| Font | System (bold) → `Arimo` 700, 14px | All chrome, labels, menus, buttons; body copy Arimo 400 16px |
| Control height | 14 DU ≈ **23px** | Buttons, text boxes, drop-downs |
| OK / Cancel width | 40 DU ≈ **60px** min | Text padding ≈ one lowercase "n" each side |
| Dialog edge to buttons | 6 DU ≈ **10px** | Also the window-body padding |
| Gap between buttons | 3 DU ≈ 5px stacked, 4 DU ≈ 6px in a row | Between groups: 8 DU ≈ 13px / 9 DU ≈ 14px |
| Title bar | ≈ 20px (22px on the web), arrow buttons 18 × 18 | |
| Sizable frame | 1px black + 3px grey + 1px black | `--w31-frame-sizable` |
| Modal frame | 1px black + 4px navy | `--w31-frame-modal` |
| Scroll bar | 17px | |
| Radius | `0`, push buttons `2px` (default `3px`) | The only rounded thing is the push-button outline |
| Motion | none | |

## Typography

The 1992 guide's own dialog measurements assume **8-point MS Sans Serif Bold**, and Windows 3.1 drew title bars, menus, dialog text and control labels in the **bold, proportional System font**. The guide also asks for a **bold font for control labels** so they stay readable when dimmed. So, unlike Windows 95, nearly all interface text is bold. Regular weight belongs only to document content (what the user types or reads).

| Role | Original | Web value |
|---|---|---|
| Title bar | System, bold, white, centred | `700 14px var(--w31-font-ui)` |
| Menu bar and menu items | System, bold | `700 14px` |
| Buttons, labels, check/option text, message text | System, bold | `700 14px` |
| Status / message bar | System, bold | `700 13px` |
| Text-box contents | System, bold | `700 14px` (drop to 400 for long textareas if you prefer) |
| Website body copy | (document text) | `400 16px / 1.55` |
| Website headings | (n/a) | bold `20px`, at most one `30px` hero line |

**Substitutes (free):** `--w31-font-ui: "Arimo", Arial, "Liberation Sans", "Helvetica Neue", Helvetica, sans-serif` (Arimo is Apache-licensed on Google Fonts). Monospace: `"Cousine", "Courier New", monospace`. **Never embed or ship the Microsoft System, MS Sans Serif or Fixedsys fonts**, or bitmap clones of them. If you want pixel character, use one free pixel face (e.g. *Pixelify Sans*) for a single heading at most.

## Colour

The guide names colours by role ("default color black", "default color blue") and says users can change them in Control Panel. The hex values are the **Windows 3.1 default colour scheme**, marked as convention in SOURCES.md.

| Role | Hex | Notes |
|---|---|---|
| Window / dialog / menu background | `#ffffff` | Not grey. This is the biggest difference from Windows 95 |
| Text, frames, separators | `#000000` | |
| Active title bar, modal dialog frame | `#000080` | The guide: the modal frame "shares the color of the title bar" |
| Inactive title bar | `#ffffff`, text `#000000` | |
| Sizing border | `#c0c0c0` | Between two 1px black lines |
| Button face | `#c0c0c0` | Also caption buttons, scroll arrows and scroll box, status bar |
| Button highlight / shadow | `#ffffff` / `#808080` | |
| Selection highlight | `#000080`, text `#ffffff` | |
| Dimmed text | `#808080` | Disabled controls only |
| Accents | 16-colour VGA set (`--w31-red` … `--w31-silver`) | The guide's colour list names black, white, red, green, blue, yellow, cyan, magenta |

Colour is never the only signal (the guide warns that some screens are monochrome or greyscale). Design in black and white first.

### How the 3D is built

Windows 3.1 is **flat by default**: text boxes, list boxes, check boxes, group boxes and menus are a single 1px black line on white, with no bevel. Only pressable objects get depth, lit from the upper left:

| Object | Construction | Token |
|---|---|---|
| Push button | `border: 1px solid #000; border-radius: 2px` + 1px white top-left + **2px** grey bottom-right | `--w31-bevel-button` |
| Pressed button | Highlight gone, 1px grey line top-left, label shifted 1px down-right | `--w31-bevel-button-pressed` |
| Default button | Same, outline thickened to 2px | `--w31-default-border` |
| Caption button, scroll arrow, scroll box, drop-down arrow | Square, same bevel, separated by 1px black lines | `--w31-bevel-small` |
| Status-bar pane | 1px grey top-left, 1px white bottom-right | `--w31-bevel-status` |

Frames are stacks of flat lines, built with `border` plus inset box-shadows: sizable window `1px black / 3px grey / 1px black`; modal dialog `1px black / 4px title navy`; modeless dialog or plain panel `1px black` only.

## Layout & spacing

The guide measures dialogs in **dialog units (DU)**: ¼ of the average character width across, ⅛ of the character height down. For 8pt MS Sans Serif at 96 dpi the base unit is about 6 × 13px, so **1 hDU ≈ 1.5px, 1 vDU ≈ 1.625px**.

| Rule (guide) | DU | CSS px |
|---|---|---|
| Minimum OK / Cancel size | 40 × 14 | **60 × 23** |
| Space inside a button between edge and label | ≈ width of "n" | **8px** |
| Dialog edge to buttons (top, right, bottom, left) | 6 | **10px** (`--w31-space-edge`) |
| Stacked buttons, same group | 3 | **5px** |
| Stacked buttons, between groups | 8 | **13px** |
| Buttons in a row, same group | 4 | **6px** |
| Buttons in a row, between groups | 9 | **14px** |

More layout rules from the guide:
- Put buttons **stacked at the right, starting top-right** (the usual arrangement) or **in a row along the bottom** (always for message dialogs). Never separate groups with lines; use the extra space.
- Order: the most important (usually default) button first, OK then Cancel together, then other verbs, then GoTo/GoSub (`Find…`), the unfold button (`Options >>`), and Help last.
- Buttons in a stack share one width (the longest label decides).
- Labels for text boxes, lists and drop-downs sit **above or to the left**, end in a colon and are left-aligned with their section. Check box and option button labels sit to the right. Group-box labels replace part of the top line, just after the top-left corner.
- Standard lists show 3 to 8 rows. More than four or five choices → a list instead of option buttons.
- Web additions: 16px between groups, 32px between page sections, 16px page gutter. Panels can grow wider than a dialog, but keep the 10px internal margin.

## Components

All classes live in `components.css`. Put `class="w31"` on `<body>` or a wrapper.

**Window / panel**: `.w31-window` (sizable frame) with `.w31-window-body` (white, 10px padding). Variants: `.w31-window--dialog` (modal: thick navy frame, for the one window you want to stand out, e.g. a contact form) and `.w31-window--plain` (single black line: modeless dialogs, cards, footers). Inactive: `.is-inactive` (white title bar, black text). Use inactive only for decoration that is clearly secondary; it is not a disabled state.

**Title bar**: `.w31-titlebar`, a three-column grid: `.w31-control-box` at the left, the title centred, `.w31-titlebar-controls` at the right. Solid navy, white bold text, 1px black line underneath. No gradient, no icon in the title bar (3.1 had none).
- **Control-menu box** (`.w31-control-box`): grey square with a white bar. On a website it is decorative: render it as an empty `<span aria-hidden="true">`. Put it on every title bar for the authentic silhouette.
- **Minimise / maximise / restore** (`.w31-caption-btn--min`, `--max`, `--restore`): grey square buttons with black arrows (down, up, both). Add them **only when they do something**: e.g. a minimise button that collapses the window body (`aria-expanded`, swap to `--restore`), as in the example. 3.1 had **no close (×) button**.
- **Title-bar heading rule:** the title bar holds the window's **real heading** as a direct child (`<div class="w31-titlebar"><span class="w31-control-box" aria-hidden="true"></span><h2 id="t">Rates</h2></div>`), and the section is `aria-labelledby` it. Don't repeat that heading inside the window. Two exceptions: (1) the site-header window's title bar shows the site name as plain `<span class="w31-titlebar-text">`, because the page `<h1>` is in its body; (2) a section that groups several windows gets one `.w31-desktop-heading` on the grey backdrop, and its windows' title bars hold `<h3>`s.

**Push button**: `.w31-btn` on `<button>` or `<a>`.
- Default: grey, rounded 1px black outline, 1px white top-left, 2px grey bottom-right, bold label centred, 23px tall, at least 60px wide.
- Hover: **no change** (3.1 had no hover states).
- Pressed (`:active`): flat grey with a 1px shadow line top-left; label moves 1px down-right.
- Focus: a **dotted box around the label**, inside the button.
- Default button (`.w31-btn--default`): outline thickened to 2px. One per form or dialog. The guide also moves this heavy outline to whichever button has focus; on the web keep it on the primary action.
- Toggle (`aria-pressed="true"`): stays in the pressed look (the guide: 3D buttons that set a property stay depressed while it is on).
- Unavailable (`:disabled`): label turns grey. No engraving, no opacity.
- Unfold button: label ends in `>>` (`Options >>`). Buttons that open another dialog end in `…`.

**Button rows**: `.w31-buttons` is a row along the bottom, **centred by default** (as in the guide's figures); add `--start` for a left-aligned row or `--stack` for the vertical top-right column. Insert `<span class="w31-buttons-gap"></span>` between groups.

**Text field**: native `input` and `textarea` inside `.w31`, or `.w31-field`. 1px black line, white, no bevel, bold text, 23px tall. Date and time (`input[type=date|time|datetime-local]`) get the same box; keep the browser picker. Focus in 3.1 was only the caret plus highlighted contents; on the web a dotted box 2px outside the field is added.

**Check box / option button**: `<label class="w31-choice"><input type="checkbox"><span>Label</span></label>`.
- Check box: 13px white square, 1px black line; **on = an X corner to corner** (not a tick). Mixed value (`indeterminate`): grey pattern.
- Option button: 13px circle, 1px black; on = solid black dot.
- Focus: dotted box **around the label text**.
- Unavailable: label grey.

**Drop-down list**: native `<select>` wrapped in `.w31-select-wrap`. White box, 1px black line, a grey arrow button **touching** the right end (an arrow over a bar). A gap between box and arrow would mean an editable combo box. When focused, the current value is highlighted navy.

**Group box**: `<fieldset class="w31-group"><legend>`. Plain 1px black frame, bold label in the top line. It may hold option buttons, check boxes **or a `.w31-kv` list** (e.g. "Opening Hours" beside the hero); nesting key–value rows in a group box is fine. Runs of check boxes/option buttons go in `.w31-choices` (2px apart). Both `.w31-group` and `.w31-choices` keep **16px (`--w31-space-group`) before the next field**; the margin drops when they are the last child.

**Menu bar and menus**:
- `.w31-menubar`: white strip under the title bar, bold one-word titles, 1px black line below. The open or focused title inverts to navy/white. It **wraps onto a second row** when narrow, which is also the mobile navigation (3.1 menu bars did exactly that).
- `.w31-key` underlines the access letter. Use it in the menu bar, one unique letter per title. On form labels it is optional; never add a real `accesskey` that clashes with browser shortcuts.
- `.w31-menu`: white, 1px black outline, no shadow. Items are bold with ~20px side padding (room for a check mark). The tracked item is navy/white. Separators (`.w31-menu-separator`) are full-width 1px black lines. Shortcuts go in `.w31-menu-shortcut` on the right. Unavailable items are grey.

**Scroll bar**: `.w31-scroll` on `<body>` or a scroll container. In Chromium/WebKit: 17px grey shaft, grey bevelled scroll box and arrow buttons with 1px black outlines. Firefox gets colours only.

**Dialog / message box**: `<dialog class="w31-dialog">` (modal frame) with a `.w31-titlebar`, `.w31-dialog-body`, `.w31-message` (32px icon + bold left-aligned text) and a centred `.w31-buttons` row. No dimmed backdrop. Message dialogs contain buttons only, never fields.

**Tabs**: Windows 3.1 had no tab control. Use a **value set**: `.w31-tabs` with touching `.w31-tab` buttons (`role="tab"`); the selected one stays pressed. Follow it with `.w31-tabpanel`. Arrow keys move between tabs. Never draw folder-style tabs; that is Windows 95.

**List / table**:
- `.w31-list`: 1px black box, bold items, selected row navy/white, focused item gets a dotted box.
- `.w31-table` inside `.w31-table-wrap`: 1px black box, bold left-aligned header row over a 1px line, cells padded 3px 8px. (3.1 had no grid control; this is a web addition in the same flat language.)

**Status / message bar**: `.w31-statusbar`: grey strip with a black line on top and shallow sunken panes; `.w31-status-fixed` for a pane that keeps its width. Never put essential information only here.

**Framed sample**: `.w31-sample`: 1px black line with a 3px white margin around a picture or swatch (used for project thumbnails).

**Icons**: `.w31-icon` (32px) and `--sm` (16px). Pixel drawings in the 16-colour palette with hard edges (`shape-rendering: crispEdges`, `image-rendering: pixelated`). A 1px black outline around shapes fits the period. Draw your own; message icons can be a plain "i" or "!" in a circle. Never copy Microsoft's icons, the Windows flag or emoji.

### Markup cheatsheet (the full public API)

Every `w31-*` class used in `example.html`, with minimal markup. Unprefixed classes in the example are page layout only.

| Class | Minimal markup |
|---|---|
| `.w31`, `.w31-desktop`, `.w31-scroll` | `<body class="w31 w31-desktop w31-scroll">` |
| `.w31-skip` | `<a class="w31-skip w31-btn" href="#main">Skip to Content</a>` |
| `.w31-window`, `--dialog`, `--plain`, `.w31-window-body`, `.is-inactive` | `<section class="w31-window" aria-labelledby="t"><div class="w31-titlebar">…<h2 id="t">Rates</h2></div><div class="w31-window-body">…</div></section>` |
| `.w31-titlebar`, `.w31-titlebar-text`, `.w31-control-box` | `<div class="w31-titlebar"><span class="w31-control-box" aria-hidden="true"></span><span class="w31-titlebar-text">Site Name</span></div>` |
| `.w31-titlebar-controls`, `.w31-caption-btn`, `--min`, `--max`, `--restore` | `<div class="w31-titlebar-controls"><button class="w31-caption-btn w31-caption-btn--min" aria-expanded="true" aria-controls="b" aria-label="Minimize Details">Minimize</button></div>` (after the heading) |
| `.w31-menubar`, `.w31-key` | `<nav><ul class="w31-menubar"><li><a href="#work"><span class="w31-key">W</span>ork</a></li></ul></nav>` |
| `.w31-menu`, `.w31-menu-separator`, `.w31-menu-shortcut` | `<ul class="w31-menu" role="menu"><li><button role="menuitem">Copy<span class="w31-menu-shortcut">Ctrl+C</span></button></li><li class="w31-menu-separator" role="separator"></li></ul>` |
| `.w31-menu-arrow` | `<button role="menuitem" aria-haspopup="menu">Arrange<span class="w31-menu-arrow" aria-hidden="true"></span></button>` (cascading item) |
| `.w31-menubar .w31-menu` | `<li><button aria-expanded="true" aria-controls="m">File</button><ul class="w31-menu" id="m" role="menu">…</ul></li>` (drop-down hangs below its title) |
| `.w31-btn`, `--default` | `<button class="w31-btn w31-btn--default">Send</button>` |
| `.w31-btn.is-pressed` | `<button class="w31-btn is-pressed">OK</button>` (pressed state drawn statically, for docs) |
| `.w31-buttons`, `--start`, `--stack`, `.w31-buttons-gap` | `<div class="w31-buttons w31-buttons--stack"><button class="w31-btn w31-btn--default">Send</button><button class="w31-btn" type="reset">Clear</button></div>` (centred row by default) |
| `.w31-label` | `<label class="w31-label" for="n">Your Name:</label><input id="n">` (label above) |
| `.w31-field` | `<input class="w31-field">` (only needed outside `.w31`) |
| `.w31-select-wrap`, `.w31-select` | `<span class="w31-select-wrap"><select>…</select></span>` |
| `.w31-choice` | `<label class="w31-choice"><input type="checkbox"><span>Send Me a Copy</span></label>` |
| mixed check box | `<input type="checkbox" aria-checked="mixed">` (or set `.indeterminate`): grey pattern fill |
| `.w31-progress` | `<div class="w31-progress" role="progressbar" aria-valuenow="40" aria-valuemin="0" aria-valuemax="100" style="--w31-progress: 40%" data-label="40%"></div>` |
| `.w31-group`, `.w31-choices` | `<fieldset class="w31-group"><legend>Budget</legend><div class="w31-choices"><label class="w31-choice">…</label></div></fieldset>` |
| `.w31-hero`, `__title`, `__lede` | `<header class="w31-window"><div class="w31-titlebar">…<span class="w31-titlebar-text">Site Name</span></div><nav>…</nav><div class="w31-window-body w31-hero"><div><h1 class="w31-hero__title">…</h1><p class="w31-hero__lede">…</p></div><fieldset class="w31-group"><legend>Opening Hours</legend><dl class="w31-kv">…</dl></fieldset></div></header>` |
| `.w31-address` | `<address class="w31-address">Bakery Name<br>Main Street 1, Town<br>Phone: <a href="tel:+31101234567">010 123 4567</a></address>` |
| `.w31-required`, `.w31-error` | `<label class="w31-label" for="n">Your Name:<span class="w31-required" aria-hidden="true">*</span></label><input id="n" required aria-describedby="n-err"><p class="w31-error" id="n-err" hidden>Type your name.</p>` |
| `.w31-tabs`, `.w31-tab`, `.w31-tabpanel` | `<div class="w31-tabs" role="tablist"><button class="w31-tab" role="tab" aria-selected="true" aria-controls="p">Facts</button></div><div class="w31-tabpanel" role="tabpanel" id="p">…</div>` |
| `.w31-list` | `<ul class="w31-list" role="listbox"><li role="option" aria-selected="true">Item</li></ul>` |
| `.w31-table-wrap`, `.w31-table` | `<div class="w31-table-wrap"><table class="w31-table">…</table></div>` |
| `.w31-statusbar`, `.w31-status-fixed` | `<div class="w31-statusbar"><p>© 2026 Name</p><p class="w31-status-fixed">hello@example.com</p></div>` |
| `.w31-dialog`, `.w31-dialog-body`, `.w31-message`, `.w31-message-icon` | `<dialog class="w31-dialog"><div class="w31-titlebar">…<h2>Site Name</h2></div><div class="w31-dialog-body"><div class="w31-message"><svg class="w31-message-icon"/><p>…</p></div><form method="dialog" class="w31-buttons"><button class="w31-btn w31-btn--default">OK</button></form></div></dialog>` |
| `.w31-sample` | `<div class="w31-sample"><img src="…" alt="…"></div>` |
| `.w31-icon`, `--sm` | `<svg class="w31-icon" viewBox="0 0 32 32">…</svg>` |
| `.w31-kv` | `<dl class="w31-kv"><div><dt>Location:</dt><dd>Rotterdam</dd></div></dl>` |
| `.w31-pricelist`, `__name`, `__price`, `__desc` | `<ul class="w31-pricelist"><li><h3 class="w31-pricelist__name">Spot Illustration</h3><span class="w31-pricelist__price">from €250</span><p class="w31-pricelist__desc">…</p></li></ul>` |
| `.w31-desktop-heading` | `<h2 class="w31-desktop-heading">Selected Work</h2>` (only above a group of windows) |
| `.w31-separator`, `.w31-visually-hidden` | `<hr class="w31-separator">` |

### Content patterns

- **Key–value rows** (opening hours, specs, facts): `.w31-kv`. Bold label with a colon on the left, value as plain regular text. No box around the value: static text in 3.1 is flat.
- **Price list**: `.w31-pricelist` in a window body. Bold name and regular price share the first line at body size; the description wraps below; items are divided by 1px black lines like menu separators. Never shrink prices to caption size.
- **Hero / site header:** the site header is a sizable `.w31-window`: title bar = site name as plain `.w31-titlebar-text` (decoration), menu bar = navigation, and the body gets `.w31-hero` with the real `<h1>` (`.w31-hero__title`), a lede and a button row on the left. Side facts such as opening hours sit on the right in a `.w31-group` holding a `.w31-kv`. Below 720px the facts stack under the buttons, still inside the header window, so hours stay above the fold.
- **Address / contact block:** a full address gets an **ordinary `.w31-window`** (title bar heading "Address" or "Visit Us") whose body is `<address class="w31-address">`: regular-weight lines for name, street, town, then `Phone:` and `Email:` with `tel:`/`mailto:` links that show the full number and address as text. A short form (email only) may live in the status bar instead.
- **Required fields and errors:** label as usual ("Your Name:") followed by `<span class="w31-required" aria-hidden="true">*</span>`, `required` on the control (it already tells assistive tech; add `aria-required="true"` only on custom widgets), and one line above the form: "* Required". Inline error = `.w31-error` under the field (small outlined "!" disc + bold maroon sentence, linked by `aria-describedby`) and `aria-invalid="true"` on the field, which turns its single line maroon. Lines stay 1px. Say how to fix it ("Type an address like name@example.com."), and reserve a message box for errors on submit that are not tied to one field.
- **Footer:** a `.w31-window--plain` holding a `.w31-statusbar`, panes for copyright and a short contact (email). When a full postal address is needed, put an ordinary window with `.w31-address` just above it (see above). Nothing essential lives only in the status bar.

## Voice & copy

- **Title capitalisation for UI labels.** The 1992 guide asks for capitals on the first and last word and every other word except articles, short conjunctions, prepositions and the "to" of an infinitive. This differs from Windows 95, which used sentence case for labels. (The 1987 guide capitalised only the first letter of button names; follow 1992.)
  - **Title case:** the app title in the title bar ("Rye & Butter Bakery"), window titles, menu titles and items, buttons, control labels ("Keyboard Layout:", "Send Me a Copy"), group-box legends, tab (value-set) labels, **list item names** (price-list names, list boxes), **key–value labels** ("Opening Hours:", "Saturday:") and **`<select>` options** ("Picture Book", "Collect in Store").
  - **As written:** values and data (times, prices, addresses, "Closed"), and status-bar text.
  - **Sentence case:** the hero `<h1>`, lede, page prose, descriptions and messages.
- Labels for text boxes, lists and drop-downs end with a **colon**. Check-box, option-button and group labels do not.
- Title bars: the application (site) name, optionally followed by a hyphen and the document. A dialog's title is the command that opened it, **without** its ellipsis.
- **Ellipsis (…)** only on a command or button that needs more input in another dialog before it can run ("Save As…", "Find…"). Not on in-page links, not on commands that just show a message, and never when the dialog only sometimes appears.
- Menu bar titles are **single words** with no spaces or numbers, each with a unique access letter (first letter, otherwise a strong consonant). OK and Cancel get no access letter.
- **Form submit buttons** say what happens, as a short Title Case verb phrase: "Send", "Place Order", "Book Table", "Send Message". **OK** is only for a dialog-style window (settings, message boxes) where OK/Cancel confirm or dismiss that window, never for submitting an order or a message on a page.
- Message dialogs:
  - Title = the application or site name. Never "Error".
  - State the problem plainly in two or three lines, suggest a fix, and never blame the user ("Cannot find REPORT.WRI", not "File name error"). Write "Cannot", not "Can't"; no colons inside messages; left-align multi-line text.
  - Prefer a question answered by **Yes / No**; otherwise label buttons with the verbs. Information messages get **OK** only. The safest or most likely response is the default; a destructive action never is.
  - **Cancel** undoes; once something irreversible has happened, rename it **Close**. Use **Stop** to interrupt work that cannot be rolled back.
- Status / message-bar text describes the item under the pointer in a few words.

## Interaction principles

- **The user stays in control.** Avoid modes; if one is necessary, make it visible and easy to leave.
- **Directness.** Select an object, then choose the action. Show choices rather than making people remember them.
- **Consistency** with the platform's conventions and within your own site.
- **Clarity.** Plain words, no jargon, obvious visual grouping.
- **Immediate feedback** close to the action; progress indicators for anything over a few seconds.
- **Forgiveness.** Let people explore; make mistakes cheap and recoverable.
- **3D means pressable.** Only things you can press are grey and bevelled; everything else is flat white with black lines.
- **Dim, don't remove**, an unavailable command, so the layout stays stable.

## Adapting to a modern website

- **Wear the style, don't emulate a desktop.** Windows become content panels and the menu bar becomes the nav. No Program Manager, icon grids, draggable windows, fake MS-DOS prompts, boot screens or dead caption buttons.
- **Scale type up.** 14px bold for chrome and labels, 16px regular for reading copy. Keep lines exactly 1px; thicker lines look wrong.
- **Responsive**:
  - Grids collapse to one column below about 720–760px.
  - The menu bar wraps; it is the mobile navigation. Don't add a hamburger.
  - A top-right button stack becomes a row.
  - Title text truncates with an ellipsis (`minmax(0,1fr)` columns).
- **Contrast**: black on white is 21:1, white on navy 16:1, black on `#c0c0c0` 11.6:1. Grey `#808080` text is 3.9:1 on white and only 2.2:1 on button grey, so use it only for genuinely disabled controls. Placeholders use `#595959`.
- **Focus**: dotted boxes on every focusable element via `:focus-visible`; fields add a dotted box outside; menu items invert to navy. Never remove an outline without a replacement. `forced-colors` mode gets real borders and Highlight outlines.
- **Semantics**: real `<button>`, `<a>`, `<label>`, `<fieldset>/<legend>`, `<dialog>`, `<nav>`, headings in title bars, `role="tablist"` with arrow keys, `aria-expanded` on minimise buttons, a skip link.
- **Hover**: 3.1 had none. Don't add hover colours to buttons; a pointer cursor is enough.
- **Motion**: none. `prefers-reduced-motion` switches off anything you add.
- **How much to apply**:
  - Full: grey desktop with framed white windows.
  - Medium: a plain white site with 3.1 buttons, fields and navy title-bar section headers.
  - Accent: buttons and one message dialog.
  - Whatever the level, keep the flat-line construction and bold UI type consistent.

## Common mistakes

| Mistake | Fix |
|---|---|
| Grey `#c0c0c0` window and dialog backgrounds (the Windows 95 look) | Windows and dialogs are **white**; grey is for buttons, the desktop and the status bar |
| Two-ring 3D bevels on text boxes, check boxes and lists | Single 1px black line; only pressable things are 3D |
| Square push buttons with a 4-colour bevel | Rounded 1px black outline, 1px white top-left, 2px grey bottom-right |
| Default button shown with colour | Thicker (2px) black outline |
| Left-aligned title text with an icon and a × close button | Centred bold title, control-menu box at left, down/up arrows at right, no close button |
| Gradient or teal title bar | Solid navy `#000080` |
| Tick mark in check boxes | An X corner to corner |
| Folder-shaped tabs | A value set: touching buttons, selected one pressed |
| Regular-weight UI labels | Bold for labels, menus, buttons, titles; regular only for content |
| Sentence-case labels ("Send me a copy") | Title case in 1992 ("Send Me a Copy"); sentence case stays for page prose |
| Drop shadows under menus and dialogs, dimmed backdrops | Flat: menus and dialogs are outlined, nothing casts a shadow |
| Disabled shown with opacity or engraved text | Grey label text only |
| Embedding MS Sans Serif / System / Fixedsys | Arimo / Arial stack |
| Program Manager icon grids, MS-DOS prompts, Solitaire jokes | A normal website wearing the visual language |
| Microsoft icons, flag logo, emoji as icons | Your own 16-colour pixel drawings |
| "OK" as the submit button of an order or contact form | A verb phrase: "Place Order", "Send Message"; OK only in dialog-style windows |
| "Error" in a message title, OK + Cancel that do the same thing | Site name as title, problem + remedy, Yes/No or verb buttons |

## Legal

- Paraphrase the guide; do not paste its text.
- Do not use Microsoft logos, the Windows flag, product names as branding, original icons, cursors, sounds or system fonts.
- The line recipes, colour values and spacing are generic design facts and can be reused.
- Call the result "inspired by" or "in the style of" Windows 3.1, never implying affiliation with or endorsement by Microsoft. "Windows" is a trademark of Microsoft Corporation.
