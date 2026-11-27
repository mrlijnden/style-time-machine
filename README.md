# Style Time Machine

35 historic interface styles, from GEM (1985) and the 1987 Macintosh to Mac OS X Aqua, Office 2007, iPhone OS 2 and KDE Breeze, rebuilt as a **CSS UI kit** and as **agent skills** that can restyle any website.

**Gallery:** https://styleguides.abcoho.com/. Every style has a live demo site and a component sheet, and the **Compare components** view puts any one component (menus, buttons, dialogs…) side by side across all 35 styles.

Every value comes from the original vendor style guides archived in Marcin Wichary's [UI style guide archive](https://aresluna.org/ui-style-guides/), using the earliest edition of each guide where one exists. The colours, sizes and spacing are either stated in a guide's text or measured from its figures, and `SOURCES.md` in each folder says which.

## What's in a style

```
skills/ui-style-<name>/
  tokens.css      design tokens (colours, fonts, sizes) as CSS custom properties
  components.css  the components: windows, buttons, fields, menus, tabs, lists, dialogs…
  specimen.html   component sheet: every component with its markup
  example.html    a complete demo website in this style
  SKILL.md        the style guide an agent follows (also good reading for humans)
  SOURCES.md      where each value comes from
```

The full list of styles is in [`skills/README.md`](skills/README.md).

## Use it

### As a CSS UI kit (any website, any framework)

1. Copy `tokens.css` and `components.css` from a style folder into your project and link them, tokens first. Add the font link listed under **Setup** in that style's `SKILL.md`.
2. Open the style's **Components** tab in the gallery (or `specimen.html` locally) and copy the markup you need:

   ```html
   <link rel="stylesheet" href="tokens.css">
   <link rel="stylesheet" href="components.css">

   <span class="beos-btn-default-wrap"><button class="beos-btn beos-btn--default">Save</button></span>
   <button class="beos-btn">Cancel</button>
   ```

Every class is prefixed per style (`beos-`, `aqua-`, `w95-`…), so it works in plain HTML, React, Vue, Svelte or anything else. The kit is **styling only**: opening menus, dialogs and similar behaviour is up to your own JavaScript. The `example.html` files show one way to do it.

### As agent skills (Claude Code)

Each style folder is a [Claude Code skill](https://docs.claude.com/en/docs/claude-code/skills). Link them into your personal skills folder:

```sh
git clone https://github.com/mrlijnden/style-time-machine.git
cd style-time-machine
for d in "$PWD"/skills/ui-style-*; do ln -sfn "$d" ~/.claude/skills/"$(basename "$d")"; done
```

Then, in any project, ask for something like *"make my site look like NeXTSTEP"* or *"give the settings page a Windows 95 look"*.

## Run the gallery locally

```sh
bash scripts/build-site.sh                       # builds dist/
cd dist && python3 -m http.server 8000           # open http://localhost:8000
```

The gallery itself is `gallery/index.html`. The build wraps it and copies each style's demo and component sheet into `dist/examples/<name>/`.

## Add or improve a style

- `skills/_TEMPLATE.md` defines the folder layout and what `SKILL.md` must cover.
- `skills/_SPECIMEN.md` defines the component sheet. Section ids and order are fixed so the Compare view works.
- Work from the original guide: render its PDF pages (`pdftoppm`), sample colours from its screenshots, and compare your page against the figures until someone who used the system would recognise it.
- Register the style in the `STYLES` list in `gallery/index.html` and in the table in `skills/README.md`.

## Legal

The code in this repository is MIT licensed (see [LICENSE](LICENSE)). The original style guides are © their vendors and are not included. The skills contain only our own paraphrase and extracted measurements: no copied guide text, vendor fonts, logos or icons. Sites built with them are "inspired by" these systems and shouldn't imply affiliation with any vendor. All product names are trademarks of their owners.
