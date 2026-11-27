---
name: ui-style-mac-os-8
description: Use when styling, theming or branding a website/app to look like Mac OS 8 "Platinum" (Apple Macintosh, 1997–1999) — e.g. "Mac OS 8 style", "platinum theme", "classic Mac look", "Mac OS 9 / late-90s Mac UI", "pinstripe title bar", "retro Macintosh look".
---

# Mac OS 8 "Platinum" UI style

## Overview

Platinum is the appearance Apple shipped with Mac OS 8 in 1997 (kept, slightly refined, through Mac OS 9). It looks like brushed light-grey metal: every surface is a flat neutral grey built from a tight ramp of #FFF→#000, every edge is a crisp 1-pixel bevel (white on the top-left, grey on the bottom-right, a black outline around it), and the active window's title bar is filled with fine horizontal pinstripes. One soft accent colour (lavender by default) marks focus, selection and progress. Source: the *Mac OS 8 Human Interface Guidelines* (Apple, 1997), archived at [aresluna.org](https://aresluna.org/ui-style-guides/Apple%20historic/Mac%20OS%208%20Human%20Interface%20Guidelines%20(1997).pdf).

## Setup

1. Copy `tokens.css` and `components.css` into the project **in their own folder** (e.g. `css/mac-os-8/`). The three `ui-style-*` skills use the same file names, so never drop them side by side.
2. Load the Chivo font, then the two files in this order: `<link href="https://fonts.googleapis.com/css2?family=Chivo:wght@400;700;800&display=swap" rel="stylesheet">`, `tokens.css`, `components.css`.
3. Put `class="mac"` on `<html>` (`<html lang="en" class="mac">`). That sets the desktop background, base fonts, the lavender focus ring and the Platinum scroll bars. To theme only part of a page, put `class="mac"` on a wrapper instead (scroll bars then need `.mac-scroll`).
4. **Read `example.html` before building.** It shows the markup for every pattern below (windows, title-bar headings, tabs with keyboard script, forms, price list, footer).

Files: `tokens.css` (all values), `components.css` (classes, prefixed `mac-`), `example.html` (a portfolio that wears the style), `SOURCES.md` (where every number came from).

## Quick reference

| Token | Value | Notes |
|---|---|---|
| Surface (dialog, menu, button face) | `#DDDDDD` | the platinum grey |
| Raised pane (tab pane, empty scroll track) | `#EEEEEE` | |
| Window frame / title bar | `#CCCCCC` | |
| Bevel light / shadow | `#FFFFFF` / `#999999`, `#888888`, `#777777` | always 1px |
| Outline | `#000000` 1px | around every control and window content |
| Title-bar pinstripes | 1px `#FFFFFF` + 1px `#777777`, repeated | 6 pairs at original size |
| Focus ring | `#6666CC`, 2px, outside the black line | "lavender" |
| Selection (menus, lists) | `#333399` with white text | |
| Disabled text / lines | `#888888` | |
| System font | Charcoal 12 → web: **Chivo 700**, 15px | Chicago-12 metrics |
| Small font | Geneva 10 → web: **Geneva/Verdana stack**, 12.5px | |
| Push button | 20px tall (×1.25 = 25px), OK/Cancel 58px wide, radius 4px | |
| Default-button ring | 3px outset | |
| Text field | 22px tall, white, black line + etched edge | |
| Checkbox / radio | 12px, row height 18px, 5px to label | |
| Gaps | 4 min · 6 preferred · 12 buttons in a row · 10 stacked · 16 between groups | px at 1×, scaled ×1.25 on the web |
| Group box inset | 10 sides/bottom · 12 top | |
| Menu bar / menu item | 20px / 16px tall | |
| Scroll bar | 16px incl. lines | |

`--scale: 1.25` in `tokens.css` multiplies sizes and gaps for modern screens; bevel lines stay 1px.

## Typography

| Role | Original (1997) | Web substitute |
|---|---|---|
| Window title, menu bar, menus, buttons, checkbox/radio labels, tabs, alert headline | System font: **Charcoal 12pt** (bold-looking, all the same weight); layouts measured with Chicago 12 | `--font-system`: Chivo 700 (Google Fonts, OFL) at `--size-system` (15px) |
| Explanatory text, captions, alert detail, list rows, Finder-style headers | Small system font, laid out on **Geneva 10**; Geneva 9 retired | `--font-small`: `Geneva, Verdana, "DejaVu Sans", "Segoe UI", Tahoma, sans-serif` at 12.5–15px |
| Group-box titles, headings inside dialogs | Emphasized (bold) small system font, used sparingly | `.mac-small--emphasized` / `<legend>` |
| Page headings (web only) | — (no equivalent) | Chivo 800, `--size-h1` |
| Optional pixel flavour | — | Pixelify Sans (Google Fonts) for big display headings only |

- Charcoal has one weight; it already reads as bold. Do not add a lighter "regular" UI weight.
- Chicago-12 text sits on a 16px line; static text rows are 16px tall. On the web this becomes `--line-system` (20px).
- Long reading text was never set in the system font. Use the small-font stack at 15px for body copy.
- Never embed or self-host Charcoal, Chicago or Geneva files. `Geneva` in a stack only uses the copy already on a visitor's Mac.

## Colour

Platinum is grey-first. Hex values were read straight from the guide's screenshot bitmaps.

| Role | Token | Hex |
|---|---|---|
| Document content, field fill, bevel light | `--plat-white` | `#FFFFFF` |
| Raised pane, empty scroll track | `--plat-100` | `#EEEEEE` |
| **Surface** (dialogs, menus, menu bar, buttons) | `--plat-200` | `#DDDDDD` |
| Window frame, title bar, inactive tab | `--plat-300` | `#CCCCCC` |
| Scroll track, lower button bevel | `--plat-500` | `#AAAAAA` |
| Frame inner shadow, menu-bar bottom shade | `--plat-600` | `#999999` |
| Etched line dark, disabled text | `--plat-700` | `#888888` |
| Pinstripe dark line, deep bevel | `--plat-750` | `#777777` |
| Pressed button face | `--plat-800` | `#666666` |
| Inactive window outline | `--plat-850` | `#555555` |
| Outline, text | `--plat-black` | `#000000` |
| Focus ring | `--accent-focus` | `#6666CC` |
| Selection fill | `--accent-highlight` | `#333399` |
| Progress cylinder | `--accent-ramp-*` | `#4948A9 → #F1F1F1 → #0E0C68` |
| Movable-alert stripes / frame | `--alert-*` | `#FF6666` / `#FFCCCC` |

Users could pick other accent colours in the Appearance control panel (the guide's scroll-bar figure uses green). Swap the `--accent-*` tokens to re-theme; keep everything else grey.

**How the 3D is built (the core of the look):**

1. A 1px **black outline** around the object.
2. Inside it, 1px **white** along the top and left edges.
3. 1px **grey** (#999/#888/#777) along the bottom and right edges. Push buttons use two shadow pixels (`#AAA` then `#777`).
4. **Raised** objects (buttons, frames, menus) are light top-left. **Recessed** objects (text fields, list boxes, image wells, the content inside a window frame) are the reverse: grey top-left and white bottom-right, just outside their black line.
5. **Etched** lines (separators, group boxes) are a dark line `#888` with a white line 1px below/right.
6. Windows and menus cast a hard 1px black (menus `#222`) shadow to the right and bottom. No blur, ever.

In CSS this is `border: 1px solid #000` plus stacked `box-shadow: inset 1px 1px 0 #fff, inset -1px -1px 0 #999`. See `.mac-window`, `.mac-btn`, `.mac-field`.

## Layout & spacing

Rules from the guide (1× px; the tokens multiply by `--scale`):

- **Between clickable things:** at least 4px, ideally 6px so a focus ring fits (`--space-min`, `--space-gap`).
- **From any control to the edge of a window/dialog:** at least 4px. Keep the inset consistent all round. Push buttons sit 12px from the dialog edge.
- **Between groups of controls:** 16px (`--space-group`).
- **Push buttons:** 20px tall. OK and Cancel are 58×20. Custom labels get at least 8px of padding each side. Buttons in a row are 12px apart, stacked buttons 10px apart. Make a set of buttons the same width (the longest label wins). The default ring (3px outset) is not counted in layout.
- **Checkbox / radio:** 12px box/circle, 5px gap to the label, 18px clickable row height. Stacked rows touch (that gives 6px of visible space). Side-by-side choices are at least 12px apart.
- **Pop-up menus:** 20px tall (18 with the small font), 6px apart vertically, 4px from a related text field.
- **Edit text fields:** 22px tall, 6px apart when stacked.
- **Group boxes:** 10px inside on the sides and bottom, 12px inside at the top. 10px horizontally and 12px vertically to the next group.
- **Static text labels:** 5px from the item they describe; 6px from a label's baseline down to the next item. Left-align labels by default. Right-align them when they end in colons and sit beside fields (`.mac-formrow--inline`).
- **Reading order:** the important thing (icon, message) goes top-left and the buttons go bottom-right.
- **Title bars:** at least 19px tall. **Progress bars:** 12px. **Tool-palette buttons:** 22×22 (fits a 16px icon). **Help button:** 20×21.

Web page rhythm (not in the guide): 40px between page sections (`--space-section`), and a max content width around 1040px.

## Components

All classes are in `components.css`. Platinum has **no hover states**; feedback happens on press. Add hover only to plain text links.

| Component | Looks like | States | Class |
|---|---|---|---|
| **Window** | `#CCC` frame: black, white, 2× `#CCC`, `#999`, then the black content line. 1px black drop shadow. White content area (documents) or `#DDD` (dialogs, panels) | active / inactive (flat `#DDD` frame, `#555` outline, no stripes, dim title) | `.mac-window`, `__body`, `__body--platinum`, `--inactive` |
| **Title bar** | Pinstripe band (white/`#777` 1px lines) across the frame. The centred title and the boxes knock the stripes out with `#CCC` | inactive: no stripes | `.mac-titlebar`, `__title` |
| Close / zoom / collapse boxes | 11px squares with a `#222` outline and a recessed gradient. Close sits far left, collapse far right, zoom just left of collapse | — | `.mac-box--close/--zoom/--collapse` (decorative `span`s; make them `<button>` only if they work) |
| Utility window | Thinner striped bar, small-font title | — | `.mac-window--utility` |
| **Push button** | Rounded rectangle (radius ≈4px), `#DDD` face, white top-left bevel, `#AAA`/`#777` bottom-right, system-font label | pressed: `#666` face, white text · disabled: `#888` outline + text, no bevel · focus: lavender ring | `.mac-btn` (+ `.is-pressed`) |
| **Default button** | Same, plus a 3px ring (black outline, grey fill) that follows the button's state | Return/Enter activates it; flash the pressed state for ~⅛ s | `.mac-btn--default` |
| Bevel button | Square-cornered button with a 2px bevel; holds icons and/or text; works as a push, toggle or tab | on/pressed: recessed `#AAA` | `.mac-bevel` (`aria-pressed`) |
| **Text field** | White, black 1px line, etched outer edge (`#888` top-left, white bottom-right) | focus: 2px `#6666CC` ring · disabled: `#EEE`, grey text | `.mac-field` |
| **Checkbox** | 12px raised square. The check mark overshoots the top-right corner | checked, mixed (dash), pressed (darkened), disabled (grey) | `.mac-check` |
| **Radio** | 12px sphere with a black ring. Selected: recessed with a black dot | on, off, mixed, pressed, disabled | `.mac-radio` |
| **Pop-up menu** | Button-shaped, label on the left, up/down double triangle in an etched cell on the right | disabled | `.mac-select` (native `<select>`) |
| **Menu bar** | `#DDD` strip, white top line, `#999` + black bottom line, rounded top corners, system-font titles | open/current: `#333399` + white | `.mac-menubar` |
| **Menu** | `#DDD` panel, black outline, white/`#999` inner bevel, 1px `#222` shadow; 16px rows; etched separators; shortcuts right-aligned | highlighted: `#333399`; disabled: `#888` | `.mac-menu` |
| **Scroll bar** | 16px: `#AAA` recessed track, `#DDD` beveled arrow buttons, accent-coloured scroll box with grip lines | — | `.mac-scroll` or `html.mac` (WebKit/Blink full; Firefox colours only) |
| **Dialog / alert** | Modal: raised `#DDD` placard. Movable alert: red-tinted stripes and frame. Layout: 32px icon top-left, bold headline, small-font detail, buttons bottom-right | — | `.mac-dialog`, `.mac-window--alert`, `.mac-alert` |
| **Tabs** | Slanted folder tabs with rounded tops and a black outline. Inactive `#CCC`, selected `#EEE` merged into an `#EEE` pane | selected; keyboard focus underline | `.mac-tabs`, `.mac-tab`, `.mac-tabpanel` |
| **List / table** | White, black line, recessed edge. Finder-style header row in beveled `#DDD`; the sorted column is darker `#CCC`. No zebra stripes | selected row `#333399` | `.mac-list`, `.mac-table`, `.mac-header` |
| Group box / separator | 2px etched border. The title in the emphasized small font sits on the line with 3px of knock-out | secondary box: single 1px line | `.mac-groupbox`, `.mac-separator` |
| Progress | 12px, black outline, `#C7C7C7` track, lavender "cylinder" gradient fill | indeterminate = diagonal stripes (not supplied) | `.mac-progress` |
| Placard | Small beveled `#DDD` info strip (e.g. a zoom level next to a scroll bar) | — | `.mac-placard` |
| **Icon treatment** | Images sit in a recessed white **image well**. Icons: 32px, or 16px small, full colour with a black outline, a flat light source from the top-left, no gradients-as-gloss | well selected: `#CCCCFF` | `.mac-well`, `.mac-icon` |

Focus: one ring at a time, 2px lavender hugging the control's black outline (`:focus-visible` in `components.css`).

**Date and time inputs:** use native `<input type="date|time|datetime-local">`. Inside `.mac` they get the text-field look automatically (with or without `.mac-field`); the browser's own picker stays.

### Markup cheatsheet (the full public API)

Every `mac-*` class used in `example.html`, with minimal markup. Anything unprefixed in the example is page layout only.

| Class | Minimal markup |
|---|---|
| `.mac` | `<html class="mac">` |
| `.mac-skip` | `<a class="mac-skip mac-btn" href="#main">Skip to Content</a>` |
| `.mac-menubar`, `__brand`, `__spacer`, `__text` | `<nav class="mac-menubar"><a class="mac-menubar__brand" href="/"><svg…/>Name</a><a href="#work">Work</a><span class="mac-menubar__spacer"></span><span class="mac-menubar__text">Open Today</span></nav>` |
| `.mac-menubar__title` + `.mac-menu` | `<button class="mac-menubar__title" aria-expanded="false">File</button><ul class="mac-menu" role="menu"><li><a role="menuitem" href="#">Open…</a></li></ul>` |
| `.mac-menubar__menu` (title + open menu) | `<div class="mac-menubar__menu"><button class="mac-menubar__title" aria-expanded="true">File</button><ul class="mac-menu" role="menu">…</ul></div>` (the menu hangs below the title; add `hidden` to the `ul` when closed) |
| `.mac-menu` items: `.is-highlighted`, `[aria-checked]`, `__arrow`, `kbd` | `<li><a role="menuitem" class="is-highlighted" href="#">Label <span class="mac-menu__arrow" aria-hidden="true"></span></a></li>` / `<li><a role="menuitemradio" aria-checked="true">Editorial</a></li>` / `<li><a role="menuitem" href="#">New <kbd>⌘N</kbd></a></li>` / `<li><hr class="mac-menu__sep"></li>` |
| `.mac-window`, `__body`, `__body--platinum`, `__body--flush`, `--inactive`, `--utility`, `--alert` | `<article class="mac-window"><div class="mac-titlebar">…</div><div class="mac-window__body">…</div></article>` |
| `.mac-titlebar`, `__title` | `<div class="mac-titlebar"><h2 class="mac-titlebar__title">Rates</h2></div>` (see title-bar rule below) |
| `.mac-box--close/--zoom/--collapse` | `<span class="mac-box mac-box--close" aria-hidden="true"></span>` |
| `.mac-btn`, `--default`, `.is-pressed` | `<button class="mac-btn mac-btn--default">Send</button>` |
| `.mac-buttons`, `--start`, `--stack` | `<div class="mac-buttons"><button class="mac-btn">Cancel</button><button class="mac-btn mac-btn--default">OK</button></div>` — **right-aligned by default** (dialog rule); add `--start` for calls to action inside body copy or cards |
| `.mac-bevel` | `<a class="mac-bevel" href="#contact">Ask About This</a>` |
| `.mac-field` | `<input class="mac-field" id="n">` / `<textarea class="mac-field">` |
| `.mac-formrow`, `--inline` | `<div class="mac-formrow mac-formrow--inline"><label for="n">Name:</label><input class="mac-field" id="n"></div>` |
| `.mac-check input.is-mixed` | `<label class="mac-check"><input type="checkbox" class="is-mixed"> All Pages</label>` (static mixed dash, same look as `:indeterminate`; also set `.indeterminate = true` in script so assistive tech hears "mixed") |
| `.mac-check`, `.mac-radio`, `.mac-choices`, `--column` | `<div class="mac-choices"><label class="mac-radio"><input type="radio" name="w"> Soon</label>…</div>` (16px below the group before the next field) |
| `.mac-hero`, `__title`, `__lede` | `<div class="mac-window__body mac-window__body--platinum mac-hero"><div><h1 class="mac-hero__title">…</h1><p class="mac-hero__lede">…</p></div><fieldset class="mac-groupbox"><legend>Opening Hours</legend><dl class="mac-kv">…</dl></fieldset></div>` |
| `.mac-address` | `<address class="mac-address">Main Street 1<br>1234 AB Town<br><a href="tel:+31101234567">010 123 4567</a></address>` |
| `.mac-required`, `.mac-error` | `<div class="mac-formrow mac-formrow--inline"><label for="e">Email:<span class="mac-required" aria-hidden="true">*</span></label><input class="mac-field" id="e" required aria-describedby="e-err"><p class="mac-error" id="e-err" hidden>Type an address like name@example.com.</p></div>` |
| `.mac-select` | `<select class="mac-select"><option>Editorial</option></select>` |
| `.mac-groupbox`, `--secondary` | `<fieldset class="mac-groupbox"><legend>Timeline</legend>…</fieldset>` |
| `.mac-separator`, `--vertical` | `<hr class="mac-separator">` |
| `.mac-tabs`, `.mac-tab`, `.mac-tabpanel` | `<ul class="mac-tabs" role="tablist"><li class="mac-tab" role="presentation"><button role="tab" aria-selected="true" aria-controls="p1">Bio</button></li></ul><div class="mac-tabpanel" role="tabpanel" id="p1">…</div>` |
| `.mac-list`, `.mac-table` | `<ul class="mac-list" role="listbox"><li role="option" aria-selected="true">Item</li></ul>` / `<table class="mac-table">` |
| `.mac-table tr.is-selected` | `<tr class="is-selected" aria-selected="true"><td>Poster.tiff</td><td>2.1 MB</td></tr>` (selected row, `#333399` + white) |
| `.mac-header` | `<div class="mac-header"><span>Poster</span><span>2025</span></div>` (Finder-style strip under a title bar) |
| `.mac-placard` | `<span class="mac-placard">100%</span>` |
| `.mac-well`, `.mac-icon`, `--small` | `<div class="mac-well"><img src="…" alt="…"></div>` |
| `.mac-progress` | `<progress class="mac-progress" max="100" value="70" aria-label="Bookings"></progress>` |
| `.mac-dialog`, `.mac-alert`, `__icon`, `__message`, `__detail` | `<div class="mac-dialog"><div class="mac-alert"><svg class="mac-alert__icon"/><div><p class="mac-alert__message">…</p><p class="mac-alert__detail">…</p></div><div class="mac-buttons">…</div></div></div>` |
| `.mac-kv` | `<dl class="mac-kv"><div><dt>Monday:</dt><dd>8:00–17:00</dd></div></dl>` |
| `.mac-pricelist`, `__name`, `__price`, `__desc` | `<ul class="mac-pricelist"><li><h3 class="mac-pricelist__name">Sourdough</h3><span class="mac-pricelist__price">€4.50</span><p class="mac-pricelist__desc">800 g, baked daily.</p></li></ul>` |
| `.mac-desktop-heading`, `.mac-desktop-text` | `<h2 class="mac-desktop-heading">Selected Work</h2>` / `<footer class="mac-desktop-text"><p>…</p></footer>` |
| `.mac-scroll` | `<div class="mac-scroll" style="overflow:auto">` (only needed outside `html.mac`) |
| `.mac-label`, `.mac-small`, `--emphasized`, `.mac-dim`, `.mac-visually-hidden` | `<span class="mac-small mac-dim">Caption</span>` |

### Content patterns

- **Key–value rows** (opening hours, specs, facts): `.mac-kv`, the Get Info layout — bold small-font labels right-aligned with a colon, values left.
- **Price list** (item, description, price): `.mac-pricelist`. Name and price share the first line in the system font at full size; the description sits below in dim small text; etched lines separate items. Never shrink the price to caption size.
- **Document browser:** show a compact menu bar, a white document list with a dark selection highlight, and a separate preview window for the selected item. Use pinstripes on the active window and a flat platinum title bar on its inactive neighbour. Use a recessed well for artwork. See figure 5-1 for the window states.
- **Address / contact block:** its own small window (title bar "Visit Us" as the `<h2>`) or a group box in the contact window, holding `<address class="mac-address">`: street, town, then phone and email as `tel:`/`mailto:` links that show the full number and address. Not only in the desktop-text footer.
- **Required fields and errors:** label with colon plus `<span class="mac-required" aria-hidden="true">*</span>`, `required` on the control (already announced; `aria-required="true"` only on custom widgets), and a small note above the form ("* Required"). Inline error: `.mac-error` under the field (a small yellow caution disc + bold small-font dark-red sentence), linked with `aria-describedby`; `aria-invalid="true"` turns the field's line dark red. Phrase it like an alert detail: what to do, no blame. Keep a stop alert for problems not tied to one field.
- **Option groups:** radios and checkboxes sit in `.mac-choices` (usually in a group box). A `.mac-choices` row, or a loose checkbox line, keeps 16px (`--space-group`) before the next field.
- **Footer:** plain white text straight on the desktop colour (`.mac-desktop-text`), no window around it. A full address belongs in the address window above, not only here.

## Voice & copy

From the Mac OS 8 guide and the 1992 *Macintosh Human Interface Guidelines* it builds on:

- **Buttons are verbs**, one word if possible and never more than three: "Save", "Send", "Discard", not "Yes"/"No". If OK would be vague, use the action ("Delete", "Continue").
- **Title case** (caps/lowercase) for buttons, menu titles and items, checkbox and radio labels, tab names, group-box titles, window titles **and page headings (h1–h3)**, which play the role of window titles. Lowercase articles, short prepositions and conjunctions: "Save As…", "Within a Month", "Selected Work".
- **Sentence case** for anything that reads as a sentence: body copy, taglines under a heading, alert messages and details, captions, and field prompts phrased as a question or sentence ("Tell me about it:").
- **Ellipsis (…) means "more input needed"**: put it only on a command that opens a dialog or form asking for more information before anything happens ("Preferences…", "New Order…" opening a modal form). Don't use it for commands that act immediately, for links that just jump to another part of the page (a "Get in Touch" link to `#contact` has **no** ellipsis), or just because an alert might follow. Drop it from the title of the window it opens. Use the real "…" character.
- **Alerts:** a short bold headline saying what happened, then a plain-text detail saying why and what the user can do. Describe the situation; don't judge or blame. Use the user's words, not jargon or error codes. A note alert says "here's something to know", a caution alert warns before something risky (Cancel plus a go-ahead button), and a stop alert says something can't be done (OK only).
- **Destructive defaults:** if the likely choice destroys something, consider making Cancel the default.
- **Cancel** is always mapped to Esc (and ⌘-period on the Mac).
- Label checkboxes positively ("Send Me the Newsletter", not "Don't Send…").
- Use a colon after a field label that sits beside its control ("Name:"). Don't use one before a list that completes the sentence.
- Say "click" (not "click on"), "document" (not "file") and "window"/"dialog".

## Interaction principles

Paraphrased from the guides, still useful on the web:

- **Appearance may change; layout doesn't.** Build from the standard parts and tokens so a theme swap (accent colour, font) never breaks spacing.
- **Same behaviour, same look.** A pop-up always shows the double triangle; a checkbox is always independent; radios always come in groups of 2–7.
- **Feedback on press, not on hover.** Buttons invert while held and act on release inside the button. Keyboard activation flashes the pressed state for about ⅛ s.
- **Keyboard first-class:** Tab and Shift-Tab move focus, one focus ring at a time, Return triggers the default button, Esc cancels.
- **Prefer modeless.** The guides rank movable, non-blocking dialogs above modal ones. On the web: inline panels before modal overlays.
- **Forgiveness:** warn before destructive actions, and make Cancel easy to reach.
- **Context menus never hold unique commands.** Anything in a right-click menu must also exist in the main navigation.
- **Sliders change settings; scroll bars show position.** Don't mix them up.
- **Perceived stability:** fixed positions (menu bar on top, buttons bottom-right) help people learn the interface.

## Adapting to a modern website

- **Web layout:** use a document list and a focused preview for a browser, standalone windows for groups of information, and a menu bar for section links. Let windows stack on a narrow screen.
- **Title-bar rule.** If the window has a visible heading of its own (in its body or just above it on the desktop), the title-bar text is decoration: a `<span class="mac-titlebar__title" aria-hidden="true">`. If the title bar is the window's **only** visible label, it must be the real heading: `<h2 class="mac-titlebar__title">` (or `h3`), not `aria-hidden`, and don't repeat it in the body. Close/zoom boxes that do nothing are always `aria-hidden="true"`.
- **Real elements:** `<nav>` for the menu bar, `<button>`/`<a>` for buttons, `<fieldset>/<legend>` for group boxes, native `<select>`, `<progress>`, `<input type=checkbox|radio>` restyled with `appearance:none`, and ARIA tabs with arrow-key support (see `example.html`).
- **Contrast:** black on `#DDD` is 15:1, white on `#333399` is 10:1, and the lavender ring on `#DDD` is 3.5:1 (passes non-text 3:1). `#888` disabled text fails AA, so use it **only** for disabled controls. For secondary text use `--text-dim` `#555` (5.5:1), not the original `#666` (4.2:1 on `#DDD`).
- **Size:** `--scale: 1.25` makes 20px buttons 25px tall. On touch screens raise to `--scale: 1.5` or add `min-height: 44px` to primary controls. Keep inputs at ≥16px text so iOS doesn't zoom.
- **Responsive:** windows go full-width and stack below ~600px. Remove the menu bar's rounded corners on phones. Card grids use `repeat(auto-fill, minmax(min(100%, 290px), 1fr))`. Put `minmax(0, 1fr)` on grid parents so nowrap titles can't overflow.
- **Motion:** none. Platinum didn't animate. `components.css` zeroes transitions under `prefers-reduced-motion`, and you shouldn't add any elsewhere.
- **Dark mode:** there isn't one; the style is a light material. Set `color-scheme: light` (done in tokens) rather than inventing a dark Platinum.
- **Forced colours / high contrast:** stripes and clip-path tabs are dropped and outlines become `CanvasText` (handled in `components.css`).
- **How much to apply:** the full look suits portfolios, retro products and playful landing pages. For a light touch, keep just the grey surface, 1px bevelled buttons, the lavender focus ring and the pinstriped title on one hero panel.
- **Page background:** the guide doesn't define one. A mid blue-grey (`--desktop: #5B6B94`) keeps white headings legible (5.4:1).

## Common mistakes

| Mistake | Fix |
|---|---|
| Every content card has active-window pinstripes | Group related items in a document list and give the active preview window the striped title. |
| Blurred `box-shadow`s, gradients or rounded cards everywhere | Use hard 1px offsets only. Rounded corners are for push buttons, tabs and the menu-bar top, nothing else. |
| Scaling bevel lines with the UI (2px or 3px borders) | Bevels and outlines stay exactly 1px. Only sizes and gaps scale. |
| Using Chicago-like pixel fonts for everything, or a thin font for buttons | System font (Chivo 700) for UI labels, the Geneva/Verdana stack for reading text. A pixel font only for big display text. |
| Mixing Windows 95 cues (navy title bar, `#C0C0C0`, square buttons, a ✕ on the right) | Platinum uses `#DDD`/`#CCC` greys, pinstripes, rounded push buttons, the close box on the left and the collapse box on the right. |
| Pinstripes made with a gradient wider than 1px, or blurry at fractional zoom | Use `repeating-linear-gradient(#fff 0 1px, #777 1px 2px)` on whole-pixel heights. |
| Title text sitting on top of the stripes | The title (and every box) gets a `#CCC` background with padding so the stripes stop around it. |
| Hover colour changes on buttons | No hover. Show the pressed state (`:active`) and a lavender focus ring. |
| Default button without spacing for its ring | The ring is 3px outside the button. Leave margin so neighbours don't collide. |
| `#888` or `#666` used for normal secondary text | `#555` (`--text-dim`) for AA. Grey text means "disabled" in this style. |
| Accent colour everywhere | The accent only marks focus, selection, progress and the scroll box. Everything else is grey. |
| Fake desktop (draggable windows, Finder, trash can) | Keep it a normal scrolling site. Chrome is decoration around real content. |
| Copying Apple's icons or the rainbow logo into the menu bar | Draw your own simple outlined icons. Use your own mark at the far left of the menu bar. |
| Zebra-striped tables or lists | Platinum lists are plain white. Mark selection with a `#333399` fill. |
| Emoji as icons or illustrations (⭐ 🌿 🎶) | Draw simple 1-bit-style outlined SVG icons in black/grey; emoji are full-colour modern glyphs |

## Legal

- Write your own copy. Paraphrase the guides and don't paste their text.
- Don't use Apple's logos (including the rainbow/3D Apple in the menu bar), system icons, alert icons (talking face, stop hand), cursors or screenshots.
- Don't embed, self-host or redistribute Charcoal, Chicago, Geneva or Monaco. Use the Google Fonts and system stacks in `tokens.css`.
- Describe the work as "inspired by the Mac OS 8 platinum appearance". Never imply it is affiliated with or endorsed by Apple. "Mac OS", "Macintosh", "Charcoal", "Chicago" and "Geneva" are Apple trademarks.
