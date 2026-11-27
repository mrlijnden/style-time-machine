---
name: ui-style-gem-tos
description: Use when styling, theming or branding a website/app to look like GEM / Atari TOS (Digital Research / Atari ST, 1985–1989) — e.g. "Atari ST GUI", "GEM desktop", "TOS style", "SM124 monochrome", "stippled window title bar", "double-ruled dialog box", "3px default button".
---

# GEM / Atari TOS (Digital Research / Atari, 1985–1989)

## Overview

Digital Research's GEM (Graphics Environment Manager), shipped in ROM as Atari ST's TOS desktop from 1985, is defined by razor-sharp 1-bit geometry: a **classic green stippled desktop** (or **SM124 high-res 50% monochrome stipple**), a **full-width white top menu bar with black bottom rule**, **sharp-cornered windows with stippled title bars, white title cutouts, closer/fuller boxes, information lines, and hatched slider rails**, and **double-ruled dialog boxes where default buttons carry a thick 3px black border and active controls invert to solid black with white text**.
Sources: [GEM User Interface Guidelines (Atari Compendium Ch. 11)](https://aresluna.org/ui-style-guides/GEM%20and%20TOS/GEM%20User%20Interface%20Guidelines/770.html) and [The Documentation for TOS: Style Guidelines (Sec. 10.2)](https://aresluna.org/ui-style-guides/GEM%20and%20TOS/The%20documentation%20for%20TOS/guidelines_styles.html) on aresluna.org.

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `css/gem-tos/`), because every UI style skill uses the same filenames.
2. Load `tokens.css` first (imports **Pixelify Sans** and **IBM Plex Mono** from Google Fonts), then `components.css`.
3. Put `class="gem"` on `<body>` (`color-scheme: light` is set in `tokens.css`). Default renders the classic Atari ST Color Desktop (green stipple `#00A800` / `#008400`); add `data-theme="mono"` on `<html>` for the Atari ST SM124 Monochrome (640×400) stippled desktop.
4. **Read `example.html` before building.** It demonstrates the top menu bar, desktop icons, tiled GEM windows with info lines and sliders, a double-ruled AES dialog with unfolding options and validation, tabs, directory listing, progress thermometer, and modal alert box.

Files: `tokens.css` (`--gem-*`), `components.css` (`.gem-*`), `example.html`, `SOURCES.md`.

## Quick reference

| Token | Value | Note |
|---|---|---|
| `--gem-desktop-bg` / `-dot` | `#00A800` / `#008400` (`mono`: `#FFFFFF` / `#9E9E9E`) | observed (Atari ST TOS / SM124) |
| `--gem-surface` / `--gem-ink` | `#FFFFFF` / `#000000` | observed (all GEM/TOS plates) |
| `--gem-invert-bg` / `-ink` | `#000000` / `#FFFFFF` | observed (selection & press invert) |
| `--gem-border-w` / `-default` | `1px` standard / `3px` default exit button | observed (`tos-1`, `tos-4`, `image-1050`) |
| `--gem-radius` | `0px` (sharp corners everywhere except radio dots) | observed |
| `--gem-font-display` | `"Pixelify Sans", "IBM Plex Mono", monospace` | web substitute (hero pixel display) |
| `--gem-font-ui` / `-body` | `"IBM Plex Mono", "Courier New", monospace` | web substitute (Atari 8×16 monospaced system font) |
| `--gem-menubar-h` / `--gem-titlebar-h` | `30px` / `28px` | adapted from 8×16 cell metrics |
| `--gem-group-gap` | `14px` | enforced gap after option groups |

## Typography

- **Original:** Atari ST ROM monospaced bitmap system fonts — **8×16** in SM124 high-res (640×400) for window titles, menu bars, dialogs, and buttons; **8×8** in medium/low color modes; and **6×6** compact bitmap for desktop icon labels and progress ticks.
- **Web substitutes (freely licensed OFL):**
  - **IBM Plex Mono** (400/500/600/700) for all GEM chrome — menu titles, window titles, buttons, tabs, fieldset legends, body prose, inputs, directory tables, prices, and `<address>` blocks — faithfully echoing the Atari ST's crisp fixed-width 8×16 ROM font with unmistakable open counters (`C`, `0`, `O`) and tabular numerals.
  - **Pixelify Sans** (400/500/600) for the hero display `<h1>` headline (`.gem-hero__title`) — delivers authentic square-pixel Atari display punch at large sizes without sacrificing small-size legibility.
- **Roles:** Hero `<h1>` `clamp(26px, 3.6vw, 36px)` semibold pixel display; window titles, menu titles, buttons `14px` bold monospace; body copy, inputs, and price figures `14px`; info lines & table cells `13px`; icon labels & progress ticks `12px`.

## Colour

| Role | Color TOS (default) | SM124 Mono (`data-theme="mono"`) |
|---|---|---|
| Desktop workspace | 2×2 green stipple (`#00A800` / `#008400`) | 50% monochrome stipple (`#FFFFFF` / `#9E9E9E`) |
| Window / menu / dialog face | `#FFFFFF` | `#FFFFFF` |
| Subtle pane / table header | `#F4F4F4` | `#F4F4F4` |
| Ink & crisp borders | `#000000` | `#000000` |
| Active selection / inversion | `#000000` fill, `#FFFFFF` text | `#000000` fill, `#FFFFFF` text |
| Disabled / greyed text | `#767676` (with light stipple mask) | `#767676` (with light stipple mask) |
| Positive / Negative indicators | `#007A00` / `#B80000` | `#000000` / `#8B0000` |

- **No bevel gradients or blurred drop shadows.** Classic TOS 1.x GEM relies on pure 1px black lines, 2×2 halftone stipple fills (VDI pattern #4), hard 2px solid black offset shadows, and instant black/white inversion.
- Per Compendium Ch. 11 (*Colors*), reserve color for emphasis rather than decoration, use green for positive and red for negative indicators, and keep every screen fully legible in 2-color monochrome.

## Layout & spacing

- **Menu bar first:** Every GEM application opens with a full-width top menu bar (`30px` tall, `2px` bottom rule). Keep top-level menu titles to **at most 7 entries** (TOS Sec. 10.2.4).
- **Desktop & windows:** Float sharp-bordered windows (`max-width: 1020px`, `18px` vertical rhythm) over the stippled desktop; place desktop shortcut icons in a tidy top strip (`14px–18px` gap) with solid white label strips so text never collides with the stipple.
- **Window chrome:** `28px` title bar (`28px` square Closer/Iconifier/Fuller buttons), optional `26px` info line, `14px` work-area padding, and `22px` vertical/horizontal slider rails on desktop viewports.
- **Dialog buttons:** Center exit buttons horizontally along the dialog bottom (`10px` gap) or stack them top-to-bottom at the upper right (`gem_774.html`). Minimum button width `88px`, height `32px` (`38px` on mobile).
- **Option groups:** Leave `8px` between radios/checkboxes and enforce `14px` (`--gem-group-gap`) between any option group and the next field.

## Components

| Component | Look | States | Classes |
|---|---|---|---|
| Menu bar & menus | Full-width white bar, ALL CAPS Desk menu left, single-word titles; dropdowns have `1px` frame + `2px` black shadow, flush-right `^X` shortcuts | hover/open = solid `#000`/`#FFF` invert; disabled = stippled grey | `.gem-menubar`, `__list`, `__trigger`, `--desk`, `.gem-menu`, `--right`, `__item`, `__key`, `__sep` |
| Desktop icons | 1-bit pixel glyph in framed white tile + white rectangular label bar on stippled desktop | selected/hover = inverted `#000`/`#FFF` | `.gem-desktop-icons`, `.gem-icon`, `__glyph`, `__label` |
| GEM Window | Sharp `1px` box + `2px` black shadow; Closer `[×]`, stippled title bar w/ white cutout, Iconifier `[△]`, Fuller `[◇]`, optional Info Line, hatched slider rails + Sizer `[◿]` | inactive (`.gem-window--inactive`) clears title stipple | `.gem-window`, `--inactive`, `__titlebar`, `__titlewrap`, `__title`, `__info`, `__frame`, `__body`, `.gem-winbtn`, `--closer`, `--right` |
| Toolbar / Ribbon | Stippled strip at top of window holding joined rectangular tool buttons | active/hover = solid `#000`/`#FFF` | `.gem-toolbar`, `__group`, `__btn` |
| Sliders & Scrollbar | Arrow boxes (`↑`/`↓`, `←`/`→`), 50% stippled track, solid white bordered thumb, Sizer corner; styled native scrollbar on `.gem-scrollbox` | — | `.gem-vslider`, `.gem-hslider`, `.gem-slider__arrow`, `__track`, `__thumb`, `.gem-sizer`, `.gem-scrollbox` |
| Dialog Box | Classic AES `OUTLINED` double frame (`1px` outer + `3px` white gap + `1px` inner) + hard shadow | — | `.gem-dialog-panel`, `__inner`, `__hdr`, `__title` |
| Alert Box (`<dialog>`) | Modal double-framed box with stippled titlebar (no Closer), 1-bit icon (`!`, `?`, `STOP`), left-aligned text, button row | modal backdrop | `.gem-alert`, `__titlebar`, `__outer`, `__inner`, `__row`, `__icon`, `__msg` |
| Button & Actions | Sharp rectangular `1px` white button; **Default button** has thick `3px` black border; underlined mnemonic `<u>O</u>K` | active/pressed = `#000`/`#FFF` invert; disabled = muted | `.gem-btn`, `--default`, `--compact`, `.gem-actions`, `--start`, `--end`, `--stack` |
| Text / Date Fields | Sharp `1px` box (`input`, `date`, `time`, `datetime-local`, `textarea`) or classic GEM dashed-underline edit field | focus = crisp `2px` outline/rule; invalid = `2px` red border | `.gem-field`, `.gem-label`, `.gem-input`, `--line`, `.gem-textarea` |
| Checkbox & Radio | Crossed square checkbox (`X` when checked); circular dotted radio; plus classic TOS inverted rectangular radio tiles | checked / `aria-pressed="true"` | `.gem-options`, `--inline`, `.gem-option`, `.gem-check`, `.gem-radio`, `.gem-seg`, `__btn` |
| Select / Popup | Sharp `1px` box with separated right `[▼]` square cell | focus / invalid | `.gem-select-wrap`, `.gem-select` |
| Groupbox | Sharp `1px` `<fieldset>` with title interrupting top line | — | `.gem-group`, `__legend` |
| Tabs | Joined rectangular tabs along a `1px` rule | `aria-selected="true"` = solid `#000`/`#FFF` | `.gem-tabs`, `.gem-tab`, `.gem-tabpanel` |
| Progress Bar | Sharp `1px` frame filled with 50% black stipple + `0%..100%` tick strip | — | `.gem-progress`, `__bar`, `__fill`, `__ticks` |
| Directory / Table | Monospace table with dotted row rules and right-aligned numeric column | `.is-selected` = solid `#000`/`#FFF` row | `.gem-table`, `.gem-num` |
| Mobile navigation | Sticky menu bar wraps cleanly, hides right telemetry badge, hides decorative slider rails, increases touch heights to `38px` | `< 720px` | built into `.gem-menubar`, `.gem-window__frame` |

### Heading semantics rule

- **Primary hero window:** The title bar shows the document/file path (`C:\TAKTWERK\STUDIO.PRG`) as a non-heading `<span class="gem-window__title">`; the single page **`<h1>`** lives inside `.gem-hero__main` (`.gem-hero__title`) so assistive tech reads the real site name, never a DOS path.
- **Secondary windows & dialogs:** Place `<h2>` in the window title bar (`.gem-window__title`) or dialog header (`.gem-dialog-panel__title`) when no separate body heading exists—never duplicate the title in both places.

### Markup cheatsheet (public API)

All prefixed `.gem-*` classes used in `example.html` (unprefixed classes in `example.html` are page-layout grid helpers only):

- **Root & desktop:** `<body class="gem"><main class="gem-desktop">…</main></body>` (`data-theme="mono"` on `<html>`)
- **Skip / SR:** `<a class="gem-skip" href="#main">Skip</a>` / `<span class="gem-sr-only">…</span>`
- **Menu bar:** `<header class="gem-menubar"><ul class="gem-menubar__list"><li class="gem-menubar__item"><button class="gem-menubar__trigger gem-menubar__trigger--desk" aria-expanded="false" aria-controls="m1">APP</button><ul class="gem-menu" id="m1" hidden><li><button class="gem-menu__item"><span>Open…</span><span class="gem-menu__key">^O</span></button></li><li class="gem-menu__sep"></li></ul></li></ul><span class="gem-menubar__meta">TOS 1.04</span></header>` (add `.gem-menu--right` on rightmost menu)
- **Desktop icon:** `<div class="gem-desktop-icons"><button class="gem-icon" aria-selected="true"><span class="gem-icon__glyph">…</span><span class="gem-icon__label">A:\BENCH</span></button></div>`
- **Window:** `<section class="gem-window"><div class="gem-window__titlebar"><button class="gem-winbtn gem-winbtn--closer">×</button><div class="gem-window__titlewrap"><h2 class="gem-window__title">Title</h2></div><button class="gem-winbtn gem-winbtn--right">◇</button></div><div class="gem-window__info"><span>Status</span></div><div class="gem-window__frame"><div class="gem-window__body">…</div><div class="gem-vslider"><span class="gem-slider__arrow">↑</span><span class="gem-slider__track"><span class="gem-slider__thumb"></span></span><span class="gem-slider__arrow">↓</span></div><div class="gem-hslider">…</div><div class="gem-sizer">◿</div></div></section>` (`.gem-window--inactive` for background window; `.gem-window__body--flush` for zero padding)
- **Toolbar:** `<div class="gem-toolbar"><div class="gem-toolbar__group"><button class="gem-toolbar__btn is-active">Bench</button></div></div>`
- **Dialog panel:** `<section class="gem-dialog-panel"><div class="gem-dialog-panel__inner"><div class="gem-dialog-panel__hdr"><h2 class="gem-dialog-panel__title">Title</h2></div>…</div></section>`
- **Buttons:** `<div class="gem-actions"><button class="gem-btn gem-btn--default"><u>O</u>K</button><button class="gem-btn"><u>C</u>ancel</button></div>` (centered by default; modifiers: `.gem-actions--start`, `--end`, `--stack`, `.gem-btn--compact`)
- **Fields & validation:** `<p class="gem-req-legend"><span class="gem-req">*</span> Required field.</p>` · `<div class="gem-field"><label class="gem-label" for="x">Name <span class="gem-req">*</span></label><input class="gem-input gem-input--line" id="x" required aria-invalid="true" aria-describedby="e1"><span class="gem-error is-visible" id="e1">Message.</span></div>` · `<div class="gem-status">Saved.</div>`
- **Select / textarea:** `<span class="gem-select-wrap"><select class="gem-select">…</select></span>` · `<textarea class="gem-textarea"></textarea>`
- **Option groups & radio tiles:** `<fieldset class="gem-group"><legend class="gem-group__legend">Scope</legend><div class="gem-options gem-options--inline"><label class="gem-option"><input class="gem-radio" type="radio" name="p"> Standard</label></div><div class="gem-options"><label class="gem-option"><input class="gem-check" type="checkbox"> MIDI</label></div></fieldset>` · `<div class="gem-seg"><button class="gem-seg__btn" aria-pressed="true">230V</button></div>`
- **Tabs / Progress / Table:** `<div class="gem-tabs"><button class="gem-tab" aria-selected="true">Tab</button></div><div class="gem-tabpanel">…</div>` · `<div class="gem-progress"><div class="gem-progress__bar"><div class="gem-progress__fill" style="width:75%"></div></div><div class="gem-progress__ticks"><span>0%</span><span>100%</span></div></div>` · `<div class="gem-scrollbox"><table class="gem-table"><tr><td>FILE</td><td class="gem-num">OK</td></tr></table></div>`
- **Alert modal:** `<dialog class="gem-alert"><div class="gem-alert__titlebar"><span class="gem-window__title">APP</span></div><div class="gem-alert__outer"><div class="gem-alert__inner"><div class="gem-alert__row"><div class="gem-alert__icon">…</div><p class="gem-alert__msg"><strong>Title</strong>Text.</p></div><form method="dialog" class="gem-actions"><button class="gem-btn gem-btn--default">OK</button></form></div></div></dialog>`
- **Sub-menu arrow:** `<button class="gem-menu__item"><span>Desk Colour</span><span class="gem-menu__arrow" aria-hidden="true">▶</span></button>` (hierarchical menus, AES 4; keep to one level)
- **Popup menu (open list):** `<ul class="gem-menu gem-menu--popup" role="listbox"><li><button class="gem-menu__item" role="option" aria-checked="true"><span>230V EU</span></button></li></ul>` (current exclusive option gets the ✓)
- **Static alert:** `<dialog class="gem-alert gem-alert--static" open>…</dialog>` (same inner markup as the modal; drawn in place for documentation)
- **Slider:** `<input class="gem-range" type="range" min="0" max="100" value="40">` (stippled rail, white boxed elevator)
- **Disabled controls:** native `disabled` on `.gem-input` / `.gem-textarea` / `.gem-select` / `.gem-check` / `.gem-radio` greys ink and border; the wrapping `.gem-option` greys its label automatically
- **Content patterns:**
  - *(a) Key–value:* `<dl class="gem-kv"><dt>Tue–Fri</dt><dd>11:00–19:00</dd></dl>`
  - *(b) Price list:* `<ul class="gem-pricelist"><li class="gem-pricelist__item"><span class="gem-pricelist__name">Diagnostic</span><span class="gem-pricelist__price">€65</span><p class="gem-pricelist__desc">Oscilloscope check.</p></li></ul>`
  - *(c) Hero + side facts:* `<div class="gem-hero"><div class="gem-hero__main"><h1 class="gem-hero__title">…</h1><p class="gem-hero__lead">…</p></div><aside class="gem-hero__facts"><h2 class="gem-hero__facts-title">Hours</h2><dl class="gem-kv">…</dl></aside></div>` (stacks headline → facts → other windows on mobile)
  - *(d) Address:* `<address class="gem-address"><p>Phone: <a href="tel:+49306128490">+49 30 6128 490</a></p><p>Email: <a href="mailto:bench@taktwerk-berlin.de">bench@taktwerk-berlin.de</a></p></address>`
  - *Footer:* `<footer class="gem-footer"><span>Status</span><span>Contact</span></footer>` (crisp white bottom bar with `2px` top black rule)

## Voice & copy

- **Capitalisation (scoped):**
  - *Leftmost Desk/App menu title:* ALL CAPS (`TAKTWERK`).
  - *Other menu titles:* Single word, initial capital (`File`, `Bench`, `Options`, `Help`).
  - *Buttons:* `OK` is ALWAYS all capitals; other exit buttons use Title Case (`Cancel`, `Help`, `Book Bench…`). Positive action precedes negative (`OK`, `Cancel`, `…`, `Help`).
  - *Page headings & dialog titles:* Title Case (`Book a Bench Repair`).
  - *Body copy & alert sentences:* Standard sentence case, punctuated with a period or question mark (never an exclamation mark in alerts).
- **Ellipsis rule (scoped):** Append `…` ONLY to menu commands or buttons that open a dialog box or request additional input (`New Repair Ticket…`, `About Taktwerk…`, `Book Bench…`). Omit `…` on direct actions (`Save`, `SM124 Mono Mode`) and in-page navigation links (`Rates`, `Contact`).
- **Alert wording:** Never blame the user or use the word "error"; state the specific cause and remedy; prefer `Cannot` over `Can't` or `Can not`; keep messages concise (≤5 short lines), left-aligned, and avoid single-button traps when a real choice exists (Compendium Ch. 11 *Alerts*).
- **Unfolding dialogs:** Label expansion buttons `Options >>` / `More >>`, flipping to `<< Options` / `<< Less` when open.

## Interaction principles

- **Modeless windows over "dialogware":** Present main content in open, navigable windows rather than trapping users inside consecutive modal dialogs.
- **Immediate inversion feedback:** Menu items, desktop icons, toolbar toggles, and pressed buttons invert instantaneously to `#000` / `#FFF` so state changes are unmistakable even in 1-bit monochrome.
- **Safe defaults:** Every dialog designates one default button (`3px` border, Return key); for irreversible destructive actions, make `Cancel` (not the destructive action) the default.
- **Context-sensitive availability:** Grey out impossible commands (`Save` when unchanged) rather than hiding them, preserving spatial memory.
- **Visual progress over silence:** Display a stippled thermometer bar with percentage ticks whenever an operation or queue load matters to the user.
- **Consistent keyboard equivalents:** Use `^` (Control) rather than Alternate for standard shortcuts (`^N`, `^O`, `^S`, `^P`, `^Q`) so international keyboard layouts remain safe, and never duplicate shortcuts.
- **Restraint ("Less is more"):** Keep every surface usable in 2-color monochrome; treat color and text effects as deliberate signals, never wallpaper.

## Adapting to a modern website

- **Responsive behavior:** Below `720px`, two-column window grids and hero-plus-facts layouts stack into a single column (headline → side facts → following windows), decorative GEM slider rails hide to preserve full reading width, touch buttons grow to `38px`, and form inputs bump to `16px` to prevent mobile zoom.
- **Web additions (explicitly bounded):** Classic GEM lacked `:hover` states outside menu tracking and visible `<label>` associations; this stylesheet adds subtle hover feedback on links/buttons and native `<label for>`, `aria-invalid`, and `aria-describedby` bindings while keeping GEM's sharp black-and-white visual idiom intact.
- **Accessibility:** `#000000` on `#FFFFFF` yields 21:1 contrast; all custom checkboxes, radios, tabs, and menus use native semantic controls with high-contrast `:focus-visible` outlines and `prefers-reduced-motion` support.
- **How much to apply:** Use the full desktop (menu bar + icons + windows) for retro software/studio sites, or embed standalone `.gem-window` / `.gem-dialog-panel` blocks as high-contrast accents.

## Common mistakes

| Mistake | Fix |
|---|---|
| Adding `border-radius` or soft blurred `box-shadow` | GEM AES rectangles have `0px` radius and hard `2px 2px 0 #000` offset shadows |
| Using a `1px` border on the primary `OK` button | Mark the default exit button with `.gem-btn--default` (`3px solid #000`) |
| Placing `Cancel` before `OK` | GEM strictly orders dialog buttons left-to-right: `OK`, `Cancel`, …, `Help` |
| Setting body text directly on the green/stippled desktop | Keep all readable content inside `#FFFFFF` windows, dialogs, or white icon label strips |
| Using caption-sized text for prices or zero gap after radio groups | Keep `.gem-pricelist__price` at `--gem-text-m` (`14px`) and enforce `--gem-group-gap` (`14px`) |
| Putting an exclamation mark or "Error!" in alert copy | Write calm sentence-case copy with a period or `?` and suggest a remedy |

## Legal

All guidance here is paraphrased from historical documentation; do not copy guide prose verbatim or reuse Atari, Digital Research, or third-party vendor logos, trademarked icons, or ROM bitmap fonts. **Pixelify Sans** and **IBM Plex Mono** are freely licensed under the SIL Open Font License (OFL). Describe sites built with this skill as "inspired by GEM / Atari TOS (1985–1989)" and never imply affiliation with Atari or Digital Research.
