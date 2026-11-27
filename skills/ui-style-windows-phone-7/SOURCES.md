# Sources

Primary source: **UI Design and Interaction Guide for Windows Phone 7**, version 2.0, July 2010 (Microsoft),
archived at
<https://aresluna.org/ui-style-guides/Windows%20Mobile/UI%20Design%20and%20Interaction%20Guide%20for%20Windows%20Phone%207%20(2.0,%202010).pdf>
(101 PDF pages, each a two-page spread; "p. N" below is the guide's printed page number).

Secondary source: **UI Design and Interaction Guide for Windows Phone 7 Series**, pre-release (CTP), 2010,
<https://aresluna.org/ui-style-guides/Windows%20Mobile/UI%20Design%20and%20Interaction%20Guide%20for%20Windows%20Phone%207%20Series%20(pre-release,%202010).pdf>
(69 pages; "CTP p. N" = PDF page).

The guides are © Microsoft. Everything in this skill is paraphrased; no figures, icons or fonts are copied.
Windows Phone, Segoe and Metro-era product names are Microsoft trademarks; this skill is not affiliated with Microsoft.

Legend: **stated** = written in the guide text or a labelled figure. **observed** = measured with a script on
the guide's embedded 480×800 screenshots (extracted with `pdfimages`, so 1 image px = 1 phone px; type sizes
estimated from glyph heights using Segoe-like proportions, ±2px). **adapted** = changed for the web; original
value given.

## What the guides do *not* contain

Neither edition prints a type ramp in points, page margins, a button border width, a toggle-switch drawing in
the final style, or a description of the "turnstile" page transition. Those values come from measuring the
guide's own screenshots (marked observed). The skill does not import values from the later Windows Phone SDK
or design templates, because those are not among the sources.

## Theme and colour

| Value | Status | Where |
|---|---|---|
| A theme = background (dark or light) + one accent; only colours change, never fonts or sizes | stated | p. 62–63 |
| 10 accents: magenta `FF0097`, purple `A200FF`, teal `00ABA9`, lime `8CBF26`, brown `996600`, pink, orange `F09609`, blue `1BA1E2`, red `E51400`, green `339933` | stated | p. 62–63 |
| Pink is `E671B8` on the swatch strip ("NEW PINK"); the body text repeats `FF0097` for pink, an obvious copy error | stated (conflict noted) | p. 62 swatch labels vs body text |
| Swatch names: Metro blue/green/orange/red, new purple/viridian/lime/brown/pink/magenta | stated | p. 62 |
| Default theme = dark background + blue accent; operator/OEM may add one more accent (20 or 22 themes) | stated | p. 63 |
| Apps may override the theme for brand colours; check every custom colour in both themes; avoid large white areas (OLED battery) | stated | p. 63 |
| CTP edition: only 5 accents (orange, blue, green, red + one OEM colour) | stated | CTP p. 28 |
| Dark background `#000`, foreground `#fff` | observed | every control screenshot, p. 140–188 |
| Subtle/label text `#bfbfbf` | observed | p. 140, 144, 188 screenshots |
| Inactive pivot headers `#666` | observed | p. 175 figure |
| Disabled text/border `#666` | observed | p. 140 (button), p. 188 (text box) |
| Application bar / menu surface `#1f1f1f` | observed | p. 37 figure |
| Text box and check box rest fill `#bfbfbf`, focus/finger-down fill `#fff` | observed | p. 144, 188 |
| Slider track `#333`, fill = accent (`#26a0da` as rendered, i.e. blue) | observed | p. 183 |
| Hyperlink shown in accent colour, underlined | observed | p. 153 |
| Progress bar = 4px accent line; indeterminate = row of accent dots | observed | p. 177 |
| Light theme: white background, black text, pale grey inactive pivot headers, accent sub-lines | observed (small thumbnails only) | p. 62 theme grid |
| Light theme values `#595959` subtle, `#dddddd` bar, `#e6e6e6` field + `#6b6b6b` 3px border | adapted (approximations, darkened for AA) | — |
| AA-safe accent variants (`--wp-accent-on-dark/-on-light/-fill`) | adapted (computed: mix with white/black until 4.5:1) | — |

## Type

| Value | Status | Where |
|---|---|---|
| Segoe WP is the system font; five styles: Regular, Bold, Semi-bold, Semi-light, Black; kerned, unhinted | stated | p. 40–41 |
| Use other fonts sparingly; never redistribute Segoe WP | stated | p. 41 |
| Avoid text smaller than 15 pt (≈ 20 px) | stated | p. 41 |
| Metro "echoes airport and metro signage"; typography is a key design element | stated | p. 10–11 |
| Panorama title ≈ 186 px semilight, set so it runs off the screen and its top is clipped | observed (x-height ≈ 99 px after scaling the 0.91 figure) | p. 164 figure |
| Page title, pivot header, panorama section title ≈ 72 px semilight | observed (ascender 52–55 px) | p. 57, 140, 164, 175 |
| List/panorama item titles ≈ 43 px; app bar menu items ≈ 32 px | observed | p. 37, 164 |
| Button and text box text ≈ 25 px | observed | p. 140, 188 |
| Labels and body ≈ 20 px (matches the 15 pt floor) | observed | p. 140–188 |
| App title ALL CAPS semibold ≈ 22 px (cap height 15–17 px) | observed | p. 57, 140, 175 |
| App bar text hints ≈ 14 px lowercase | observed | p. 37 |
| Open Sans / Selawik / Segoe UI substitutes, Light 300 for semilight | adapted | — |

## Layout and metrics

| Value | Status | Where |
|---|---|---|
| Screen 480 × 800 WVGA on every device | stated | p. 17 |
| Touch target ≥ 9 mm / 34 px; ≥ 2 mm / 8 px between targets; never under 7 mm / 26 px | stated | p. 74–75 |
| Touch element ≥ 60% of its target; oblong targets may be 7 mm tall if ≥ 20 mm wide | stated | p. 77 |
| Larger targets near the screen edge (within 3.5 mm) or for destructive actions | stated | p. 75 |
| Left page margin 24 px; controls span x = 24…455 (24 px right margin) | observed | p. 140, 188 screenshots |
| Button and text box visible height 48 px | observed | p. 140, 188 |
| Button, text box (disabled) and app bar circle stroke 3 px | observed | p. 140, 188, 37 |
| Start tiles: 24 px margin, 12 px gap | observed | p. 46 figure (scaled 1.75×) |
| Tile image 173 × 173 px; app list icon 63 × 63 | stated | p. 47 |
| Double-width tiles reserved for Microsoft/OEMs/operators | stated | p. 47 |
| Status bar 32 px tall (portrait) | stated | p. 29 |
| Check box 32 px square, radio 32 px circle | observed | p. 144, 178 |
| Slider track 12 px tall | observed | p. 183 |

## Application bar

| Value | Status | Where |
|---|---|---|
| Up to four icon buttons for the most common tasks; "less is more" | stated | p. 30–31 |
| Height fixed at 72 px (portrait); stays on the same edge as Back/Start/Search, full width | stated | p. 31 |
| Dots indicator (or flick up) reveals text hints and the menu; dismissed by tapping outside, the dots, Back, or choosing an item | stated | p. 31, 37 |
| No text-only buttons in the bar; every icon button needs a short text hint | stated | p. 31, 35 |
| Icons 48 × 48, white on transparent; circle is drawn by the bar | stated | p. 33 |
| Menu: max five items, 14–20 characters | stated | p. 31, 37 |
| Opacity 0, 0.5 or 1 only | stated | p. 31 |
| Icon pitch 84 px, three ~4px dots at top right, menu items left at 24 px, lowercase | observed | p. 37 figure |

## Controls and behaviour

| Value | Status | Where |
|---|---|---|
| Buttons: rest, press, disabled; **no visible focus state**; ≤ two words, usually a verb | stated | p. 141 |
| In dialogs "OK"/positive on the **left**, "Cancel"/negative on the **right** | stated | p. 141 |
| Pressed button = solid foreground fill, inverted text | observed | p. 140 |
| Check box / radio: rest, press, disabled; no focus state; avoid the indeterminate state; 1–2 line labels | stated | p. 145, 179 |
| Toggle switch: rest and disabled, tap to toggle, no focus state, use sparingly | stated | CTP p. 37–38 |
| Toggle drawing: outlined rectangle, inner fill, small solid thumb with grip lines; "On/Off" text beside it | observed (CTP figure; fill shown grey there, accent used here = adapted) | CTP p. 37 |
| Hyperlinks only for navigation, not for actions; don't place them close together | stated | p. 153 |
| Text box: single or multi-line; shows keyboard on focus | stated | p. 189 |
| Page title optional, never scrolls, not actionable; if used, reserve it on every page | stated | p. 57 |
| Pivot: never nest; not for task flows; header height fixed; only similar data per pivot | stated | p. 175 |
| Panorama: long horizontal canvas, parallax layers, title moves slowest; section titles plain text; one background image | stated | p. 165–169 |
| Tap: finger down shows touch indication, finger up runs the action | stated | p. 81 |
| Respond immediately to touch; feedback while the gesture happens | stated | p. 73 |
| "Tilt" animation on touch as feedback; photos and maps do not tilt | stated | CTP p. 6 |
| App launch: unrelated tiles flip away, then the chosen tile flips to reveal the app | stated | p. 65 |
| Scroll indicators appear while panning, fade one second later, not interactive | stated | p. 61, 181 |
| Toast: opaque accent bar at the top, ~10 s, small icon + bold title + normal subtitle | stated | p. 49 |
| Settings apply immediately, no OK/Done; heading "SETTINGS" + app name | stated | p. 69 |
| Tilt values (5° / 0.97 scale), turnstile keyframes, 100/350 ms durations | adapted | — |
| Visible focus ring, hover tints, select chevron, slider thumb | adapted | — |

## Voice and copy

| Value | Status | Where |
|---|---|---|
| No "computerese"; human, clear, consistent; friendly, lighthearted, empathic; like a friend helping | stated | p. 192–193 |
| Lowercase: page titles, list titles, list items, button text/commands, search hint text, mid-sentence links | stated | p. 195; CTP p. 62 |
| Sentence caps: check box/radio labels, progress text, status/notification/explanatory text, toggle switches | stated | p. 195 |
| ALL CAPS: application titles, dates and times, AM/PM | stated | p. 195 |
| Punctuation: no colon after labels; ellipsis only in progress labels, never in headings or buttons; end punctuation only in instructional text; `&` fine in settings/menus | stated | p. 196–197 |
