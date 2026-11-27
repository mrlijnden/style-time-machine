---
name: ui-style-office-2007
description: Use when styling, theming or branding a website/app to look like the 2007 Microsoft Office "Fluent" UI (Word/Excel/PowerPoint 2007, Office Fluent licensing guidelines 2006–2010) — e.g. "Office 2007 look", "Ribbon UI", "Fluent ribbon with Office Button", "Quick Access Toolbar", "blue Luna-Office ribbon", "Word 2007 style", "retro Office look".
---

# 2007 Microsoft Office "Fluent" UI (Microsoft, 2006–2010)

## Overview

The 2007 Office look replaces menus and toolbars with the **Ribbon**: a 91px rounded, light-blue gradient band of **groups** (carved borders, flat caption strip at the bottom, a tiny diagonal **Dialog Box Launcher**) under a flat 23px tab strip whose selected tab is a white rounded tab fused into the Ribbon. Above it sits a 30px beveled title bar with the round, glassy **Application ("Office") Button** half-overlapping it, the carved **Quick Access Toolbar**, and a centred "Document – Application" title. Every hover is a **soft yellow-orange gradient**, every press a darker orange. Content sits on a white page floating on a deep blue gradient workspace, with a 23px two-tone **status bar** and zoom slider at the bottom.
Source: [2007 Microsoft Office System User Interface Design Guidelines (2006)](https://aresluna.org/ui-style-guides/Windows%20Office/2007%20Microsoft%20Office%20System%20User%20Interface%20Design%20Guidelines%20(2006).pdf) on aresluna.org.

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `css/office2007/`) — every style skill ships files with these names. `tokens.css` `@import`s **Open Sans** (stand-in for Segoe UI), **Carlito** (Calibri-metric) and **Caladea** (Cambria-metric) from Google Fonts.
2. Link `tokens.css` first, then `components.css`.
3. Put `class="fluent-root"` on `<html>` (themed page scrollbars) and `class="fluent"` on `<body>`. Light only: `color-scheme: light` (2007 Blue had no dark mode; Silver/Black schemes are out of scope).
4. Build the window as `.fluent-app` → `.fluent-chrome` (title bar, tab strip, Ribbon; sticky) → `main.fluent-workspace` → `article.fluent-page.fluent-doc` → `footer.fluent-statusbar` (sticky bottom).
5. **Read `example.html` before building** — it is the markup reference for the Ribbon, Application Menu, ScreenTips, contextual tab, Mini Toolbar, KeyTips, galleries and dialogs, with the JS that drives them.

## Quick reference

| Token | Value | Note |
|---|---|---|
| `--fluent-titlebar-h` | `30px` | beveled gradient title bar (stated p. 63) |
| `--fluent-appbtn-size` | `36px` | round Application Button (stated p. 55) |
| `--fluent-qat-h` / `--fluent-qat-gap` | `22px` / `8px` | QAT height; 6–10px from the button (stated p. 58) |
| `--fluent-tabstrip` / `-h` | `#bfdbff` / `23px` | flat tab background, no gradient (stated p. 65, colour observed) |
| `--fluent-ribbon-h` / `-inset` | `91px` / `5px` | Ribbon height; gap to window sides (stated p. 69) |
| `--fluent-ribbon-bg` | `#dbe6f4 → #c9d9ed → #e7f2ff` | beveled Ribbon/group gradient (observed) |
| `--fluent-ribbon-border` | `#8db2e3` | Ribbon outline (observed) |
| `--fluent-group-border-dark/-light` | `#9ebfdb` / `#f1f7fd` | carved group edges (stated p. 71, observed) |
| `--fluent-group-label-bg` / `-h` | `#c1d8f1` / `15px` | flat caption strip (stated p. 72) |
| `--fluent-launcher` | `15px` | Dialog Box Launcher square (stated p. 74) |
| `--fluent-hover-bg` / `-border` | `#fffdeb → #ffe590 → #ffd54f` / `#dbce99` | control hover (observed p. 117 fig.) |
| `--fluent-pressed-bg` | `#f8c98a → #f59f2f → #f28d1b` | pressed (observed pp. 52, 58) |
| `--fluent-checked-bg` | `#fde6be → #fbc26a` | selected/toggled |
| `--fluent-text-ui` | `#15428b` | tab names, status ink (observed) |
| `--fluent-text-group` | `#2e5c9a` | group labels, app name (observed `#3e6aaa`, darkened) |
| `--fluent-workspace` | `#a0bfe9 → #547cb0 → #6590cb` | document backdrop (observed) |
| `--fluent-status-h` | `23px` | status bar (stated p. 79) |
| `--fluent-scroll-w` | `17px` | scrollbar track (stated p. 74) |
| `--fluent-tip-width` / `-image` | `210px` / `318px` | ScreenTip fixed widths (stated p. 117) |
| `--fluent-icon-large/-small` | `32px` / `16px` | control icons (stated p. 29) |

## Typography

- **Original:** chrome in **Segoe UI 9 pt** (12px) — tabs, group labels (≈11px), menus, ScreenTips, status bar. Documents use the 2007 Office theme fonts: **Calibri 11 pt** body, **Cambria** headings.
- **Web substitutes:** `--fluent-font-ui` = `"Segoe UI", "Open Sans", Tahoma, sans-serif` (use the system Segoe UI where present; Open Sans is its closest free relative). `--fluent-font-body` = `Calibri, Carlito, …`; `--fluent-font-head` = `Cambria, Caladea, Georgia, serif` (Carlito/Caladea are metric-compatible, OFL/Apache). Never embed Segoe UI, Calibri or Cambria files.
- **Roles:**
  - Title bar, tabs, Ribbon labels, menus, dialog text: `12px` regular. Group labels and status bar: `11px`.
  - Menu/gallery category headings and ScreenTip titles: `12px` bold.
  - Document "Title" style (`.fluent-doc-title`): Cambria `35px` (26 pt) in `#17365d` over a 1px accent-blue rule. "Subtitle": Cambria italic 16px accent blue.
  - "Heading 1" (`h2` in `.fluent-doc`): Cambria 19px bold `#365f91`. "Heading 2" (`h3`): 17px bold accent blue.
  - Body: Calibri `15px` (11 pt), line-height 1.15, 13px paragraph spacing.

## Colour

| Role | Token | Value |
|---|---|---|
| Title bar | `--fluent-titlebar` | `#e3ebf6 → #cddff6 → #e1f0ff` (beveled) |
| Tab strip / window sides | `--fluent-tabstrip` | `#bfdbff` flat |
| Ribbon + group fill | `--fluent-ribbon-bg` | soft vertical gradient, darkest at mid-height |
| Group caption strip | `--fluent-group-label-bg` | `#c1d8f1` flat; text `#2e5c9a` |
| Chrome ink | `--fluent-text-ui` | `#15428b` |
| Menu ink / heading strip | `--fluent-text-menu` / `--fluent-menu-heading` | `#00156e` / `#dde7ee` |
| Menu surface / icon gutter / border | `--fluent-menu-bg` / `-icon-col` / `-border` | `#fafafa` / `#e9eeee` / `#868686` |
| Hover → pressed → selected | `--fluent-hover-bg` → `--fluent-pressed-bg` → `--fluent-checked-bg` | pale yellow → orange → amber |
| Workspace | `--fluent-workspace` | blue gradient with a darker band at ~70% |
| Document theme | `--fluent-accent1` … `--fluent-accent6` | `#4f81bd #c0504d #9bbb59 #8064a2 #4bacc6 #f79646`; dark text `#1f497d` |
| Disabled | `--fluent-text-disabled` | `#8d8d8d` + greyed icons |
| Error | `--fluent-error` | `#c00000` |

**How the 3D is built:** never with bevel pairs on every control. Depth comes from (1) **vertical gradients** that are lighter at the top (title bar, Ribbon, QAT, status bar), (2) **"carved" double lines** — one dark blue line plus one white line — around groups and the QAT, (3) a **soft drop shadow** under the Ribbon so it floats over the workspace, (4) **glossy two-stop fills** (a hard step at ~40–50%) on hover/pressed/scrollbar thumbs, and (5) the glassy radial gradient + highlight + shadow of the round Application Button. Buttons are **flat at rest**: no border until hovered.

## Layout & spacing

- **Window stack (top → bottom):** 30px title bar → 23px tab strip → 91px Ribbon inset 5px from both sides with rounded corners → document workspace → 23px status bar.
- **Application Button:** `36px` circle at top-left (`top: 3px; left: 4px`), mostly inside the title bar, overlapping the tab strip; tabs start ~46px from the left so it never covers them.
- **QAT:** 22px tall, starts 6–10px from the button, left end carved in an arc concentric with the button, rounded right end; the customize arrow is a separate flat glyph ~5px to its right.
- **Groups:** separated by `2px`, rounded `3px`, caption strip `15px` along the full bottom width, launcher `15×15` bottom-right. Body area ≈66px tall: either one **large control** (32px icon, label below, up to two lines, dropdown arrow under the label) or columns of **three stacked 22px small controls** (16px icon, label right, one line), or **two vertically distributed** controls.
- **Document:** A4 page `794px` wide, 72–76px padding, white with a 1px dark outline and offset shadow, centred on the workspace with 14px top gap.
- **Dialogs:** 4px frame around a bordered body, 10–12px padding, 8px between field rows, buttons right-aligned with 6px gaps, 23px tall, min 75px wide.
- **Option groups:** checkboxes/radios 5px apart; `--fluent-space-group` (12px) enforced after the group.
- **Heading semantics rule:** title-bar text is decoration (`<span class="fluent-title">`, "Document – Application"). The page's single `<h1>` is the document Title inside `.fluent-page`. Ribbon groups use `role="group"` + `aria-label`, not headings; dialog titles are `<h2>`.

## Components

| Component | Look & states | Class |
|---|---|---|
| Window | 1px `#3b5a82` frame, rounded top; `--maximized` drops it | `.fluent-app`, `.fluent-chrome` |
| Title bar | beveled gradient, centred title, monochrome caption buttons (close turns red on hover) | `.fluent-titlebar`, `.fluent-title(__doc/__app)`, `.fluent-captions`, `.fluent-caption(--close)` |
| Application Button | round glass, orange glow on hover (fades out), dark orange while open | `.fluent-appbtn`, `__logo` |
| Application Menu | blue frame; left pane of 32px commands with separators; right pane of recent items, replaced by a sub-pane on hover (300ms); bottom buttons | `.fluent-appmenu`, `__panes/__left/__right/__item(--sub)/__sep/__heading/__recent/__rich/__foot` |
| Quick Access Toolbar | carved pill with 16px icon buttons + flat customize arrow | `.fluent-qat`, `__btn`, `.fluent-qat__more` |
| Tabs | flat strip; hover = glowing rounded rect; selected = white rounded tab joined to Ribbon with curved feet; contextual tabs tinted with a coloured label in the title bar | `.fluent-tabstrip`, `.fluent-tabs`, `.fluent-tab(--contextual)`, `.fluent-ctxlabel`, `.fluent-help` |
| Ribbon & groups | rounded floating band; carved groups brighten on hover; flat caption; launcher | `.fluent-ribbon(--minimized)`, `__panel`, `.fluent-group`, `__body`, `__label`, `.fluent-launcher` |
| Large / small controls | flat at rest; hover yellow, press orange, `aria-pressed="true"` amber; disabled greyed | `.fluent-btn-large`, `.fluent-btn-small`, `.fluent-arrow`, `.fluent-stack(--two)`, `.fluent-row`, `.fluent-btngroup` |
| Combo / select | `#eaf2fb` at rest, white + orange arrow cell on hover | `.fluent-combo`, `.fluent-select` |
| Gallery | white well of thumbnails, up/down/more arrows stacked; hover = orange frame + live preview; dropdown = grid in a menu | `.fluent-gallery`, `__items`, `__item`, `__swatch`, `__nav`, `__grid` |
| Menu | `#fafafa`, icon gutter, `#dde7ee` heading strip, orange-boxed checks | `.fluent-menu`, `__heading`, `__item`, `__sep` |
| Enhanced ScreenTip | 210/318px, white→blue gradient, bold title + (shortcut), indented description, "Press F1 for more help." footer; 900ms delay, 5px below the Ribbon | `.fluent-screentip(--image)`, `__title/__body/__foot` |
| KeyTips | small grey-white labels on Alt | `.fluent-keytip` |
| Mini Toolbar | translucent toolbar 11px above the pointer after a mouse selection | `.fluent-minibar` |
| Checkbox / radio | 13px, `#abc1de` outline, grey gradient well, navy tick/dot | `.fluent-check`, `.fluent-radio` |
| Text field | white, `#abc1de` border, blue on hover/focus; includes `date`, `time`, `datetime-local` | `.fluent-field` |
| Push button | blue-white gloss, orange on hover; default adds navy border + inner blue ring | `.fluent-btn(--default)`, `.fluent-buttons(--start)` |
| Dialog / alert | `<dialog>` with title-bar gradient strip, framed gradient body, warning icon | `.fluent-dialog(--wide)`, `__titlebar/__title/__body`, `.fluent-alert__row/__icon/__msg` |
| Scrollbars | 17px sunken track, beveled 15px thumb with 4 grip lines, orange on hover | `.fluent-scroll`, `html.fluent-root` |
| Status bar | left status cells with etched separators; darker right half with view buttons, % and zoom slider | `.fluent-statusbar`, `__left/__item/__right`, `.fluent-viewbtn`, `.fluent-zoom(__value/__step/__slider)` |
| Workspace / page | blue gradient backdrop; A4 white page with theme typography | `.fluent-workspace`, `.fluent-page(--web)`, `.fluent-doc`, `.fluent-doc-title`, `.fluent-doc-subtitle` |
| Table | Word "Medium Shading 1 – Accent 1": accent header, banded rows | `.fluent-table-wrap`, `.fluent-table` |
| Mobile navigation | tabs stay one row (labels shrink); groups collapse to one large button that drops the group down | `.fluent-group--collapsible`, `.fluent-group__collapsed(-icon)` |

### Markup cheatsheet

| Class | Minimal markup |
|---|---|
| `.fluent-app`, `.fluent-chrome` | `<div class="fluent-app"><div class="fluent-chrome">…title bar, tabs, ribbon…</div><main class="fluent-workspace">…</main><footer class="fluent-statusbar">…</footer></div>` |
| `.fluent-titlebar` | `<header class="fluent-titlebar"><button class="fluent-appbtn" aria-expanded="false"><svg class="fluent-appbtn__logo">…</svg></button><div class="fluent-qat" role="toolbar"><button class="fluent-qat__btn" aria-label="Print">…</button></div><button class="fluent-qat__more" aria-label="Customize Quick Access Toolbar"></button><span class="fluent-title"><span class="fluent-title__doc">Home</span> – <span class="fluent-title__app">Brand</span></span><div class="fluent-captions"><button class="fluent-caption">…</button><button class="fluent-caption fluent-caption--close">…</button></div></header>` |
| `.fluent-ctxlabel` | `<span class="fluent-ctxlabel" hidden>Enquiry Tools</span>` (positioned over its contextual tabs by script) |
| `.fluent-appmenu` | `<div class="fluent-appmenu" role="menu" hidden><div class="fluent-appmenu__panes"><div class="fluent-appmenu__left"><button class="fluent-appmenu__item"><svg>…</svg><span><u>N</u>ew</span></button><div class="fluent-appmenu__sep"></div></div><div class="fluent-appmenu__right"><p class="fluent-appmenu__heading">Recent</p><a class="fluent-appmenu__recent" href="#"><u>1</u><span>Item</span></a></div></div><div class="fluent-appmenu__foot"><button class="fluent-btn">Options</button></div></div>` |
| `.fluent-tabstrip`, `.fluent-tab` | `<div class="fluent-tabstrip"><div class="fluent-tabs" role="tablist"><button class="fluent-tab" role="tab" aria-selected="true" aria-controls="p1">Home</button><button class="fluent-tab fluent-tab--contextual" role="tab" hidden>Format</button></div><button class="fluent-help">?</button></div>` |
| `.fluent-ribbon`, `.fluent-group` | `<div class="fluent-ribbon"><div class="fluent-ribbon__panel" role="tabpanel" id="p1"><div class="fluent-group" role="group" aria-label="Contact"><div class="fluent-group__body">…</div><div class="fluent-group__label">Contact</div><button class="fluent-launcher" aria-label="More contact options"></button></div></div></div>` |
| `.fluent-group--collapsible` | add `--collapsible` and a first child `<button class="fluent-group__collapsed" aria-expanded="false"><span class="fluent-group__collapsed-icon"><svg>…</svg></span>Contact<span class="fluent-arrow"></span></button>` (collapses below 760px) |
| `.fluent-btn-large`, `.fluent-btn-small`, `.fluent-stack` | `<button class="fluent-btn-large"><svg>…</svg>Book a Call</button>` · `<div class="fluent-stack"><a class="fluent-btn-small" href="tel:…"><svg>…</svg>Call</a>…</div>` (add `.fluent-stack--two` for two distributed controls) |
| `.fluent-btngroup`, `.fluent-arrow` | `<div class="fluent-btngroup" role="group"><button aria-pressed="true">Monthly</button><button aria-pressed="false">Yearly</button></div>` · `<span class="fluent-arrow"></span>` |
| `.fluent-combo`, `.fluent-select` | `<select class="fluent-combo">…</select>` (in Ribbon) · `<select class="fluent-select">…</select>` (in forms) |
| `.fluent-gallery` | `<div class="fluent-gallery"><div class="fluent-gallery__items"><button class="fluent-gallery__item" aria-pressed="false"><span class="fluent-gallery__swatch"></span>Name</button></div><div class="fluent-gallery__nav"><button>▲</button><button>▼</button><button>more</button></div></div>`; dropdown: `<div class="fluent-menu"><div class="fluent-menu__heading">All</div><div class="fluent-gallery__grid">…items…</div></div>` |
| `.fluent-menu` | `<div class="fluent-menu" role="menu"><div class="fluent-menu__heading">Title</div><button class="fluent-menu__item" role="menuitemcheckbox" aria-checked="true">Undo</button><div class="fluent-menu__sep"></div></div>` |
| `.fluent-menu--inline`, `.fluent-menu__shortcut`, `.fluent-menu__item--sub` | `<div class="fluent-menu fluent-menu--inline" role="menu"><button class="fluent-menu__item" role="menuitem"><span><u>P</u>aste</span><span class="fluent-menu__shortcut">Ctrl+V</span></button><button class="fluent-menu__item fluent-menu__item--sub" role="menuitem" aria-haspopup="true"><span>More</span></button></div>` (`--inline` draws the menu in the flow; wrap labels with access keys in a `<span>`; the Ribbon control that owns an open menu gets `aria-expanded="true"` and stays orange) |
| `.fluent-dropdown` | `<ul class="fluent-dropdown" role="listbox"><li class="fluent-dropdown__option" role="option" aria-selected="true">Calibri (Body)</li><li class="fluent-dropdown__option" role="option" aria-disabled="true">…</li></ul>` (open list of a combo/select, drawn statically) |
| `.fluent-screentip` | `<div class="fluent-screentip" role="tooltip"><p class="fluent-screentip__title">Print (Ctrl+P)</p><div class="fluent-screentip__body"><p>Description.</p></div><div class="fluent-screentip__foot">Press F1 for more help.</div></div>` |
| `.fluent-keytip`, `.fluent-minibar` | `<div class="fluent-keytip">H</div>` · `<div class="fluent-minibar" role="toolbar"><button class="fluent-btn-small">…</button></div>` |
| `.fluent-workspace`, `.fluent-page` | `<main class="fluent-workspace"><article class="fluent-page fluent-doc"><h1 class="fluent-doc-title">Brand</h1><p class="fluent-doc-subtitle">Tagline</p>…</article></main>` |
| `.fluent-hero` | `<section class="fluent-hero"><div><h1 class="fluent-doc-title">…</h1>…</div><aside class="fluent-hero__aside"><h2>Opening hours</h2><dl class="fluent-kv">…</dl></aside></section>` |
| `.fluent-kv` | `<dl class="fluent-kv"><div><dt>Monday</dt><span class="fluent-kv__leader" aria-hidden="true"></span><dd>08:30–17:30</dd></div></dl>` (add `.is-today` to a row) |
| `.fluent-pricelist` | `<ul class="fluent-pricelist"><li class="fluent-pricelist__row"><div class="fluent-pricelist__head"><h3 class="fluent-pricelist__name">Item</h3><span class="fluent-pricelist__leader"></span><span class="fluent-pricelist__price">£65 a month</span></div><p class="fluent-pricelist__desc">…</p></li></ul>` |
| `.fluent-table` | `<div class="fluent-table-wrap"><table class="fluent-table"><thead>…</thead><tbody><tr aria-selected="true">…</tr></tbody></table></div>` (`aria-selected="true"` on a row = selection tint) |
| `.fluent-address`, `.fluent-docfooter` | `<address class="fluent-address">…<a href="tel:+441134960721">0113 496 0721</a></address>` · `<footer class="fluent-docfooter"><span>…</span><span>Page 1</span></footer>` |
| Form classes | `<p class="fluent-legend">Fields marked <span class="fluent-req">*</span> are required.</p><div class="fluent-field-row"><label class="fluent-label" for="n">Name <span class="fluent-req" aria-hidden="true">*</span></label><div><input class="fluent-field" id="n" required aria-describedby="n-err" aria-invalid="true"><p class="fluent-error" id="n-err">Type your name.</p></div></div>` |
| `.fluent-options`, `.fluent-section` | `<fieldset class="fluent-options"><legend class="fluent-section">How should we meet?</legend><label class="fluent-option"><input type="radio" class="fluent-radio" name="m"> Phone</label></fieldset>` (`--inline` for a row) |
| `.fluent-btn`, `.fluent-buttons` | `<div class="fluent-buttons"><button class="fluent-btn fluent-btn--default">OK</button><button class="fluent-btn">Cancel</button></div>` — right-aligned by default; `--start` for left |
| `.fluent-btn--pressed` | `<button class="fluent-btn fluent-btn--pressed">OK</button>` (static pressed state, same as `:active`) |
| `.fluent-dialog` | `<dialog class="fluent-dialog"><div class="fluent-dialog__titlebar"><h2 class="fluent-dialog__title">Title</h2><button class="fluent-caption fluent-caption--close">…</button></div><div class="fluent-dialog__body">…</div></dialog>` |
| Alert | `<div class="fluent-alert__row"><svg class="fluent-alert__icon">…</svg><p class="fluent-alert__msg"><strong>Clear the form?</strong>Consequence.</p></div>` |
| `.fluent-statusbar` | `<footer class="fluent-statusbar"><div class="fluent-statusbar__left"><span class="fluent-statusbar__item">Page: 1 of 1</span></div><div class="fluent-statusbar__right"><button class="fluent-viewbtn" aria-pressed="true">…</button><div class="fluent-zoom"><output class="fluent-zoom__value">100%</output><button class="fluent-zoom__step">−</button><input class="fluent-zoom__slider" type="range"><button class="fluent-zoom__step">+</button></div></div></footer>` |

### Content patterns

- **(a) Key–value rows** (`.fluent-kv`): label left, value right, joined by a dotted Word-style tab leader; today's row bold dark blue.
- **(b) Price list** (`.fluent-pricelist`): bold item name, dot leader, bold price at **body size** (15px — never caption size), description beneath; rows divided by light blue rules under a 2px accent rule.
- **(c) Hero** (`.fluent-hero`): the `<h1>` is the document Title at the top of the page with a Subtitle below; facts (opening hours, phone) sit in a right-hand Word "sidebar" text box (`.fluent-hero__aside`). Below 860px the sidebar stacks directly under the intro, before Services.
- **(d) Address** (`.fluent-address`): semantic `<address>` in the document's contact section, light-blue with an accent left rule; `tel:`/`mailto:` links show the full number/address.
- **(e) Required & errors** (`.fluent-req`, `.fluent-legend`, `.fluent-error`): red `*` + `required`, a legend line, and on error a red border, `aria-invalid="true"`, and a message with a small red ✕ badge linked through `aria-describedby`. Messages say what to type ("Type your e-mail address.").
- **(f) Option groups** (`.fluent-options`): a Word-Options section header (bold navy text + rule), options 5px apart, and a forced 12px gap before the next field.
- **Footers:** the document carries a Word-style page footer (`.fluent-docfooter`: accent rule, small grey text, "Page 1"); the window's real footer is the status bar.

## Voice & copy

- **Capitalisation:** UI labels — tabs, group names, button and menu commands, dialog titles, ScreenTip titles — use **Title Case** ("Book a Call", "Show Below the Ribbon"). Document headings use sentence case as in Word's styles ("Contact and booking"); body text and messages use sentences.
- **Ellipsis rule:** Ribbon control labels **never** take an ellipsis, even when they open a dialog (stated p. 30). Inside drop-down menus, a command that opens a dialog may end in "…" ("More Commands…"). In-page links never do.
- **Labels:** short nouns/verbs, as few words as possible; large controls always have a label (up to two lines), small controls stay on one line. Group labels are short and never change with the selection. The first tab is **Home**.
- **Contextual tabs:** label them "*Object* Tools" in the title bar (here "Enquiry Tools"), the tab itself by activity ("Enquiry", "Format").
- **ScreenTips:** bold command name, keyboard shortcut in parentheses on the same line, then one or two plain sentences of what it does, then "Press F1 for more help."
- **Alerts:** a bold question stating the action, a sentence on the consequence, and buttons named with the verb ("Clear Form" / "Cancel").
- **Keyboard:** underline access letters in menus (`<u>N</u>ew`); KeyTips letters are capitals.

## Interaction principles

- **One Ribbon, no menus:** the Ribbon replaces menu bars and toolbars entirely — never add a classic menu bar or a floating toolbar beside it.
- **Results, not dialogs:** prefer galleries with live preview over commands that open dialogs; the launcher is only for the "more options" dialog of a group, and the group label itself is never a link.
- **Stable layout:** controls never appear or disappear with the selection — they grey out. Only contextual tabs come and go, and they are not auto-selected when the object is selected.
- **Gentle feedback:** hover effects fade out rather than snapping off; groups brighten independently of the control under the pointer.
- **Keyboard first-class:** Alt shows KeyTips on the Application Button, QAT and tabs; a letter selects the tab; Esc backs out. Arrow keys move between tabs; the mouse wheel over the Ribbon steps through tabs without wrapping.
- **Give space back:** the Ribbon can be minimized (double-click a tab, Ctrl+F1); a click on a tab then shows it over the page temporarily.
- **Help in place:** ScreenTips appear after ~900ms, below the Ribbon, left-aligned with the control, and vanish on click or key press.

## Adapting to a modern website

- **Map site sections to tabs**, keep 4–7 groups per tab and each command on only one tab. Ribbon commands act on the page (scroll, preview, open a dialog, filter prices) rather than duplicating nav links.
- **Responsive:** below 760px groups marked `--collapsible` become single 62px buttons that drop the full group down (the guide's Ribbon resizing); the tab row stays one line with tighter padding; the document page fills the width; the status bar keeps page/word info and drops the slider below 600px. Sticky chrome turns off below 600px. Nothing uses `vh`.
- **Accessibility:** real `<button>`/`<a>`/`<dialog>`/`role="tablist"`; ScreenTips duplicate information that is also in labels or `aria-label`; focus rings are a web addition (2px blue ring), and menu items show the orange highlight on keyboard focus. Group label and accent text are darkened from the sampled values to reach 4.5:1. `prefers-reduced-motion` removes fades.
- **How much:** the full window shell suits a portfolio/demo or a playful small-business site; for lighter use, keep only the Ribbon header + white "page" + status bar.

## Common mistakes

| Mistake | Fix |
|---|---|
| Re-tinting a modern navbar light blue | Build the actual Ribbon: 23px flat tab strip, 91px rounded band, carved groups with caption strips at the **bottom** |
| Bordered buttons at rest | Ribbon controls are flat until hovered; the border appears with the yellow gradient |
| Blue or grey hover states | Hover is pale yellow/orange, pressed darker orange, toggled amber |
| Captions above groups or no captions | Every group has a 15px flat label strip along its bottom edge, centred |
| A square or text "File" button | The Application Button is a 36px glossy circle with a logo, no text, half in the title bar |
| Gradient on the tab strip, or every tab drawn as a tab | Strip is flat `#bfdbff`; only the selected tab looks like a tab |
| Ellipses on Ribbon labels | Never on Ribbon controls; only on menu commands that open dialogs |
| Native tooltips | Use Enhanced ScreenTips: fixed 210/318px width, bold title, description, F1 footer |
| Content placed straight on the blue | Put content on a white document page floating on the blue workspace |
| Using the Office logo | Draw an original glyph for the Application Button |

## Legal

This skill paraphrases Microsoft's 2006 licensing guidelines for study and homage; it does not copy their text. The Ribbon look was once licensed under the Office UI licence — use it as an **inspired-by** visual style, never to imply a Microsoft product, endorsement or affiliation. Do not use the Microsoft Office logo, Office icons, or proprietary fonts (Segoe UI, Calibri, Cambria); the example draws its own glyphs and loads Open Sans, Carlito and Caladea. Microsoft and Office are trademarks of Microsoft Corporation.
