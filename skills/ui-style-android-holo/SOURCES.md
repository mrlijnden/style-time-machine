# Sources

Primary source: **Android Design** (Google, 2012, Ice Cream Sandwich / Jelly Bean era), HTML mirror at
<https://aresluna.org/ui-style-guides/Android/Android%20Design%20(2012)/design/index.html>.
The mirrored text is licensed **Creative Commons Attribution 2.5** (except as noted on the site);
figures © Google. All wording in this skill is paraphrased. Android is a trademark of Google LLC; this
skill is not affiliated with Google.

Base URL below: `…/design/` = `https://aresluna.org/ui-style-guides/Android/Android%20Design%20(2012)/design/`.

Legend: **stated** = written in the guide's text or as a labelled number/caption in a figure.
**observed** = measured by sampling pixels in the guide's PNG figures (figures are roughly 1:1 mdpi;
sizes ±1px; colours may be affected by image compression and partial transparency).
**adapted** = changed for the web (accessibility or practicality); original value given.

## Style

| Value | Status | Page / figure |
|---|---|---|
| Palette `#33b5e5 #aa66cc #99cc00 #ffbb33 #ff4444` + darker shades `#0099cc #9933cc #669900 #ff8800 #cc0000`; blue is the standard accent | stated | `style/color.html` |
| Use colour for emphasis; red/green colour-blindness warning | stated | `style/color.html` |
| Three themes: Holo Light, Holo Dark, Holo Light with dark action bar | stated | `style/themes.html` |
| Dark background gradient ≈ `#050607` (top) → `#1e2328` (bottom) | observed | `media/themes_holo_dark.png` |
| Dark action bar ≈ `#050505`–`#222` with a thin dim-blue under-rule (≈`#1d5f78`–`#227594`) | observed | `themes_holo_dark.png`, `themes_holo_inverse.png` |
| Light action bar `#e0e0e0`→`#d2d2d2` + 3px fading shadow; light page ≈ `#f1f1f1`–`#f3f3f3` | observed | `action_bar_basics.png`, `themes_holo_light.png` |
| Faint diagonal texture on dark bars | observed | `action_bar_pattern_overview.png` |
| Roboto introduced with ICS; regular/bold/italic/bold-italic supported | stated | `style/typography.html` |
| Thin / Light / Condensed shown in accent blue | observed | `media/typography_main.png` |
| Type sizes Micro 12sp, Small 14sp, Medium 18sp, Large 22sp | stated (figure labels) | `media/typography_sizes.png` |
| Use sp for type; limited set of sizes | stated | `style/typography.html` |
| Text colours: dark primary `#fff`, secondary ≈`#a0a0a0`–`#bebebe` (we use `#bebebe`); light primary ≈`#231f20`/`#333`, secondary ≈`#818285`/`#888` | observed | `typography_defaults.png`, `lists_main.png` |
| 48dp rhythm, ≈9mm, 7–10mm target range | stated | `style/metrics-grids.html` |
| 8dp spacing between elements | stated | `style/metrics-grids.html` |
| 16dp side margins, 48dp action bar, 48dp form rows | stated (figure labels) | `media/metrics_forms.png` |
| Size buckets: handset < 600dp ≤ tablet | stated | `style/metrics-grids.html` |
| Section header rule 2px, `#333` @ 64% (light) | observed | `metrics_forms.png` |
| Text-field underline 1px black @ 30% (light); focused 2px `#33b5e5`; raised end ticks | observed | `metrics_forms.png`, `text_input_*.png` |
| Touch states: normal static; pressed = colour; focused = 50% of pressed + optional 2dp border; disabled = 30% of normal; disabled+focused = 30% of focused | stated (figure captions) | `media/touch_feedback_states.png`, `style/touch-feedback.html` |
| Pressed fill `#33b5e5` @ 80%; focused `#33b5e5` @ 40–65%; normal button `#999` @ 45% (light) | observed | `touch_feedback_states.png` |
| Boundary feedback when over-scrolling | stated | `style/touch-feedback.html` |
| Launcher 48dp; action bar icons 32dp (24dp optical); small 16dp (12 optical); notification 24dp (22 optical); stroke ≥ 2dp | stated | `style/iconography.html` |
| Action-bar icon colour `#333` @60% enabled / 30% disabled (light); `#fff` @80% / 30% (dark) | stated | `style/iconography.html` |
| Writing rules (≈30 chars, friendly, important first, no repetition, no apologies) | stated | `style/writing.html` |

## Patterns

| Value | Status | Page |
|---|---|---|
| Action bar areas: app icon (+Up caret), view control, actions, overflow | stated | `patterns/actionbar.html` |
| Capacity by width: <360→2, 360–499→3, 500–599→4, ≥600→5; ≤50% of bar | stated | `patterns/actionbar.html` |
| FIT scheme; hide unavailable actions rather than disable | stated | `patterns/actionbar.html` |
| Tabs vs spinner choice; stacked tabs in a separate bar | stated | `patterns/actionbar.html`, `building-blocks/tabs.html` |
| Up = hierarchy, Back = history | stated | `patterns/navigation.html` |

## Building blocks

| Value | Status | Page / figure |
|---|---|---|
| Tab bar 48px; dark `#303030` on `#222`, light ≈`#ebebeb`; indicator ≈6px `#0099cc`; inset 1px dividers ≈`#3a3a3a`; bold caps labels | observed | `media/tabs_standard.png` |
| Basic (default/small) and borderless buttons; small = smaller font + height | stated | `building-blocks/buttons.html` |
| Button body ≈40px in 48px, radius ≈2px, dark `#464646` @88%, 1px light top edge; pressed `#2ea3ce`/`#33b5e5` with ≈4px translucent ring; text ≈18px default / ≈14px small | observed | `buttons_default_small.png` |
| Spinner = underline + corner triangle; dark underline ≈`#616161`; focused fill `#33b5e5` @30% | observed | `spinners_hololightanddark.png`, `metrics_forms.png` |
| List rows ≈48–49px; dividers black @10%; header caps `#aaa` with 1px rule | observed | `media/lists_main.png` |
| Grid list labels on semi-transparent panels | stated | `building-blocks/grid-lists.html` |
| Checkbox square with blue tick overflowing box; radio ring + blue dot; switch rectangular with OFF/ON thumb (on ≈`#0685af`, off thumb ≈`#5c5c5c`/`#8f8f8f`) | observed | `switches_*.png`, `themes_holo_dark.png` |
| Seek bar: track ≈3px grey @30%, blue fill, dot thumb with halo; larger halo when pressed | observed | `seekbar_style.png` |
| Progress ≈4px, grey track (`#b2b2b2` light / ≈`#4e4e4e` dark), blue fill; travels 0→100 only | stated (behaviour) / observed (look) | `building-blocks/progress.html`, `progress_themes.png` |
| Dialog: dark `#282828`, title 22-ish in `#33b5e5` over 2px blue rule, divided full-width button bar (`#464646` rules) | observed | `dialogs_w_title.png`, `dialogs_main.png` |
| Dismissive left / affirmative right; alerts usually untitled; titled only for high-risk | stated | `building-blocks/dialogs.html` |
| Toasts auto-dismiss; popups dismiss on outside touch | stated | `building-blocks/dialogs.html` |

## Adaptations (not from the guide)

| Change | Original | Reason |
|---|---|---|
| Light accent text `#0072a0`, focus ring `#0077a3`, large display `#0086b3` | `#33b5e5` (2.4:1 on white) | WCAG AA |
| Light secondary text `#666`, tertiary `#6b6b6b` | ≈`#888`, `#aaa` | 4.5:1 |
| Field underline 50% (light) / 45% (dark) | ≈30% | 3:1 non-text contrast |
| Switch ON thumb `#0e7fa8`, light OFF thumb `#707070` | ≈`#0685af`, `#8f8f8f` | white label at 4.5:1 |
| Dark text on pressed blue in dark theme | white | 2.4:1 → 8:1 |
| 16px body text, Roboto Light display size | not defined | web reading |
| Hover wash | none (touch-only) | pointer users |

## Not determinable from the guide

- Exact dp values for the tab indicator, dialog title height and button corner radius (measured only).
- Exact dark-theme secondary text colour (antialiased in figures; `#bebebe` chosen within the observed range).
- Whether the dark action-bar under-rule is the accent at reduced opacity or a separate colour.
- Letter-spacing and line-height values (not stated).
- 2012 Roboto metrics: the current Google Fonts Roboto is a later redraw.
