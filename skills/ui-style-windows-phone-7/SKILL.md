---
name: ui-style-windows-phone-7
description: Use when styling, theming or branding a website/app to look like Windows Phone 7 "Metro" (Microsoft, 2010–2012), e.g. "Metro style", "Windows Phone look", "WP7 / Zune-style UI", "live tiles", "panorama or pivot layout", "giant lowercase headings on black", "retro Windows Phone look".
---

# Windows Phone 7 "Metro" (2010)

## Overview

Metro is the visual language of Windows Phone 7, written up in Microsoft's *UI Design and Interaction Guide for Windows Phone 7* (v2.0, July 2010). Its stated inspiration was airport and transit signage, and its motto was "content, not chrome". Pages are flat black (or white) with no gradients, bevels or rounded corners, and type does most of the design work. What makes it recognisable: **huge lowercase semilight headings that run off the edge of the screen**, **one user-chosen accent colour on solid square tiles**, **a strict left edge 24px in**, and **a bottom application bar of circular icon buttons with "•••"**.
Source: [WP7 UI Design and Interaction Guide 2.0 on aresluna.org](https://aresluna.org/ui-style-guides/Windows%20Mobile/UI%20Design%20and%20Interaction%20Guide%20for%20Windows%20Phone%207%20(2.0,%202010).pdf), with the [pre-release edition](https://aresluna.org/ui-style-guides/Windows%20Mobile/UI%20Design%20and%20Interaction%20Guide%20for%20Windows%20Phone%207%20Series%20(pre-release,%202010).pdf) for the toggle switch and tilt feedback.

## Setup

1. Copy `tokens.css` and `components.css` into the project **in their own folder** (e.g. `css/wp7/`). Every `ui-style-*` skill uses these same file names, so never put two skills' files side by side. `tokens.css` already imports Open Sans from Google Fonts.
2. Load `tokens.css` first, then `components.css`.
3. Put `class="wp"` on `<body>`. Set the theme and accent on `<html>`: no attribute (or `data-theme="dark"`) gives the dark theme, which is the default; `data-theme="light"` gives the light theme. `data-accent="blue"` (the default) or `magenta | purple | teal | lime | brown | pink | orange | red | green` picks the accent. The tokens set `color-scheme` for each theme, so native controls and scroll bars follow it.
4. For a brand colour that isn't one of the ten, set all four accent properties on `:root`: `--wp-accent` (the raw colour), `--wp-accent-on-dark` and `--wp-accent-on-light` (versions that reach 4.5:1 as text), and `--wp-accent-fill` (a version that white text passes on).
5. **Read `example.html` before building.** It shows every pattern below: panorama title, pivot nav, tiles, facts, price list, form, application bar, message box, toast, and the theme and accent scripts.

Files: `tokens.css` (all values as `--wp-*`), `components.css` (classes), `example.html` (a portfolio demo), `SOURCES.md` (which values the guide states and which were measured from its figures).

## Quick reference

| Token | Value | Note |
|---|---|---|
| Accents | blue `#1ba1e2` (default), magenta `#ff0097`, purple `#a200ff`, teal `#00aba9`, lime `#8cbf26`, brown `#996600`, pink `#e671b8`, orange `#f09609`, red `#e51400`, green `#339933` | stated |
| Backgrounds | dark `#000`, light `#fff` | stated (two themes); hex observed |
| Text dark / light | `#fff` + subtle `#bfbfbf` / `#000` + subtle `#595959` | observed / adapted |
| Inactive pivot header | `#666` dark, `#8c8c8c` light | observed |
| Chrome (app bar, menus, message box) | `#1f1f1f` dark, `#ddd` light | observed / approximated |
| Font | Segoe WP (not licensed for the web) → Segoe UI if installed, else Open Sans; semilight → 300 | stated / adapted |
| Type ramp | 186 panorama · 72 title/pivot · 43 list title · 32 menu · 25 button/field · 20 body/label · 22 ALL CAPS app title | observed px |
| Minimum text | 15 pt ≈ 20px | stated |
| Margins | 24px page edge, 12px gutter/tile gap | observed |
| Touch | ≥ 34px target (9 mm), ≥ 8px apart (2 mm) | stated |
| Controls | 48px tall, **3px** border, square corners | observed |
| Tile | 173 × 173px, 12px gap | stated / observed |
| Application bar | 72px tall, ≤ 4 circular 48px icon buttons, ≤ 5 menu items | stated |
| Check box / radio | 32px, filled light grey | observed |
| Slider / progress | 12px track `#333` / 4px line, accent fill | observed |

## Typography

- **Original:** Segoe WP, a humanist sans that comes in Regular, Semi-light, Semi-bold, Bold and Black. The guide calls type the main design element and asks apps to use other fonts sparingly. Big titles are set in **semilight**; the small app title is **semibold ALL CAPS**; body text is regular.
- **Roles (px measured on 480×800 screenshots):**
  - Panorama title ≈ 186px semilight. It runs off the right edge and its top sits tight against the screen, so it looks cropped. One per site.
  - Page title, pivot headers and panorama section titles: 72px semilight, lowercase.
  - App title: ≈ 22px semibold, ALL CAPS, above the page title.
  - List item titles: 43px semilight; the sub-line under them is 20px, subtle or accent.
  - App bar menu items: 32px. Button and text-box text: 25px in the original, set to 20px semibold here (see below).
  - Labels and body text: 20px, the guide's 15 pt minimum.
  - Icon text hints: ≈ 14px. They are the only text below the minimum.
- **Web choices:** body and button text are set at 20px. The 72px and 186px sizes use `clamp()` so they shrink on phones: 44px is the smallest title and 88px the smallest panorama. Headings get slightly tight tracking (−0.02em).
- **Web font:** never embed Segoe WP or Segoe UI. The stack is `"Segoe UI", "Selawik", "Open Sans", "Noto Sans", system-ui`: Windows visitors see their own Segoe UI, and everyone else gets Open Sans (OFL, loaded from Google Fonts at 300/400/600/700). Selawik is Microsoft's open-source (OFL) Segoe-metric fallback; self-host it if you want a closer match. Open Sans is a little wider and rounder than Segoe, so leave the big titles room to crop.

## Colour

| Role | Dark (default) | Light |
|---|---|---|
| Page | `#000` | `#fff` |
| Primary text | `#fff` | `#000` |
| Subtle text (labels, sub-lines, footer) | `#bfbfbf` | `#595959` |
| Inactive pivot header | `#666` (72px, so large-text AA) | `#8c8c8c` |
| Chrome (app bar, menu, message box) | `#1f1f1f` | `#ddd` |
| Field / check box fill | `#bfbfbf`, focus `#fff` | `#e6e6e6` with a 3px `#6b6b6b` border, focus `#fff` |
| Disabled | `#666` | `#999` |
| Accent as text | `--wp-accent-on-dark` | `--wp-accent-on-light` |
| Accent behind white text (tiles, toast) | `--wp-accent-fill` | same |

- **The accent is the only colour.** Use it for tiles, the toast, links, prices, slider and progress fills, the toggle fill and the focus ring. Everything else is black, white and grey.
- **Theme = background + accent** (2 × 10 = 20 combinations). The guide warns that app colours must work with all of them, and that big white areas drain OLED batteries. That is why dark is the default.
- **Choosing the accent:** pick the one preset closest to the brand (a bakery: brown or orange; a florist: pink or magenta; a clinic: teal or blue) and set it with `data-accent`; for an exact brand colour use the four custom properties from Setup. One accent for the whole site.
- **Which accents need the `-fill` variant** (white text on the colour): blue, magenta, teal, lime, pink, orange and green have a darkened `--wp-accent-fill` that differs from the swatch; lime, orange, blue, teal and pink fail badly without it. Purple, brown and red already pass with white, so their fill equals the swatch. Always put white text on `--wp-accent-fill`, never on `--wp-accent`.
- **Contrast deviations (deliberate):** some raw accents fail AA. White text reaches only 2.2–2.9:1 on lime, orange, blue, teal and pink. Purple, brown and red are under 4.5:1 on black. The presets keep the raw swatch for fills and rules, but tiles use `--wp-accent-fill`, a darkened version, so their white labels pass. Text uses the `-on-dark` / `-on-light` versions. Set `--wp-tile-bg: var(--wp-accent)` only on tiles whose text sits on the dark scrim.
- **No depth.** No shadows, gradients, bevels or glass. The one exception is a soft dark scrim at the bottom of image tiles so their titles stay readable, a web addition.

## Layout & spacing

- **Left edge:** everything starts 24px from the left, and full-width controls end 24px from the right (x = 24…456 on a 480px screen). Keep text ragged-right and left-aligned. Never centre headings or forms.
- **Rhythm:** 12px gutter (tile gaps, button gaps). Controls are 48px tall and sit in roughly 72px slots once you add a label above. Leave 24–48px between groups and about 48px above each section title.
- **Touch:** targets at least 34px square and at least 8px apart. They can shrink to 26px in exceptional cases. Use larger targets near the screen edge and for destructive actions. The visible element must cover at least 60% of its target.
- **Panorama layout on the web:** a giant title clipped by the right edge, pivot headers beneath it as navigation, then sections stacked vertically, each under its own 72px lowercase title. On wide screens, put related sections side by side (about | facts) and let the title keep bleeding off the edge.
- **Panorama title budget:** only the *tail* of the title may be cropped. The key word(s) (the name people must read) have to end within the **first ~60% of the viewport width**. At the default size (`clamp(88px, 20vw, 186px)`, ≈ 0.5em per lowercase character) that allows about:

  | Viewport | Title size | Key-word budget |
  |---|---|---|
  | 375px | 88px | **4–5 characters** |
  | 768px | ≈ 154px | **5–6 characters** |
  | 1280px | 186px | **8 characters** |
  | 1920px | 186px | **12 characters** |

  Put the key word first ("rye & butter, bakery": "rye" fits everywhere). If the key word is longer than the 375px budget, add `.wp-panorama__title--fit` and `style="--wp-key-chars:N"` (N = characters in the key word): the size then shrinks with `clamp()` so those N characters end by 60% of the width (never below 44px, never above 186px); the rest still bleeds off the edge.
- **Width:** let content run left-aligned with a max width of about 1180px, and leave empty space on the right. Metro is asymmetric.
- **Tiles:** square, 173px nominal, 12px gaps, in a grid that fills its row. That gives two columns at 375px and three or more on desktop. A double-width tile spans two columns.

## Components

All classes are in `components.css` and need `class="wp"` on `<body>`.

**Title bar:** Metro has no window title bar. The **app title** (small caps), **page title** or **panorama title**, and **pivot headers** take its place. The menu bar's job goes to the **application bar** at the bottom plus the pivot. The status bar (clock, signal) belongs to the OS, so don't imitate it on a website.

| Component | Look | States | Class |
|---|---|---|---|
| App title | 22px semibold ALL CAPS | — | `.wp-apptitle` |
| Page / section title | 72px semilight lowercase | — | `.wp-pagetitle`, `.wp-section-title` |
| Panorama title | ≈186px semilight, nowrap, clipped on the right | — | `.wp-panorama`, `__title` |
| Pivot headers (nav) | row of 72px lowercase words; current = foreground, rest = grey; scrolls sideways | hover (web only) lightens; pressed = foreground | `.wp-pivot`, `__list`, `__item` + `aria-current` |
| Panel | none: Metro has no boxes. Group with space and a title instead; `--wp-chrome` only for menus and message boxes | — | — |
| Button | transparent, **3px foreground border**, square, 48px tall, short lowercase verb | pressed = solid foreground fill, inverted text; disabled = `#666` border and text; hover (web) 12% wash; focus = 3px accent outline | `.wp-btn` |
| Default button | there isn't one. The positive action goes **first (left)** | — | `.wp-btn` placed first |
| Button row | **left-aligned**, 12px gaps; `--fill` makes buttons equal width (message boxes) | — | `.wp-btnrow`, `--fill` |
| Text field (+ date/time) | filled light-grey box, black text, square; date/time/datetime-local get it without a class | focus = white box (+ accent ring); disabled = outline only; invalid = red border | `.wp-field` |
| Label / hint | 20px subtle text above / below the field | — | `.wp-label`, `.wp-hint` |
| Select → list picker | looks like a text box showing the value; small chevron (web addition) | as text field | `.wp-select` |
| Check box | 32px light-grey square, black tick | pressed = white; disabled = `#666` outline | `.wp-check` in `.wp-option` |
| Radio | 32px light-grey circle, black dot | pressed = white; disabled = outline | `.wp-radio` in `.wp-option` |
| Toggle switch | subtle label, then a big "On"/"Off" (32px) on the left; on the right an outlined rectangle with an accent fill and a solid thumb | focus ring; disabled grey | `.wp-toggle`, `__text`, `__state`, `__input`, `__switch` |
| Slider | 12px `#333` track, accent fill, slim block thumb (web addition) | — | `.wp-slider` (set `--wp-value: N%`) |
| Progress | 4px accent line; indeterminate = travelling accent dots | — | `.wp-progress` |
| Menu | the app bar menu: lowercase 32px items on chrome, max 5, 14–20 characters | pressed = accent | `.wp-appbar__menu`, `.wp-appbar__menuitem` |
| Application bar | fixed bottom, 72px, chrome colour, ≤ 4 centred **circular** 48px icon buttons (3px ring), "•••" top right | "•••" opens text hints + menu; pressed circle fills with foreground; disabled grey | `.wp-appbar`, `__row`, `__btn`, `__icon`, `__hint`, `__more`, `__menu`, `--labels`; `.wp-appbar-spacer` |
| List | big semilight title (43px) + 20px subtle or accent sub-line; no dividers, 24px gaps | pressed title = accent | `.wp-list`, `__item`, `__title`, `__sub`, `__sub--accent` |
| Tiles | flat square accent blocks; white title bottom-left, optional live count top-right, optional art | tilt on press; focus ring | `.wp-tiles`, `.wp-tile`, `--wide`, `__art`, `__count`, `__title` |
| Dialog → message box | full-width chrome panel dropping from the top; 32px semibold title (a question), 20px body, equal buttons, OK first | `::backdrop` scrim | `.wp-dialog`, `__title`, `__body` + `.wp-btnrow--fill` |
| Toast | opaque accent bar across the top: bold title + normal text | auto-hides | `.wp-dialog--inline` | `<dialog open class="wp-dialog wp-dialog--inline">…</dialog>` (static, in-flow message box for docs) |
| `.wp-toast` |
| Hyperlink | accent text, underlined; only for navigation | pressed = foreground | `.wp-link` (bare `<a>` inside `.wp` gets it) |
| Scrollbar | thin grey indicator, no track or arrows | — | automatic under `.wp` |
| Icons | single-colour line glyphs inside a circle, white on dark / black on light | — | `.wp-icon` / `.wp-appbar__icon` |
| Mobile navigation | pivot headers scroll sideways; the app bar holds up to 4 actions and its menu holds up to 5 links | — | `.wp-pivot`, `.wp-appbar` |
| Touch feedback | **tilt**: a pressed item tips back a few degrees and shrinks slightly | off with reduced motion | `.wp-tilt` (tiles and buttons have it built in) |
| Page transition | **turnstile**: content swings in around its left edge, staggered | off with reduced motion | `.wp-turnstile` + `style="--i:N"` |

**Pivot as site navigation:** in the phone OS a pivot switched between views of one list. On a website, the pivot headers under the panorama title **are acceptable as the main section navigation** (anchor links to the sections of a one-page site, or links to sibling pages), with `aria-current` on the section in view. Keep them to 3–6 short lowercase words; don't nest a second pivot.

**Heading rule (one rule, no exceptions):** the big lowercase title (panorama or page title) is the page's only `<h1>`. The small ALL CAPS app title above it is decoration, so it is a `<p class="wp-apptitle">` and never a heading. Pivot headers are navigation links, not headings. Each section's 72px title is an `<h2>`.

**Labels:** every field has a visible `.wp-label` above it. A placeholder may only show an example value.

**Application bar on the web:** keep it for 2–4 global actions (top, contact, theme…), each a circle with a simple line glyph and an `aria-label`. Text hints stay hidden until "•••" is pressed, as in the original. Add `.wp-appbar--labels` to show them all the time. Put `.wp-appbar-spacer` at the end of `<main>` so the fixed bar never covers content. Never put text-only buttons in the bar; text belongs in the menu.

### Markup cheatsheet (the full public API)

Every `wp-*` class used in `example.html`, with minimal markup. Unprefixed classes in the example are page layout only.

| Class | Minimal markup |
|---|---|
| `.wp` | `<body class="wp">` (on `<html>`: `data-theme="light"`, `data-accent="teal"`) |
| `.wp-skip`, `.wp-sr` | `<a class="wp-skip" href="#main">Skip to content</a>` / `<p class="wp-sr" aria-live="polite"></p>` |
| `.wp-apptitle` | `<p class="wp-apptitle">Jane Doe Studio</p>` |
| `.wp-panorama`, `__title`, `--fit` | `<div class="wp-panorama"><h1 class="wp-panorama__title">jane doe, illustrator</h1></div>`; long key word: `<h1 class="wp-panorama__title wp-panorama__title--fit" style="--wp-key-chars:8">jane doe, illustrator</h1>` |
| `.wp-hero`, `__lede` | `<div class="wp-hero"><p class="wp-hero__lede">…</p><div><h2 class="wp-section-title">hours</h2><dl class="wp-kv">…</dl></div></div>` (directly after the pivot) |
| `.wp-address` | `<address class="wp-address">Main Street 1<br>1234 AB Town<br><a href="tel:+31101234567">010 123 4567</a></address>` |
| `.wp-form`, `.wp-required`, `.wp-error` | `<form class="wp-form"><div><label class="wp-label" for="n">Name<span class="wp-required" aria-hidden="true">*</span></label><input class="wp-field" id="n" required aria-describedby="n-err"><p class="wp-error" id="n-err" hidden>Add your name so we can reply.</p></div></form>` |
| `.wp-pagetitle` | `<h1 class="wp-pagetitle">settings</h1>` (instead of a panorama on inner pages) |
| `.wp-pivot`, `__list`, `__item` | `<nav class="wp-pivot" aria-label="Sections"><ul class="wp-pivot__list"><li><a class="wp-pivot__item" href="#work" aria-current="true">work</a></li></ul></nav>` |
| `.wp-section-title` | `<h2 class="wp-section-title">work</h2>` |
| `.wp-text-xl/-large/-medium/-normal`, `.wp-subtle`, `.wp-accent`, `.wp-caps` | `<p class="wp-text-large wp-subtle">…</p>` |
| `.wp-tiles`, `.wp-tile`, `--wide`, `__art`, `__count`, `__title` | `<ul class="wp-tiles"><li><a class="wp-tile" href="#"><span class="wp-tile__count">12</span><span class="wp-tile__title">Night Garden<small>Posters</small></span></a></li></ul>` |
| `.wp-turnstile` | `<li class="wp-turnstile" style="--i:2">…</li>` |
| `.wp-tilt` | `<a class="wp-tilt" href="#">…</a>` (tiles and buttons already tilt) |
| `.wp-kv` | `<dl class="wp-kv"><div><dt>Based in</dt><dd>Rotterdam</dd></div></dl>` |
| `.wp-pricelist`, `__name`, `__price`, `__desc` | `<ul class="wp-pricelist"><li><h3 class="wp-pricelist__name">spot illustration</h3><span class="wp-pricelist__price">from €250</span><p class="wp-pricelist__desc">One small drawing</p></li></ul>` |
| `.wp-list`, `__item`, `__title`, `__sub`, `__sub--accent` | `<ul class="wp-list"><li><a class="wp-list__item" href="#"><span class="wp-list__title">field notes</span><span class="wp-list__sub">Book cover</span></a></li></ul>` (current item: `aria-current="true"` turns its title accent) |
| `.wp-label`, `.wp-field`, `.wp-hint` | `<label class="wp-label" for="e">Email</label><input class="wp-field" id="e" type="email"><p class="wp-hint">We reply within a day</p>` |
| `.wp-select` | `<select class="wp-select" id="k"><option>Editorial</option></select>` |
| `.wp-listpicker`, `__item` | `<ul class="wp-listpicker" role="listbox"><li class="wp-listpicker__item" role="option" aria-selected="true">editorial</li></ul>` (the expanded list picker, drawn in place of the closed box) |
| date / time | `<input class="wp-field" type="date" id="d">` |
| `.wp-fieldset`, `.wp-option`, `.wp-radio`, `.wp-check` | `<fieldset class="wp-fieldset"><legend class="wp-label">Format</legend><label class="wp-option"><input class="wp-radio" type="radio" name="f"> Print</label></fieldset>` (mixed state, a solid square: set `.indeterminate = true`, or add `.wp-check--mixed` for a static one) |
| `.wp-toggle`, `__text`, `__state`, `__input`, `__switch` | `<label class="wp-toggle"><span class="wp-toggle__text"><span class="wp-label">Rush job</span><span class="wp-toggle__state" aria-hidden="true"></span></span><input class="wp-toggle__input" type="checkbox" role="switch"><span class="wp-toggle__switch" aria-hidden="true"></span></label>` |
| `.wp-slider` | `<input class="wp-slider" type="range" style="--wp-value:26%">` (update `--wp-value` on input) |
| `.wp-progress` | `<progress class="wp-progress" max="100" value="40"></progress>` (omit `value` for dots) |
| `.wp-btn--pressed` | `<button class="wp-btn wp-btn--pressed">send</button>` (static pressed look for docs; live pressing uses `:active`) |
| `.wp-btn`, `.wp-btnrow`, `--fill` | `<div class="wp-btnrow"><button class="wp-btn">send</button><button class="wp-btn" type="reset">clear</button></div>` (left-aligned) |
| `.wp-link` | `<a class="wp-link" href="#rates">see rates</a>` |
| `.wp-appbar`, `__row`, `__btn`, `__icon`, `__hint`, `__more`, `__menu`, `__menuitem`, `--labels` | `<div class="wp-appbar" role="region" aria-label="Application bar"><div class="wp-appbar__row"><a class="wp-appbar__btn" href="#contact" aria-label="Contact"><span class="wp-appbar__icon"><svg…/></span><span class="wp-appbar__hint" aria-hidden="true">contact</span></a><button class="wp-appbar__more" aria-expanded="false" aria-label="More">•••</button></div><ul class="wp-appbar__menu"><li><a class="wp-appbar__menuitem" href="#rates">rates</a></li></ul></div>` (toggle `data-open` on `.wp-appbar`) |
| `.wp-appbar--inline` | `<div class="wp-appbar wp-appbar--inline" data-open>…</div>` (in-flow bar for docs; disabled menu item: `<button class="wp-appbar__menuitem" disabled>`) |
| `.wp-appbar-spacer` | `<div class="wp-appbar-spacer" aria-hidden="true"></div>` (last child of `<main>`) |
| `.wp-dialog`, `__title`, `__body` | `<dialog class="wp-dialog" aria-labelledby="t"><h2 class="wp-dialog__title" id="t">Send your message?</h2><p class="wp-dialog__body">…</p><form method="dialog" class="wp-btnrow wp-btnrow--fill"><button class="wp-btn" value="ok">send</button><button class="wp-btn" value="cancel">cancel</button></form></dialog>` |
| `.wp-toast` | `<div class="wp-toast" role="status" hidden><strong>Message sent</strong> Jane will be in touch.</div>` |
| `.wp-icon` | `<svg class="wp-icon" viewBox="0 0 26 26">…</svg>` |

### Content patterns

- **Key–value rows** (opening hours, specs, facts): `.wp-kv`. The key is a small subtle label, and the value sits under it in 32px semilight, laid out in an auto-filling grid. This copies how the OS shows a setting name above its value. Write times and dates in ALL CAPS ("MAR 2027", "9 AM").
- **Price list:** `.wp-pricelist`. The name is lowercase at 32px semilight, the price sits right-aligned **at the same 32px** in the accent text colour, and the description goes below in 20px subtle text. Never put the price in caption-size text.
- **Hero / site header:** the panorama title is the `<h1>` (with the ALL CAPS app title above as a `<p>`), the pivot directly under it. Then `.wp-hero`: a 25px semilight lede on the left and, from 900px, a facts column on the right with its own lowercase `<h2 class="wp-section-title">` ("hours") over a `.wp-kv`. Below 900px the facts follow the lede immediately, before any other section.
- **Times in facts:** write times, ranges and closed days in ALL CAPS: "7 AM – 6 PM", "8 AM – 1 PM", "CLOSED", "MAR 2027". Day names in the key stay sentence case ("Monday", "Sat & Sun"). 24-hour times ("07:00–18:00") have no letters, so nothing to capitalise.
- **Address / contact block:** a section titled "visit" or "find us" (`<h2 class="wp-section-title">`) holding `<address class="wp-address">`: 20px lines for street, town, then phone and email as `tel:`/`mailto:` links in the accent colour that show the full number and address as text. Not only in the footer and not only behind an app-bar icon.
- **Required fields and errors:** `<span class="wp-required" aria-hidden="true">*</span>` (accent colour) after the label text, `required` on the control (that is announced already; `aria-required="true"` only for custom widgets), and a one-line note above the form ("* required", sentence case). Inline error: `.wp-error` under the field, 20px in `--wp-error-text` (red, AA in both themes), linked with `aria-describedby`; `aria-invalid="true"` turns the field's 3px border red. Friendly wording that says what to add.
- **Form spacing and option groups:** wrap forms in `.wp-form` (24px between fields). Radios and check boxes go in a `.wp-fieldset`; outside `.wp-form`, a fieldset or run of `.wp-option` rows still gets 24px before the next field.
- **Footer:** no bar or box. Just a few lines of 20px subtle text, left-aligned, with plenty of space above.

## Voice & copy

- Personal and human. No "computerese" (jargon, error codes, phrasing that assumes technical knowledge). Friendly, light and empathetic, like a friend explaining something. "Sync your phone", not "Synchronize the phone device".
- Errors say what's wrong and how to fix it, with no blame: "Some info is missing. Add your name so Jane can reply."
- **Capitalisation (scope is explicit):**
  - *lowercase:* page, panorama and section titles, pivot headers, list titles and list items, **button labels** and other command words, app bar menu items and hints, search placeholder text, and links in the middle of a sentence.
  - *Sentence case:* check box, radio and toggle labels, form labels, progress text, status and notification text, and body paragraphs.
  - *ALL CAPS:* the app title, dates and times, AM/PM, time ranges and the word "CLOSED" when it stands in for opening times.
  - *Form selects:* `<option>` text is a list item, so **lowercase** ("collect in store", "book cover"); proper names keep their capitals.
  - Proper names inside running text keep their capitals. In a lowercase title, lowercase them too ("jane doe").
- **Buttons:** at most two words, normally a verb ("send", "save draft"). In dialogs, the positive button comes **first (left)** and cancel comes **right**. Any action that overwrites or deletes data needs a cancel option.
- **Ellipsis rule:** an ellipsis appears only in progress text for an ongoing action ("Sending..."). Never use one in headings, button labels, menu items or links, even when a command opens a dialog.
- **Punctuation:** no colon after field labels or group headings, and no full stop on check box or option labels. End punctuation goes only in instructional sentences. A question mark is fine in a message-box title. `&` is fine in menus and settings ("Date & time").
- Settings take effect immediately. Don't add "OK/Done" confirmation steps for preferences.

## Interaction principles

- **Content, not chrome:** strip borders, boxes and decoration. Let type, space and the content (photos, names, numbers) carry the page.
- **Respond instantly:** show a reaction when the finger goes down (tilt or invert) and act when it lifts. Feedback should happen during the gesture, not after it.
- **One accent, chosen by the person:** design every screen so it still works when the accent changes, and test all ten in both themes.
- **Less is more:** at most 4 app bar actions and 5 menu items. Don't fill slots just because they exist. Actions that are hard to draw as an icon belong in the menu.
- **Pivot for views of the same kind of data** (filters, sections), never for step-by-step tasks, and never one pivot inside another. On a website, using the pivot headers as section navigation is fine (see Components).
- **Panorama as a magazine cover:** one large title, short sections that lead to detail pages, thumbnails cropped to an identifiable subject.
- **Links navigate, buttons act.** Keep links apart so they're easy to hit. If a link can't ever be enabled, hide it instead of disabling it.
- **Motion with meaning:** tiles and pages flip or turnstile in and out from the left edge. Panorama layers move at different speeds. Keep it fast and sparing.

## Adapting to a modern website

- **Responsive:** 24px side margins at every width (an exception to the usual 16px gutter, because the 24px edge defines the style). At 375px the panorama title shrinks to about 88px and is still clipped; pivot headers scroll sideways; tiles go two across. From about 900px, related sections sit side by side and tiles go three across. The fixed app bar works at every width.
- **Themes:** dark is the default; put `data-theme="light"` on `<html>` (or any subtree) to switch. To follow the OS, map `@media (prefers-color-scheme: light)` to the light values for `:root:not([data-theme])`.
- **Focus (web addition):** WP7 controls had no visible focus state. Here every focusable element gets a square 3px outline in `--wp-accent-text`, offset by 2px. Never remove it.
- **Hover (web addition):** the original was touch-only. Hover is limited to a 12% foreground wash on buttons and a lighter grey on pivot headers, and only on `(hover: hover)` devices. Never use a full fill on hover, because that means "pressed".
- **Contrast:** use the AA-safe accent tokens for text and tile fills (see Colour). Grey inactive pivot headers pass only because they're 72px, so don't use `--wp-inactive` for normal-size text. The light theme's subtle grey, field borders and app bar are darkened or approximated.
- **Motion:** tilt (about 5° and a 0.97 scale, 100ms) and turnstile (350ms, staggered by 60ms) are subtle CSS versions of the OS animations. `prefers-reduced-motion: reduce` turns off tilt, turnstile, the message-box drop and the progress dots.
- **Semantics:** real `<button>`, `<a>`, `<input type="checkbox" role="switch">`, `<dialog>`, `<progress>`, `<dl>`; labelled fields; `aria-current` on the active pivot header; `aria-label` on circle icon buttons; `aria-expanded` on "•••".
- **How much:** a whole site works well for portfolios, events and personal pages. For a lighter touch, use only the 72px lowercase section titles, the 24px left edge, one accent, square accent tiles and 3px-bordered buttons.

## Common mistakes

| Mistake | Fix |
|---|---|
| Windows 8/10 "Modern UI" instead of WP7: multi-colour tile walls, coloured title bars, hamburger menus, Fluent acrylic | One accent for every tile; black or white page; pivot + app bar for navigation |
| Giant title where the business name is cut off on phones | Key word first and within the 60% budget; otherwise `.wp-panorama__title--fit` with `--wp-key-chars` |
| Title Case or ALL CAPS page headings | lowercase, semilight, 72px; ALL CAPS only for the tiny app title, dates and times |
| Bold or regular weight for big titles | Light 300 (semilight); size does the work |
| Centred hero text | Everything aligns to the 24px left edge, and the big title bleeds off the right |
| Rounded corners, shadows, gradients, cards | Square, flat, no elevation. Group with space, not boxes |
| 1px or 2px button borders, filled primary buttons | 3px foreground border, transparent at rest, solid only while pressed |
| OK on the right (Windows desktop habit) | Positive action first (left), cancel on the right |
| White text on raw lime, orange or blue tiles | Use `--wp-accent-fill` (default) or put text on the bottom scrim |
| Many accent colours as a palette | One accent at a time; it may change, so never depend on a specific hue |
| Text-only buttons in the app bar, or 5+ icons | ≤ 4 circular icon buttons, text actions in the ≤ 5-item menu |
| Ellipsis on "contact…" or menu items | Ellipsis only in progress text ("Sending...") |
| Imitating the phone: status bar clock, hardware buttons, device frame | It's a website wearing the style. No emulator chrome |
| Emoji or multi-colour icons, Windows flag, Microsoft logos | Single-colour line glyphs in a circle; your own mark |
| Loading Segoe WP/Segoe UI web fonts from random hosts | Local Segoe UI only if installed; Open Sans/Selawik for everyone else |
| Removing focus outlines because "WP7 had none" | Keep the 3px accent ring (web adaptation) |

## Legal

Paraphrase the guide; don't paste its text or reuse its figures. Don't use Microsoft or Windows logos, the Windows flag, the original app bar icon set, or Segoe WP/Segoe UI font files. Open Sans and Selawik are OFL. Accent hex values and measurements are facts, so they're fine to use. Describe the result as "inspired by Windows Phone 7 (2010)" and never imply affiliation with or endorsement by Microsoft. Windows Phone and Segoe are trademarks of Microsoft Corporation.
