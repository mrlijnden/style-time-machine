# Sources

Primary historical references mirrored on [aresluna.org](https://aresluna.org/ui-style-guides/):

1. **The Atari Compendium — Chapter 11: GEM User Interface Guidelines** (Scott Sanders / JAY Software, hypertext mirror by Thorsten Otto):
   - Index: <https://aresluna.org/ui-style-guides/GEM%20and%20TOS/GEM%20User%20Interface%20Guidelines/770.html>
   - Sub-pages studied: *The Basics* (`771.html`), *GEM Windows* (`772.html`), *Dialog Boxes* (`774.html`), *Alerts* (`775.html`), *The File Selector* (`776.html`), *Progress Indicators* (`777.html`), *Toolboxes* (`778.html`), *Toolbars* (`779.html`), *GEM Menus* (`780.html`), *Keyboard Equivalents* (`784.html`), *Device Independence* (`785.html`), *Globalization* (`786.html`), *Colors* (`787.html`), *Application Software* (`789.html`).
2. **The Documentation for TOS — Section 10.2: Style Guidelines** (toshyp mirror):
   - Page: <https://aresluna.org/ui-style-guides/GEM%20and%20TOS/The%20documentation%20for%20TOS/guidelines_styles.html>
   - Sections studied: *10.2.1 Dialog boxes*, *10.2.2 Help systems*, *10.2.3 Mouse clicks and shapes*, *10.2.4 Menus and menu bars*, *10.2.5 Visual and acoustic feedback*, *10.2.6 Selections*, *10.2.7 Special effects*, *10.2.8 Key assignments*.

GEM is historically associated with Digital Research, Inc., and TOS with Atari Corp. All guidance in this skill is paraphrased in original wording. Not affiliated with or endorsed by Atari or Digital Research.

Legend: **stated** = explicitly documented in the guide text.
**observed** = measured/inspected directly from the guide screenshots (`gem/1..5.avif`, `tos/1..5.avif`) and inline diagrams (`image-1050.gif`, `image-1007..1009.gif`, `img2039.gif`, `img2040_en.gif`, `img2043..2045_en.gif`).
**adapted** = adjusted for modern web screens, licensing, and WCAG accessibility.

## Visual & structural measurements

| Value / Pattern | Status | Source plate / section |
|---|---|---|
| Pure `#FFFFFF` window/dialog interiors and `#000000` ink/borders (sampled 100% pure black/white across `gem-2`, `gem-4`, `gem-5`, `tos-1`, `tos-4`) | observed | `gem/1–5.avif`, `tos/1–5.avif` |
| Classic Atari ST green stippled desktop (`#00A800` / `#008400`) + SM124 high-res 50% monochrome stipple (`#FFFFFF` / `#9E9E9E`) | observed / adapted | `img2039.gif`, Atari ST TOS 1.x color & SM124 displays |
| GEM Window anatomy: Closer (`×`) top-left, stippled Title Bar with centered white title badge, Iconifier (`△`) and Fuller (`◇`) top-right, full-width bold Information Line, Work Area, Up/Down/Left/Right Arrow boxes, 50% stippled Slider Tracks with solid white bordered thumbs, and bottom-right Sizer (`◿`) | observed / stated | `gem/3.avif` (Window anatomy diagram), `gem/1.avif`, Compendium `772.html` |
| Window Toolbar / Ribbon: stippled bar at top of work area holding crisp framed groups of buttons where active states invert solid `#000`/`#FFF` | observed / stated | `gem/1.avif`, Compendium `779.html` |
| GEM VDI 24 standard fill patterns (stipples 1–8 from light dither to solid black; 50% checkerboard pattern #4 used on title bars, sliders, progress bars, and monochrome desktop) | observed | `gem/2.avif`, `gem/3.avif`, `gem/5.avif` |
| Pull-down & cascading menus: sharp `1px #000` frame, `2px` hard solid black right/bottom shadow, solid `#000`/`#FFF` active highlight, dithered/greyed disabled items, dotted subgroup separators, hollow right-arrow `⇨` for cascading submenus, flush-right `^X` (Control) and `⇧^X` (Shift+Control) shortcuts | observed / stated | `gem/4.avif`, `img2040_en.gif`, Compendium `780.html`, `784.html`, TOS `10.2.4` |
| Menu bar rules: leftmost Desk menu in ALL CAPS naming the active app, followed by single-word Title Case titles (`File`, `Edit`, …, `Help` rightmost), maximum ~7 menu titles | stated | Compendium `780.html`, TOS `10.2.4` |
| Double-ruled AES `OUTLINED` dialog frame (`1px` outer border + white gap + `1px` inner border, sharp `0px` corners) | observed | `tos/1.avif`, `image-1050.gif` |
| Modal vs nonmodal window-dialogs: nonmodal carries a Closer box; modal omits the Closer | observed / stated | `img2043_en.gif`, `img2044_en.gif`, `tos/4.avif`, TOS `10.2.1` |
| Dialog button order & default emphasis: left-to-right (centered bottom) or top-to-bottom (upper right) in order `OK`, `Cancel`, …, `Help`; `OK` ALL CAPS, others Title Case; default exit button uses thick **`3px` solid black border** | observed / stated | `image-1050.gif`, `tos/1.avif`, `tos/3.avif`, `tos/4.avif`, Compendium `774.html` |
| Unfolding dialogs: `Options >>` / `More >>` toggles to `<< Options` / `<< Less` to reveal advanced controls | stated | Compendium `774.html` |
| Controls: crossed square checkboxes (`☒`), circular dot radios (`◉`), inverted solid-black rectangular drive/radio buttons (`tos/1.avif`), boxed right-arrow `[▼]` popup selects (`tos/3.avif`), dashed/underlined text inputs (`tos/1.avif`, `img2043_en.gif`), crisp `1px` `<fieldset>` groupboxes (`tos/3.avif`, `img2043_en.gif`) | observed | `tos/1.avif`, `tos/3.avif`, `img2043_en.gif`, `img2044_en.gif` |
| Alert boxes: icons `#1` Diamond `!`, `#2` Inverted Triangle `?`, `#3` Octagon `STOP`; left-aligned text (≤5 lines × 30 chars); sentence-case ending in `.` or `?` (no `!`); avoid "error" or blaming the user; use `Cannot` instead of `Can't` | observed / stated | `tos/4.avif`, `image-1007.gif`–`image-1009.gif`, Compendium `775.html` |
| Progress indicator ("thermometer"): sharp `1px` horizontal bar filled with dense 50% black stipple and `0% 25% 50% 75% 100%` tick labels below | observed / stated | `gem/5.avif`, Compendium `777.html`, TOS `10.2.5` |
| Color guidance: do not decorate arbitrarily; green = positive, red = negative; keep interface fully usable in 2-color monochrome | stated | Compendium `787.html`, TOS `10.2.7` |

## Web adaptations

| Change | Original | Reason |
|---|---|---|
| **IBM Plex Mono** (UI chrome/menus/buttons/body) + **Pixelify Sans** (hero display `<h1>`) | Atari ST ROM 8×16, 8×8 & 6×6 bitmap fonts | Freely licensed (SIL OFL) Google Fonts; IBM Plex Mono mirrors Atari's crisp fixed-width 8×16 font with clean open counters while Pixelify Sans delivers pixel display character |
| Responsive single-column stacking & hidden decorative slider rails below `720px` | Fixed 640×400 / 640×200 CRT resolutions | Clean mobile usability at `390px` width without horizontal overflow |
| `38px` mobile buttons and `16px` mobile inputs | 16px–24px mouse-only targets | Touch ergonomics and preventing iOS Safari input zoom |
| Native `<label>`, `aria-invalid`, `aria-describedby`, `:focus-visible`, and `prefers-reduced-motion` | AES resource trees (`G_FTEXT`, `form_do`) | Full WCAG 2.1 AA keyboard and screen-reader accessibility |
