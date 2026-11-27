# Sources

## Editions used

| Short name | Document | Link | Notes |
|---|---|---|---|
| **VG** | *Windows XP Visual Guidelines*, Microsoft Windows XP Design Team, site last updated 1 Aug 2001 | [aresluna.org HTML mirror](https://aresluna.org/ui-style-guides/Windows/Windows%20XP%20Visual%20Guidelines%20(2001)/default.htm) | Primary source for colour, controls, fonts, folders and icons. Pages: `philosophy.htm`, `colors.htm`, `fonts.htm`, `controls.htm`, `folders.htm`, `icons.htm`, `whatsnew.htm`, `faq.htm`. Figures are JPEG/GIF screenshots under `Content/media/content_media/` (the mirror is case-sensitive: `media`, not `Media`). Five figures are missing from the mirror: `ctb_WinFrame.jpg` and the left/right/bottom taskband figures. |
| **UX** | *User Experience – Official Guidelines for User Interface Developers and Designers*, Microsoft, May 2001 | [aresluna.org PDF](https://aresluna.org/ui-style-guides/Windows/User%20Experience%20%E2%80%93%20Official%20Guidelines%20for%20User%20Interface%20Developers%20and%20Designers%20(2001).pdf) | 421-page print of the MSDN HTML Help. Pre-XP visual content (it shows Windows 2000), used for layout, sizing, capitalisation, message boxes and principles. "p.N" = PDF page N (the print footer "Page N of 421"). |

## Status labels

- **stated**: the guide's text gives the value or rule (including numbers printed in figure captions).
- **observed**: sampled with a pixel reader from the guide's own screenshots (JPEG, so ±3 per channel), or seen in them.
- **convention**: the shipping Windows XP Luna value, used where the figure is too compressed or too small to read exactly; consistent with the figures.
- **derived**: calculated from stated rules.
- **web addition**: no counterpart in the guides; added for websites.

## Values

### Colour
| Item | Value | Status | Where |
|---|---|---|---|
| XP described as fresh, desirable, colourful, simple; blues with green/red/yellow accents; "say goodbye to Windows grey" | | stated (paraphrased) | VG `philosophy.htm`, `default.htm` |
| Base colours | `#ffcc00 #ff9933 #de5c2f #e6ead8 #8caae6 #6487dc #003399 #13920d` | stated | VG `colors.htm` "Base colors" (note: R227 G92 B47 is printed with hex `#DE5C2F`; the hex is used) |
| Control colours incl. hover oranges `#f2c977`, `#e68b2c`; greys `#a1a192 #b8b4a3 #c7c5b2 #c9c7ba #ebebee`; blues `#003ca5 #082ea2 #0046d5 #316ac5 #7f9db9 #2178e0 #128be7 #4d9fe1 #83a6f4 #b7d3fc #d2ecff`; greens `#267c08 #22c020 #9bea9c` | | stated | VG `colors.htm` "Control colors" |
| Window frame & taskbar colours `#081bcb #4977b4 #0062ea #14a5f4 #8eb6d9 #5db3ff`; Start greens `#008d00 #31a431 #5edb5e` | | stated | VG `colors.htm` |
| Icon palette (31 colours) | `--xp-icon-palette` | stated | VG `icons.htm` "Color Palette" (the `colors.htm` icon list has two mismatched rows; the `icons.htm` list is used) |
| Welcome screen and folder colours `#5a7edc #3e35ab #003399 #0148b2 #285bc5 #5582d2 #d6dff5` | | stated | VG `colors.htm` |
| Dialog face | `#ece9d8` | observed (flat areas in `clr_1_BaseExample.jpg`, `ctb_statusbar.jpg`, `ctb_CommandButtons.jpg`) | VG figures |
| Menu: highlight `#316ac5`/white, border + separator `#808080`, disabled `#808080`, background white, text black | | stated | VG `controls.htm` "Menus", `cto_Menuall.jpg` |
| Disabled text on buttons, check boxes, radios | `#a1a192` | stated | VG `controls.htm` |
| Text box border `#7f9db9`; disabled and read-only fill `#ebebe4`; disabled text `#a1a192`, read-only text black | | stated | VG `controls.htm` "Text Boxes" |
| Drop-down fill white / disabled `#c9c7ba`; border `#7f9db9` | | stated | VG `controls.htm` "DropDown Combo Boxes" (its "disabled border" `#f5f4ea` reads like a fill value; not used) |
| Drop-down button light blue `#c4d4fc`-ish, chevron `#4d6185` | | observed | `ctb_DropDownCombo1.jpg` |
| Group box title `#0046d5`, disabled `#a1a192` | | stated | VG `controls.htm` "Group Boxes" |
| Group box border `#d0d0bf`, ~3px corners | | observed | `clr_1_BaseExample.jpg` |
| Status bar separator `#c7c5b2` + white; gripper squares `#b8b4a3` + white | | stated | VG `controls.htm` "Windows Status Bar" |
| Spin-box field outline `#828282` | | stated | VG `controls.htm` "Spin Buttons" (not used; the text box value is) |
| Letterbox: dark strips framing rich blue with a glow; white accent line `#003399 → #8caae6 → #003399` | | stated | VG `folders.htm` "Letterbox Layouts" |
| Orange accent line | `#003399 → #ff9933 → #003399` | **derived**: the printed stops (R62 G53 B71 → R53 G157 B53 → R171 G48 B171) are not orange; the guide's text calls the line orange, so the stated `#ff9933` is used. The 1px vertical separator values are similarly garbled and are not used | VG `folders.htm` |
| Colour as meaning: blue neutral, green start/go, red high impact, yellow less severe | | stated | VG `controls.htm` "Navigation Buttons" |
| Use colour as a secondary cue; don't group by colour | | stated | UX p.346 "Grouping" |

### Title bar and window frame
| Item | Value | Status | Where |
|---|---|---|---|
| Active title-bar gradient (top→bottom over 30 rows): `#0058ee #3e97ff #2c90ff #0372ff #0465f0 #015ce9 #0054e3 … #0055e4 #0155eb #005bf2 #0061fa #026aff #026aff #0065fd #0060fd #004de3 #0043cf` | `--xp-title` | observed | `ctb_WindowFrameElements.jpg` (column x=150, rows 53–82), cross-checked in `clr_1_BaseExample.jpg` |
| Title bar height 30px; top corners rounded ≈ 8px | | observed | same figures |
| Inactive gradient `#9db9eb → #7a96df → #83a9ea → #7993de`, text ≈ `#d8e4f8` | | observed | `ctb_WindowFrameElements.jpg` ("Schedule"), `cs_blue_shot.jpg` |
| Title text white with a 1px dark navy (`#0a1883`) drop | | observed | `clr_1_BaseExample.jpg` |
| Frame 3px: left `#0831d9 #166af0 #0955de`, right `#003fdc #001ea0 #00138c`, bottom ends `#00138c` | | observed | `clr_1_BaseExample.jpg` (rows 200, 440–454) |
| Caption buttons 21px, 1px white rim, ~3px radius; blue (min/max/help) and red Close; states normal / hot (brighter) / pressed (darker) / disabled (faded) | | observed | `ctb_windowbuttons.jpg`, `ctb_WindowFrameElements.jpg` |
| Close red gradient `#e87a5f → #e45a35 → #d6441b → #af310b` | | observed | `ctb_WindowFrameElements.jpg`, `ctb_windowbuttons.jpg` |
| Red close button aids discoverability | | stated | VG `colors.htm`, `philosophy.htm` |
| No outer window drop shadow in the screenshots (the soft glow around figures is page decoration) | | observed | all control figures |
| Don't put your own controls in the title bar | | stated | UX p.92 |

### Controls
| Item | Value | Status | Where |
|---|---|---|---|
| Controls have round corners, subtle dimension, and colour to distinguish states; images change with the Silver/Olive schemes | | stated | VG `controls.htm` intro |
| Command button 75 × 23px (50 × 14 DLU); curve is a 1px indent | | stated | VG `controls.htm` "Command Buttons"; UX p.18, p.340 |
| Button states: normal / hover (orange rim) / pressed (darker flat fill) / disabled / default (blue rim) | | observed | `ctb_CommandButtons.jpg` (labelled states) |
| Button outline `#003c74`; fill white → `#ecebe6` → `#d6d0c5` | | observed | `clr_1_BaseExample.jpg` (OK/Cancel, column x=172/250) |
| Hover rim top `#f9efcb`/`#facf71`, bottom `#f5a510`/`#e38700` | `--xp-rim-hot` uses the stated `#f2c977`/`#e68b2c` | observed + stated | `ctb_CommandButtons.jpg`; VG `colors.htm` |
| Default rim top `#cee6fe #bcd4f6`, sides `#9dbceb`, bottom `#8aade5 #6883ee` | | observed | `clr_1_BaseExample.jpg` (OK button) |
| Pressed fill ≈ `#dedbd4` with darker top `#cbc3b6` | | observed | `ctb_CommandButtons.jpg` |
| Disabled outline `#c9c7ba`, fill `#f5f4ea` | | observed | `clr_1_BaseExample.jpg` (Apply) |
| Dotted focus rectangle inside the focused button | | convention (XP behaviour; the guide figures show default, not focus) | — |
| Colourful buttons light up on mouse-over to invite clicks | | stated | VG `philosophy.htm` |
| Check box and radio sizes 13 / 16 / 25px by DPI | | stated | VG `controls.htm` |
| Check box states: normal, hot (peach rim `#f8c181`), pressed (grey `#cdcdc1`), disabled; checked mark green; mixed = green square | | observed | `ctb_CheckBoxes.jpg` |
| Radio: blue outline, green dot | | observed | `ctb_RadioButtons.jpg` |
| Check box outline `#1c5180` | | convention; the figure renders it darker (≈ `#001259`) | `ctb_CheckBoxes.jpg` |
| Tabs have a rollover state (orange top line) | | stated + observed | VG `controls.htm` "Tabs", `ctb_tabs.jpg` |
| Tab border `#919b9c`; tab fill white → `#ebeae5`; selected top `#e68c2c` + `#ffc83d` ×2; panel `#fcfcfe` fading to `#f4f3ee` | | observed | `clr_1_BaseExample.jpg` (Settings tab, columns x=30 and x=290) |
| Tab labels: book title capitalisation, no punctuation or ellipsis, short nouns, one row | | stated | UX p.147 |
| Scroll bar 17px; shaft cream gradient; thumb and arrows light blue `#c8d6fb` with `#a0b5d3` edge and white inner line; chevron `#4d6185` | | observed | `ctb_ScrollBarExample.jpg`, `ctb_scrollbars.jpg` |
| Toolbar icons 24 or 16px; hot state slightly more saturated | | stated | VG `controls.htm` "Toolbars", `icons.htm` "Toolbar Creation" |
| Column header: orange highlight on hover; grey background under the sorted column | | stated + observed | VG `controls.htm` "Column Heading Controls", `cto_colheadrs.jpg` |
| Progress: green blocks in a track | | stated + observed | VG `controls.htm` "Progress Indicator", `cto_progress.jpg` |
| Navigation buttons 32/24/21/16/13px with a white sign, not to be used as command buttons | | stated | VG `controls.htm` |
| Menu soft shadow | | convention | — |
| Tooltip `#ffffe1` with black border | | convention | — |

### Task panes and folders
| Item | Value | Status | Where |
|---|---|---|---|
| Generic task box fill R215 G222 B248 (`#d7def8`); header gradient white → R197 G210 B240 (`#c5d2f0`); header Tahoma Bold 8pt `#215dc6` | | stated | VG `folders.htm`, caption text in `f_webvw.jpg` |
| Special task box header gradient R1 G72 B178 → R40 G91 B197; fill R239 G243 B255; header Tahoma Bold 8pt white; body Tahoma 8pt `#215dc6`; one 32px icon left of the header | | stated | VG `folders.htm`, `f_spltaskbox.jpg` |
| Task pane gradient `#7ba2e7 → #6375d6`; boxes ≈ 12px from the pane edge and each other; header ≈ 25px with rounded top corners; round chevron toggle | | observed | `f_splfldr.jpg` |
| Watermarks tinted blue (R71 G94 B148) at ~12–15% opacity | | stated (not used; noted for branding) | VG `folders.htm` |
| Soft-barrier title Franklin Gothic Medium 21pt `#d6dff5`, body 14pt white | | stated | VG `folders.htm` |

### Typography
| Item | Value | Status | Where |
|---|---|---|---|
| Tahoma is the system font, at 8, 9 or 11pt | | stated | VG `fonts.htm` |
| Trebuchet MS Bold 10pt for window title bars only | | stated | VG `fonts.htm` |
| Verdana Bold 8pt for floating-palette title bars (example shows a task-box title) | | stated | VG `fonts.htm` |
| Franklin Gothic only above 14pt, often for headers, never body; Medium 21pt in Control Panel | | stated | VG `fonts.htm` |
| Avoid bold/italic except title bars; bold menu item = default | | stated | UX p.327 |
| 8pt = 10.67px, 9pt = 12px, 10pt = 13.33px, 11pt = 14.67px, 14pt = 18.67px, 21pt = 28px at 96 dpi | | derived | — |
| Noto Sans, Fira Sans, Libre Franklin substitutes; web sizes 13/15/19/28px | | web addition | — |

### Layout
| Item | Value | Status | Where |
|---|---|---|---|
| DLU definition; default single-line control height 14 DLU | | stated | UX p.340 |
| Control sizes table (buttons 50 × 14, check/radio/drop-down 10 high, text box 14, text 8 per line; dialogs 263 × 263 max, 252 × 218, 227 × 215, 212 × 188) | | stated | UX p.340–341 |
| Spacing table: margins 7; paragraphs 7; label→control 3; related 4; unrelated 7; group box first control 11 down, 9 from left, last control 7 above bottom; smallest 2 | | stated | UX p.343–344 |
| Base units 6 × 13px for Tahoma 8pt at 96 dpi → 1.5 / 1.625px per DLU | | derived (common Win32 value) | — |
| Toolbar sizes 23/28px bars, 22 × 21 / 28 × 26 buttons | | stated | UX p.341 |
| Button placement and order (default first, OK + Cancel adjacent, Cancel before Help); tab-page scope | | stated | UX p.346 |
| Labels left or above; left-align fields; align label baselines | | stated | UX p.18, p.346–347 |

### Icons
| Item | Status | Where |
|---|---|---|
| Eight characteristics: rich colour, angle/perspective, soft rounded edges, upper-left light plus ambient, gradients, drop shadow, outlines, modern consumer objects | stated (paraphrased) | VG `icons.htm` |
| Sizes 48/32/16 (24 in Start menu right side and toolbars) | stated | VG `icons.htm` |
| Perspective grid; documents, symbols and single objects straight-on | stated + observed | VG `icons.htm`, `ico_perspective.jpg`, `ico_flatsamples.jpg` |
| Drop shadow: angle 135, distance 2, size 2, black 75% → `--xp-icon-shadow` | stated → derived | VG `icons.htm` |
| No more than 3 objects; no letters, words, hands or faces; generic people | stated | VG `icons.htm` |
| Don't use the Windows flag; don't screenshot or reuse XP icons; don't reuse theme bitmaps | stated | VG `icons.htm`, `faq.htm` |

### Copy and principles
| Item | Status | Where |
|---|---|---|
| Book title capitalisation for commands, menus, buttons, title bars, tabs, toolbar text; sentence style for labels, list items, status text | stated | UX p.120, 124, 127, 147, 148 |
| Colon after labels that name another control | stated | UX p.18 |
| Ellipsis only when the command needs more input; not on every command that opens a window; never in dialog title text | stated | UX p.118, 124, 169 |
| Message box title = source, never "warning", "caution" or "error"; Information / Warning / Critical; question-mark icon no longer recommended | stated | UX p.182–183 |
| Principles: user in control, directness, consistency, forgiveness, feedback, aesthetics, simplicity | stated (paraphrased) | UX p.22–25 |
| Use the system font and colours; respect High Contrast | stated | UX p.18 |

## Not determined

- The guide prints few gradient values; the title bar, button, tab, scroll bar and task-pane gradients are pixel readings from JPEG figures and may be off by a few units.
- `ctb_WinFrame.jpg` ("standard window components in actual size") is missing from the mirror, so frame widths come from the Display Properties figure instead.
- The guide doesn't show a focused (as opposed to default) button, a text-box focus state, or menu shadows; those follow XP behaviour (convention) or are web additions.
- The orange letterbox gradient and the 1px vertical separator have garbled RGB values in the guide; the orange line is rebuilt from the stated `#ff9933`.
- Task-pane width (~210px) and the round chevron toggle's exact colours are approximations from a scaled figure.
