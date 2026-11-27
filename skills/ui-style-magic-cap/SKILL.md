---
name: ui-style-magic-cap
description: Use when styling, theming or branding a website/app to look like Magic Cap (General Magic, 1995) — e.g. "Magic Cap style", "General Magic UI", "1995 communicator", "Sony Magic Link", "Motorola Envoy", "4-shade monochrome grayscale", "Rolodex name cards", "Magic Lamp gadget window".
---

# Magic Cap (General Magic, 1995)

## Overview

Magic Cap is General Magic's warm, tactile 1995 personal communicator interface built for the Sony Magic Link and Motorola Envoy handhelds. It is instantly recognizable by its **2-bit 4-shade monochrome grayscale palette (`#ffffff`, `#cccccc`, `#aaaaaa`, `#555555`, `#000000`)** with crisp `2px` black outlines and chunky dark-gray offset drop shadows, its **three-zone Scene frame** (top **Name Bar** with circled `?` info button and pointing-hand `☞` navigation, middle **Scene & Rolodex Name Cards** with punched bottom keyhole notches and right-edge beveled action tiles, and bottom **7-gadget Control Bar** featuring the **Magic Lamp**), and its **friendly lowercase serif buttons** paired with stippled stepper meters and spouted gadget windows.

Source: [Magic Cap Concepts (September 1995) on aresluna.org](https://aresluna.org/ui-style-guides/Magic%20Cap/Magic%20Cap%20Concepts%20(1995)/index.html).

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `styles/magic-cap/`), because every `ui-style-*` skill ships files with those same names.
2. Load `tokens.css` first, then `components.css`. `tokens.css` imports **PT Serif**, **IBM Plex Sans**, and **IBM Plex Mono** from Google Fonts and declares `color-scheme: light` on `:root`.
3. Put `class="mcap"` on `<body>` for the communicator mat background, serif base typography, and scoped link styles. Default is pure 4-shade grayscale; set `data-theme="envoy"` on `<html>` for an optional passive-matrix handheld LCD tint.
4. **Read `example.html` for markup patterns before building.** It demonstrates the compact communicator viewport, top Name Bar (`Desk` / `Hallway` / `Downtown` / `Info`), interactive Rolodex Name Cards & Telecard view, Magic Lamp spouted Commands dialog, ruled booking form with live validation, stippled Meter / Choice Box / Sliding Switch controls, and all six content patterns.

## Quick reference

| Token | Value | Role / Note |
|---|---|---|
| `--mcap-white` / `--mcap-black` | `#ffffff` / `#000000` | Card/window surface & primary ink/outlines (stated & observed, Ch. 22) |
| `--mcap-scene` | `#cccccc` | Room/scene backdrop wall (observed, plates 3 & 5) |
| `--mcap-gray-light` | `#aaaaaa` | 2-bit light gray: bevel midtones, slider track, stipple dark pixel (observed, plate 1) |
| `--mcap-gray-dark` | `#555555` | 2-bit dark gray: hard shadows, active mode tile, `STOP` octagon, muted text (7.46:1 AAA) |
| `--mcap-stipple` | 50% checkerboard (`#ffffff`/`#aaaaaa`) | Stepper `-`/`+`, choice arrows, scrollbar track (observed, plate 1) |
| `--mcap-font-serif` | `"PT Serif", Georgia, serif` | Magic Serif substitute for scene titles, cards, prose, lowercase buttons |
| `--mcap-font-sans` | `"IBM Plex Sans", sans-serif` | Compact sans substitute for `AB`–`YZ` tabs, stamps, `STOP`, badges |
| `--mcap-font-mono` | `"IBM Plex Mono", monospace` | Tabular figures for prices, hours, meter counts, phone/email links |
| `--mcap-device-w` | `680px` | Compact communicator viewport (adapted from native `480×320`) |
| `--mcap-border-2` | `2px solid #000000` | Crisp outer outlines on device, cards, windows, inputs with errors |
| `--mcap-shadow-window` | `4px 4px 0 #555555` | Hard unblurred offset drop shadow on floating windows & communicator |
| `--mcap-group-gap` | `18px` | Enforced space separating radio/checkbox option groups from next field |

## Typography

- **Original system faces (observed across plates 1–5):** Magic Cap pairs a warm, sturdy **bitmap serif** for scene titles, dates, card headings, body copy, and lowercase button labels (`Storeroom`, `Naoko Yamano`, `next`, `pack up`, `synecdoche`) with a compact **sans-serif** for uppercase alphabet index tabs (`AB`–`YZ`, `ABC`–`YZ`), tiny storage metadata, and the `STOP` octagon. Never embed proprietary General Magic fonts.
- **Freely licensed web substitutes (OFL):**
  - **PT Serif** (`--mcap-font-serif`, weights 400/700) — sturdy wedge serifs and open counters echoing Magic Cap's warm serif chrome and body copy.
  - **IBM Plex Sans** (`--mcap-font-sans`, weights 500/700) — crisp compact sans for Rolodex alphabet tabs, rubber stamps, badges, and footer status.
  - **IBM Plex Mono** (`--mcap-font-mono`, weights 400/600) — clean tabular alignment for prices, dispatch cutoffs, meter readouts, and selectable contact links.
- **Scale by role:** Hero `<h1>` `clamp(22px, 3.5vw, 28px)` bold serif; scene & section titles `18px` bold serif (`--mcap-text-l`); body copy, buttons, inputs, list items, and prices `15px` (`--mcap-text-m`); action tile captions, key–value rows, and descriptions `13.5px` (`--mcap-text-s`); Rolodex tabs, stamps, errors, and badges `12px` bold sans (`--mcap-text-xs`).

## Colour

Chapter 22 (*Graphics*, "Colors") guarantees a minimum hardware depth of **2 bits per pixel** — pure black, pure white, and two intermediate grays — automatically dithering richer colors into stipple patterns on grayscale displays.

| Role | Default grayscale | Envoy LCD (`data-theme="envoy"`) | Usage |
|---|---|---|---|
| Surface (`--mcap-white`) | `#ffffff` | `#e5eadb` | Name Bar, Name Cards, buttons, windows, inputs |
| Scene wall (`--mcap-scene`) | `#cccccc` | `#bcc4b0` | Scene canvas behind cards, window title bars, hero facts box |
| Light gray (`--mcap-gray-light`) | `#aaaaaa` | `#9ea693` | Control Bar dividers, inset bevel midtones, stipple dots |
| Dark gray (`--mcap-gray-dark`) | `#555555` | `#4b5245` | Hard offset drop shadows, deep bevels, active tiles, `STOP`, muted copy |
| Ink & outline (`--mcap-black`) | `#000000` | `#121610` | Primary text, `1px`/`2px` crisp borders, inverted selection fill |
| Selected / inverted | `#000000` bg / `#ffffff` ink | `#121610` bg / `#e5eadb` ink | Active Rolodex tab, selected list/choice row, pressed buttons |

- **How 3D bevels and depth are built:** Never use CSS blur shadows or smooth gradients. Build tactile buttons and tiles with a crisp `1px` black outer border, an inset `2px` white top/left highlight paired with a `2px` `#aaaaaa` bottom/right bevel, and a hard `2px`–`4px` solid offset shadow (`box-shadow: 4px 4px 0 var(--mcap-bevel-dark)`).

## Layout & spacing

- **Communicator viewport:** Native Magic Cap screens measure `480 × 320` pixels. On the web, contain the interface inside `.mcap-device` (`max-width: 680px` centered in `.mcap-shell`), switching to edge-to-edge full width below `600px`. Never apply `vh`/`dvh`/`svh` heights to `html`, `body`, or full-page wrappers; let content set height naturally.
- **Three-zone Scene architecture (Ch. 4):**
  1. **Top Name Bar (`.mcap-namebar`, `36px` min-height):** Circled `?` info trigger + bold scene name on the left, date/power status in the center, scene links (`Desk`, `Hallway`, `☞ Downtown`, `Info`) on the right.
  2. **Middle Stage (`.mcap-stage`):** Two-column grid pairing the primary card column (`minmax(0, 1fr)`) with an `80px` right-edge vertical **Action Button Strip** (`.mcap-actionbar`). Below `600px`, the action strip turns into a compact horizontal row directly below the Name Bar.
  3. **Bottom Control Bar (`.mcap-controlbar`, `52px` min-height):** Seven equal beveled gadget cells (`Desk`, `Stamps`, `Lamp`, `Tote`, `LCD`, `Keys`, `Trash`) anchored along the base.
- **Spacing:** `14px` vertical gap between cards in `.mcap-scene-main`; `12px` (`--mcap-field-gap`) between form rows; `18px` (`--mcap-group-gap`, enforced in CSS) beneath every `.mcap-optgroup`; minimum `34px` button height and `10px` gap between sibling buttons.

## Components

| Component | Look | States | Classes |
|---|---|---|---|
| Communicator & Scene Stage | `2px` black-bordered compact frame with `4px` hard shadow; gray `#cccccc` scene wall + right action bar | Responsive horizontal action strip `<600px` | `.mcap-shell`, `.mcap-device`, `.mcap-stage`, `--full`, `.mcap-scene-main`, `.mcap-actionbar` |
| Top Name Bar & Scene Nav | White strip, `2px` bottom rule, circled `?` button, scene label, plug icon, scene links | Hover `#cccccc` box; active `aria-current="page"` solid black invert | `.mcap-namebar`, `__left`, `__scene`, `__center`, `__nav`, `.mcap-info-btn`, `.mcap-scene-link`, `.mcap-status-icon` |
| Rolodex Name Card & Tabs | Slanted top `AB–DE` tabs (`border-radius: 4px 4px 0 0`) atop rounded `10px` white card with `2px` outline & two punched bottom keyhole notches | Selected tab `aria-selected="true"` inverts solid black | `.mcap-rolodex`, `.mcap-rolodex-tabs`, `.mcap-rolodex-tab`, `.mcap-card`, `.mcap-card--rolodex`, `.mcap-card--ruled`, `.mcap-diamond-label`, `.mcap-stamp`, `.mcap-pager`, `__btn` |
| Buttons & Action Tiles | Beveled white rectangle with `2px` hard shadow; `--default` adds `2px` outer ring; `--next` right-rounded chevron; `--stop` dark `#555555` badge; `.mcap-tile` icon+label square | Hover `#cccccc`; active solid black invert (+1px press); disabled muted gray | `.mcap-btn`, `.mcap-btn--default`, `.mcap-btn--next`, `.mcap-btn--stop`, `.mcap-buttons`, `--start`, `--between`, `.mcap-tile` |
| Stippled Meter & Choice Box | `2px` white readout flanked by 50% stippled `−`/`+` or `◄`/`►` squares; clicking Choice Box value opens spouted `Choices: [×]` popup menu | Active arrows invert black; selected menu option white-on-black | `.mcap-control-stack`, `.mcap-control-caption`, `.mcap-meter`, `__step`, `__val`, `.mcap-choicebox-wrap`, `.mcap-choicebox`, `__arrow`, `__value`, `.mcap-choices-menu`, `__hdr`, `__list`, `__item` |
| Sliding Switch | Recessed `#aaaaaa` track (`2px` border) with grooved white sliding thumb | `aria-checked="true"` slides thumb right & darkens track to `#555555` | `.mcap-switch`, `__track`, `__thumb` |
| Text Fields, Date/Time & Select | Crisp `1px` black frame with inset light-gray shadow (`input[type=date\|time\|datetime-local]`, `select`, ruled `textarea`) | Focus `2px` inner black ring; `aria-invalid="true"` `2px` border + hard shadow; disabled `#cccccc` | `.mcap-form`, `.mcap-field-row`, `.mcap-field-grid`, `.mcap-label`, `.mcap-field`, `--ruled`, `.mcap-select`, `.mcap-legend`, `.mcap-req`, `.mcap-error` |
| Checkbox & Radio | `18×18px` crisp `2px` square (`✓` when checked) and circle (`8px` dot when selected) | Disabled gray fill; grouped in `.mcap-optgroup` with `18px` bottom gap | `.mcap-optgroup`, `__list`, `.mcap-option`, `.mcap-check`, `.mcap-radio` |
| Lists, Tables & Scrollbar | Dotted-row white list/table inside `.mcap-scrollbox` with stippled scrollbar track and beveled thumb | Hover `#cccccc`; `aria-selected="true"` solid black invert | `.mcap-scrollbox`, `.mcap-list`, `__item`, `.mcap-table-wrap`, `.mcap-table` |
| Floating Windows, Gadget Spout & Dialogs | `<dialog>` with `2px` black border, `4px` hard shadow, `#cccccc` title bar, `?` info trigger, boxed `[×]` close button; `--gadget` adds cartoon downward spout | Modal backdrop scrim; opening one closes non-coexisting peers | `.mcap-window`, `--gadget`, `.mcap-dialog`, `.mcap-window__titlebar`, `__titlewrap`, `__title`, `__body`, `__subhead`, `.mcap-close-btn`, `.mcap-command-grid`, `.mcap-announce`, `__badge` |
| Bottom Control Bar & Icons | 7-column beveled gadget strip (`Desk` through `Trash`); crisp `22px` monochrome stroke SVGs | Pressed/active inverts to `#555555` with inverted icon | `.mcap-controlbar`, `.mcap-gadget`, `.mcap-icon` |
| Mobile Navigation | Name Bar wraps cleanly; vertical `.mcap-actionbar` moves above cards as horizontal scrollable row `<600px`; 7-gadget bar compacts labels to `10px` | Full `≥34px` tap targets on every control | `.mcap-namebar`, `.mcap-actionbar`, `.mcap-controlbar` |

### Heading & title-bar semantics rule

In a Magic Cap site, **the top `.mcap-namebar__scene` is location chrome (`<span>`), and the page's single `<h1>` lives in `.mcap-hero__title` inside the primary Desk card** (secondary cards and floating windows use `<h2>`). Only if a single-card microsite omits a hero section should `.mcap-namebar__scene` become `<h1>` — never both. `example.html` follows this rule strictly.

### Content patterns & markup cheatsheet (public API)

Every `.mcap-*` class used in `example.html` (unprefixed classes in `example.html` are strictly page-layout helpers):

| Pattern / Class | Minimal markup |
|---|---|
| Base & frame | `<body class="mcap"><a class="mcap-skip" href="#main-scene">Skip</a><div class="mcap-shell"><div class="mcap-device">…</div></div></body>` |
| Top Name Bar | `<header class="mcap-namebar"><div class="mcap-namebar__left"><button class="mcap-info-btn">?</button><span class="mcap-namebar__scene">Desk</span></div><div class="mcap-namebar__center"><span>Sun, Apr 9</span><svg class="mcap-status-icon">…</svg></div><nav class="mcap-namebar__nav"><button class="mcap-scene-link" aria-current="page">Desk</button></nav></header>` |
| Stage & Action Bar | `<div class="mcap-stage"><main class="mcap-scene-main">…</main><aside class="mcap-actionbar"><button class="mcap-tile"><svg class="mcap-icon">…</svg><span>new</span></button></aside></div>` |
| Announcement | `<div class="mcap-announce"><span class="mcap-announce__badge">!</span><p>Desk ready.</p></div>` |
| Rolodex Name Card | `<section class="mcap-rolodex"><div class="mcap-rolodex-tabs" role="tablist"><button class="mcap-rolodex-tab" aria-selected="true">AB–DE</button></div><div class="mcap-card mcap-card--rolodex"><span class="mcap-diamond-label">◆◆◆ work ◆◆◆</span><div class="mcap-pager"><button class="mcap-pager__btn">◄</button><span>1 of 4</span><button class="mcap-pager__btn">►</button></div><span class="mcap-stamp">EXPRESS</span></div></section>` |
| Buttons | `<div class="mcap-buttons"><button class="mcap-btn">discard…</button><button class="mcap-btn mcap-btn--default mcap-btn--next">send</button></div>` (right-aligned default; add `.mcap-buttons--start` or `.mcap-buttons--between`; `.mcap-btn--stop` for dark abort) |
| Pressed & static open | `<button class="mcap-btn" aria-pressed="true">stamp</button>` (latched invert); `<dialog class="mcap-window" open>` / `<dialog class="mcap-dialog" open>` without `showModal()` stays in flow for static docs/specimens |
| Section header | `<div class="mcap-section-head"><h2 class="mcap-section-title">Dispatch tariffs</h2><span class="mcap-section-meta">Flat USD</span></div>` |
| Meter, Choice & Switch | `<div class="mcap-control-stack"><span class="mcap-control-caption">pouches</span><div class="mcap-meter"><button class="mcap-meter__step">−</button><span class="mcap-meter__val">2</span><button class="mcap-meter__step">+</button></div></div>` / `<div class="mcap-choicebox-wrap"><div class="mcap-choicebox"><button class="mcap-choicebox__arrow">◄</button><button class="mcap-choicebox__value">Sunnyvale</button><button class="mcap-choicebox__arrow">►</button></div><div class="mcap-choices-menu" hidden><div class="mcap-choices-menu__hdr"><span>Choices:</span><button class="mcap-close-btn">×</button></div><ul class="mcap-choices-menu__list"><li><button class="mcap-choices-menu__item" aria-selected="true">Sunnyvale</button></li></ul></div></div>` / `<button class="mcap-switch" role="switch" aria-checked="true"><span class="mcap-switch__track"><span class="mcap-switch__thumb"></span></span><span>on</span></button>` |
| Scrollable List | `<div class="mcap-scrollbox"><ul class="mcap-list"><li><button class="mcap-list__item" aria-selected="true"><span>Sunnyvale → SJC</span><span>11:45 AM</span></button></li></ul></div>` |
| Gadget Window / Dialog | `<dialog class="mcap-window mcap-window--gadget"><div class="mcap-window__titlebar"><div class="mcap-window__titlewrap"><button class="mcap-info-btn">?</button><h2 class="mcap-window__title">Commands</h2></div><button class="mcap-close-btn">×</button></div><div class="mcap-window__body"><div class="mcap-command-grid">…</div><p class="mcap-window__subhead">Desk commands</p></div></dialog>` (use `.mcap-dialog` for alerts) |
| Control Bar & Footer | `<footer class="mcap-footer"><span>Office</span><span>Note</span></footer><nav class="mcap-controlbar"><button class="mcap-gadget"><svg class="mcap-icon">…</svg><span>Lamp</span></button></nav>` (footer is a compact bordered white status strip above the Control Bar) |
| **(a) Key–value rows** | `<dl class="mcap-kv"><div><dt>Mon – Fri</dt><dd>7:30 AM – 7:00 PM</dd></div></dl>` |
| **(b) Price list** | `<ul class="mcap-pricelist"><li><div class="mcap-pricelist__row"><h3 class="mcap-pricelist__name">Same-Day Hand Carry</h3><span class="mcap-pricelist__price">$45.00</span></div><p class="mcap-pricelist__desc">Details…</p></li></ul>` (price strictly body-size `15px`, never caption size) |
| **(c) Hero + side facts** | `<div class="mcap-hero"><div><p class="mcap-hero__kicker">Sunnyvale, CA</p><h1 class="mcap-hero__title">Postmark Dispatch</h1><p class="mcap-hero__lead">…</p></div><aside class="mcap-hero__facts"><h2 class="mcap-hero__facts-title">Hours</h2>…</aside></div>` (on mobile `<600px`, `.mcap-hero__facts` stacks directly below the hero lead and before all subsequent sections) |
| **(d) Address / contact** | `<address class="mcap-address">420 N. Mary Ave<br>Sunnyvale, CA 94086<br><a href="tel:+14085550195">(408) 555-0195</a><br><a href="mailto:desk@postmarkdispatch.example">desk@postmarkdispatch.example</a></address>` |
| **(e) Required & errors** | `<p class="mcap-legend"><span class="mcap-req">*</span> required fields</p><div class="mcap-field-row"><label class="mcap-label" for="n">Your name<span class="mcap-req">*</span></label><input class="mcap-field" id="n" required aria-invalid="true" aria-describedby="n-e"><p class="mcap-error" id="n-e">Enter your name.</p></div>` |
| **(f) Option groups** | `<fieldset class="mcap-optgroup"><legend>Delivery speed</legend><div class="mcap-optgroup__list"><label class="mcap-option"><input class="mcap-radio" type="radio"><span>Standard</span></label><label class="mcap-option"><input class="mcap-check" type="checkbox"><span>Signed receipt</span></label></div></fieldset>` |

## Voice & copy

- **Capitalisation scope:** Use **lowercase** for UI buttons, action tiles, and compact hardware control captions (`new`, `cards`, `rates`, `get info`, `discard`, `send`, `done`, `keep draft`, `pouches`, `pickup hub`, `rush stamp`) — Magic Cap's unmistakable friendly touch. Use **Sentence case** for scene names, window titles, section headings, announcements, and prose (`Desk`, `About Postmark Dispatch`, `Discard telecard draft`). Reserve **ALL CAPS** strictly for `STOP`, rubber stamps (`EXPRESS`, `AIR MAIL`), and Rolodex index tabs (`AB–DE`).
- **Ellipsis rule (`…`):** Append an ellipsis **only** to buttons or commands that open a floating window or confirmation dialog before finishing (`magic lamp…`, `discard…`). Omit ellipses on immediate in-page links (`Desk`, `send telecard`), direct submissions (`send`, `done`), and Rolodex tabs.
- **Everyday physical vocabulary:** Avoid computer jargon ("submit payload", "modal", "delete record"); use warm real-world nouns and verbs (`touch`/`tap`, `telecard`, `name card`, `pouch`, `stamp`, `discard`, `trash`).

## Interaction principles

- **One scene at a time (Ch. 4):** Keep the workspace anchored inside one clear physical metaphor (`Desk`, `Hallway`, `Downtown`) rather than nesting competing sidebars.
- **Avoid overlapping window clutter (Ch. 6):** Opening a floating window closes non-coexisting peer windows automatically, and switching scenes dismisses transient windows.
- **Show where a window came from (Ch. 6):** Gadget windows and Choice Box popups carry a triangular **spout** pointing back at their invoking control, and tapping the gadget again toggles the window closed.
- **Context help on every surface (Ch. 6):** Put a circled `?` on the Name Bar and titled windows so friendly plain-language help is always one tap away.
- **Direct manipulation & instant feedback (Ch. 7):** Controls (`Meter`, `ChoiceBox`, `Switch`) display their live state immediately right on the surface without requiring an extra Apply click.
- **Guard destructive actions (Ch. 6):** Throwing away unsent work prompts a confirmation dialog with the safe option (`keep draft`) highlighted as the double-bordered default.

## Adapting to a modern website

- **Responsive scaling:** The `680px` desktop frame honors Magic Cap's intimate communicator proportions while letting modern copy breathe; below `600px` it drops outer bezels, moves the vertical Action Bar into a top horizontal strip, and stacks hero facts immediately under the headline.
- **Accessibility:** Pure black on white (`21:1`), black on `#cccccc` (`12.6:1`), and `#555555` muted text on white (`7.46:1`) all surpass WCAG AAA. Because original 1995 handhelds had no pointer hover or keyboard tab ring, this stylesheet adds subtle `#cccccc` hover cues and crisp `2px` `:focus-visible` outlines, uses native `<button>`, `<dialog>`, `<address>`, and `<fieldset>`, and disables switch transitions under `prefers-reduced-motion: reduce`.
- **Whole site vs accents:** Best applied across an entire personal site, boutique studio, travel/event desk, or interactive utility where the communicator metaphor shines; avoid mixing soft modern shadows or bright gradients with Magic Cap's 4-shade monochrome linework.

## Common mistakes

| Mistake | Fix |
|---|---|
| Using blue accents, soft blur shadows, or smooth gradients | Stick strictly to the **4-shade monochrome grayscale** (`#ffffff`, `#cccccc`, `#aaaaaa`, `#555555`, `#000000`), stipple dithers, and **hard unblurred offset shadows** |
| Styling UI with sans-serif everywhere | Magic Cap's actual chrome and buttons use a **warm serif** (`PT Serif`); keep sans-serif for compact tabs, stamps, and `STOP` |
| Putting Title Case or ALL CAPS on standard buttons | Use Magic Cap's signature **lowercase bold serif** on buttons and action tiles (`done`, `send`, `get info`, `discard`) |
| Giving Name Cards sharp rectangular corners | Name Cards use **`10px` rounded corners**, slanted top `AB–DE` tabs, and **two bottom Rolodex keyhole notches** |
| Leaving floating Gadget Windows detached | Include the `#cccccc` title bar (`?` left, boxed `[×]` right) and the **downward spout** pointing toward the Control Bar |
| Using `100vh` on `body` or `.mcap-device` | Never use `vh`/`dvh`/`svh` on `html`, `body`, or full-page wrappers; let content height grow naturally |

## Legal

Paraphrase concepts in original prose; never copy text from *Magic Cap Concepts* verbatim, and never use General Magic, Magic Cap, Telescript, Sony Magic Link, Motorola Envoy, or the rabbit-from-a-hat trademarks as branding. PT Serif, IBM Plex Sans, and IBM Plex Mono are freely licensed under the SIL Open Font License. Describe built sites as "inspired by Magic Cap (1995)" and never imply affiliation with General Magic.
