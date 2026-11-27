---
name: ui-style-android-holo
description: Use when styling, theming or branding a website/app to look like Android Holo (Android Design guide, Ice Cream Sandwich / Jelly Bean, 2012) — e.g. "Holo", "Holo Dark", "Holo Light", "ICS look", "Jelly Bean style", "#33b5e5 blue", "retro Android look", "2012 Android tablet UI".
---

# Android Holo (2012)

## Overview

Holo is the visual language Google published in *Android Design* (2012) for Ice Cream Sandwich and Jelly Bean. It is dark-first, flat-ish and very square: near-black surfaces with a faint blue-grey gradient, Roboto everywhere, and a single electric cyan accent (`#33b5e5`) that lights up whatever you touch. Recognisable traits: **the blue glow on press/focus**, **underline-only text fields with tiny raised end ticks**, **ALL-CAPS section headers sitting on a rule**, and **a 48dp-tall action bar with tab bars that have a thick blue indicator under the active tab**.
Source: [Android Design (2012) mirror on aresluna.org](https://aresluna.org/ui-style-guides/Android/Android%20Design%20(2012)/design/index.html).

## Setup

1. Copy `tokens.css` and `components.css` into the project **in their own folder** (e.g. `css/android-holo/`). The three `ui-style-*` skills use the same file names, so never put them side by side. `tokens.css` already imports Roboto from Google Fonts.
2. Load `tokens.css`, then `components.css`.
3. Put `class="holo"` on `<body>`. Choose the theme on `<html>`: nothing (or `data-theme="dark"`) = Holo Dark, `data-theme="light"` = Holo Light, `data-theme="light" data-actionbar="dark"` = Light with a dark action bar. The tokens set `color-scheme: dark` / `light` per theme, so native pickers, date inputs and scroll bars follow.
4. **Read `example.html` before building.** It shows the markup for every pattern below (action bar + stacked tabs, labelled form, price list, dialog, toast, theme toggle script).

Files: `tokens.css` (all values as `--holo-*`), `components.css` (classes), `example.html` (portfolio demo), `SOURCES.md` (stated vs observed per value).

## Quick reference

| Token | Value | Note |
|---|---|---|
| Accent | `#33b5e5` (`--holo-blue`), dark shade `#0099cc` | stated palette |
| Other swatches | purple `#aa66cc`/`#9933cc`, green `#99cc00`/`#669900`, orange `#ffbb33`/`#ff8800`, red `#ff4444`/`#cc0000` | stated |
| Dark bg | `#050607 → #1e2328` vertical gradient | observed |
| Dark surfaces | dialog `#282828`, raised `#333`, action bar `#222`, tab bar `#303030` | observed |
| Light bg | `#f3f3f3`, action bar `#e0e0e0→#d2d2d2`, tab bar `#ebebeb` | observed |
| Text dark / light | `#fff` + `#bebebe` / `#222` + `#666` | observed (light secondary darkened) |
| Font | Roboto 400/700 (+300 for display) | stated |
| Type scale | 12 / 14 / 18 / 22 px (Micro/Small/Medium/Large) | stated |
| Rhythm | 48px touch unit, 8px gap, 16px screen margin | stated |
| Action bar / form row | 48px | stated |
| Icons | action bar 32px (24 optical), small 16px (12 optical), stroke ≥ 2px | stated |
| Radius | 2px (buttons, toasts); everything else square | observed |
| Rules | tab indicator 6px, dialog title 2px blue, section header 2px, field 1px→2px | observed |
| States | pressed = accent fill; focused = 50% of pressed (+2px border); disabled = 30% | stated |

## Typography

- **Original:** Roboto, introduced with Ice Cream Sandwich; the guide names regular, bold, italic and bold italic. Its specimen also shows Thin, Light and Condensed cuts in the accent blue — the big, thin, blue headline is a Holo signature.
- **Scale (only four sizes):** Micro 12px, Small 14px, Medium 18px, Large 22px. The guide warns against using many sizes on one screen.
- **Roles:** action-bar title 18 regular; action-bar subtitle 14 secondary; tab labels 12 **bold ALL CAPS**; section headers 14 **bold ALL CAPS** in a tertiary grey; list primary 18, list secondary 14; dialog title 22 in accent; buttons 18 (default) / 14 (small); dialog-bar buttons 14.
- **Web additions:** `--holo-text-body: 16px` for paragraphs, and `.holo-display` (Roboto **Light** 300, up to 66px, accent colour) for one hero line per page. Use Light, not Thin — Thin fails contrast in practice.
- **Web font:** Roboto and Roboto Condensed from Google Fonts (Apache 2.0 / OFL), already imported in `tokens.css`. The current Roboto is a 2014+ redraw: rounder, less "mechanical" than the 2012 cut (which had squarer bowls and tighter spacing). It is the closest licensed match; don't hunt for old binaries. Fallback stack: `"Helvetica Neue", Arial, system-ui, sans-serif`.

## Colour

Roles (tokens switch with `data-theme`):

| Role | Holo Dark (default) | Holo Light |
|---|---|---|
| Page | `--holo-bg` + `--holo-bg-image` gradient | `#f3f3f3`, no gradient |
| Surface (dialog, menu) | `#282828` / `#333` | `#fff` |
| Action bar | `#222` + faint diagonal grain + thin blue under-rule | `#e0e0e0→#d2d2d2` gradient + soft 3px shadow |
| Text primary/secondary/tertiary | `#fff` / `#bebebe` / `#8a8a8a` | `#222` / `#666` / `#6b6b6b` |
| Dividers | `rgba(255,255,255,.1)` | `rgba(0,0,0,.1)` |
| Accent as *fill/line* | `#33b5e5` | `#33b5e5` |
| Accent as *text* | `#33b5e5` (7:1) | `#0072a0` (`--holo-accent-text`) |
| Focus ring | `#33b5e5` | `#0077a3` |
| Disabled | 30% opacity | 30% opacity |

- Blue is the standard accent; each swatch has a darker partner for complements (e.g. tab indicator uses `#0099cc`). Use colour for emphasis only; the guide reminds that red/green pairs fail colour-blind users.
- There are **no bevels**. Depth is a single 1px highlight on top and 1px shadow below buttons, and a short soft shadow under the action bar and dialogs.
- Third system theme: Holo Light **with a dark action bar** — set `data-theme="light" data-actionbar="dark"` on `<html>`.
- **Choosing a theme** (pick by content and brand mood, not habit): **Dark** for media, galleries, portfolios, music/video, tech or night-time products, where images should glow. **Light** for warm, everyday or retail content (bakeries, shops, menus, booking), long reading and print-like information. Light with dark action bar when you want light content but a strong, app-like header.
- Grid-list labels sit on a semi-transparent black panel so content "shines through" (`--holo-label-panel`).

## Layout & spacing

- **48px rhythm:** every touchable thing is at least 48×48 (≈9mm on a device). Form rows and single-line list items are 48px tall; buttons have a 40px visible body inside a 48px slot.
- **8px between elements**, **16px from the screen edge** (`--holo-margin`).
- **Size buckets:** handset < 600px ≤ tablet. Use 600px as the main breakpoint.
- **Action bar capacity** (by width): <360 → 2 actions, 360–499 → 3, 500–599 → 4, ≥600 → 5; action buttons take at most half the bar. Everything else goes in the overflow menu.
- **Forms (from the metrics figure):** a section header with a rule, then 48px rows of underline fields; a field and its spinner share a row (≈2:1); 8px gaps; the send button aligns right with the field column.
- Grids: tiles touch with ~2px gutters; cut off the last row/column so the scroll direction is obvious.

## Components

All in `components.css`; put `class="holo"` on `<body>`.

| Component | Look | States | Class |
|---|---|---|---|
| Panel | flat `--holo-surface`, short shadow, square | — | `.holo-surface` |
| Title bar → **action bar** | 48px, app icon (optional Up caret `‹`) + 18px title (+14px subtitle), actions right, overflow `⋮` last | pressed = blue fill | `.holo-actionbar`, `__home`, `__up`, `__icon`, `__title`, `__subtitle`, `__spacer`, `__actions`; `.holo-action` |
| Button | 2px radius grey slab, 1px top highlight | hover (web only) faint blue; pressed = `#33b5e5` + 4px pale halo, dark text; focus = 50% blue + 2px ring; disabled 30% | `.holo-btn`, `--small` (32px, 14px text) |
| Default button | Holo has **no default-button styling**. Emphasis comes from position (affirmative on the right) | — | use `.holo-btn` on the right |
| Borderless button | text/icon only | same states, no fill at rest | `.holo-btn--borderless` |
| Button row | right-aligned, 8px gaps; secondary left, primary right | — | `.holo-actions` |
| Dialog button bar | full-width, 48px, divided by 1px rules | pressed fill | `.holo-btnbar` |
| Text field | no box: 1px underline with ~6px end ticks | focus = 2px blue underline; invalid = red; disabled 30% | `.holo-field` (input/textarea) |
| Field label / hint | 14px secondary label above the field, inset 8px; helper or error text below | — | `.holo-label`, `.holo-hint`, `.holo-fieldset` |
| Select → **spinner** | underline + small filled triangle in the bottom-right corner | focus 50% fill; pressed blue | `.holo-select` |
| Checkbox | thin square box; **blue tick that breaks out past the top-right corner** | focus tint; pressed blue fill; disabled 30% | `.holo-check` |
| Radio | thin ring; blue centre dot | focus/pressed halo | `.holo-radio` |
| On/off switch | rectangular track; half-width thumb carrying "OFF" (grey) or "ON" (blue) | focus ring | `.holo-switch` (+`--row`), `__track` |
| Seek bar | 3px track, blue fill, small blue dot with translucent halo | pressed: hollow thumb + big halo | `.holo-seek` (set `--holo-seek: N%`) |
| Progress | 4px bar, blue on grey; indeterminate = moving blue stripes | — | `.holo-progress` |
| Menu / popup | flat raised list, 48px rows, 1px dividers, no radius | focus tint, pressed/checked blue | `.holo-menu`, `.holo-menu__item`, `.holo-overflow` |
| Tabs | 48px bar, equal-width tabs, 12px bold caps, inset 1px dividers, **6px blue bar under the active tab** | pressed blue; focus tint | `.holo-tabs`, `.holo-tab`, `--scroll` |
| List | 48px rows, 1px dividers, primary 18 + secondary 14, meta right | pressed blue | `.holo-list`, `__item`, `__primary`, `__secondary`, `__meta` |
| Section header | 14px bold caps, tertiary grey, 2px rule beneath | — | `.holo-section-header` |
| Grid list | image tiles, label panel at the bottom | focus/pressed blue overlay | `.holo-grid`, `__item`, `__label` |
| Dialog | `#282828`/white, optional 22px blue title over a 2px blue rule, body, button bar | `::backdrop` scrim | `.holo-dialog`, `__title`, `__body` |
| Toast | small dark 2px-radius pill near the bottom, auto-hides | — | `.holo-dialog--inline` | `<dialog open class="holo-dialog holo-dialog--inline">…</dialog>` (static, in-flow dialog for docs) |
| `.holo-toast` |
| Scrollbar | thin translucent indicator, no track/arrows | — | automatic under `.holo` |
| Icons | flat pictograms, 24px optical in a 32px box; dark theme white @80%, light theme `#333` @60%, disabled 30% | — | `.holo-icon`, `--small` |

There is no desktop menu bar in Holo; on a website the action bar *is* the menu bar (nav links as `.holo-action` with `aria-current` showing the indicator, inside `.holo-actionbar__nav`), and on narrow screens the same links move into a **stacked tab bar** below it (`.holo-stacked-tabs`). Both are switched at 600px by `components.css`.

**Primary vs secondary actions:** the primary action is a filled `.holo-btn`; secondary actions next to it are `.holo-btn--borderless`. One primary per group, on the right (Clear/Cancel left, Send right). In a dialog's `.holo-btnbar` both buttons are plain bar buttons and position alone carries the emphasis.

**Labels:** placeholders are not labels. Every field gets a visible `.holo-label` above it (or a `<legend class="holo-label">` for a group); placeholders may only add an example ("you@example.com").

**Date and time inputs:** native `<input type="date|time|datetime-local">` inside `.holo` get the underline-field look automatically (with or without `.holo-field`); the picker follows the theme's `color-scheme`.

### Markup cheatsheet (the full public API)

Every `holo-*` class used in `example.html`, with minimal markup. Unprefixed classes there are page layout only.

| Class | Minimal markup |
|---|---|
| `.holo` | `<body class="holo">` (theme via `data-theme` on `<html>`) |
| `.holo-skip`, `.holo-visually-hidden` | `<a class="holo-skip" href="#main">Skip to content</a>` |
| `.holo-actionbar`, `__home`, `__up`, `__icon`, `__title`, `__subtitle`, `__spacer` | `<header class="holo-actionbar"><a class="holo-actionbar__home" href="/"><svg class="holo-actionbar__icon"/><span class="holo-actionbar__title">Name<span class="holo-actionbar__subtitle">Tagline</span></span></a><span class="holo-actionbar__spacer"></span>…</header>` |
| `.holo-actionbar__nav`, `__actions`, `.holo-action` | `<nav class="holo-actionbar__nav"><ul class="holo-actionbar__actions"><li><a class="holo-action" href="#work" aria-current="page">Work</a></li></ul></nav>` |
| `.holo-stacked-tabs` (mobile tab bar) | `<nav class="holo-stacked-tabs"><ul class="holo-tabs"><li><a class="holo-tab" href="#work" aria-current="page">Work</a></li></ul></nav>` |
| `.holo-overflow`, `.holo-menu`, `__item` | `<details class="holo-overflow"><summary class="holo-action" aria-label="More">⋮</summary><ul class="holo-menu"><li><a class="holo-menu__item" href="#">Help</a></li></ul></details>` |
| `.holo-menu--static`, `__item` states | `<ul class="holo-menu holo-menu--static" role="listbox"><li><span class="holo-menu__item" role="option" aria-selected="true">Studio</span></li></ul>` (a spinner's dropdown or a popup drawn open in flow; disabled item: `<button class="holo-menu__item" disabled>`) |
| `.holo-tabs`, `--scroll`, `.holo-tab` | `<ul class="holo-tabs" role="tablist"><li><button class="holo-tab" role="tab" aria-selected="true" aria-current="true">All</button></li></ul>` |
| `.holo-display`, `.holo-text-large/-medium/-small/-micro`, `.holo-text-secondary`, `.holo-caps` | `<h1 class="holo-display">One hero line</h1>` / `<h2 class="holo-text-large">Start a project</h2>` |
| `.holo-section-header` | `<h2 class="holo-section-header">Selected work</h2>` |
| `.holo-surface` | `<div class="holo-surface">…</div>` |
| `.holo-btn`, `--small`, `--borderless`, `.holo-actions` | `<div class="holo-actions"><button class="holo-btn holo-btn--borderless" type="reset">Clear</button><button class="holo-btn">Send</button></div>` |
| `.holo-btn--pressed` | `<button class="holo-btn holo-btn--pressed">Send</button>` (static pressed look for docs; live pressing uses `:active`) |
| `.holo-label`, `.holo-field`, `.holo-hint` | `<label class="holo-label" for="e">Email</label><input class="holo-field" id="e" type="email"><p class="holo-hint">We reply within a day</p>` |
| `.holo-select` | `<select class="holo-select" id="k"><option>Studio</option></select>` |
| `.holo-fieldset`, `.holo-option`, `.holo-radio`, `.holo-check` | `<fieldset class="holo-fieldset"><legend class="holo-label">Format</legend><label class="holo-option"><input class="holo-radio" type="radio" name="f"> Print</label></fieldset>` |
| `.holo-switch`, `--row`, `__track` | `<label class="holo-switch holo-switch--row"><span>Rush job</span><input type="checkbox" role="switch"><span class="holo-switch__track" aria-hidden="true"><span>Off</span><span>On</span></span></label>` |
| `.holo-seek` | `<input class="holo-seek" type="range" style="--holo-seek:26%">` (update `--holo-seek` on input) |
| `.holo-progress` | `<progress class="holo-progress" max="100" value="40"></progress>` |
| `.holo-list`, `__item`, `__primary`, `__secondary`, `__meta` | `<ul class="holo-list"><li><div class="holo-list__item"><span><span class="holo-list__primary">Title</span><span class="holo-list__secondary">Detail</span></span><span class="holo-list__meta">Oct</span></div></li></ul>` (activated row: `aria-current="true"` or `aria-selected="true"` on `.holo-list__item`) |
| `.holo-grid`, `__item`, `__art`, `__label` | `<ul class="holo-grid"><li><a class="holo-grid__item" href="#"><img class="holo-grid__art" alt=""><span class="holo-grid__label"><strong>Title</strong><span>Meta</span></span></a></li></ul>` |
| `.holo-hero`, `__lede`, `__aside` | `<div class="holo-hero"><div><h1 class="holo-display">…</h1><p class="holo-hero__lede">…</p></div><div class="holo-hero__aside"><h2 class="holo-section-header">Opening hours</h2><dl class="holo-kv">…</dl></div></div>` |
| `.holo-address` | `<h2 class="holo-section-header">Visit us</h2><address class="holo-address">Main Street 1<br>1234 AB Town<br><a href="tel:+31101234567">010 123 4567</a></address>` |
| `.holo-required`, `.holo-error` | `<label class="holo-label" for="e">Email<span class="holo-required" aria-hidden="true">*</span></label><input class="holo-field" id="e" type="email" required aria-describedby="e-err"><p class="holo-error" id="e-err" hidden>Add an address like name@example.com</p>` |
| `.holo-kv` | `<dl class="holo-kv"><div><dt>Monday</dt><dd>8:00–17:00</dd></div></dl>` |
| `.holo-pricelist`, `__name`, `__price`, `__desc` | `<ul class="holo-pricelist"><li><h3 class="holo-pricelist__name">Sourdough</h3><span class="holo-pricelist__price">€4.50</span><p class="holo-pricelist__desc">800 g, baked daily</p></li></ul>` |
| `.holo-dialog`, `__title`, `__body`, `.holo-btnbar` | `<dialog class="holo-dialog"><div class="holo-dialog__body">Send it?</div><form method="dialog" class="holo-btnbar"><button class="holo-btn" value="cancel">Cancel</button><button class="holo-btn" value="ok">Send</button></form></dialog>` |
| `.holo-toast` | `<div class="holo-toast" role="status" hidden>Message sent.</div>` |
| `.holo-icon`, `--small` | `<svg class="holo-icon" viewBox="0 0 24 24">…</svg>` |

### Content patterns

- **Key–value rows** (opening hours, specs, facts): `.holo-kv` — 48px rows with dividers, key left in primary text, value right in secondary.
- **Price list** (item, description, price): `.holo-pricelist` — list rows with the name and the price both at Medium (18px), the description below at Small. Don't use `.holo-list__meta` (Micro) for prices.
- **App screens:** put the app icon and title in the action bar and low-priority commands in its three-dot overflow. Use stacked tabs when the navigation needs its own row. Each tab selects a view, with a single thick cyan indicator under the current tab. Start media apps on their gallery or list. See Android Design → Action Bar and Tabs.
- **Address / contact block:** a section with a `.holo-section-header` ("Visit us"), then `<address class="holo-address">`: street, town, then phone and email as `tel:`/`mailto:` links in the accent text colour, showing the full number and address as text. It may double as the footer.
- **Required fields and errors:** `<span class="holo-required" aria-hidden="true">*</span>` (accent colour) after the label text, `required` on the control (already announced; `aria-required="true"` only for custom widgets), and a one-line `.holo-hint` above the form ("* Required"). Inline error: the underline turns red (`aria-invalid="true"`) and a `.holo-error` line in Small red text sits under the field, linked with `aria-describedby`. Short, no apology: "Add an address like name@example.com".
- **Option groups:** radios and checkboxes go in a `.holo-fieldset` (48px `.holo-option` rows); the fieldset, or a loose `.holo-option` row, keeps 16px before the next field.
- **Footer:** a `.holo-section-header` (e.g. "Visit us") followed by the `.holo-address` block and plain secondary text; no boxed footer bar.

## Voice & copy

- Short: aim for ≤30 characters per string. Simple words, active verbs, no jargon.
- Friendly and direct: contractions, second person ("you"). No apologies ("Sorry!") in errors.
- Most important thing first — the first two words should carry the point ("To finish setup, touch Next").
- Explain only what's needed; never repeat a term on one screen.
- Dialogs: most alerts have **no title** — just a question ("Delete this conversation?"). Add a title only for risky actions (data loss, charges), phrased as a short question ("Erase USB storage?").
- Dialog buttons: dismissive on the **left**, affirmative on the **right**. Use Cancel/OK for confirmations; otherwise label both with verbs ("Wait" / "Close").
- Capitalisation: sentence case for buttons, titles and list items; ALL CAPS only for tab labels and section headers (done in CSS — write them normally in HTML).
- Toasts: a few words of past-tense confirmation ("Draft saved.").

## Interaction principles

- Every touch gets an immediate visible response: the touched thing lights up in blue.
- States follow one recipe: pressed = accent, focused = half of pressed (+ optional 2px border), disabled = 30% of normal.
- Two separate cases for unavailable things: **action-bar actions** that don't apply right now are **hidden**, not shown disabled; **form controls and buttons inside content** stay in place and are **disabled at 30% opacity**, so the layout doesn't jump.
- Prioritise actions with FIT — Frequent, Important, Typical; the rest go to overflow.
- Use tabs when people switch views often; a spinner (dropdown) when they rarely do.
- "Up" goes to the parent in the hierarchy; "Back" goes through history. On the web: the logo/Up link goes to the section parent, never `history.back()`.
- Show where scrollable content continues (cut-off last tile) and give feedback at the boundary.
- Use determinate progress when you know the percentage and never move it backwards; otherwise indeterminate. One activity indicator per view.

## Adapting to a modern website

- **Responsive:** below 600px collapse nav links into a full-width stacked tab bar under the action bar; above 600px put them in the action bar. Grids reflow with `auto-fit`. Keep 16px side gutters at 375px.
- **Themes:** dark is default; `data-theme="light"` on `<html>` (or any subtree) switches. If you prefer following the OS, add `@media (prefers-color-scheme: light)` mapping `:root:not([data-theme])` to the light values.
- **Contrast fixes (deliberate deviations):** `#33b5e5` on white is 2.4:1 — in Holo Light use `--holo-accent-text` (`#0072a0`) for text/links and `--holo-focus-ring` (`#0077a3`) for rings; keep `#33b5e5` for fills, rules and indicators. Pressed buttons use dark text on blue (white on `#33b5e5` fails). Light secondary text, field underlines and switch thumbs are darkened from what the screenshots show so text hits 4.5:1 and control boundaries 3:1.
- **Focus:** always visible — a 2px accent outline (the guide's optional focused border) plus the 50% blue fill where it fits.
- **Hover:** not part of 2012 Holo (touch only). The faint 15% blue wash on `(hover: hover)` devices is a deliberate **web adaptation** — allowed, but keep it that subtle; never a full blue fill, which means "pressed".
- **Motion:** state changes ~150ms; `prefers-reduced-motion` drops transitions and stops the indeterminate stripe.
- **Semantics:** real `<button>`, `<a>`, `<input type=checkbox role=switch>`, `<dialog>`, `<progress>`, labelled form fields, `aria-current` for the active nav item.
- **How much:** whole-site is fine for a personal site or product page. For a light touch, use only the palette + Roboto + section headers + underline fields + the blue tab indicator.

## Common mistakes

| Mistake | Fix |
|---|---|
| A navigation strip only scrolls a long landing page | Make each tab select its own view and update the active indicator when the route changes. |
| Material Design (2014) instead of Holo: floating action buttons, cards with big radii, elevation shadows, coloured app bars | Square corners, flat grey/black surfaces, accent only as glow/indicator; action bar is grey/black, not brand-coloured |
| Boxed text fields | Underline only, 1px → 2px blue on focus, small end ticks |
| Blue text on white | Use `--holo-accent-text` in light theme |
| Big rounded pill buttons, gradients, gloss | 2px radius, flat grey slab |
| Too many type sizes | Stick to 12/14/18/22 (+ one display line) |
| Thin tab underline (2px) or underline on every tab | One thick (≈6px) `#0099cc` bar on the active tab only |
| Mixed-case section headers without a rule | Bold caps, grey, 2px rule beneath |
| Using the green Android robot or Google marks as decoration | Use your own logo in the app-icon slot |
| Showing disabled action-bar buttons | Hide them (but disable, don't hide, form controls) |
| Placeholder text as the only label | Visible `.holo-label` above every field |
| Title on every dialog, "Sorry!" copy | Title only for risky actions; plain question, no apology |
| Emoji as icons or illustrations | Flat, single-colour Holo-style glyph icons (white 80% / `#333` 60%) |

## Legal

Write your own copy; paraphrase the guide, don't paste it (the guide text is CC BY 2.5 — credit it if you quote). Don't use the Android robot, Google/Play logos, Google product names or the original system icon pack as your branding. Roboto is fine (Apache 2.0, via Google Fonts). Describe the result as "inspired by Android Holo (2012)" and never imply affiliation with or endorsement by Google. Android is a trademark of Google LLC.
