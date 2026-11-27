---
name: ui-style-samsung-gear
description: Use when styling, theming or branding a website/app to look like the Samsung Gear round-screen UI (Tizen wearable, "Next Gear" / Gear S2 era, 2015) — e.g. "Gear S2 look", "Tizen watch UI", "round smartwatch interface", "rotating bezel navigation", "circular list with enlarged centre item", "retro smartwatch look".
---

# Samsung Gear round UI (Tizen wearable, 2015)

## Overview

The 2015 Gear UI is a **360×360 px round black screen** framed by a **rotating bezel**. Everything is designed for that circle. Lists put the **item in focus in the middle, enlarged inside a soft capsule**, while the rows above and below shrink and dim. A thin **arc-shaped scroll bar** runs along the right rim. Titles are short, centred and drawn in point blue `#0096ff`. The one main action sits in a **convex arc button docked to the bottom**, and further options sit behind a small **"visual cue" tab on the right edge**. Confirmation pop-ups put their ✕ and ✓ in **lens-shaped panels that hug the left and right rim**. The type is a light, condensed humanist sans in a few large sizes (24/28/32/36 px on a 360 px screen) over a dark navy radial glow.
Source: [The Gear UI Design Guidelines (draft D21A, 2015)](https://aresluna.org/ui-style-guides/Samsung/The%20Gear%20UI%20Design%20Guidelines%20(draft,%202015).pdf) on aresluna.org.

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `css/gear/`). Other style skills use the same file names. `tokens.css` loads **Open Sans** (variable, with a width axis) from Google Fonts.
2. Link `tokens.css` first, then `components.css`.
3. Put `class="gear"` on `<body>`. Build the device as `.gear-watch` > `.gear-bezel` + `.gear-hw` keys + `.gear-screen`. Inside the screen, each page is a `.gear-view` and only one is visible at a time; hide the rest with `hidden`.
4. Theme: the default is the **Dark blue** system theme (`color-scheme: dark`). Put `data-theme="light"` on `.gear-screen` (or `<html>`) for the **Light blue** theme on p. 26.
5. The screen scales from one token: `--gear-d` is the rendered diameter (330 px on phones, 360, 440 or 480 px on wider screens) and `--gear-u` is one device pixel. Write any new size as `calc(N * var(--gear-u))`, where N is the size in device px from the guide.
6. **Read `example.html` before building.** It contains the navigation stack, the rotary handlers (wheel, bezel drag and arrow keys), the list-focus maths and the arc scroll bar. The CSS cannot do these on its own.

## Quick reference

| Token | Value | Note |
|---|---|---|
| `--gear-point` | `#0096ff` | Point colour: titles, sub-text, arcs, pop-up titles (stated, p. 26) |
| `--gear-black` | `#000000` | Background, Dark blue theme (stated) |
| `--gear-btn` / `--gear-btn-pressed` | `#002d4c` / `#004a80` | Button normal / pressed (stated) |
| `--gear-list-pressed` | `#0096ff` | List focus background when pressed (stated) |
| `--gear-glow-1…4` | `#0a3a52 → #00070b` | Radial screen glow (measured) |
| `--gear-pill` | `rgba(120,175,210,.13)` | Focus capsule (measured) |
| `--gear-green` | `#74be10` | Checkbox, radio dot, switch ON (measured) |
| `--gear-group` | `#ff9000` | Group index colour from the font table (stated; the figures use blue) |
| `--gear-indicator` | `#f97b2f` | Picker position marker (measured) |
| `--gear-fs-tiny/small/medium/large` | 24 / 28 / 32 / 36 u | Basic system font sizes (stated, p. 29) |
| `--gear-fs-title` | 30 u, Medium | Action bar title (stated) |
| `--gear-row-h` | 130 u | List item height (stated, p. 50) |
| `--gear-thumb` / `--gear-thumb-edge` | 202 / 164 u | GridView thumbnails (stated, p. 52) |
| `--gear-detent` | 15° | Bezel step, 24 increments (stated, p. 22) |

## Typography

- **Original:** the Gear uses **Samsung Condensed** (Regular, Medium, Bold) as its system face, plus Samsung Sans and two numeral-only faces (SamsungNeoNum). These fonts are proprietary, so never embed them.
- **Web substitute:** **Open Sans** (SIL OFL) at `font-stretch: 80%` (`--gear-stretch`). It has the same humanist, Tizen-era shapes, and at 80% its set width matches the guide's figures. Fira Sans Condensed renders about 40% wider and breaks lines differently. Fallbacks: Roboto Condensed, Arial Narrow.
- **Roles on the 360 px Next Gear** (p. 29 table, device px × `--gear-u`):
  - Title bar: 30, **Medium**, point blue, centred.
  - List 1-line / default text: 36, **Light**, white.
  - List sub-text: 24, Light, point blue.
  - Body text, buttons, pop-up body and buttons: 32, Light.
  - Pop-up title: 32, Medium, point blue. Toast: 32, Regular.
  - No-item message: 24, centred, white at 60% opacity.
- Almost everything is **Light**. Use Medium only for titles. Bold does not appear in screen text.

## Colour

| Role | Token | Value |
|---|---|---|
| Screen | `--gear-glow-*` | Dark navy radial glow, lightest just above centre, black at the rim |
| Text / dimmed text | `--gear-text` / `--gear-text-dim` | `#ffffff` / `#8a979e` for rows away from the centre |
| Accent / point | `--gear-point` | `#0096ff` |
| Focus capsule / pressed | `--gear-pill` / `--gear-list-pressed` | translucent steel blue / solid `#0096ff` |
| Arc button | `--gear-btn` → `--gear-btn-pressed` | `#002d4c` → `#004a80` |
| Lens buttons | `--gear-side-btn` | `#03395a` with a lighter inner rim |
| On / selected | `--gear-green` | `#74be10` (dim `#467915` away from focus) |
| Off | `--gear-switch-off` | `#56636b` |
| Error (web addition) | `--gear-error` | `#ff9000`, the guide's own orange accent |

**Depth** comes from light, not from bevels. The screen glows from the centre. The bottom button has a slightly lighter top edge, and the lens buttons have a soft inner rim. There are no borders, drop shadows or hard corners anywhere inside the circle.

## Layout & spacing

- **Canvas:** a 360×360 circle (p. 34). Content that runs past the rim is simply clipped, as in the guide's figures. Body text is inset about 40 u from the rim.
- **Page structure** (p. 40): a title (header), the content, and an optional footer. On the Next Gear the **title scrolls away with the content**; it is not a fixed bar. The footer is the docked **bottom arc button** (about 86 u tall, full width, curved top edge).
- **List type:** rows are 130 u tall and snap so that one row sits exactly in the centre. The first row is centred when the page opens, with the title above it (title block = 115 u).
- **Horizontal pages** snap one page per screen, with a **dotted page indicator along the top arc** (6° apart).
- **Buttons:** at most **one** button on a Next Gear page (p. 58). Further actions go into the More Menu.
- **Option groups:** each radio or checkbox row is a full-width capsule, so the whole row can be tapped (p. 53). `.gear-options` leaves a 28 u gap before the next field.
- **Heading rule (unambiguous):** the watch face carries the page's only `<h1>` (the brand). Every `.gear-view` title (`.gear-title`, `.gear-popup__title`, `.gear-picker__title`) is a real `<h2>` naming that screen. Views with no visible title (pages, More Menu) get a visually hidden `<h2 class="gear-sr">`.

## Components

| Component | Look | States | Class |
|---|---|---|---|
| Device | Round case, strap stubs, knurled bezel, two side keys | Bezel turns 15° per detent; focus ring on bezel | `.gear-watch`, `.gear-bezel`, `.gear-bezel__ring`, `.gear-hw--back/--home` |
| Screen & views | Circle with radial glow, one view visible | `.is-entering` zoom-in, `.is-leaving` zoom-back | `.gear-screen` (`--black`), `.gear-view`, `.gear-view__scroll` (`--snap`), `.gear-view--has-bottom` |
| Title | Centred blue Medium 30, scrolls with content | Ellipsis when long | `.gear-title` (`--body` = auto height) |
| Circular list | Centre row 36 in a capsule; neighbours shrink and dim | `.is-focus`, `:active`/`.is-pressed` = solid blue, focus ring inside the capsule | `.gear-list`, `.gear-list__item` (`--control`, `--multi`), `__main`, `__sub`, `__text`, `.gear-group-index` (`--orange`) |
| Arc scroll bar | 5 u blue arc on the right rim over a faint track | Shows while scrolling, fades after about 1.4 s | `.gear-scrollbar`, `__track`, `__thumb` |
| Page indicator | Dots along the top arc, current one white and larger | `.is-current` | `.gear-page-indicator`, `__dot` (`--i`, `--n`) |
| Bottom button | Convex navy arc, text or ✓ icon | Pressed `#004a80` | `.gear-bottom-btn` |
| Visual cue | Small half-capsule with three dots on the right edge; bottom variant on Home | Drag left or tap | `.gear-cue`, `.gear-cue--bottom` |
| Circular More Menu | Large white centre disc, smaller violet-grey side discs, label curved along the bottom | `.is-focus` ring follows the bezel | `.gear-more`, `__slots`, `__opt` (`--left/--centre/--right`), `__side-label`, `__label` |
| Pop-up (dialog) | No header needed; ✕/✓ in lens panels on the rim | Lens pressed = `#004a80` | `.gear-popup`, `__body`, `__title`, `__text`, `__side--cancel/--ok`, `.gear-popup--info` (+ `.gear-bottom-btn`) |
| Toast | Dark band with hairlines, max 3 lines, 2 s; graphic version has an icon and up to 2 lines | `hidden` | `.gear-toast`, `--graphic`, `__badge` |
| Progress | Rim ring, `%` pill at the top, or a spinner | value via `stroke-dashoffset` | `.gear-rim`, `__track`, `__value`, `.gear-rim-label`, `.gear-spinner` (`--small`) |
| Switch | Green disc with white bar = On; grey disc with white ring = Off | `:checked`, `:disabled` | `.gear-switch` |
| Checkbox | Outline circle → green disc with white tick | Dim green away from focus | `.gear-check` (`--small`), `.gear-check-row` |
| Radio | Light ring; green dot when selected, dark dot otherwise | `:checked` | `.gear-radio` |
| Text field / select | "Tap to enter text" capsule; also date, time and datetime-local | Focus = blue inner ring; invalid = orange ring | `.gear-field`, `__label`, `__input`, `.gear-select` |
| Picker | Black screen, rim ticks, orange marker, large light numerals, "Set" arc | Bezel changes the value | `.gear-picker`, `__ticks`, `__marker` (`--gear-pick-angle`), `__body`, `__title`, `__unit`, `__value`, `__cols`/`__col` |
| Pages / GridView | Horizontal snap pages; circular 202 u thumbnail | Bezel = next/previous page | `.gear-pages`, `.gear-page`, `__name`, `__meta`, `.gear-thumb` (`--edge`) |
| Icons | White or blue line drawings, 2.4 stroke, round caps | — | `.gear-icon` (inline SVG, `viewBox="0 0 40 40"`) |
| Mobile navigation | The watch *is* the navigation: list → view, Back key / Esc / swipe down from the top edge | — | (behaviour in `example.html`) |

The guide replaces **tabs** with page indicators, **menus** with the More Menu, the **scroll bar** with the rim arc, and **tables** with list rows that use sub-text. Use those equivalents.

### Markup cheatsheet (public API)

Unprefixed classes in `example.html` (`desk`, `hints`, `page-foot`, `route`) are page layout only.

| Class | Minimal markup |
|---|---|
| `.gear`, `.gear-skip`, `.gear-sr` | `<body class="gear"><a class="gear-skip" href="#watch-screen">Skip to watch</a>…<h2 class="gear-sr">Routes</h2>` |
| `.gear-watch`, `.gear-bezel`, `.gear-hw` | `<main class="gear-watch"><div class="gear-bezel" tabindex="0" role="slider" aria-label="Rotating bezel"><span class="gear-bezel__ring"></span></div><button class="gear-hw gear-hw--back" aria-label="Back key"></button><button class="gear-hw gear-hw--home" aria-label="Home key"></button><div class="gear-screen">…</div></main>` |
| `.gear-screen--standalone` | `<div class="gear-screen gear-screen--standalone"><section class="gear-view">…</section></div>` (a screen without the watch case, in flow at `--gear-d`, for docs and component sheets) |
| `.gear-view`, `.gear-title` | `<section class="gear-view" data-rotary="list" aria-labelledby="t" hidden><div class="gear-view__scroll gear-view__scroll--snap"><h2 class="gear-title" id="t">Settings</h2>…</div></section>` |
| `.gear-list`, `.gear-list__item` | `<ul class="gear-list"><li><button class="gear-list__item"><span class="gear-list__main">Routes</span><span class="gear-list__sub">4 routes</span></button></li></ul>` (`.gear-list--untitled` when there is no title) |
| `.gear-list__item--control` | `<label class="gear-list__item gear-list__item--control"><span class="gear-list__text"><span class="gear-list__main">Reminders</span><span class="gear-list__sub">On</span></span><input class="gear-switch" type="checkbox" checked></label>` |
| `.gear-group-index` | `<h3 class="gear-group-index">Weekdays</h3>` (blue with hairlines; `--orange` = colour from the font table) |
| `.gear-scrollbar` | `<svg class="gear-scrollbar" viewBox="0 0 360 360"><path class="gear-scrollbar__track" d="M318.8 80.9 A171 171 0 0 1 318.8 279.1" pathLength="100"/><path class="gear-scrollbar__thumb" … stroke-dasharray="20 100"/></svg>` |
| `.gear-page-indicator` | `<ol class="gear-page-indicator" style="--n:4"><li class="gear-page-indicator__dot is-current" style="--i:0"></li>…</ol>` |
| `.gear-pages`, `.gear-page`, `.gear-thumb` | `<div class="gear-pages"><article class="gear-page"><div class="gear-thumb">…</div><p class="gear-page__name">Gwangalli loop</p><p class="gear-page__meta">7km</p></article></div>` |
| `.gear-bottom-btn` | `<button class="gear-bottom-btn">Set</button>` (always centred and docked at the bottom; add `.gear-view--has-bottom` to the view) |
| `.gear-cue` | `<button class="gear-cue" aria-label="More options"><span></span></button>` · Home: `.gear-cue gear-cue--bottom` |
| `.gear-more` | `<section class="gear-view gear-more"><div class="gear-more__slots"><button class="gear-more__opt gear-more__opt--left">…</button><button class="gear-more__opt gear-more__opt--centre is-focus">…</button><button class="gear-more__opt gear-more__opt--right">…</button></div><svg class="gear-more__label" viewBox="0 0 360 360"><path id="arc" d="M70 250 A130 130 0 0 0 290 250"/><text text-anchor="middle"><textPath href="#arc" startOffset="50%">Join a run</textPath></text></svg></section>` |
| `.gear-popup` | `<section class="gear-view gear-popup" role="dialog" aria-modal="true"><div class="gear-popup__body"><h2 class="gear-popup__title">Join run?</h2><p class="gear-popup__text">Sat 06:30.</p></div><button class="gear-popup__side gear-popup__side--cancel" aria-label="Cancel">✕svg</button><button class="gear-popup__side gear-popup__side--ok" aria-label="Join">✓svg</button></section>` |
| `.gear-popup--info` | `<section class="gear-view gear-popup gear-popup--info" role="dialog">…<button class="gear-bottom-btn" aria-label="OK">✓svg</button></section>` |
| `.gear-toast` | `<div class="gear-toast" role="status" hidden>Check 2 fields.</div>` · `<div class="gear-toast gear-toast--graphic" role="status"><span class="gear-toast__badge">✓svg</span><span>Request sent</span></div>` |
| `.gear-rim`, `.gear-spinner` | `<svg class="gear-rim" viewBox="0 0 360 360"><circle class="gear-rim__track" cx="180" cy="180" r="176"/><circle class="gear-rim__value" … pathLength="100" stroke-dasharray="100 100" stroke-dashoffset="83"/></svg><span class="gear-rim-label">17%</span>` · `<span class="gear-spinner" role="progressbar" aria-label="Loading"></span>` |
| `.gear-switch`, `.gear-check`, `.gear-radio` | `<input class="gear-switch" type="checkbox">` · `<input class="gear-check" type="checkbox">` · `<label class="gear-check-row"><input class="gear-check gear-check--small" type="checkbox"> Remind me</label>` · `<input class="gear-radio" type="radio">` |
| `.gear-field` disabled / textarea | `<input class="gear-field__input" disabled>` (40% opacity; also checks, radios, switches and `.gear-bottom-btn:disabled`) · `<textarea class="gear-field__input" placeholder="Tap to enter text"></textarea>` (two-line rounded box) |
| `.gear-field`, `.gear-select` | `<div class="gear-field"><label class="gear-field__label" for="e">Email<span class="gear-req">*</span></label><input class="gear-field__input" id="e" type="email" placeholder="Tap to enter text" required></div>` · `<select class="gear-select">…</select>` |
| `.gear-options`, `.gear-option` | `<fieldset class="gear-options"><legend class="gear-options__legend">Pace group</legend><label class="gear-option"><span>Easy 6:00</span><input class="gear-radio" type="radio" name="p"></label></fieldset>` |
| `.gear-picker` | `<section class="gear-view gear-picker"><span class="gear-picker__ticks"></span><span class="gear-picker__marker"></span><div class="gear-picker__body"><h2 class="gear-picker__title">Distance</h2><span class="gear-picker__unit">km</span><output class="gear-picker__value">8</output></div><button class="gear-bottom-btn">Set</button></section>` |
| `.gear-body`, `.gear-no-item` | `<div class="gear-body"><p>Meet at Millak stage.</p></div>` · `<p class="gear-no-item">No runs</p>` |
| `.gear-face` (hero) | `<section class="gear-view gear-face"><span class="gear-face__marks"></span><h1 class="gear-face__brand">Club name</h1><time class="gear-face__time">06:30</time><span class="gear-face__date">Sat 30 Nov</span><ul class="gear-face__facts"><li class="gear-complication"><span class="gear-complication__value">19:30</span><span class="gear-complication__label">Tue Thu</span></li></ul><button class="gear-cue gear-cue--bottom" aria-label="Open app"><span></span></button></section>` |
| `.gear-kv`, `.gear-price`, `.gear-address`, `.gear-footer` | see Content patterns |

### Content patterns

- **(a) Key–value rows (`.gear-kv`):** a `<dl class="gear-kv">` of `<div class="gear-list__item"><dt class="gear-list__main">Tue 19:30</dt><dd class="gear-list__sub">Gwangalli loop · 7km</dd></div>`, inside `.gear-list` and split with `.gear-group-index`. The key is the 36 px main line; the value is the blue 24 px sub-line.
- **(b) Price list (`.gear-price`):** `<ul class="gear-list gear-price"><li class="gear-list__item"><span class="gear-list__main">Monthly</span><span class="gear-price__amount">KRW 30000</span><span class="gear-list__sub">All runs</span></li></ul>`. The price is always **32 px body size**, never sub-text size. Write prices as an ISO currency code with no commas (p. 33).
- **(c) Hero (`.gear-face`):** the watch face is the hero and holds the `<h1>` at the top, then the time, then the facts as round complications directly below (opening hours / run times). On every screen size the facts appear before any other section, because the app list only opens from the face.
- **(d) Address (`.gear-address`):** a semantic `<address>` inside a body-text view, with `tel:`/`mailto:` links whose visible text is the full number or address. The bottom arc button can repeat the call action (`<a class="gear-bottom-btn" href="tel:…">Call</a>`).
- **(e) Required + validation:** `.gear-legend` line ("* Required"), `.gear-req` asterisk plus native `required` (`aria-required` only for custom widgets), and an error `<p class="gear-error" id="x-err">` linked by `aria-describedby`, with `aria-invalid="true"` on the field (orange inner ring). Also show a toast that counts the problems ("Check 2 fields.").
- **(f) Option groups:** `.gear-options` fieldsets of full-row `.gear-option` capsules, with a 28 u gap before the next field (never zero).
- **Footer:** a watch has no page footer. End the last body view with `.gear-footer` (24 px, 60% white) above the bottom arc button. Anything outside the device (credits, hints) is page layout.

## Voice & copy

- **Glanceable and reduced** (pp. 31–33). Keep the key message and drop articles, "this/that" and forms of "to be": "Alarm set." not "Your alarm has been set for…". Use the active voice and contractions ("Can't show email. View it on your phone.").
- **Stay positive.** Don't blame the user. Never use "Sorry", avoid "Thanks", and use "Please" only when leaving it out would sound rude.
- **Short forms:** App, w/, &, km/min/hr/sec, Mon–Sun, ISO currency codes. Write digits for all numbers, put no space before units (2MB, 8km), use a dash with no spaces for ranges (18:30-21:00), and remove commas.
- **Enable/Disable** are verbs only. States read **On / Off** (shown as the sub-text under a switch row).
- **Capitalisation:** titles, list rows and button labels use **sentence case** ("Join a run", "Run schedule"). Body text, pop-ups and toasts are sentences, ending in a full stop when they are full statements.
- **Ellipsis:** use "…" only for an ongoing process ("Sending request…", "Finding Gear…"). Never put it on labels that open another view or pop-up.
- **Buttons:** up to two 10-character words, and one button per page. Pop-ups use ✕ / ✓ icons, not "Cancel/OK" text. A plain toast is at most 3 lines; a graphic toast is at most 2.

## Interaction principles

- **Glanceable, actionable, effortless.** Every screen answers one thing at a glance, and acting on it takes one or two taps.
- **The bezel drives navigation on every page** (p. 20). Give each screen one rotary-controlled element: list focus, page, value or option. If a screen needs a second one, open it in its own view (here, a picker).
- **One direction per app.** Navigate vertically *or* horizontally. If both are needed, the bezel handles the primary direction.
- **Back is a system gesture:** swiping down from the top edge, the Back key, or turning the bezel counter-clockwise at the top of a page. Don't reuse that gesture for anything else. Back from the main page closes the app, here returning to the watch face, with no "Are you sure?".
- **One main action at the bottom; the rest go in the Circular More Menu**, reached from the right-edge visual cue.
- **Make whole rows tappable** for radios and checkboxes. Pickers confirm with a bottom "Set".
- **Toasts are rare and last 2 s.** If something needs a decision or runs past 3 lines, use a confirmation pop-up.

## Adapting to a modern website

- **Render the device.** On desktop, centre the watch at 440–480 px with the content navigated inside the circle, and put a short hint card beside it. On phones the screen becomes 330 px and the bezel thins to 14 px, so the whole watch fits a 390 px viewport with 16 px gutters. Never use `vh` on page wrappers.
- **Web additions (bounded):** a scroll wheel and arrow keys work as the bezel; side keys, Esc and the swipe-down gesture work as Back; `:focus-visible` shows blue inner rings; `?view=` deep links open a view. The original had no hover states, so add none beyond link underlines.
- **Accessibility:** every view is a real `<section>` with an `<h2>`. Pop-ups use `role="dialog"` and toasts use `role="status"`. Focus moves to the new view on navigation, and the centred list row follows keyboard focus. White on the glow is above 15:1, and `#0096ff` on black is about 6.8:1. Respect `prefers-reduced-motion`: no zoom transitions and no smooth scrolling.
- **How much to apply:** this style makes sense when the product *is* the watch: a club, event, fitness or personal page shown as a wrist app. Used only as accents on a normal page (blue arc progress, capsule lists, lens confirmations), it loses its meaning.

## Common mistakes

| Mistake | Fix |
|---|---|
| A square page with rounded corners | The screen is a **true circle** with `overflow: hidden`; content is clipped by the rim |
| Lists of equal-height rows with dividers | **Centre row enlarged in a capsule**, neighbours scaled to about 0.6 and dimmed, rows snap to the centre |
| A fixed header bar with icons | **Text-only, centred blue title that scrolls away** with the content |
| Rectangular OK/Cancel buttons in pop-ups | **Lens-shaped ✕/✓ panels** on the left and right rim, or one bottom arc button for info pop-ups |
| A straight vertical scrollbar | A **thin arc on the right rim** that appears only while scrolling |
| Several buttons in a row at the bottom | **One** bottom arc button; everything else goes in the Circular More Menu via the right-edge cue |
| Bold or regular weights everywhere | **Light** 36/32/24 for nearly everything; Medium only for titles |
| Using the gold/brown Gear S palette for the round watch | The round Next Gear default is **Dark blue** (`#0096ff` on black/navy); brown themes belong to the rectangular Gear S |
| A tab bar for sections | Use **horizontal pages with dots along the top arc** (p. 42) |

## Legal

This skill paraphrases Samsung's 2015 draft guideline in original wording. Do not copy the guide's text or figures. Do not use Samsung or Gear logos, Samsung's watch faces, or the proprietary Samsung Condensed/Sans/NeoNum fonts; Open Sans (OFL) stands in for them. The icons are simple original line drawings. Describe work as "inspired by the 2015 Gear round-screen UI", never as an official Samsung or Tizen design, and do not imply any affiliation with or endorsement by Samsung Electronics.
