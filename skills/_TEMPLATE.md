# UI style skill template

Every `ui-style-*` skill follows this layout so they feel like one family.

```
skills/ui-style-<slug>/
  SKILL.md       # the guide below, ≤ ~400 lines
  tokens.css     # all design tokens as CSS custom properties on :root
  components.css # ready-to-use component classes built only on tokens.css
  example.html   # one complete demo page (a small personal/company website) using both CSS files
  specimen.html  # the component library sheet, one section per standard component (see _SPECIMEN.md)
  SOURCES.md     # which guide editions/pages each value came from, with links
```

## SKILL.md sections (in this order)

1. **Frontmatter**
   ```yaml
   ---
   name: ui-style-<slug>
   description: Use when styling, theming or branding a website/app to look like <Style name> (<platform>, <years>) — e.g. "<keyword>", "<keyword>", "retro <platform> look". 
   ---
   ```
   Description = triggers only, third person, no workflow summary.
2. **Overview** – 2–4 sentences: what the look is, era, the 2–3 traits that make it recognisable. Link to the source guide on aresluna.org.
   **Setup** (`## Setup`, right after Overview) – numbered steps: which files to copy (in their own folder, because every style skill ships `tokens.css`/`components.css` with the same names), which fonts/stylesheets to load and in what order, which root class or attribute goes on which element (and theme switches, incl. `color-scheme`), and "read `example.html` for markup patterns before building".
3. **Quick reference** – table of the core tokens (colours, fonts, sizes, borders, spacing) with values.
4. **Typography** – original system fonts + sizes per role (title bar, menu, body, labels, small), and freely licensed web substitutes (Google Fonts or CSS system stacks) with the closest match. Never instruct to embed proprietary system fonts.
5. **Colour** – palette with roles (surface, text, highlight, disabled, shadow/bevel light/dark, accent). Explain how bevels/3D are built if the style uses them.
6. **Layout & spacing** – the guide's actual measurement rules (margins, gaps between controls, button sizes, grids), converted to CSS px.
7. **Components** – for each: what it looks like, states (default / hover-if-any / pressed / focus / disabled), and the class in components.css. Cover at least: window/panel, title bar, button (+ default button), text field (incl. `input[type=date|time|datetime-local]` in the field selectors), checkbox, radio, select/popup, menu bar + menu, scrollbar (styled where browsers allow), dialog/alert, tabs, list/table, icon treatment, mobile navigation.
   - **Markup cheatsheet** – the components section is the full public API: every prefixed class used in example.html appears with a one-line minimal markup snippet, including modifiers and default alignment (e.g. "button row is right-aligned by default; add `--start`"). example.html may use unprefixed classes only for page layout, and says so in a comment.
   - **Content patterns** – CSS classes + markup for (a) key–value rows (opening hours, specs) and (b) a price list (item, description, price; price at body size, never caption size), plus one line on how footers look in this style. Also, each short with its class(es) in components.css and a one-line snippet in the cheatsheet:
     - (c) **Hero / site header** – where the `<h1>` lives (title bar vs body) and how a hero with side facts (e.g. opening hours next to the headline) is laid out, including the mobile stacking order (facts before other sections).
     - (d) **Address / contact block** – semantic `<address>`, where it goes in this style (window, section, footer), phone/email as `tel:`/`mailto:` links whose visible text is the full number/address (selectable).
     - (e) **Required fields and validation errors** – a visible marker + `required` (+ `aria-required` only for custom widgets) + a legend line; inline error text linked by `aria-describedby` with `aria-invalid` on the field, styled in this style's idiom.
     - (f) **Option groups** – the documented gap between a group of checkboxes/radios and the next field, enforced in CSS (never zero).
     Demonstrate all of them in example.html.
   - State one unambiguous rule for title-bar/heading semantics (when the title text is the real heading vs decoration) and make example.html follow it.
8. **Voice & copy** – terminology and writing rules from the guide (button labels, capitalisation, alert wording, ellipsis rule…).
9. **Interaction principles** – 5–10 bullets paraphrasing the guide's core principles that still apply on the web.
10. **Adapting to a modern website** – responsive behaviour, accessibility (contrast, focus rings, reduced motion, real semantic elements), how much to apply (whole site vs accents).
11. **Common mistakes** – concrete errors agents make when imitating this style, each with the fix.
12. **Legal** – paraphrase, don't copy guide text; no vendor logos/trademarked icons/proprietary fonts; "inspired by", never implying affiliation.

Rules: Voice & copy must not contradict itself – give explicit scope for capitalisation (UI labels vs page headings vs sentences) and for the ellipsis rule (dialog-opening commands vs in-page links). Where the web adds something the original lacked (hover, visible labels), say so and bound it.

Values must come from the guide (cite in SOURCES.md) or from careful observation of the guide's screenshots — mark observed/approximated values as such. Write everything in your own words.
