---
name: ui-style-blackberry-2003
description: Use when styling, theming or branding a website/app to look like the classic BlackBerry Wireless Handheld (2003, JDE 1.0 / 6200–7200 series) — e.g. "classic BlackBerry look", "2003 BlackBerry handheld", "BlackBerry 7230 / 6230 UI", "trackwheel menu", "retro BlackBerry style", "BlackBerry 1.0 style guide".
---

# BlackBerry Wireless Handheld (1.0, 2003)

## Overview

This is the original BlackBerry handheld interface defined in RIM's *BlackBerry Wireless Handheld User Interface Style Guide* (v1.0, November 2003 — the 6200/7200 trackwheel era). Unlike late-era flat smartphones, classic BlackBerry is a crisp, ultra-dense **white LCD canvas with pure black pixel text**, crowned by a **chamfered ice-blue status banner with a bold digital clock and fading cobalt-blue bar**, **full-width solid black inverted selection bars**, and **vivid royal-blue (`#2949E7`) trackwheel pop-up menus (with a gold `#D6B618` selection bar) and modal dialogs (with white-framed verb choices)**.
Source: [BlackBerry Wireless Handheld User Interface Style Guide (1.0, 2003) on aresluna.org](https://aresluna.org/ui-style-guides/BlackBerry/BlackBerry%20Wireless%20Handheld%20User%20Interface%20Style%20Guide%20(1.0,%202003).pdf).

## Setup

1. Copy `tokens.css` and `components.css` into the project **in their own folder** (e.g. `css/blackberry-2003/`). Every `ui-style-*` skill shares these file names, so keep each style in its own directory. `tokens.css` imports Pixelify Sans and Silkscreen from Google Fonts.
2. Load `tokens.css`, then `components.css`.
3. Put `class="bb03"` on `<body>`. The default look is the 2003 color handheld (`#FFFFFF` screen, `#2949E7` cobalt chrome); add `data-theme="mono"` on `<html>` for the 1-bit monochrome handheld variant (black menus/dialogs with white text).
4. **Read `example.html` before building.** It demonstrates every standard view from Chapter 3 of the guide: non-scrolling Banner, List View with live `Find:` prefix filter, Details View with `▲`/`▼` scroll indicators and block cursor, Composed Schedule View with `M T W T F S S` strip and dotted rows, Options View, Choice Field, Gauge Field, Top-Right Trackwheel Menu with category rules and gold highlight, and Royal-Blue Question/Information Dialogs.

Files: `tokens.css` (`--bb03-*`), `components.css`, `example.html`, `SOURCES.md`.

## Quick reference

| Token | Value | Note |
|---|---|---|
| LCD canvas / ink | `#FFFFFF` / `#000000` | observed (pp. 22–25) |
| Active selection bar | `#000000` fill, `#FFFFFF` text | observed (full-width invert) |
| Royal blue chrome (menus, dialogs) | `#2949E7` (deep `#0038C6`, border `#0814D6`) | observed (pp. 26–29) |
| Menu highlight | `#D6B618` fill, `#000000` text | observed (p. 29) |
| Screen title bar | `#DEE3FF → #EFEFFF → #FFFFFF`, `#2120BD` text, `1px #2120BD` rule | observed (pp. 22–24) |
| Fonts | Pixelify Sans (UI/body), Silkscreen (banner clock/status) | web substitutes for RIM bitmap font |
| Type scale | 12 / 14 / 16 / 18 / 22 px | adapted for web legibility |
| Borders & corners | Sharp `0px` radius, `1px solid` hairlines, `1px dotted` schedule rules | observed (no 3D bevels, p. 10) |
| Icons | 16–26px crisp un-antialiased pixel icons | stated 26×26 ribbon icons (p. 32) |

## Typography

- **Original:** RIM's proprietary un-antialiased bitmap sans-serif (1-bit pixel strokes on a 240×160 or 240×240 LCD), plus a wide geometric square bitmap display font for the status banner clock (`MON, MAY 12` / `12:21PM`). The guide explicitly instructs *against* anti-aliased graphic text (p. 35).
- **Web substitutes:** **Pixelify Sans** (400/600/700, OFL) for all screen UI, lists, options, menus, dialogs and body copy; **Silkscreen** (400/700, OFL) for the top status banner clock, date, and radio indicator (`gprs`). Fallback: `"Courier New", monospace`.
- **Roles:** Banner clock 20–24px Silkscreen bold; banner meta 11px Silkscreen; screen title 16px Pixelify Sans semi-bold cobalt; list rows, options, menu items, dialogs 15–16px Pixelify Sans regular; labels 15px regular with colon (`From:`, `Time Zone:`); hero display line 26–34px Pixelify Sans bold.

## Colour

| Role | Color Handheld (default) | Monochrome (`data-theme="mono"`) |
|---|---|---|
| Screen canvas | `#FFFFFF` | `#E8EFE4` (green-grey passive LCD) |
| Primary ink | `#000000` | `#111611` |
| Inverted list/option selection | `#000000` bg, `#FFFFFF` text | `#111611` bg, `#E8EFE4` text |
| Title bar wash / text / rule | `#DEE3FF → #FFFFFF` / `#2120BD` / `#2120BD` | `#D4DDD0` / `#111611` / `#111611` |
| Banner gradient bar | `#FFFFFF → #1E3CE0 → #FFFFFF` | `#111611` solid 3px rule |
| Trackwheel menu & dialogs | `#2949E7` bg, `#FFFFFF` text | `#111611` bg, `#E8EFE4` text |
| Menu active highlight | `#D6B618` gold bg, `#000000` text | `#E8EFE4` bg, `#111611` text |
| Dialog focused choice frame | `1px solid #FFFFFF` around verb | `1px solid #E8EFE4` |
| Dotted calendar/grid lines | `1px dotted #000000` | `1px dotted #111611` |
| Error / destructive note | `#990000` text, `#2949E7` Exclamation dialog | `#111611` inverted badge |

- **No 3D bevels, drop blurs, or rounded cards.** Page 10 explicitly states that three-dimensional graphics, sounds, and flashing cursors are distracting and inefficient. Clarity comes from crisp 1px lines, stark black/white inversion, and royal-blue pop-up overlays.

## Layout & spacing

- **Handheld rhythm:** Tight, vertical, scan-first layouts built for one-thumb trackwheel scrolling. Put the most important data first (p. 10) and keep related content on one scrolling screen rather than many fragmented pages (p. 34).
- **Screen anatomy (p. 32–33):**
  1. Optional non-scrolling **Banner** at the very top (date, digital time, battery, radio signal, fading cobalt gradient bar).
  2. **Screen Title Bar** on the first content line with a 1px cobalt separator line beneath.
  3. **Main Scrolling Region** organized into clear BlackBerry view panels (List, Details, Composed Schedule, Options, Forms).
  4. **Trackwheel Menu** anchored in the **top-right corner**, never a cluttered row of desktop buttons.
- **Outer framing on desktop:** Present the site inside a crisp LCD viewport frame (`max-width: 760px`, `1px solid #8E98B8` border on a pale neutral `#E6E9F2` backdrop) or full-bleed on phones (`< 600px`). Side padding inside screens is tight (`8px–12px`), list rows are `30–34px` tall, and sections stack vertically separated by 1px cobalt or black rules.

## Components

All classes are in `components.css`; put `class="bb03"` on `<body>`.

| Component | Look | States | Class |
|---|---|---|---|
| LCD screen frame | Crisp white container with 1px hairline border | — | `.bb03-screen` |
| Top Banner | Non-scrolling chamfered sky-blue clock/status bar + fading cobalt gradient rule | sticky top | `.bb03-banner`, `__top`, `__clock`, `__date`, `__status`, `__bar` |
| Screen Title Bar | Ice-blue vertical wash, cobalt text, 1px cobalt underline, optional Trackwheel Menu trigger | — | `.bb03-titlebar`, `__title`, `__menu-btn` |
| Live Find Bar | Title-bar prefix search (`Find: K_`) with solid block cursor | focus | `.bb03-find`, `__input` |
| List View | Dense vertical rows: pixel icon + timestamp/meta + primary + secondary | hover/focus/active = full-width `#000` bg, `#FFF` text | `.bb03-list`, `__item`, `__time`, `__from`, `__subj` |
| Details View | `From:`/`Subject:` header lines, 1px `#2120BD` rule, body text, solid `#000` block cursor, `▲`/`▼` corner triangles | — | `.bb03-details`, `__hdr`, `__body`, `__cursor`, `__scroll-up`, `__scroll-down` |
| Composed Schedule View | Cobalt date bar + `M T W T F S S` boxed strip + dotted horizontal rows + inverted time pills | active day `#000` bg | `.bb03-cal`, `__hdr`, `__days`, `__day`, `__row`, `__time` |
| Options / Key-Value View | Left label with colon, right-aligned value, 1px black section divider | focused value = `#000` inverted pill | `.bb03-options`, `__row`, `__label`, `__value` |
| Price List | Options-style rows: item + full-size right-aligned price, crisp note line beneath, 1px rules | hover invert | `.bb03-pricelist`, `__head`, `__name`, `__price`, `__desc` |
| Trackwheel Context Menu | Top-right `#2949E7` floating panel, white text, 1px white category dividers, `Close` last | hover/focus = `#D6B618` gold bar + `#000` text | `.bb03-menu` (`<dialog>`), `__list`, `__item`, `__sep` |
| Notification Dialog | Centered `#2949E7` solid blue modal, white circle icon (`i`/`?`/`!`), vertically stacked centered verb choices | focused/default choice has `1px solid #FFF` box; underlined hotkey | `.bb03-dialog`, `__head`, `__badge`, `__msg`, `__choices`, `__choice` |
| Inline Button (sparingly) | Crisp 1px `#000` outline box, white fill, underlined mnemonic | active/focus = `#000` fill, `#FFF` text | `.bb03-btn`, `--default`, `.bb03-buttons` |
| Text Field (`BasicEditField`) | Crisp `1px solid #000` box or inline underlined edit row, white fill | focus = `#000` 2px outline + pale `#EFEFFF` wash; invalid = `#990000` | `.bb03-field`, `.bb03-field-row`, `.bb03-label`, `.bb03-error` |
| Choice Field (`ChoiceField`) | 1px `#000` bordered white select/scrolling list with inverted `#000` active item | focus/selected invert | `.bb03-choice`, `.bb03-choice-list`, `__opt` |
| Checkbox / Radio | 14px crisp 1px `#000` square / circle; checked fills solid `#000` / crisp pixel X/dot | focus invert | `.bb03-option`, `.bb03-check`, `.bb03-radio`, `.bb03-fieldset` |
| Gauge Field (`GaugeField`) | 1px `#000` horizontal bar with solid `#2949E7` or segmented `#000` fill + numeric readout | — | `.bb03-gauge`, `__fill`, `__label` |
| Hero / Address / Footer | Compact screen intro + side hours (`Options` style), plain `<address>` Details block, 1px-ruled bottom status strip | — | `.bb03-hero`, `.bb03-address`, `.bb03-footer` |

### Markup cheatsheet (public API)

| Class | Minimal markup |
|---|---|
| `.bb03` | `<body class="bb03">` (optional `data-theme="mono"` on `<html>`) |
| `.bb03-screen` | `<div class="bb03-screen">…</div>` |
| `.bb03-banner` | `<header class="bb03-banner"><div class="bb03-banner__top">…</div><div class="bb03-banner__bar"></div></header>` |
| `.bb03-banner__left`, `__center`, `__right`, `__date`, `__clock`, `.bb03-bars` (`--rev`) | `<div class="bb03-banner__top"><div class="bb03-banner__left"><span class="bb03-bars bb03-bars--rev" aria-hidden="true"><i></i><i></i><i></i><i></i><i></i></span></div><div class="bb03-banner__center"><span class="bb03-banner__date">MON, MAY 12</span><span class="bb03-banner__clock">12:21<small>PM</small></span></div><div class="bb03-banner__right">gprs</div></div>` (stepped signal / battery bars) |
| `.bb03-subbar`, `__title`, `__meta` | `<div class="bb03-subbar"><h2 class="bb03-subbar__title">Rates</h2><span class="bb03-subbar__meta">EUR</span></div>` (section heading band) |
| `.bb03-titlebar` | `<div class="bb03-titlebar"><h1 class="bb03-titlebar__title">Jane Doe — Studio</h1><button class="bb03-titlebar__menu-btn">Menu</button></div>` |
| `.bb03-find` | `<label class="bb03-find"><span>Find:</span><input class="bb03-find__input" placeholder="Type to filter…"></label>` |
| `.bb03-list` | `<ul class="bb03-list"><li><button class="bb03-list__item" aria-current="true"><span class="bb03-list__time">2024</span><span class="bb03-list__from">Long Summer</span><span class="bb03-list__subj">Book cover</span></button></li></ul>` |
| `.bb03-details` | `<article class="bb03-details"><div class="bb03-details__hdr">From: Jane Doe<br>Subject: Studio Notes</div><div class="bb03-details__body"><p>…</p><span class="bb03-details__cursor" aria-hidden="true"></span></div></article>` |
| `.bb03-cal` | `<div class="bb03-cal"><div class="bb03-cal__hdr"><span>Hours</span><span class="bb03-cal__days">…</span></div><div class="bb03-cal__row"><span class="bb03-cal__time is-active">9:00a</span><span>Studio Open</span></div></div>` |
| `.bb03-options` | `<dl class="bb03-options"><div class="bb03-options__row"><dt class="bb03-options__label">Based in:</dt><dd class="bb03-options__value">Utrecht, NL</dd></div></dl>` |
| `.bb03-pricelist` | `<ul class="bb03-pricelist"><li><div class="bb03-pricelist__head"><h3 class="bb03-pricelist__name">Book Cover</h3><span class="bb03-pricelist__price">€1,600</span></div><p class="bb03-pricelist__desc">Front, spine, back</p></li></ul>` |
| `.bb03-menu` | `<dialog class="bb03-menu"><ul class="bb03-menu__list"><li><button class="bb03-menu__item">View Work</button></li><li class="bb03-menu__sep" role="separator"></li><li><button class="bb03-menu__item">Close</button></li></ul></dialog>` |
| `.bb03-dialog` | `<dialog class="bb03-dialog"><div class="bb03-dialog__head"><span class="bb03-dialog__badge">?</span><p class="bb03-dialog__msg">Discard draft?</p></div><form method="dialog" class="bb03-dialog__choices"><button class="bb03-dialog__choice" value="save"><u>S</u>ave</button><button class="bb03-dialog__choice is-default" value="discard"><u>D</u>iscard</button><button class="bb03-dialog__choice" value="cancel"><u>C</u>ancel</button></form></dialog>` |
| `.bb03-field-row`, `.bb03-field`, `.bb03-error` | `<div class="bb03-field-row"><label class="bb03-label" for="e">Email:<span class="bb03-required">*</span></label><input class="bb03-field" id="e" type="email" required><p class="bb03-error" id="e-err" hidden>Enter name@example.com</p></div>` |
| `.bb03-choice` | `<select class="bb03-choice"><option>Book Cover</option></select>` |
| `.bb03-choice-list`, `__opt` | `<ul class="bb03-choice-list" role="listbox"><li class="bb03-choice-list__opt" role="option" aria-selected="true">Book Cover</li></ul>` (open ChoiceField list, current option inverted) |
| `.bb03-field:disabled` | `<input class="bb03-field" value="2A4F 91C0" disabled>` (grey border and text on a pale wash) |
| `.bb03-check:disabled`, `.bb03-radio:disabled` | `<label class="bb03-option"><input class="bb03-check" type="checkbox" disabled> Fax</label>` (grey box, grey label) |
| `.bb03-btn.is-pressed`, `:disabled` | `<button class="bb03-btn is-pressed">Send</button>` · `<button class="bb03-btn" disabled>Send</button>` |
| `.bb03-menu--static` | `<div class="bb03-menu bb03-menu--static" role="menu">…</div>` (Trackwheel menu drawn in flow, for previews) |
| `.bb03-details__scroll-up`, `__scroll-down` | `<span class="bb03-details__scroll-up" aria-hidden="true">▲</span>` (aliases of `__up` / `__down`) |
| `.bb03-home`, `__grid`, `__app`, `__label`, `.bb03-icon` | `<nav class="bb03-home" aria-label="Applications"><ul class="bb03-home__grid"><li><a class="bb03-home__app" href="#m" aria-current="true" aria-label="Messages"><svg class="bb03-icon">…</svg></a></li></ul><p class="bb03-home__label">Messages</p></nav>` (home-screen icon grid; focused icon boxed cobalt, its name on the bottom strip) |
| `.bb03-form`, `.bb03-gauge-wrap`, `.bb03-range` | `<form class="bb03-form">…</form>` (padded form) · `<div class="bb03-gauge-wrap"><div class="bb03-gauge">…</div><span>60%</span></div>` · `<input class="bb03-range" type="range">` (editable gauge, cobalt accent) |
| `.bb03-gauge` | `<div class="bb03-gauge"><span class="bb03-gauge__fill" style="width:66%"></span></div>` |
| `.bb03-address` | `<address class="bb03-address">Oudegracht 1, Utrecht<br><a href="tel:+31301234567">+31 30 123 4567</a></address>` |

### Content patterns

- **Hero / site header:** The non-scrolling `.bb03-banner` sits at the top, followed immediately by the `.bb03-titlebar` containing the page's real `<h1>` and a `Menu` button (simulating the trackwheel click). The `.bb03-hero` places a crisp Details-style studio intro on the left and a Composed/Options opening-hours block on the right (stacking cleanly on mobile).
- **Key–value rows & price list:** Use `.bb03-options` for specs/facts (right-aligned values, inverted on hover/focus) and `.bb03-pricelist` for rates (name and price both at full 16px body size, never caption size).
- **Address / contact block:** Place `<address class="bb03-address">` inside a Details-style view with full selectable `tel:` and `mailto:` links.
- **Required fields & validation:** Mark required labels with `<span class="bb03-required" aria-hidden="true">*</span>`, `required`, and a `* Required` note. Inline `.bb03-error` describes the exact corrective action (p. 10, p. 30).
- **Option groups:** Group checkboxes/radios inside `.bb03-fieldset` with a clear `12px` gap before the next field.

## Voice & copy

- **Menu items:** Short action **verbs**, **Title Case**, maximum **12 characters** (`Open`, `Mark Opened`, `Compose`, `Search`, `Options`, `Close`) (p. 28).
- **Menu ordering (strict 6 categories):** Continuation → View Changing → Item Actions (New → Save → Delete) → Content Actions → Related Functions → Exit Actions (`Close` always last). Separate categories with 1px rules; never put a separator inside one category (pp. 28–29).
- **Dialogs:** Question dialogs must be phrased as a question (`Delete item?`, `Cancel compose?`). Avoid bare `Yes`/`No`; use concrete verb choices (`Save`, `Discard`, `Cancel`) that answer the question (pp. 26–27).
- **Errors:** Brief, direct, and tell the user what action corrects the problem — never blame the user (pp. 10, 30).
- **Capitalisation:** Title Case for menu items, view titles, and buttons; ALL CAPS in the status banner clock (`MON, MAY 12`); sentence case for body text and dialog questions.

## Interaction principles

- **Object-action workflow:** Focus/select a row in a List View first, then invoke the trackwheel Menu to act on it (p. 9).
- **Menu over button clutter:** Avoid scattering desktop buttons across every screen; put secondary actions in the top-right Trackwheel Menu (pp. 11, 16, 30).
- **One focus at a time:** Keep attention anchored to one highlighted black bar; never flash cursors or trigger distracting repaints (p. 10).
- **Instant prefix filtering:** Lists support `Find:` typing right in the title bar to narrow entries immediately (pp. 22, 33).
- **Forgiveness & Escape:** Confirm destructive or unsaved-edit actions with a royal-blue Question dialog; `Escape` always closes the menu/dialog or steps back (pp. 10–11, 16–17).

## Adapting to a modern website

- **Responsive:** On phones (`< 600px`) the `.bb03-screen` fills 100% width with zero outer chrome. On desktop (`≥ 600px`) it sits centered (`max-width: 780px`) with crisp 1px screen edges so the dense handheld rhythm stays tight and authentic.
- **Accessibility:** Every sampled 2003 colour pair exceeds WCAG AA (`#000` on `#FFF` = 21:1, `#FFF` on `#2949E7` = 6.1:1, `#000` on `#D6B618` = 10.6:1, `#2120BD` on `#EFEFFF` = 8.5:1). Keyboard navigation supports Tab, Arrow keys in menus/lists, `M` to open the Trackwheel Menu, and `Escape` to dismiss.
- **Reduced motion:** Classic BlackBerry had zero animations; transitions are omitted everywhere.

## Common mistakes

| Mistake | Fix |
|---|---|
| Making it a dark-mode site with cyan accent lines (confusing 2003 BlackBerry with 2015 BB10) | Use a crisp `#FFFFFF` LCD screen, `#000000` inverted rows, and `#2949E7` royal-blue menus/dialogs |
| Smooth modern sans-serif fonts (Inter, Roboto, Source Sans) | Use crisp un-antialiased pixel type (`Pixelify Sans` + `Silkscreen` for the clock banner) |
| Rounded cards, soft shadows, or glossy bevels | Sharp `0px` corners and `1px` hairlines only (the guide explicitly bans 3D graphics on p. 10) |
| Putting `Yes` / `No` buttons in a dialog or lining buttons horizontally | Stack verb choices vertically centered inside a `#2949E7` dialog (`Save` / `[Discard]` / `Cancel`) |
| Scattering buttons everywhere | Keep screens ultra-clean; put commands in the top-right royal-blue Trackwheel Menu with `#D6B618` gold highlight |
| Putting BlackBerry's trademarked logo or physical keyboard photo around the page | Build the authenticity from the actual 2003 OS UI, never hardware bezels or vendor marks |

## Legal

Paraphrase the guide; never paste RIM's text or reuse screenshots, logos, or the "envelope in motion" trademark. Pixelify Sans and Silkscreen are licensed under the SIL Open Font License. Describe results as "inspired by the BlackBerry Wireless Handheld (2003)" and never imply affiliation with or endorsement by BlackBerry Limited.
