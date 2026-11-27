# Component specimen (`specimen.html`)

Every `ui-style-*` skill ships a `specimen.html` next to `example.html`. Where `example.html` is a demo website, the specimen is the component library sheet. It shows each standard component, one per section, in fixed order, using only that skill's own `tokens.css` + `components.css` classes. The gallery shows it under **Components** and puts the same section of every style side by side under **Compare**. That only works if every specimen follows this contract exactly.

## File skeleton

```html
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>[Style name] — Components</title>
<!-- same font <link>s as example.html -->
<link rel="stylesheet" href="tokens.css">
<link rel="stylesheet" href="components.css">
<style>
  /* Specimen layout only: unprefixed spec-* classes. Never restyle the skill's components here. */
  body { margin: 0; }
  .spec-sheet { padding: 24px; display: grid; gap: 28px; }
  .spec { display: grid; gap: 8px; }
  .spec-label { margin: 0; font: 600 12px/1.2 ui-monospace, Menlo, monospace; letter-spacing: .06em; text-transform: uppercase; opacity: .75; }
  .spec-stage { padding: 20px; display: flex; flex-wrap: wrap; gap: 16px 24px; align-items: flex-start; overflow: auto; }
  .spec-note { margin: 0; font: 400 12px/1.5 ui-monospace, Menlo, monospace; opacity: .75; }
  .spec-na { margin: 0; font-style: italic; }
  html.spec-only .spec-sheet { padding: 0; gap: 0; }
  html.spec-only .spec:not(.spec--on), html.spec-only .spec-label, html.spec-only .spec-note, html.spec-only .spec-head { display: none; }
</style>
</head>
<body class="…whatever root class/attribute the skill's Setup requires…">
<main class="spec-sheet">
  <header class="spec-head">…style name, year, one line…</header>
  <section class="spec" id="window">
    <h2 class="spec-label">Window</h2>
    <div class="spec-stage">…</div>
    <p class="spec-note">.prefix-window, .prefix-titlebar …</p>
  </section>
  … the other sections, in the order below …
</main>
<script>
  // ?only=<id> shows a single section, used by the gallery's Compare view. Copy verbatim.
  (function () {
    var id = new URLSearchParams(location.search).get("only");
    var el = id && document.getElementById(id);
    if (!el) return;
    document.documentElement.classList.add("spec-only");
    el.classList.add("spec--on");
  })();
</script>
</body>
</html>
```

`.spec-stage` gets the style's own desktop/screen surface as its background (desktop pattern, window body, phone screen colour), set through the skill's tokens, so each component sits on its native ground. For device styles (phones, watches, PDAs), give the stage the device's native screen width, e.g. `width: 320px`, and draw the screen, not the hardware.

## Sections (exact ids, exact order)

| id | Show |
|---|---|
| `window` | A window/panel/screen frame with its title bar (or the platform's equivalent: notebook page, card, scene), active and, if the style has it, inactive. |
| `buttons` | Push button, default button, disabled, pressed (static modifier class), and any special button type (icon button, gel, softkey label). |
| `fields` | Labelled text field (empty, filled), required marker + inline error (`aria-invalid`, `aria-describedby`), disabled field, `input type="date"`, textarea. |
| `checkboxes` | Unchecked, checked, disabled (and mixed, if the style draws it). |
| `radios` | A radio group with one selected and one disabled, followed by a field to show the documented option-group gap. |
| `select` | The closed pop-up/select control, plus its open list drawn statically if the style has one. |
| `menu` | Menu bar (or the platform's menu mechanism) with one menu drawn open: items, a separator, a disabled item, a shortcut, a submenu arrow, an ellipsis item. |
| `tabs` | Tabs or the platform equivalent (notebook tabs, pivots, segmented control), one selected, with its panel. |
| `list` | List or table with a header (if any), a selected row and enough rows to read the rhythm. |
| `scrollbar` | A scrolling box showing the styled scrollbar (or the platform's scroll indicator). |
| `range` | Slider and/or progress bar/gauge, whichever the style has. |
| `dialog` | Alert/dialog drawn statically (not modal, no JS), with icon, message and buttons in the documented order. |
| `toolbar` | Toolbar, command bar, softkey bar, tab bar, dock, or other primary navigation. |
| `icons` | 4–8 icons in the style's icon treatment (original drawings, no vendor artwork). |
| `patterns` | The content patterns from `_TEMPLATE.md`: key–value rows, price list, `<address>` block. |

## Rules

- **Use the skill's real classes.** The specimen documents the skill's public API: every component class in it must exist in `components.css` and in the SKILL.md markup cheatsheet. If a section needs a component the skill lacks, **add it to `components.css`**, built on the tokens and faithful to the guide, and add it to the cheatsheet. Do not fake it with inline styles.
- **When the platform truly had no such component**, keep the section and its id. Put `<p class="spec-na">` in the stage, naming what the platform used instead (e.g. "No menu bar: commands live on the softkeys, see Toolbar"), and show that equivalent if it is cheap.
- **Static states:** open menus, open selects and dialogs are drawn open using the skill's own open-state class/attribute (e.g. `.is-open`, `[open]`, `aria-expanded="true"`). The specimen needs no JS apart from the `?only=` snippet.
- **Sizes stay true:** no zoom or scaling. Each section must look right at 1280px and at 390px wide; wide content scrolls inside its `.spec-stage`, never the page.
- **No external images.** Icons are inline SVG or CSS.
