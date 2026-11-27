---
name: ui-style-iphone-os-2008
description: Use when styling, theming or branding a website/app to look like iPhone OS 2 (Apple iPhone / iPod touch, 2008–2009) — e.g. "original iPhone look", "iPhone OS 2 style", "skeuomorphic iOS 2/3 UI", "blue-gray glossy navigation bar", "pinstripe grouped table", "ON/OFF switches", "retro iPhone web app", "iPhone 3G era".
---

# iPhone OS 2 (iPhone Human Interface Guidelines, 2008)

## Overview

The first public iPhone HIG (November 2008) describes a 320×480 portrait screen made of stacked, glossy bars: a 20px gray **status bar**, a 44px **blue-gray navigation bar** with an arrow-shaped back button and bordered buttons, content in **table views** (white edge-to-edge lists with gradient section headers, or white rounded groups on a **blue pinstripe background**), and a 49px **black tab bar** whose selected icon glows blue. Everything is Helvetica, bold, and generously sized for 44×44px fingertips; alerts are translucent navy glass, action sheets rise from the bottom with fat glossy buttons (red for destructive). If it doesn't have the gloss line across the middle of every bar and button, it isn't this style.
Source: [iPhone Human Interface Guidelines (2008)](https://aresluna.org/ui-style-guides/Apple%20iPhone/iPhone%20Human%20Interface%20Guidelines%20(2008).pdf) on aresluna.org.

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `css/iphone-os-2008/`) — every style skill ships files with these names. `tokens.css` imports **Arimo** from Google Fonts as the Helvetica fallback.
2. Link `tokens.css` first, then `components.css`.
3. Put `class="iph"` on `<body>`. The page is a phone: wrap the app in `.iph-desk > .iph-device > .iph-screen`. At ≥ 600px the screen is drawn at its native 320×480 inside a handset bezel; below 600px the bezel disappears and the page *is* the screen (status bar + nav bar stick to the top, tab bar sticks to the bottom). Light only (`color-scheme: light`); the 2008 system had no dark mode — use `.iph-navbar--black` / `.iph-statusbar--black` for the "black bars" variant the guide allows.
4. **Read `example.html` before building.** It shows the full app shell: per-view nav bars with a push/pop stack, five tabs, grouped and plain tables, search bar, segmented control, picker wheels, switches, checkmark lists, two action sheets and two alerts.

Files: `tokens.css` (`--iph-*`), `components.css` (`.iph-*`), `example.html`, `SOURCES.md`.

## Quick reference

| Token | Value | Note |
|---|---|---|
| `--iph-screen-w` × `--iph-screen-h` | `320px × 480px` | stated (p. 15) |
| `--iph-status-h` / `--iph-navbar-h` / `--iph-tabbar-h` | `20px / 44px / 49px` | measured from the bar assets |
| `--iph-row-h`, `--iph-hit` | `44px` | stated: 44×44 hit region (pp. 38, 65, 66, 100) |
| Nav bar gradient | `#b0bccd → #889bb3 │ #8195af → #6d84a2`, top `#cdd5df`, bottom `#2d3642` | sampled (Fig 6-3) |
| Bar button (Cancel/Edit) | `#8ea4c1 → #5877a2 │ #476999 → #4a6c9b`, border `#2f3d55`, r `5px`, h `30px` | sampled |
| Done/Save button | `#7b9eea → #376fe0 │ #2260dd → #2463de`, border `#1947b2` | sampled |
| Tab bar | `#494949 → #353535 │ #252525`, labels `#999` / white | sampled (Fig 6-10) |
| Pinstripes | `#c5ccd4` with a 2px `#cbd2da` stripe every 7px | sampled; "blue-striped" stated (p. 78) |
| Group | white, border `#a9abae`, radius `9px`, inset `10px`, separators `#aaaaaa` | sampled |
| Value / selected text | `#324f85` | sampled |
| Row tap highlight | `#5f98db → #3869d2` | sampled (Voicemail) |
| Switch | `94×27px`, ON `#2858aa → #70aafc`, OFF `#b5b5b5 → #fff` | sampled (Fig 8-9) |
| Font | `Helvetica, "Helvetica Neue", Arimo, Arial, sans-serif` | system font (p. 64) |

## Typography

- **Original:** Helvetica (regular and bold) everywhere — the guide tells you to keep the system font in navigation bars "for maximum readability" (p. 64) and not to trade legibility for showy fonts (p. 94).
- **Web substitute:** `Helvetica` / `Helvetica Neue` where the visitor already has it (macOS, iOS), then **Arimo** (Google Fonts, metric-compatible with Arial, closest free match in width and weight), then Arial. Never ship Apple's font files.
- **Roles (measured at 1× on the 320px screen):**
  - Nav-bar title: `20px` bold white, `0 -1px` dark text shadow (embossed into the bar).
  - Bar buttons: `12px` bold white. Tab labels: `10px` bold.
  - Status bar: `14px` bold clock, `13px` bold carrier.
  - Plain list row: `20px` bold; secondary line `14px` gray.
  - Grouped row: `17px` bold label, `17px` regular value in `#324f85`.
  - Grouped header `17px` bold / footer `15px` regular, both `#4c566c` with a white `0 1px` shadow (letterpressed into the pinstripes).
  - Plain section header: `18px` bold white on the gray-blue gradient.
  - Alert: `18px` bold title, `16px` message; action-sheet buttons `20px` bold.
- Bold is the default weight for anything tappable. Text never goes below 10px.

## Colour

| Role | Token | Value |
|---|---|---|
| Content surface | `--iph-cell-bg` | `#ffffff` |
| Ink | `--iph-text` | `#000000` |
| Grouped background | `--iph-pin-base` / `--iph-pin-stripe` | `#c5ccd4` / `#cbd2da` |
| Group header/footer ink | `--iph-group-label` | `#4c566c` |
| Value, checkmark, selected option | `--iph-value` | `#324f85` |
| Time/date/price accents | `--iph-detail` | `#2f55c2` |
| Secondary line | `--iph-sub` | `#707070` (sampled `#7f7f7f`, darkened for contrast) |
| Chrome (bars) | `--iph-bar-*` | blue-gray gloss, see Quick reference |
| Tab bar | `--iph-tab-*` | near-black gloss |
| Destructive | `--iph-red-*` | `#e2858b → #c9454c │ #b50e18 → #cd2115` |
| Positive big button | `--iph-green-*` | `#9ccf94 → #5fae5a │ #1ca326 → #2aa54b` |
| Alert glass | `--iph-alert-bg` | `rgba(10, 24, 70, .86)` + white 2px rim |
| Action-sheet glass | `--iph-sheet-bg` | `rgba(72, 78, 90, .92)` |
| Badge | `--iph-badge` | red oval, white border and text (p. 66) |

**How the gloss is built:** every bar and big button is a vertical gradient with a **hard colour step at exactly 50%** — the light upper half is the reflection, the lower half the body. Add a 1px lighter inner line at the top (`inset 0 1px 0`), a 1px dark outer rule, and for buttons sitting *on* a bar a 1px light shadow beneath (`0 1px 0 rgba(255,255,255,.28)`) so they look pressed into it. **Wells are the reverse:** the switch's ON side and the selected segment are darker at the top and lighter at the bottom. Text on chrome is embossed: white with a dark shadow *above* (`0 -1px 0`); text on pinstripes is debossed: dark with a white shadow *below* (`0 1px 0`).

## Layout & spacing

- **Screen stack (top → bottom):** status bar 20 · navigation bar 44 · optional toolbar 44 (search bar / segmented filter) · content · tab bar 49 (or a 44 toolbar — never both styles of button in one toolbar, p. 65).
- **Grouped tables:** groups inset `10px` from the screen edge, `20px` between groups, `9px` corner radius, rows `44px`, text inset `10px`. Headers sit `7px` above the group, footers `7px` below, footers centered.
- **Plain tables:** rows run edge to edge with a 1px `#e0e0e0` rule; section headers are 23px gradient strips that **stick** to the top while scrolling.
- **Buttons:** bar buttons 30px tall, min 50px wide, 5px apart; rounded-rect buttons 44px tall in a `10px`-gutter row; action-sheet/big buttons 46px tall with 7px between and an extra 13px before Cancel; alerts are 284px wide with 43px buttons side by side.
- **Tab bar:** five tabs or fewer, equal widths (p. 66). Toolbars: five items or fewer, equally spaced (p. 65).
- **Heading rule (unambiguous):** the nav-bar title is always the real heading of its view. The root view of the app uses `<h1 class="iph-navbar__title">`; every other view (other tabs, pushed views) uses `<h2 class="iph-navbar__title">`. Never repeat the title as a heading inside the content. Alerts use `<h2>` titles; group headers are `<h2>`/`<h3>` below the nav title.

## Components

| Component | Look | States | Class |
|---|---|---|---|
| Device / screen | Black bezel, earpiece, home button; 320×480 screen | Bezel hidden < 600px | `.iph-desk`, `.iph-device`, `__ear`, `__home`, `.iph-screen`, `.iph-views` |
| Status bar | 20px gray gloss: bars + Carrier + Wi-Fi left, clock centre, battery right | `--black`; network spinner | `.iph-statusbar`, `__left`, `__bars`, `__wifi`, `__time`, `__right`, `__batt` |
| View | One screen: nav bar + scrolling body | `hidden`; `.is-pushed` / `.is-popped` slide | `.iph-view`, `.iph-view__body`, `--grouped` |
| Navigation bar (title bar) | 44px blue-gray gloss, centred bold white title | `--black` | `.iph-navbar`, `__title`, `__left`, `__right`, `__prompt` |
| Bar button | Bordered bezel button, 12px bold | `:active` darkens; `:disabled` 55% | `.iph-barbtn`, `--done` (blue), `--back` (arrow-shaped) |
| Toolbar | Same tint as nav bar, plain white glyphs | — | `.iph-toolbar`, `--top`, `__item`, `__label` |
| Tab bar (mobile navigation) | Black gloss, gray glyph + 10px label; selected tab lightens, glyph turns glossy blue | `aria-selected="true"` | `.iph-tabbar`, `.iph-tab`, `__icon` (+ `--iph-glyph` mask), `.iph-badge` |
| Grouped table | White rounded groups on pinstripes | row `:active` = blue highlight | `.iph-group`, `__head`, `__foot`, `.iph-cells`, `.iph-cell`, `__label`, `__value`, `--more`, `--center` |
| Text field (in a row) | Borderless input filling the row, blue text, gray placeholder | focus = blue left bar; `aria-invalid` = red label, pink row | `.iph-cell__input` (text, tel, email, `date`, `time`, `datetime-local`, `textarea`) |
| Rounded text field | 31px white field, inset shadow, 7px radius | — | `.iph-field` |
| Checkbox | iPhone OS has none: use a switch row | ON blue / OFF white, knob slides | `.iph-switch`, `__track`, `__strip`, `__on`, `__knob`, `__off` |
| Radio | iPhone OS has none: checkmark list rows | checked = blue label + blue ✓ | `.iph-check` on `label.iph-cell` |
| Select / pop-up | Safari's web pop-up: light gloss pill with ▲▼ | native focus | `.iph-select` |
| Picker | Spinning white drums with a translucent blue bar | scroll-snap; ↑/↓ keys | `.iph-picker`, `__col`, `--narrow`, `__item`, `__shade`, `__bar` |
| Menu bar + menu | Not in this system — commands live in bar buttons and **action sheets** | — | `.iph-overlay--sheet`, `.iph-sheet` |
| Segmented control | 44px white/blue (forms) or 30px bar-tinted | `aria-pressed="true"` | `.iph-seg`, `__btn`, `--bar` |
| Search bar | Gray-blue strip with a pill field and magnifier | — | `.iph-search`, `__box` + `.iph-field` |
| Plain table | Edge-to-edge rows, sticky gradient section headers | `--tap` rows highlight | `.iph-list`, `__section`, `.iph-row`, `__main`, `__title`, `__sub`, `__aside`, `__thumb`, `--tap`, `--more` |
| Detail disclosure | Blue glossy circle, white chevron | `:active` darkens | `.iph-ddb` |
| Rounded-rect button | White, 9px radius, `#516691` bold text | `:active` blue | `.iph-rrbtn`, `.iph-btnrow`, `--stack` |
| Big glossy button | 46px, gloss line, white/green/red/dark | `:active` darkens | `.iph-bigbtn`, `--green`, `--red`, `--dark`, `.iph-panel` |
| Alert (dialog) | 284px translucent navy glass, curved top shine, white rim | light = safe default, dark = left | `.iph-overlay--alert`, `.iph-alert`, `__title`, `__msg`, `__btns`, `__btn`, `--dark` |
| Action sheet | Gray glass slab from the bottom, stacked big buttons, Cancel last | red destructive first | `.iph-overlay--sheet`, `.iph-sheet`, `__title` |
| Scrollbar | Thin dark rounded indicator over content | — | styled on `.iph-view__body` |
| Activity indicator | 12-spoke gray spinner | `hidden` | `.iph-spinner` |
| Icons | Tab glyphs are flat silhouettes masked by a gradient (gray, or glossy blue when selected); app icons 57px with system-added shine | — | `.iph-tab__icon`, `.iph-hero__icon` |

### Markup cheatsheet (public API)

Unprefixed classes in `example.html` (`.caption`, `.icon-art`, `.t-*`, `.map*`, `.note-cell`, `.picker-wrap`) are page decoration only.

| Class | Minimal markup |
|---|---|
| shell | `<body class="iph"><div class="iph-desk"><div class="iph-device"><span class="iph-device__ear"></span><div class="iph-screen">…</div><span class="iph-device__home"></span></div></div></body>` |
| `.iph-statusbar` | `<div class="iph-statusbar" aria-hidden="true"><span class="iph-statusbar__left"><span class="iph-statusbar__bars"><i></i><i></i><i></i><i></i><i></i></span>Carrier<svg class="iph-statusbar__wifi">…</svg></span><span class="iph-statusbar__time">4:30 PM</span><span class="iph-statusbar__right"><span class="iph-statusbar__batt"></span></span></div>` |
| `.iph-view` | `<div class="iph-views"><section class="iph-view" aria-labelledby="t"><header class="iph-navbar">…</header><div class="iph-view__body iph-view__body--grouped">…</div></section></div>` |
| `.iph-navbar` | `<header class="iph-navbar"><div class="iph-navbar__left"><button class="iph-barbtn iph-barbtn--back">Beans</button></div><h2 class="iph-navbar__title" id="t" tabindex="-1"><span class="iph-navbar__prompt">Optional prompt</span>Kochere</h2><div class="iph-navbar__right"><button class="iph-barbtn iph-barbtn--done">Save</button></div></header>` *(left/right slots are optional; the title stays centred)* |
| `.iph-toolbar` | `<div class="iph-toolbar iph-toolbar--top"><div class="iph-seg iph-seg--bar">…</div></div>` · items: `<button class="iph-toolbar__item"><svg>…</svg></button>` · status text: `<span class="iph-toolbar__label">Updated 4:30 PM</span>` |
| `.iph-tabbar` | `<nav class="iph-tabbar" role="tablist"><button class="iph-tab" role="tab" aria-selected="true" style="--iph-glyph:url(data:image/svg+xml,…)"><span class="iph-tab__icon"></span>Today<span class="iph-badge">2</span></button></nav>` |
| `.iph-group`, `.iph-cells`, `.iph-cell` | `<section class="iph-group"><h3 class="iph-group__head">This Week</h3><ul class="iph-cells"><li><button class="iph-cell iph-cell--more"><span class="iph-cell__label">Roast Schedule</span><span class="iph-cell__value">2 days</span></button></li></ul><p class="iph-group__foot">Note</p></section>` · centred action row: `<button class="iph-cell iph-cell--center">Reset</button>` · label that takes the free width: `iph-cell__label iph-cell__label--wide` |
| `.iph-cell__input` | `<li><label class="iph-cell" for="n"><span class="iph-cell__label">Name</span><input class="iph-cell__input" id="n" placeholder="Required"></label></li>` |
| `.iph-switch` | `<li class="iph-cell"><label class="iph-cell__label" for="s">Oat Milk</label><span class="iph-switch"><input type="checkbox" role="switch" id="s"><span class="iph-switch__track" aria-hidden="true"><span class="iph-switch__strip"><span class="iph-switch__on">ON</span><span class="iph-switch__knob"></span><span class="iph-switch__off">OFF</span></span></span></span></li>` |
| `.iph-check` | `<li><label class="iph-cell iph-check"><input type="radio" name="g" checked><span class="iph-cell__label">Drip</span></label></li>` |
| `.iph-select`, `.iph-field`, `.iph-search` | `<select class="iph-select">…</select>` · `<input class="iph-field">` · `<div class="iph-search" role="search"><label class="iph-search__box"><input class="iph-field" type="search" placeholder="Search"></label></div>` |
| `.iph-picker` | `<div class="iph-picker" role="group"><ul class="iph-picker__col" tabindex="0"><li class="iph-picker__item">8</li>…</ul><span class="iph-picker__shade"></span><span class="iph-picker__bar"></span></div>` *(AM/PM column: `iph-picker__col iph-picker__col--narrow`)* |
| `.iph-seg` | `<div class="iph-seg" role="group"><button class="iph-seg__btn" aria-pressed="true">IMAP</button><button class="iph-seg__btn" aria-pressed="false">POP</button></div>` |
| `.iph-list`, `.iph-row` | `<ul class="iph-list"><li class="iph-list__section">Friday</li><li><button class="iph-row iph-row--tap iph-row--more"><span class="iph-row__thumb"></span><span class="iph-row__main"><span class="iph-row__title">Kochere</span><span class="iph-row__sub">Ethiopia</span></span><span class="iph-row__aside">7:00 AM</span></button></li></ul>` |
| `.iph-ddb` | `<button class="iph-ddb" aria-label="Details"></button>` |
| `.iph-rrbtn`, `.iph-btnrow` | `<div class="iph-btnrow"><a class="iph-rrbtn" href="tel:…">Call</a><button class="iph-rrbtn">Directions</button></div>` *(equal columns; `iph-btnrow--stack` for one per line)* |
| `.iph-bigbtn` | `<button class="iph-bigbtn iph-bigbtn--green">Order Ahead</button>` *(modifiers `--red`, `--dark`; none = white)* · `<div class="iph-panel">two big buttons</div>` |
| `.iph-alert` | `<div class="iph-overlay iph-overlay--alert" hidden><div class="iph-alert" role="alertdialog" aria-modal="true" aria-labelledby="a"><h2 class="iph-alert__title" id="a">Title</h2><p class="iph-alert__msg">Message</p><div class="iph-alert__btns"><button class="iph-alert__btn iph-alert__btn--dark">Not Now</button><button class="iph-alert__btn">Save</button></div></div></div>` |
| `.iph-sheet` | `<div class="iph-overlay iph-overlay--sheet" hidden><div class="iph-sheet" role="dialog" aria-modal="true" aria-label="Clear"><p class="iph-sheet__title">(optional, rarely needed)</p><button class="iph-bigbtn iph-bigbtn--red">Clear Order</button><button class="iph-bigbtn iph-bigbtn--dark">Cancel</button></div></div>` |
| `.iph-hero` | `<div class="iph-hero"><div class="iph-hero__icon">art</div><div class="iph-hero__text"><p class="iph-hero__name">Lark Street Coffee Roasters</p><p class="iph-hero__tag">Small-batch roastery</p><p class="iph-hero__status">Open now</p></div></div>` |
| `.iph-kv` | `<dl class="iph-cells iph-kv"><div><dt>Saturday</dt><dd>7 AM – 5 PM</dd></div></dl>` |
| `.iph-price` | `<li><div class="iph-price"><span class="iph-price__main"><span class="iph-price__name">Latte</span><span class="iph-price__desc">Twelve ounces.</span></span><span class="iph-price__amount">$4.25</span></div></li>` *(price = row size 17px)* |
| `.iph-address` | `<address class="iph-address"><section class="iph-group"><div class="iph-cells"><div><span class="iph-address__label">phone</span><span class="iph-address__value"><a href="tel:+15035550147">+1 (503) 555-0147</a></span></div></div></section></address>` |
| `.iph-legend`, `.iph-req`, `.iph-error` | `<p class="iph-legend">Fields marked <span class="iph-req">*</span> are required.</p>` · `<input … required aria-invalid="true" aria-describedby="e">` · `<p class="iph-error" id="e">Enter a phone number.</p>` |
| `.iph-options` | `<fieldset class="iph-group iph-options"><legend class="iph-group__head">Grind</legend><ul class="iph-cells">…check rows…</ul></fieldset>` |
| `--pressed`, `--selected` (static states) | `<button class="iph-barbtn iph-barbtn--pressed">Edit</button>` · `<button class="iph-rrbtn iph-rrbtn--pressed">Call</button>` · `<button class="iph-row iph-row--tap iph-row--selected" aria-current="true">…</button>` · `<button class="iph-cell iph-cell--more iph-cell--selected">…</button>` (the blue tapped highlight, drawn without a touch) |
| `.iph-alert--static`, `.iph-sheet--static` | `<div class="iph-alert iph-alert--static" role="alertdialog">…</div>` (alert or action sheet drawn in place without its entrance animation, e.g. in docs) |
| `.iph-scroll` | `<ul class="iph-list iph-scroll" style="height:220px">…</ul>` (thin dark scroll indicator on any scrolling box, same as `.iph-view__body`) |
| `.iph-slider` | `<input class="iph-slider" type="range" min="0" max="100" value="60" style="--iph-range:60%" aria-label="Brightness">` (blue fill left of the knob; keep `--iph-range` in step with the value) |
| `.iph-progress` | `<progress class="iph-progress" max="100" value="35">35%</progress>` · in a toolbar: `iph-progress iph-progress--bar` |
| `.iph-footer`, `.iph-spinner`, `.iph-sr`, `.iph-skip` | `<footer class="iph-footer"><p>© …</p></footer>` · `<span class="iph-spinner"></span>` · `<span class="iph-sr">hidden label</span>` · `<a class="iph-skip" href="#main">Skip</a>` |

### Content patterns

- **(a) Key–value rows (`.iph-kv`):** a grouped table made from a `<dl>`: bold black key left, regular `#324f85` value right — exactly how Settings shows "Sound — Alarm".
- **(b) Price list (`.iph-price` in `.iph-list`):** plain-table rows, bold 17px name, 14px gray description below, price right-aligned in bold detail blue **at the row size (17px)**, never at caption size. Section headers ("Espresso", "Brewed") group the list.
- **(c) Hero (`.iph-hero`):** Contacts "Info" header on the pinstripes — 64px glossy icon tile beside the business name, tagline and a status pill. On a 320px screen there is no side column, so the facts group (opening hours, `.iph-kv`) comes **immediately after** the hero, before any other section, at every width.
- **(d) Address (`.iph-address`):** a semantic `<address>` wrapping a Contacts-style group: small right-aligned blue-gray labels (`address`, `phone`, `email`, lower-case as in Contacts) and bold black values; phone and email are `tel:`/`mailto:` links whose visible text is the full, selectable number or address.
- **(e) Required & errors:** a `*` in value blue after the label, the native `required` attribute (`aria-required` only on custom widgets such as the picker), a `.iph-legend` line above the form, and the placeholder "Required" (the guide's own Mail-setup idiom). Errors: `aria-invalid="true"` turns the row label red and the row pale pink; the message sits under the group as `.iph-error` (red bold footer with a red minus-circle — the table's delete-control glyph), linked by `aria-describedby`. Then summarise in one alert, because the 2008 system reports problems in alerts.
- **(f) Option groups (`.iph-options`):** checkmark rows in their own group; CSS forces a full `20px` group gap before the next field (never zero).
- **Footer (`.iph-footer`):** no chrome — centred 13px group-footer type letterpressed into the pinstripes at the end of the root view.

## Voice & copy

- **Title case for every UI label:** nav titles, bar buttons, tab labels, row labels, button and alert-button text ("Order Ahead", "Save Seat", "Clear Order"). **Sentence case** for group footers, alert messages and body copy. Page/hero names follow the business's own capitalisation.
- **Short verbs on buttons**: Cancel, Done, Save, Edit, Send, Delete — the guide's system buttons. Bar buttons are one word where possible.
- **No ellipses on buttons or rows.** The iPhone signals "this leads somewhere" with the chevron (disclosure indicator) and with the action sheet itself, not with "…". Use "…" only for truncated text and progress ("Checking for Mail…").
- **Alerts:** a title that says what happened, never a lone word like "Error" and preferably no "error" at all (p. 72); add a one-sentence message only when it explains something. Two buttons is ideal; one button only for pure information ("OK").
- **Action sheets need no message** — they appear because the user tapped something (p. 73).
- Use the user's words, not developer jargon (pp. 40–41): "Pickup", "Beans", not "Order entity".

## Interaction principles

- **Drill down, then come back.** Hierarchies are navigated by tapping rows; the back button names the previous screen. A tapped row flashes blue and does **not** stay selected.
- **The tab bar switches modes, the toolbar acts on the current screen** — never swap their jobs (pp. 64–66). Re-tapping the current tab returns to its root.
- **Make the safe choice the light, right-hand alert button.** In a two-button alert the left button is dark; put Cancel there for benign actions and on the right for risky ones (p. 72).
- **Destructive actions go red and to the top of the action sheet; Cancel goes last** (pp. 73–74).
- **Minimise typing:** offer pickers, switches and checkmark lists instead of free text (p. 38).
- **44×44 everything.** If a target can't be 44px tall, its row can.
- **Save as you go; never show a splash screen or an About box** at launch (pp. 45–46, 113).
- **Brand quietly**: let colour and an icon carry the brand, not logos in the nav bar (p. 43).

## Adapting to a modern website

- **Responsive:** ≥ 600px shows the handset with a 320×480 scrolling screen (each view scrolls inside); < 600px drops the bezel and lets the document scroll, with status + nav bars sticky on top, plain section headers sticky beneath them, and the tab bar sticky at the bottom. Never use `vh` units for the shell.
- **Semantics:** tab bar = `role="tablist"`, nav title = real heading (see the heading rule), switches = `<input type="checkbox" role="switch">`, checkmark lists = real radios, alerts/sheets = `role="alertdialog"`/`role="dialog"` with `aria-modal`, focus moved in and restored, Escape closes, the rest of the screen `inert`.
- **Additions the original lacked (bounded):** a 2px blue `:focus-visible` ring; hover underline on bare links only; inline error text (the 2008 guide used alerts alone); keyboard arrows on tabs and picker wheels. No hover effects on chrome.
- **Contrast:** body inks pass AA. Two authentic spots do not: the white text on plain section headers (≈2.7:1) and gray placeholders. Keep headers short and bold, never rely on a placeholder as the only label, and darken `--iph-section-*` if a client needs strict AA.
- **Motion:** pushes slide 0.32s, alerts pop, sheets rise; all disabled under `prefers-reduced-motion`.
- **How much to apply:** this is a whole-app metaphor. For a normal website, use the shell for a "mobile web app" experience; for accents only, the grouped table on pinstripes plus one glossy nav bar is the minimum that still reads as iPhone OS 2.

## Common mistakes

| Mistake | Fix |
|---|---|
| Flat iOS 7+ bars, thin type, hairline icons | Glossy bars with the 50% gloss step, bold Helvetica, embossed white titles |
| Rounded "cards" with drop shadows on white | Groups are flat white with a 1px gray border on **pinstripes**, no shadow |
| Plain blue `#007aff` everywhere | Values are `#324f85`; chrome is blue-**gray** `#6d84a2`; bright blue only for Done, ON and selection |
| Back button as a rectangle with "‹" | Use `.iph-barbtn--back`: same bezel, pointed left end, previous screen's title as the label |
| Checkboxes and radio dots | Switch rows for on/off, checkmark rows for one-of-many |
| Dropdown menus or a hamburger | Tab bar for modes, action sheets for commands |
| Alert titled "Error" with "OK" on the left | Describe the situation; safe light button on the right, dark button on the left |
| Red destructive button at the bottom of a sheet | Destructive first (top), Cancel last, dark |
| Small text links in rows | Whole 44px row is the target, chevron on the right |
| Nav bar title in the content as well | The nav title *is* the heading — `<h1>` on root, `<h2>` elsewhere |
| Full-width desktop layout | Show the 320px screen in the handset; the phone *is* the layout |

## Legal

This skill paraphrases Apple's 2008 guidelines and samples colours from its screenshots; it copies no guide text, Apple icons, wallpapers or logos. Glyphs in `example.html` are original simple drawings. Helvetica is not bundled — the stack falls back to the free Arimo. Describe results as "inspired by iPhone OS 2", never as an Apple product, and don't imply affiliation with or endorsement by Apple Inc. iPhone, iPod touch and Helvetica are trademarks of their owners.
