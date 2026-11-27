# Sources

Primary source: **Magic Cap Concepts** (September 1995, General Magic, Inc., Sunnyvale, California, written by Scott Knaster), HTML mirror at
<https://aresluna.org/ui-style-guides/Magic%20Cap/Magic%20Cap%20Concepts%20(1995)/index.html>.

© 1990–1995 General Magic, Inc. All text in this skill is written in original prose paraphrasing the concepts. Magic Cap, Telescript, and the rabbit-from-a-hat emblem are trademarks of General Magic; this skill is inspired by Magic Cap (1995) and is not affiliated with or endorsed by General Magic, Sony, or Motorola.

Legend:
- **stated** — written explicitly in the *Magic Cap Concepts* chapters.
- **observed** — measured or pixel-sampled directly from the guide's embedded screenshots (`images/ui-style-guides/magic-cap-concepts/1.avif`–`5.avif` and inline `GIFs/Concepts*.gif`).
- **adapted** — adjusted for modern web viewports, open-source fonts, and WCAG accessibility.

## Screen architecture, colours & hardware baseline

| Value | Status | Chapter / figure |
|---|---|---|
| Minimum display depth: 2 bits per pixel — black (`#000000`), white (`#ffffff`), and two levels of gray (`#aaaaaa`, `#555555`); richer colors automatically dither to gray patterns on grayscale devices | stated & observed | Ch. 22 (*Graphics*, "Colors"), `1.avif`, `GIFs/Concepts36.gif`–`Concepts47.gif` |
| Scene wall / backdrop light-gray tone (`#cccccc`) paired with 50% checkerboard stippling (`#ffffff` / `#aaaaaa`) for stepper buttons, choice arrows, and textured surfaces | observed | `3.avif` (*Storeroom*), `5.avif` (*Desk / Name cards / Phone*), `GIFs/Concepts39.gif`, `Concepts43.gif` |
| Native communicator screen geometry: 480 × 320 px (simulator frame `488 × 322` px) targeting Sony Magic Link and Motorola Envoy handhelds | stated & observed | Ch. 1 (*Introduction*), `GIFs/Concepts32.gif`, `Concepts33.gif`, `Concepts52.gif` |
| Three-zone screen layout: Top **Name Bar** (circled `?` info trigger + scene title left, date/pagination center, pointing-hand `☞` parent scene link right), middle **Scene** container, bottom **Control Bar** of seven beveled gadget slots | stated & observed | Ch. 4 (*Scenes*), `3.avif`, `4.avif`, `5.avif`, `GIFs/Concepts16.gif` |

## Windows, cards & controls

| Value | Status | Chapter / figure |
|---|---|---|
| **Titled windows:** crisp 2px black frame, hard dark-gray offset drop shadow, light-gray title bar with left circled `?` (opens Info Window) and right boxed `[×]` close button; most windows close peers (`canCoexist = false`) and auto-close on scene switch (`persistentWindow = false`) | stated & observed | Ch. 6 (*Windows*, "Titled Windows", "Basic Features of Windows"), `GIFs/Concepts30.gif`, `Concepts31.gif`, `Concepts32.gif` |
| **Gadget windows & spout:** touching a bottom Control Bar gadget opens its window floating above the scene with a cartoon triangular pointer ("spout") aimed at the invoking gadget; tapping the gadget again hides the window (`ShowOrHide`) | stated & observed | Ch. 6 (*Windows*, "Gadget Windows"), `2.avif`, `GIFs/Concepts32.gif` (*Commands*), `Concepts33.gif` (*Trash*), `Concepts47.gif` |
| **Information & Public Address windows:** circled `?` opens contextual help (`InfoWindow`); hardware/status notices appear in `PublicAddress` announcements; destructive actions trigger confirmation dialogs | stated & observed | Ch. 6 (*Windows*, "Information Windows", "Public Address Windows", "Confirmation Dialogs"), `GIFs/Concepts34.gif`, `Concepts35.gif`, `Concepts36.gif` |
| **Name Cards & Stacks:** rounded-rectangle white card with 2px black border, slanted top alphabet tabs (`AB`–`YZ`, active inverted black), two punched bottom Rolodex keyhole notches, `◆◆◆ work ◆◆◆` category dividers, right-edge vertical strip of beveled icon+label action tiles (`new`, `change`, `log`, `get info`, `discard`) | stated & observed | Ch. 5 (*Cards, Stacks, and Forms*), Ch. 8 (*Name Cards*), `5.avif`, `GIFs/Concepts48.gif`, `Concepts52.gif` |
| **Buttons:** beveled white rectangle (`hit me`, `accept`, `dial`, `clear`, `save`), double-ring default button (`done`), pointed right-arrow button (`next`), dark-gray `STOP` octagon; labels use friendly **lowercase** bold serif | stated & observed | Ch. 7 (*Buttons and Controls*), `2.avif`, `4.avif`, `5.avif`, `GIFs/Concepts31.gif`, `Concepts38.gif` |
| **Controls (Switch, Meter, ChoiceBox, Slider):** sliding recessed toggle switch (`power`), stippled `-` / `+` numeric meter (`speed`, `copies:`), stippled `◄` / `►` Choice Box (`figure of speech`, `Martian part`, `temperature`) popping a spouted `Choices: [×]` menu with black-inverted active row, vertical slider (`importance`), crisp 1px checkbox (`mustard`) | stated & observed | Ch. 7 (*Buttons and Controls*), `1.avif`, `GIFs/Concepts39.gif`, `Concepts42.gif`–`Concepts46.gif` |
| **Typography:** crisp serif primary face for scene titles, card names, body text, dates, and lowercase button labels; compact sans-serif for alphabet index tabs (`AB`–`YZ`, `ABC`–`YZ`), calendar headers, and `STOP` badge | observed | `1.avif`–`5.avif`, `GIFs/Concepts31.gif`, `Concepts48.gif` |

## Web adaptations

| Change | Original | Reason |
|---|---|---|
| Fonts: **PT Serif** (400/700, OFL) + **IBM Plex Sans** (500/700, OFL) + **IBM Plex Mono** (400/600, OFL) | Proprietary General Magic bitmap serif & compact sans | Freely licensed Google Fonts preserving Magic Cap's warm serif UI voice and compact sans index tabs |
| Frame width: `680px` desktop max-width, fluid edge-to-edge below `600px` | Fixed `480 × 320` px handheld screen | Keeps Magic Cap's intimate communicator proportions while allowing `15px` readable web body copy and comfortable `≥34px` touch targets |
| Contrast & states: `#555555` muted text on `#ffffff` (7.46:1 AAA); pure black on `#cccccc` (12.6:1 AAA); added `:hover` tint and `:focus-visible` ring | Stylus-only touch interface (no hover state or keyboard focus outline) | Meets WCAG 2.1 AA/AAA and full keyboard accessibility without breaking the 4-shade monochrome palette |
| Optional `data-theme="envoy"` passive-LCD palette | Monochrome passive-matrix greenish-gray handheld LCD glass | Lets developers evoke physical Sony Magic Link / Motorola Envoy hardware alongside pure grayscale |
