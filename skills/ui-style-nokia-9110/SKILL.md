---
name: ui-style-nokia-9110
description: Use when styling, theming or branding a website/app to look like the Nokia 9110 Communicator (Nokia / GEOS, 1998–2000) — e.g. "Nokia Communicator look", "9110 / 9000 Communicator UI", "clamshell PDA phone screen", "command buttons down the right edge", "greyscale 640×200 LCD", "GEOS Nokia look and feel", "retro Nokia communicator style".
---

# Nokia 9110 Communicator (1999)

## Overview

The 9110 Communicator ran GEOS on a 640 × 200, 16-level greyscale landscape LCD inside a clamshell phone. Every screen uses the **three-pane approach**: a light-grey **Indicator area** on the left (application icon and name, profile, clock, field and battery), a white **Application area** wrapped in a 2-px black frame with a light-grey shadow, and the **Command Button Area (CBA)** on the right, where four bold labels sit next to four physical keys. The recognisable details are bold condensed title lines underlined by a 1-px rule, light-grey 22-px selection bars, "Label ▶ value" settings rows, dotted-leader contact cards and italic "Note:" boxes that take over the command keys.
Source: [The User Interface of the Nokia 9110 Communicator (1999)](https://aresluna.org/ui-style-guides/Nokia/The%20User%20Interface%20of%20the%20Nokia%209110%20Communicator%20(1999).pdf) on aresluna.org.

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `css/nokia-9110/`). Every style skill ships files with these names. `tokens.css` imports **Roboto Condensed** (300/400/700 + italics) and **Roboto Mono** from Google Fonts.
2. Link `tokens.css` first, then `components.css`.
3. Put `class="nk"` on `<body>`. There is one theme (`color-scheme: light`). The LCD has no dark mode, so don't invent one.
4. Wrap the UI in `.nk-device` (the plastic shell with Menu/Zoom keys, the four command keys and the application keys) → `.nk-device__bezel` → `.nk-screen`. Below 820 px the shell drops away and the screen stacks.
5. **Read `example.html` before building.** It shows the full screen grammar: application switching, a CBA driven from JS, the Menu key, the Zoom key, a settings bubble, Information/Confirmation/Flashing/Cancel notes, a name list with incremental search, a contact card, a month view and a form.

Files: `tokens.css` (`--nk-*`), `components.css` (`.nk-*`), `example.html`, `SOURCES.md`.

## Quick reference

| Token | Value | Note |
|---|---|---|
| `--nk-black` / `--nk-white` | `#000` / `#fff` | ink and LCD (guide prints the screen white) |
| `--nk-grey-light` | `#b2b2b2` | indicator area, selection bar, frame shadow (sampled 177) |
| `--nk-grey-dark` | `#555555` | 4-level "dark grey"; Light-weight secondary text |
| `--nk-font` | Roboto Condensed | stands in for the GEOS bitmap "Systemfont" |
| Sizes | 14 / 16 / 18 / 20 / 21 / 26 px | the guide's own system font sizes |
| `--nk-indicator-w` | `80px` | Indicator area width (stated) |
| `--nk-cba-w` | `116px` (80–130) | Command Button Area (stated range) |
| `--nk-frame` + shadow | `2px` black + `4px` light grey | application frame (stated) |
| `--nk-row-h` | `22px` | selection bar height (stated) |
| Inner margins | 6 left/right, 5 top, 4 bottom | inside the frame (stated) |
| `--nk-app-gap-l` | `8px` | gap between indicator area and frame (stated) |
| Screen | 640 × 200 native; demo 720 × 272 | adapted so ~9 list lines fit |
| Radius | `0` | nothing on the LCD is rounded |

## Typography

- **Original:** GEOS *Systemfont*, a narrow bitmap grotesque in fixed sizes (Table 1):
  - 14 Bold for indicator slots ("Meeting", clock).
  - 16 Normal for tight tables and logs; 16 Bold for the application name under the icon.
  - 18 Normal for body text and list rows; 18 Normal-italic for note text; 18 Bold for item titles; 18 Bold-italic for note titles ("Note:", "Confirm:"); 18 Light for company names, dates and times.
  - 20 Bold for main titles **and every command label**.
  - 21 and 26 for the 120 % and 150 % zoom levels.
  - Terminal views use a 7 × 8 px cell font.
- **Web substitute:** **Roboto Condensed** (OFL). It has the narrow proportions, a real Light (300) for the "18 Light" role, and true italics for notes. Roboto Mono covers the terminal font. Fallback: `"Arial Narrow", Arial, sans-serif`. Never embed GEOS or Nokia fonts.
- Use only the sizes listed. Most of the screen is 18 px; bold 20 px is reserved for titles and commands. Anything bigger appears only through the Zoom key (21/26).

## Colour

| Role | Value |
|---|---|
| Screen / panes / notes | `#ffffff` |
| Ink, frames, rules, black arrows | `#000000` |
| Indicator area, selection bar, frame shadow, input-box surround | `#b2b2b2` |
| Secondary "Light" text, grey settings arrow, disabled items | `#555555` / `#808080` |
| Selected calendar day | `#555555` fill, white digits |

- The guide recommends bitmaps in four greys: black, dark grey, light grey, white. Keep the whole UI to these. Colour has no meaning on this screen.
- **Depth is drawn with lines, not bevels.** The frame is black and grey offset rules. The active pane in a two-window view gets a thick (4 px) black right and bottom edge. Indicator slots are 1-px boxes with a 1-px white inner highlight. Input boxes are a white field inside a light-grey band with a black outline.
- Errors stay greyscale. Carry them with an icon, bold-italic "Note:" text and a hatched field surround, never red.

## Layout & spacing

- **Three panes, always:** indicator (80 px) | application area (at least 404 px) | CBA (80–130 px). Never move commands into the content, and never add a top bar.
- **Application frame:** 8 px left margin from the indicator, then a 2-px black line with a light-grey band and outer black rule (`.nk-frame`). Inside: at least 6 px left/right, 5 px top, 4 px bottom.
- **Title line:** bold 20 title sits on a 1-px rule, with 2 px of space before the first item. Seven list lines fit under it on the native screen.
- **Selection bar:** light grey, 22 px high, as long as the title line.
- **Two-window views** (list | detail, Contacts, Calendar): two framed panes side by side. The focused pane has the heavy right/bottom edge.
- **Notes:** full height (198 of 200 px), 270–440 px wide, anchored against the CBA, 22 px inside margins. Flashing notes are about 183 × 270, start at roughly x = 220 and use 33 px margins.
- **Bubbles:** the title starts 24 px from the frame and items 38 px from it. An arrow points at the setting being changed.
- **Option groups:** `--nk-group-gap` (14 px) under every checkbox/radio fieldset. Rows are 22 px, like list rows.
- On phones, stack panes and put the facts pane first. The CBA becomes a 4-cell bar fixed to the bottom.

## Components

| Component | Look and states | Class |
|---|---|---|
| Device shell | dark plastic body; Menu/Zoom keys left, 4 command keys right, application keys below | `.nk-device`, `__bezel`, `__keys--left/--right`, `__label`, `__apps` |
| Physical key | grey moulded key; pressed = drops 2 px | `.nk-key`, `--cmd`, `--round` |
| Application keys (navigation/tabs) | row of keys; current app has a pale ring and `aria-current="page"` | `.nk-appkeys` |
| Screen | 3-column grid, fixed height on desktop | `.nk-screen` |
| Indicator area | grey column: 64 × 50 icon, 16 bold name, boxed slots | `.nk-indicator`, `__app`, `__icon`, `__name`, `__slots`, `__slot`, `__slot--half`, `__slot--profile`, `__menu` |
| Window/panel | 2-px framed application area | `.nk-app` (`data-zoom="0|1|2"`), `.nk-frame`, `.nk-frame--plain` |
| Title bar | bold 20 title on 1-px rule, `\` path allowed | `.nk-title`, `__path` |
| View | one per application, toggled with `hidden` | `.nk-view` |
| Panes | thin-framed; focused pane heavy right/bottom; double-ruled variant | `.nk-split`, `--even`, `.nk-pane`, `--active`, `--double`, `__title` |
| Scrollbar | thin double-line track, small square grey thumb (WebKit/Firefox thin) | `.nk-scroll` |
| Command buttons (default = top) | bold 20, right-aligned, wraps to 2 lines; hover pale grey, pressed light grey, disabled hidden/grey; `--more` adds ▶ | `.nk-cba`, `.nk-cba__cmd`, `.nk-cba__more` |
| List | 22-px rows, 25 × 18 icons, Light meta at right; selected = grey bar | `.nk-list`, `__item`, `__icon`, `__meta`, `__empty`, `--plain` |
| Table | 16 normal tight rows, bold header on a rule | `.nk-table` |
| Month view | Wk column, ruled header, today/selected dark grey | `.nk-month`, `__wk` |
| Text field / search box | white field in grey band; search box has magnifier at right | `.nk-field`, `.nk-label`, `.nk-inputbox`, `.nk-input`, `__icon`, `__text` |
| Editor | framed text area | `.nk-textarea` |
| Checkbox / radio | 16-px square / round, black tick or dot | `.nk-check`, `.nk-radio`, `.nk-group` |
| Select / popup | "▶ value" setting; native `<select>` inside | `.nk-selectwrap` + `.nk-select` |
| Bubble | white panel with bold underlined title and left-pointing arrow | `.nk-bubble`, `__title` (`--nk-bubble-y` sets arrow) |
| Menu | framed list over the app area, title "Menu", Light shortcut at right | `.nk-menu`, `__title`, `__item`, `__key` |
| Dialog (notes) | Information/Confirmation: icon + bold-italic title + italic text; Flashing/Cancel: italic text only | `.nk-note`, `--flash`, `--cancel`, `__icon`, `__body`, `__title`, `__text`, `__progress`; `.nk-scrim` |
| Icons | grey-filled bitmap drawings, black outline, offset grey shadow; 64 × 50 app, 25 × 18 list, 32 × 20 note | `.nk-icon` |
| Mobile navigation | application keys become a 4-column grid; CBA a bottom bar; Menu key moves into the indicator strip | built into `.nk-appkeys`, `.nk-cba`, `.nk-indicator__menu` |
| Utilities | skip link, screen-reader text | `.nk-skip`, `.nk-sr` |

**Heading rule:** the title line of the *visible* view's main pane is the page's only visible `<h1>`. Every application view has one, and switching hides the others with `hidden`. Pane titles are `<h2>` or plain `<p class="nk-pane__title">`. The indicator's application name and the command labels are decoration and never headings.

### Markup cheatsheet

```html
<body class="nk">
<div class="nk-device">
  <div class="nk-device__keys nk-device__keys--left"><button class="nk-key nk-key--round" data-hw="menu" aria-label="Menu key">…</button><div class="nk-device__label">Menu</div></div>
  <div class="nk-device__bezel"><div class="nk-screen">…3 panes…</div></div>
  <div class="nk-device__keys nk-device__keys--right" aria-hidden="true"><button class="nk-key nk-key--cmd" tabindex="-1" data-hw="0"></button>…×4</div>
  <nav class="nk-device__apps" aria-label="Applications"><ul class="nk-appkeys"><li><button class="nk-key" aria-current="page">Desk</button></li>…</ul></nav>
</div>
<div class="nk-indicator"><div class="nk-indicator__app"><svg class="nk-indicator__icon nk-icon">…</svg><span class="nk-indicator__name">Desk</span></div>
  <div class="nk-indicator__slots"><span class="nk-indicator__slot nk-indicator__slot--profile">Meeting</span><span class="nk-indicator__slot">12:21</span><span class="nk-indicator__slot nk-indicator__slot--half">…</span></div></div>
<main class="nk-app" data-zoom="0"><div class="nk-frame"><section class="nk-view"><h1 class="nk-title">Title</h1><div class="nk-scroll">…</div></section></div></main>
<nav class="nk-cba" aria-label="Commands"><button class="nk-cba__cmd">Open</button><button class="nk-cba__cmd nk-cba__more">Fields</button><button class="nk-cba__cmd" disabled></button><button class="nk-cba__cmd">Close</button></nav>
<div class="nk-split"><div class="nk-pane nk-pane--active">…</div><div class="nk-pane"><p class="nk-pane__title">Detail</p></div></div>
<ul class="nk-list" role="listbox"><li class="nk-list__item" role="option" aria-selected="true"><svg class="nk-list__icon">…</svg><span>Own texts</span><span class="nk-list__meta">24.08</span></li></ul>
<div class="nk-inputbox"><input class="nk-input" type="search"><span class="nk-inputbox__icon"><svg>…</svg></span></div>
<div class="nk-field"><label class="nk-label" for="x">Name<span class="nk-req" aria-hidden="true">*</span></label><div class="nk-inputbox"><input class="nk-input" id="x" required aria-describedby="x-e"></div><p class="nk-error" id="x-e" hidden><span><b>Note:</b> enter your name.</span></p></div>
<fieldset class="nk-group"><legend>Return</legend><label class="nk-radio"><input type="radio" name="r"><span>Pick up</span></label></fieldset>
<label class="nk-check"><input type="checkbox"><span>UV strip</span></label>
<span class="nk-selectwrap"><select class="nk-select">…</select></span>
<div class="nk-menu" role="dialog"><p class="nk-menu__title">Menu</p><button class="nk-menu__item"><span>Print</span><span class="nk-menu__key">Ctrl+P</span></button></div>
<div class="nk-bubble" role="dialog" style="--nk-bubble-y:60px"><p class="nk-bubble__title">Sail type</p><ul class="nk-list">…</ul></div>
<div class="nk-note" role="alertdialog"><svg class="nk-note__icon">…</svg><div class="nk-note__body"><p class="nk-note__title">Note:</p><p class="nk-note__text">…</p></div></div>
<div class="nk-note nk-note--flash">…</div>  <div class="nk-note nk-note--cancel">…<div class="nk-note__progress"></div></div>
<table class="nk-table">…</table>  <table class="nk-month"><th class="nk-month__wk">Wk</th>…</table>
<textarea class="nk-textarea"></textarea>
<h1 class="nk-title"><span class="nk-title__path">Own texts\</span>Price list</h1>
<hr class="nk-menu__sep">  <button class="nk-menu__item nk-menu__more"><span>Send via</span></button>   <!-- menu separator; item that opens a sub-list (▶) -->
<div class="nk-note nk-note--inline" role="alertdialog">…</div>  <div class="nk-menu nk-menu--inline">…</div>  <div class="nk-bubble nk-bubble--inline">…</div>   <!-- drawn in normal flow (docs/static) -->
<ul class="nk-list nk-list--plain">…</ul>  <p class="nk-list__empty">No matches</p>
<div class="nk-settings"><label class="nk-settings__key" for="p">Profile in use</label><span class="nk-selectwrap"><select class="nk-select" id="p">…</select></span></div>
<div class="nk-hero"><div class="nk-pane"><p class="nk-hero__big">Headline</p><p class="nk-hero__lede">Intro</p></div><aside class="nk-pane nk-hero__facts">…</aside></div>
```

The CBA labels are right-aligned (stated rule). Position 1 is the default/action command. Settings values and bubbles are left-aligned after the ▶ arrow.

### Content patterns

- **(a) Key–value rows** use the settings-view idiom, a right-aligned label, a black ▶ and the value: `<dl class="nk-settings"><dt>Mon–Fri</dt><dd>08:00–17:00</dd></dl>`. Add `dd.is-dim` for a grey arrow (closed or unavailable).
- **(b) Price list:** `<ul class="nk-prices"><li class="nk-prices__row"><span class="nk-prices__item">Patch</span><span class="nk-prices__desc">Up to 10 cm</span><span class="nk-prices__price">€ 35</span></li></ul>`. The item is 18 Bold, the description 18 Light and the price 18 Bold at body size, with dotted separators.
- **Footer:** a 1-px rule and one or two 16-Normal lines, like a document-outbox log (`.nk-footer`). It sits outside the device.
- **(c) Hero:** the Desk view. `<h1 class="nk-title">` holds the business name in the title line. Below it, `.nk-hero` has a lede pane (`.nk-hero__big` at 21 Bold, never larger) and a facts pane (`.nk-hero__facts`, opening hours as `.nk-settings`). On mobile the facts pane comes first.
- **(d) Address/contact:** a contact card, `<address class="nk-card"><span class="nk-card__key">Tel(Work):</span><span class="nk-card__val"><a href="tel:+358244710090">+358 2 4471 0090</a></span>…</address>`. Keys are right-aligned with a colon and values sit on dotted leaders. Show the full number and mail address as the visible link text.
- **(e) Required and errors:** add `*` (`.nk-req`, `aria-hidden`) plus `required`, and a legend line (`.nk-legend-line`, italic 16). On Send, invalid fields get `aria-invalid="true"` (the grey band turns hatched) and an inline `.nk-error` ("! **Note:** …", italic 16) linked by `aria-describedby`. Also show an Information note listing the fields, with **OK** in the CBA.
- **(f) Option groups:** `<fieldset class="nk-group">` always keeps `--nk-group-gap` below it. Never set it to zero.

## Voice & copy

- **Command labels:** short verbs, one line where possible (two lines are allowed). Use initial capitals only ("Write request", "To-do list"). **OK** is the only all-caps command.
- **Button order:** Button 1 is the action (Open, Send, Select, Call, Go). Button 2 is options/new/add. Button 3 is Delete/Clear. Button 4 is Close, Cancel, Back or Settings. Leave a slot empty rather than shuffle the order.
- **Notes:** information notes start with "Note:" and confirmations with "Confirm:". Both are bold-italic, and the body is italic sentence case. In a confirmation the destructive button repeats the operation name ("Clear", "Delete"), never "Yes". Flashing notes are one short sentence with no title ("Request sent.", "No menu available.").
- **Titles:** sentence-case nouns ("Telephone directory", "Contact card"). A folder path uses a backslash (`Own texts\Price list 2026`).
- **Ellipsis:** only in Cancel-note progress text ("Sending repair request…"). Commands that open a bubble or a view get a ▶ arrow (`.nk-cba__more`), not "…". In-page links never get an ellipsis.
- Settings labels end without a colon (the ▶ arrow separates). Contact-card labels end with a colon.
- Explain a feature once, plainly. Don't repeat system-wide actions everywhere.

## Interaction principles

- Application keys switch apps instantly, and the previous app keeps its state. Main apps are never "closed".
- Only the commands that apply right now appear on the CBA. Everything else goes in the Menu (Menu key, left of the screen). If the menu includes **Settings**, it is the last item. If a view has no menu, flash "No menu available."
- Leaving a view saves automatically unless it offers Cancel.
- Long operations show a Cancel note with a Cancel command. Irreversible deletes always ask through a Confirmation note.
- Flashing notes stay 1 or 3 seconds, ignore input for the first 0.3 s, then vanish on any key.
- Arrow keys move the selection bar, Enter opens, Esc equals Cancel, and Tab moves between fields.
- The Zoom key cycles normal → 120 % → 150 % and affects only the middle (application) area, never the indicator or CBA.
- Search boxes filter lists incrementally as you type. Search boxes have a magnifier and plain input boxes have none.

## Adapting to a modern website

- **Desktop:** show the device centred, native-ish (720 × 272 here). Long views scroll inside the frame with `.nk-scroll`.
- **Phones (≤ 820 px):** the shell disappears. The indicator becomes a sticky top strip (icon, name, Menu, clock, field and battery), panes stack with facts first, the CBA is a sticky 4-cell bottom bar and the application keys become a grid. There is no horizontal scroll at 390 px.
- **Accessibility:**
  - Physical keys are mirrors (`aria-hidden`, `tabindex="-1"`). The real controls are the CBA `<button>`s, so labels are always visible text.
  - Focus is a 1-px dotted black outline, the GEOS selection-frame idiom.
  - Lists use `role="listbox"` with roving `tabindex`. Notes are `role="alertdialog"`. Each view has a real `h1`.
  - Black on white and black on `#b2b2b2` (≈ 10:1) pass AA. The `#555` Light text passes on white (7.5:1) but don't put it on the grey bar.
- **Web additions (bounded):** hover tints (`#d8d8d8`) on keys, commands and rows; visible field labels above input boxes (the original used card-style labels); clickable `tel:`/`mailto:` links. Don't add animations beyond the cancel-note progress stripes, and that respects `prefers-reduced-motion`.
- **How much to apply:** the whole screen metaphor works best for small sites. For a larger site, borrow the three-pane frame for one tool, such as a booking widget, rather than tinting a modern page grey.

## Common mistakes

- **Commands as a row of buttons under the content.** Commands live in the right-hand CBA as bold, right-aligned text beside keys, and there are never more than four.
- **Rounded, shadowed "cards".** Frames are square black rules with a flat grey offset band, with no blur and no radius.
- **Blue or coloured selection.** The selection bar is light grey (`#b2b2b2`), 22 px high and full title-line width.
- **Regular-width fonts.** Use a condensed face. Use bold 20 only for titles and commands, and keep body text at 18 regular.
- **Plain "Error" text in red.** Use the greyscale note idiom: icon box, bold-italic "Note:", italic text.
- **Putting the app title in the indicator as the page heading.** The indicator name is decoration. The `h1` is the title line.
- **Forgetting the empty slot rule.** Keep Delete/Clear in slot 3 and Close/Cancel in slot 4 even when slot 2 is empty.
- **Using `vh` for the screen.** The screen height is a token. The gallery iframes the page.

## Legal

Everything here paraphrases Nokia's 1999 developer guide in original wording. All icons in `example.html` are new drawings. Do not use the Nokia wordmark, the Geoworks logo or the device's original bitmaps, and do not embed GEOS fonts. Describe work made with this skill as "inspired by the Nokia 9110 Communicator interface". It must never suggest affiliation with or endorsement by Nokia or Geoworks. Nokia and Communicator are trademarks of their owners.
