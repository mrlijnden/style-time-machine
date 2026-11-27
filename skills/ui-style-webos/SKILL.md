---
name: ui-style-webos
description: Use when styling, theming or branding a website/app to look like Palm webOS 1.0 (Palm Pre, 2009) — e.g. "webOS look", "Palm Pre style", "Mojo UI", "card view", "black status bar with app menu in the corner", "glossy dark header capsule", "gesture area glow", "retro Palm smartphone look".
---

# Palm webOS 1.0 (Palm Pre, 2009)

## Overview

webOS is the touch UI Palm shipped on the Pre in 2009: a 320×480 portrait screen whose apps run as **cards** you flick away, inside a pure-black frame. Instantly recognisable by the **black 28px status bar with the Application Menu tab in its top-left corner**, the **light-grey scene with rounded top corners**, the **dark glossy capsule Fixed Header**, **blue rule dividers and rounded grey Group Boxes**, **round floating Command Menu buttons**, the **black Notification Bar with dashboard icons**, and the glowing **gesture area** below the glass.
Source: [Palm webOS User Interface Design Guidelines v0.9 (2009)](https://aresluna.org/ui-style-guides/webOS/Palm%20webOS%20User%20Interface%20Design%20Guidelines%20v0.9.pdf) on aresluna.org.

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `css/webos/`); every style skill uses the same file names. `tokens.css` loads **Source Sans 3** from Google Fonts.
2. Link `tokens.css`, then `components.css`.
3. Put `class="wos"` on `<body>`. Wrap the page in `.wos-stage > .wos-device > .wos-screen` and finish the device with `.wos-gesture`. Default is the light "palm-default" style (`color-scheme: light`); set `data-theme="dark"` on `<html>` for the blue-teal **palm-dark** style (Music/Videos), which switches `color-scheme: dark`.
4. Inside `.wos-screen`, the order is fixed: `.wos-statusbar` → `main.wos-scene` (starting with `.wos-header`) → `.wos-bottom` (`.wos-cmdmenu` + `.wos-notifybar`).
5. **Read `example.html` before building** — it shows the device frame, app menu with Edit drawer, view menu, command menu, banner → dashboard icon → dashboard view, pop-up notification, dialog panel, card view and back gesture.

Files: `tokens.css` (`--wos-*`), `components.css` (`.wos-*`), `example.html`, `SOURCES.md`.

## Quick reference

| Token | Value | Note |
|---|---|---|
| `--wos-screen-w` × `--wos-screen-h` | `320px` × `480px` | Pre portrait screen (stated, p. 7, 13) |
| `--wos-statusbar-h` / `--wos-notifybar-h` | `28px` / `28px` | OS bars (stated, p. 13) |
| `--wos-header-h` / `--wos-cmdmenu-h` | `50px` / `50px` | Fixed Header, View Menu, Command Menu (stated, p. 13) |
| `--wos-scene` | `#e9e9e8` | light-grey scene backdrop (sampled, pp. 21–24) |
| `--wos-black` | `#000000` | status bar, notification bar, device |
| `--wos-pill-top → --wos-pill-bot` | `#787978 → #2b2b2b` | glossy header capsule (sampled, p. 18) |
| `--wos-blue` / `--wos-blue-line` | `#2f6a8f` / `#b3cbe0` | caps labels / divider rule (sampled `#4b83a2`, darkened) |
| `--wos-btn-negative-*` / `--wos-btn-affirm-*` | red `#ec7a6a→#cf4431` / green `#9ccc4c→#5e9a1a` | destructive / constructive (stated p. 34, sampled p. 29, p. 4) |
| `--wos-row-h` | `52px` | palm-row pitch (measured, p. 21) |
| `--wos-radius` | `10px` | group boxes, buttons |
| `--wos-font` | `"Source Sans 3"` | free humanist stand-in for Palm's Prelude |

## Typography

- **Original:** Palm's own humanist sans **Prelude** (Light / Medium / Bold) everywhere. The guide says Palm uses fixed sizes per kind of text: you may recolour text, but **never change the font sizes** (p. 34).
- **Web substitute:** **Source Sans 3** (OFL), weights 300/400/600/700 — similar open humanist forms and short x-height. Fallback stack: Myriad Pro, Segoe UI, system-ui. Never embed Prelude.
- **Roles (observed from the 320px screenshots):**
  - Status bar, app-menu tab: `13px` bold white.
  - Header capsule title, list row titles, buttons, menu items: `18px` (`600` in the capsule and for list titles that are the item name; `400` for checkbox/selector rows).
  - Scrolling page header title: `24px` light (`300`).
  - Body text (`palm-body-text`): `16px`. Info text (`palm-info-text`), subtitles, timestamps: `13px`.
  - Group titles, field labels (DATE, TIME, PHONE NUMBER), divider labels: `12–13px` **ALL CAPS**, semi-bold, blue on light (white on the grey group title bar).

## Colour

| Role | Token | Value |
|---|---|---|
| Frame / OS bars | `--wos-black` | `#000` — status bar, notification bar, device, gesture area |
| Scene surface | `--wos-scene` | `#e9e9e8`, header band `#f2f2f1 → #d6d6d3` |
| Ink | `--wos-ink` / `-2` / `-3` | `#262626` / `#585856` / `#626260` |
| Labels, links, dividers | `--wos-blue` / `--wos-blue-line` | `#2f6a8f` / `#b3cbe0` |
| Row separator pair | `--wos-row-line` + `--wos-row-hi` | `#cdcdcb` line with a `#f7f7f6` highlight under it (etched look) |
| Group box | `--wos-group-*` | `#ecece9` body, `#b9b9b6` border, grey title bar with white caps |
| Primary / secondary buttons | `--wos-btn-primary-*` / `--wos-btn-*` | darker grey = primary, light grey = everything else (stated, p. 34) |
| Destructive / constructive | `--wos-btn-negative-*` / `--wos-btn-affirm-*` | red / green (stated, p. 34) |
| Tick, selected command, toggle ON | `--wos-check`, `--wos-cmd-selected` | `#4fa6dc`, `#4b97cf` |
| palm-dark | `data-theme="dark"` | scene `#1e4f66`, white ink, green divider labels |

**Depth:** no hard bevels. Everything is soft vertical gradients plus a 1px white inner highlight on top edges (`inset 0 1px 0 #fff`), a 1px darker outline, and pressed states that invert the gradient and add an inner shadow. Dark elements (header capsule, command buttons, app menu) are glossy: light top half, hard mid-line, near-black bottom.

## Layout & spacing

- **Screen stack (top to bottom):** status bar 28px → optional Fixed Header / View Menu 50px → scroll view → command menu 50px (floats over content) → notification bar 28px. With header + both bars, a Pre scene has `320 × 374px` for content (stated, p. 13).
- **Scene corners** are rounded (~10px) against the black status bar; the screen sits in a black handset with a gesture area underneath.
- **Group boxes** inset `8px` from the screen edges; row text inset `12–14px`. Rows are ~52px; field rows ~48px.
- **Buttons** are full width inside the scene (`.wos-btns` stacks them with `8px` gaps); `--row` places two side by side (popup Dismiss/Snooze).
- **Command menu:** up to 5 items, round 42px buttons at the corners and a pill **command group** in the middle; keep fewer if you can (p. 18).
- **Option groups** are a group box of checkbox rows; `.wos-options` enforces a `16px` gap before the next field.
- **Desktop:** the device is centred at native 320px width on a dark wallpaper; status bar, header and bottom stack are `position: sticky`, so the page scrolls like the real scene. Under 520px the bezel disappears and the screen fills the viewport.
- **Heading rule (unambiguous):** the Fixed Header capsule holds the scene title, and that text is the page's single `<h1>`. The status-bar Application Menu label is the app name: chrome, never a heading. Dividers carry `<h2>`; group titles carry `<h3>`.

## Components

| Component | Look | States | Class |
|---|---|---|---|
| Device / screen | Black handset, 320px screen, rounded scene top | `<520px`: full-bleed | `.wos-stage`, `.wos-device`, `.wos-screen` |
| Status bar | Black 28px; app-menu tab left, bold time centre, wifi/signal/battery right | — | `.wos-statusbar`, `__time`, `__icons` |
| Application Menu | Grey glossy tab "App Name ▼" → translucent dark sheet, white 18px items, etched separators | Tab blue while open; item hover blue; disabled 38% white; Edit opens a drawer submenu | `.wos-appmenu-btn`, `.wos-appmenu`, `__list`, `__item`, `__arrow`, `__sub`, `__key` |
| Fixed Header / View Menu | 50px light band holding a dark glossy capsule; optional white count badge or right-side pop-up pill | — | `.wos-header`, `__pill`, `__icon`, `__title`, `.wos-badge` (`--grey`), `.wos-viewmenu` |
| Scrolling header | Light gradient band, 24px light title, info line | scrolls away | `.wos-page-header`, `__title`, `__sub` |
| Divider | Short stub, blue caps label, thick blue rule to the right; letter variant puts the letter in a bubble; collapsible variant ends in a round arrow button | arrow rotates when open | `.wos-divider`, `--letter`, `__toggle`, `.wos-drawer` |
| List | Full-width rows, etched separators, title + blue subtitle + grey meta | tap = pale blue flash | `.wos-list`, `.wos-row`, `--tap`, `__main`, `__title`, `__sub`, `__meta`, `__aside`, `__icon` |
| Group box | Rounded 10px box, grey title bar with white caps | — | `.wos-group`, `__title` |
| Push button | Full-width rounded gradient bar, 46px, 18px label | pressed = inverted gradient + inner shadow; disabled 50% | `.wos-btn`, `--primary`, `--negative`, `--affirm`, `--snooze`, `--small`, `.wos-btns` (`--row`) |
| Text field | Borderless field in a group row with blue caps label on the left; turns white with blue ring on focus; covers text/email/tel/password/textarea | invalid = red underline + red label | `.wos-field-row`, `.wos-label`, `.wos-field`, `.wos-tag` |
| Date / time / integer picker | Small rounded light boxes in a row next to the caps label; native `date`/`time`/`number` inputs | focus = white + blue ring | `.wos-picker`, `__cell` |
| Pop-up menu / list selector | Value text with a grey ▾ at the row's right | native select | `.wos-select` |
| Checkbox | 24px light box; checked = big light-blue tick that overshoots the box | disabled label grey | `.wos-check-row`, `.wos-check` |
| Radio | webOS used **segmented buttons** for one-of-many; a round `.wos-radio` exists only as a fallback | selected segment dark grey inset, white caps | `.wos-segmented`, `.wos-radio` |
| Toggle button | Pill switch with white knob and ON/OFF text | ON = blue | `.wos-toggle` (`role="switch"`, `aria-checked`) |
| Slider | Pale blue track, white knob with a blue centre | — | `.wos-slider` |
| Progress pill / spinner | Rounded pill filling dark grey; ring spinner inside buttons | — | `.wos-progress`, `__bar`, `__label`, `.wos-spinner` |
| Command menu | Round dark glossy buttons with white rims + pill command group; selected = blue | — | `.wos-bottom`, `.wos-cmdmenu`, `.wos-cmd`, `.wos-cmdgroup`, `__btn` (`aria-current`) |
| Notification bar | Black 28px: banner text slides in, then minimises to a dashboard icon on the right | — | `.wos-notifybar`, `.wos-banner`, `.wos-dash-icons`, `.wos-dash-icon` |
| Dashboard view | Dark stacked items above the bar; flick right to dismiss | — | `.wos-dashboard`, `.wos-dash-item`, `__icon`, `__title`, `__text`, `__close` |
| Pop-up notification | Black panel rising from the bottom, ≤ half screen, green + yellow buttons | — | `.wos-popup`, `__head`, `__title`, `__text` |
| Dialog panel (`<dialog>`) | Light sheet attached to the bottom of the scene, message + full-width buttons | red button for destructive + Cancel | `.wos-dialog`, `__msg` |
| Gesture area | Black strip below the glass with a light bar that glows on touch and a small centre button | `.is-lit` glows | `.wos-gesture`, `__light`, `__center` |
| Card view | Dark overlay, 200×300 cards in a snapping row; flick up to throw away | `.is-thrown` | `.wos-cardview`, `__track`, `__hint`, `.wos-card`, `__face`, `__mini`, `__label` |
| Scrollbar | No visible scrollbar on the device; a thin 4px dark thumb where browsers allow | — | `.wos-scrollbox` |
| Icons | Monochrome 24px glyphs on command buttons (white on dark); app icons are photo-like objects on a base, **no glossy shine** (p. 37) | — | inline SVG |

### Markup cheatsheet (public API)

Unprefixed classes in `example.html` (`.art*`, `.mini-*`, `.row-flex`) are page-only layout/decoration helpers.

| Class | Minimal markup |
|---|---|
| `.wos`, `.wos-stage`, `.wos-device`, `.wos-screen` | `<body class="wos"><div class="wos-stage"><div class="wos-device"><div class="wos-screen">…</div><div class="wos-gesture">…</div></div><p class="wos-caption">…</p></div></body>` |
| `.wos-statusbar` | `<div class="wos-statusbar"><button class="wos-appmenu-btn" aria-expanded="false" aria-controls="m">App</button><span class="wos-statusbar__time">9:41</span><span class="wos-statusbar__icons">…</span></div>` |
| `.wos-appmenu` | `<div class="wos-appmenu" id="m" hidden><ul class="wos-appmenu__list" role="menu"><li role="none"><button class="wos-appmenu__item" role="menuitem" aria-expanded="false">Edit <span class="wos-appmenu__arrow"></span></button><ul class="wos-appmenu__sub" hidden>…</ul></li></ul></div>` |
| `.wos-appmenu--inline`, `__item[aria-checked]` | `<div class="wos-appmenu wos-appmenu--inline"><ul class="wos-appmenu__list" role="menu"><li role="none"><button class="wos-appmenu__item" role="menuitemradio" aria-checked="true">Wildflower</button></li></ul></div>` (the same dark sheet drawn in the flow, e.g. an open list selector; the current choice gets a blue tick) |
| `.wos-scene`, `.wos-header` | `<main class="wos-scene"><header class="wos-header"><div class="wos-header__pill"><h1 class="wos-header__title">Title</h1><span class="wos-badge">70</span></div></header>…</main>` |
| `.wos-viewmenu` | `<select class="wos-viewmenu"><option>All</option></select>` (inside `.wos-header__pill`) |
| `.wos-page-header` | `<div class="wos-page-header"><p class="wos-page-header__title">Headline</p><p class="wos-page-header__sub">Info</p></div>` |
| `.wos-divider` | `<div class="wos-divider"><h2>Today</h2></div>` · letter: `<div class="wos-divider wos-divider--letter"><span>A</span></div>` · collapsible: `<div class="wos-divider"><h3>Palm</h3><button class="wos-divider__toggle" aria-expanded="false" aria-controls="d"></button></div><div class="wos-drawer" id="d" hidden>…</div>` |
| `.wos-list`, `.wos-row` | `<ul class="wos-list"><li class="wos-row"><span class="wos-row__main"><span class="wos-row__title">APE Concerts</span><span class="wos-row__sub">Calendar</span></span><span class="wos-row__aside">4:54 PM</span></li></ul>` |
| `.wos-group` | `<div class="wos-group"><h3 class="wos-group__title">Phone</h3>…rows…</div>` |
| `.wos-btn`, `.wos-btns` | `<div class="wos-btns"><button class="wos-btn wos-btn--primary">Reserve</button><button class="wos-btn">Cancel</button></div>` *(stacked full width by default; `.wos-btns--row` for two side by side)* |
| `.wos-field-row`, `.wos-label`, `.wos-field`, `.wos-tag` | `<div class="wos-field-row"><label class="wos-label" for="p">Phone</label><input class="wos-field" id="p" type="tel"><span class="wos-tag">Mobile</span></div>` |
| `.wos-picker` | `<span class="wos-picker"><input class="wos-picker__cell" type="date"></span>` |
| `.wos-select` | `<select class="wos-select"><option>Home</option></select>` |
| `.wos-check-row`, `.wos-options` | `<fieldset class="wos-group wos-options"><legend class="wos-group__title">Add</legend><label class="wos-check-row"><input class="wos-check" type="checkbox"><span>Coconut</span></label></fieldset>` |
| `.wos-segmented` | `<fieldset class="wos-segmented"><legend>Size</legend><label><input type="radio" name="s" checked><span>Small</span></label>…</fieldset>` (a `disabled` radio greys its segment) |
| `.wos-toggle` | `<button class="wos-toggle" role="switch" aria-checked="false" aria-labelledby="l"></button>` |
| `.wos-slider`, `.wos-progress`, `.wos-spinner` | `<input class="wos-slider" type="range">` · `<div class="wos-progress"><div class="wos-progress__bar"></div><div class="wos-progress__label">Installing...</div></div>` · `<span class="wos-spinner"></span>` |
| `.wos-bottom`, `.wos-cmdmenu` | `<div class="wos-bottom"><nav class="wos-cmdmenu"><a class="wos-cmd" href="#">svg</a><div class="wos-cmdgroup"><a class="wos-cmdgroup__btn" aria-current="true">svg</a></div></nav><div class="wos-notifybar"><span class="wos-banner"></span><span class="wos-dash-icons"></span></div></div>` |
| `.wos-dashboard`, `.wos-popup` | `<div class="wos-dashboard"><div class="wos-dash-item"><span><span class="wos-dash-item__title">Geoff</span><span class="wos-dash-item__text">Hi there</span></span></div></div>` · `<div class="wos-popup" role="alertdialog"><div class="wos-popup__head"><p class="wos-popup__title">SNL</p></div><div class="wos-btns wos-btns--row"><button class="wos-btn wos-btn--affirm">Dismiss</button><button class="wos-btn wos-btn--snooze">Snooze</button></div></div>` (both inside `.wos-bottom`) |
| `.wos-dialog` | `<dialog class="wos-dialog"><p class="wos-dialog__msg">Delete this event?</p><form method="dialog" class="wos-btns"><button class="wos-btn wos-btn--negative">Delete</button><button class="wos-btn">Cancel</button></form></dialog>` |
| `.wos-gesture` | `<div class="wos-gesture"><span class="wos-gesture__light"></span><button class="wos-gesture__center" aria-label="Card View"></button></div>` |
| `.wos-cardview`, `.wos-card` | `<div class="wos-cardview" hidden><div class="wos-cardview__track"><div class="wos-card"><button class="wos-card__face"><div class="wos-card__mini">…</div></button><span class="wos-card__label">Email</span></div></div></div>` |
| `.wos-hero`, `.wos-kv` | `<section class="wos-hero"><div class="wos-page-header">…</div><p class="wos-hero__lead">…</p><div class="wos-group wos-hero__facts"><h2 class="wos-group__title">Hours</h2><dl class="wos-kv"><div><dt>Friday</dt><dd>10–5</dd></div></dl></div></section>` |
| `.wos-pricelist`, `.wos-price` | `<ul class="wos-pricelist"><li class="wos-pricelist__row"><div class="wos-pricelist__main"><h3 class="wos-pricelist__name">Item</h3><p class="wos-pricelist__desc">Note</p></div><span class="wos-price">$12</span></li></ul>` |
| `.wos-address`, `.wos-footer`, text styles | `<address class="wos-address"><dl class="wos-kv">…<a href="tel:+17075550147">(707) 555-0147</a>…</dl></address>` · `<footer class="wos-footer"><p>…</p></footer>` · `.wos-body-title`, `.wos-body-text`, `.wos-info-text`, `.wos-section`, `.wos-pad`, `.wos-skip`, `.wos-visually-hidden`, `.wos-caption` |
| `.wos-req`, `.wos-legend`, `.wos-error` | `<p class="wos-legend">Fields marked <span class="wos-req">*</span> are required.</p>` · `<input class="wos-field" required aria-invalid="true" aria-describedby="e">` + `<p class="wos-error" id="e">Use an address like name@example.com.</p>` |
| transitions | add `.wos-zoom-in` when going deeper, `.wos-zoom-out` on Back |

### Content patterns

- **(a) Key–value rows (`.wos-kv`):** inside a group box; blue ALL-CAPS label left (like PHONE NUMBER / BATTERY on p. 24), grey value right at body size; `.is-today` darkens and bolds the value.
- **(b) Price list (`.wos-pricelist`):** list rows with a semi-bold 18px name and a 13px grey description; the price sits in a small rounded grey pill on the right (the Music store's price buttons, p. 30/35) at **body size, 16px**, never caption size.
- **(c) Hero (`.wos-hero`):** the `<h1>` lives in the Fixed Header capsule; the hero below is a scrolling page header (headline as styled text) plus a lead paragraph, followed immediately by a "Hours" group box — so the facts come right after the headline on every width (the screen is always one column).
- **(d) Address (`.wos-address`):** semantic `<address>` wrapping a `.wos-kv` inside a group box titled with the place name; `tel:` and `mailto:` links show the full number/address as selectable text.
- **(e) Required + errors:** red `*` (`.wos-req`, `aria-hidden`) next to the caps label, native `required`, a legend line above the form. Errors follow the guide's **inline message** idiom: a red alert icon + short message directly under the field, linked by `aria-describedby`, with `aria-invalid="true"` on the field. No "please", no "invalid" (p. 31).
- **(f) Option groups (`.wos-options`):** checkbox rows in a group box, one per line (p. 21); the class guarantees a 16px gap before the next field.
- **Footer (`.wos-footer`):** centred 13px info text at the end of the scene, above the floating command menu — no bar, no chrome.

## Voice & copy

- **Title Case scope:** Application Menu commands, command-button labels, push buttons and group/divider titles use Title Case ("Add Bookmark...", "Reserve Jars"). Group titles, field labels and divider labels are then *rendered* in caps by CSS — write them in Title Case in the markup. Page headlines and all sentences (body text, info text, dialog messages, errors) use sentence case.
- **Ellipsis scope:** add `...` (three periods, as Palm wrote it) only to **Application Menu commands and buttons that need more input before the action is done** ("Clear Order...", "Add Bookmark..."). Commands that simply open a scene ("Bookmarks", "Help", "Card View") get none, and in-page links never do. Placeholders like "Job Title..." use the trailing dots as webOS did.
- **Application Menu contents:** Edit first (Cut/Copy/Paste in a drawer), then at most four scene commands, then Preferences / Accounts if the app has them, then Help (pp. 18–19, 28).
- **Errors and dialogs:** short, plain, positive ("Try again"); avoid "please", blame words ("invalid", "wrong") and jargon ("server error", "timed out"). Button labels reuse the verbs of the message; destructive actions get the red button **and** a Cancel button (p. 31).
- **No Save buttons:** changes save automatically; ask for explicit commit only where a mistake would be costly (p. 16).

## Interaction principles

- **Everything is live and finger-sized:** controls must be big enough to tap while walking (p. 9); keep rows ≥46px and buttons full width.
- **Scenes, not windows:** go deeper with a zoom-in, return with zoom-out; switch between sibling views with a cross-fade (p. 16).
- **Back is a gesture, not a button:** a right-to-left swipe in the gesture area leaves the scene (p. 9, 14). On the web, also honour Escape and offer a focusable Back control.
- **Most important actions in the Command Menu,** the rest in the Application Menu (p. 12, 14).
- **Open new cards only when the task benefits** from running beside the current one (p. 15).
- **Notify without interrupting:** banners in the notification bar that minimise to dashboard icons; pop-up notifications only when the user must act, never taller than half the screen (pp. 31–33).
- **Show progress after two seconds:** progress pill when the duration is known, spinner inside the tapped button or row when it isn't (pp. 30–31).

## Adapting to a modern website

- **Responsive:** ≥520px shows the handset centred at 320px on a dark wallpaper; below 520px the bezel drops and the screen becomes the viewport (status bar sticky top, command menu + notification bar + gesture strip sticky bottom). Never use `vh` units on the page shell; sticky positioning does the work.
- **Web additions (bounded):** hover states on menu items and links, visible focus rings (blue `#4fa6dc` outline), a visible "Back" button for keyboards, Escape = Back, and a caption explaining the gestures. The original had none of these.
- **Contrast:** the sampled guide blue `#4b83a2` and info grey `#8a8a88` fail WCAG AA on the scene grey, so the tokens use darker `#2f6a8f` and `#626260`; group title bars are darkened so their white caps stay legible.
- **Semantics:** real `<header>`, `<main>`, `<nav>`, `<address>`, `<dialog>`, `<fieldset>`/`<legend>`; `role="switch"` for toggles; `aria-current` on the command group; `aria-live` on the notification bar.
- **Motion:** zoom/rise/glow animations are removed under `prefers-reduced-motion`.
- **How much:** whole-site look for mobile-first small businesses, personal pages and app landing pages. For accents only, borrow the header capsule, blue dividers and group boxes.

## Common mistakes

| Mistake | Fix |
|---|---|
| iPhone-style blue top nav bar with a back button | Black 28px status bar with the **app-menu tab in the top-left**; title in a dark glossy **capsule**; Back is a gesture |
| Bottom tab bar with labelled tabs | The command menu has **round floating buttons** and an optional pill group, max 5, floating over content |
| Glossy blue iOS buttons | Full-width **grey** buttons; darker grey = primary, red = destructive, green = constructive |
| White scene with hairline iOS separators | Light grey `#e9e9e8` scene, **etched** separators (dark line + white line), rounded grey **group boxes** |
| Bold black section headings | **Blue ALL-CAPS label with a thick blue rule** running to the right |
| Square-cornered screen edge | Round the scene's top corners against the black status bar |
| Modal alerts centred on screen | Dialog panels **rise from the bottom** and attach to the scene; pop-up notifications are black and slide up |
| Toasts floating over content | Banners live **in the black notification bar** and shrink to a dashboard icon |
| Glossy-shine app icons | Palm explicitly forbids the shine: use an object on a base or a photo-real image |
| Changing font sizes per brand | Keep Palm's fixed sizes; change colour only (p. 34) |

## Legal

Palm, Pre, webOS and Prelude are trademarks of their owners (Palm, later HP and LG). This skill paraphrases the guide in original words, draws its own simple icons, and uses the freely licensed Source Sans 3 instead of Prelude. Describe work as "inspired by Palm webOS (2009)" and never imply affiliation or endorsement; do not reproduce Palm logos, app icons, wallpapers or the Prelude font files.
