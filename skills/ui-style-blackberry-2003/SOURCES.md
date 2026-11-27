# Sources

Primary source: **BlackBerry Wireless Handheld User Interface Style Guide, Version 1.0** (BlackBerry Java Development Environment v1.0, last modified 20 November 2003, Part number PDF-06946-001, Research In Motion Limited), PDF mirror at
<https://aresluna.org/ui-style-guides/BlackBerry/BlackBerry%20Wireless%20Handheld%20User%20Interface%20Style%20Guide%20(1.0,%202003).pdf> (38 pages; page numbers below match the printed page numbers).

© 2003 Research In Motion Limited. All wording in this skill is paraphrased. BlackBerry and RIM are trademarks of Research In Motion Limited; this skill is not affiliated with or endorsed by BlackBerry Limited.

Legend: **stated** = written explicitly in the guide text.
**observed** = measured directly by extracting embedded screen bitmaps (`pdfimages`) from the 2003 PDF and sampling pixel values.
**adapted** = adjusted for modern web screens and accessibility (minimum sizes, keyboard/mouse equivalents for the trackwheel).

## Visual style & colours

| Value | Status | Page / figure |
|---|---|---|
| White LCD canvas `#FFFFFF`, crisp pure black ink `#000000` | observed | pp. 22–25, 33 (`img-006`–`img-011`, `img-023`–`img-024`) |
| Full-width solid black `#000000` inverted selection bar with `#FFFFFF` text on focused list rows, choice-field items, and option values | observed | pp. 22, 24, 25, 33 (`Message list`, `Address book`, `Date/Time screen`, `Ring tone choice field`) |
| Royal blue `#2949E7` modal dialogs and trackwheel pop-up menus with `#FFFFFF` text | observed | pp. 26, 27, 29 (`img-013`–`img-020`) |
| Gold/mustard `#D6B618` menu selection highlight with `#000000` text | observed | p. 29 (`Proper BlackBerry menu`, `img-020`) |
| Banner royal blue `#0814D6` / `#2949E7` horizontal gradient band fading to white at left and right edges, beneath a chamfered pale-blue `#E7E7FF`/`#C6D7FF` clock & signal header | observed | pp. 22, 33 (`Message list`, `img-006`, `img-023`) |
| Screen title bar: soft ice-blue vertical wash `#DEE3FF → #EFEFFF → #FFFFFF`, cobalt text `#2120BD`, 1px cobalt rule beneath | observed | pp. 22–24, 33 (`Address book`, `BlackBerry calendar entry`, `Date/Time screen`, `Search screen`) |
| Details view header rule: 1px solid `#2120BD` blue line beneath `From:` / `Subject:` lines; tiny black scroll triangles (`▲` / `▼`) in top-right and bottom-right corners; solid black block cursor | observed | p. 23 (`BlackBerry message`, `img-008`) |
| Calendar composed view: cobalt date/time header with boxed `M T W T F S S` strip (active day inverted black), dotted horizontal rules (`1px dotted #000`), inverted black time block (`12:00p`) | observed | p. 23 (`BlackBerry calendar entry`, `img-009`) |
| Options view: left label, right-aligned value, focused value inverted black, 1px solid `#000` group divider rule | observed | p. 24 (`Date/Time screen`, `img-010`) |
| Choice field: 1px solid `#000` bordered white vertical list, right-aligned items, solid `#000` inverted highlight row | observed | p. 25 (`Ring tone choice field`, `img-011`) |
| Dialog boxes (Information / Question / Exclamation): solid `#2949E7` box, circular white icon badge (`i`, `?`, `!`) with `#0038C6` glyph, vertically stacked centered verb choices with underlined hotkeys and a 1px crisp `#FFFFFF` rectangle framing the focused choice | observed | pp. 26–27 (`img-013`–`img-018`) |
| Monochrome vs color support; no anti-aliasing on bitmap text/graphics; avoid 3D graphics, sounds, and flashing cursors | stated | pp. 10, 32, 35 |
| Ribbon icons: 26×26 px (both color 65,000-color and monochrome versions) | stated | p. 32 |

## Interaction & structure rules

| Rule | Status | Page |
|---|---|---|
| Response time ≤ 200 ms; show hourglass/wait indicator for longer operations | stated | p. 8 |
| Object-action paradigm: select an item first, then act on it via context menu | stated | p. 9 |
| Context-sensitive menus: menu items and default item adapt to current cursor/item context | stated | pp. 9, 28, 30 |
| Minimize on-screen controls; avoid cluttering screens with redundant buttons since trackwheel click invokes the menu | stated | pp. 11, 16, 30 |
| Every screen has a title on the first line (with separator line beneath) | stated | pp. 11, 32 |
| Optional non-scrolling top banner showing date, time, radio signal and battery status | stated | p. 33 |
| Trackwheel click always opens the menu in the top-right corner; Escape always steps back or exits to Home | stated | pp. 16–17, 28 |
| Menu item ordering: 6 functional categories separated by horizontal rules (Continuation → View changing → Item → Content → Related function → Exit); within each category, least to most destructive (New → Save → Delete); Exit/Close always last; default item highlighted in the middle | stated | pp. 28–29 |
| Menu item naming: short verbs, Title Case, max 12 characters | stated | p. 28 |
| Standard view taxonomy: Contents (List view, Details view), Composed view, Options view | stated | pp. 21–24 |
| Address book Find: typing filters the list immediately in the title bar (`Find: K_`) | stated | pp. 22, 33 |
| Choice fields ordered logically (ascending numeric, chronological, or alphabetical) | stated | p. 25 |
| Notification dialogs: Information (OK only), Question (must be phrased as a question; avoid plain Yes/No; verb buttons answer the question and offer Save/Discard/Cancel), Exclamation (critical warning/error) | stated | pp. 26–27 |
| Delete and data-loss actions always require confirmation | stated | pp. 11, 17, 27, 36 |
| Option selection controls: checkboxes for multi-select, drop-down/radio for single-select, drop-down for numeric ranges < 20, GaugeField for larger numeric ranges | stated | p. 30 |
| Standard JDE field classes: `BasicEditField`, `ChoiceField`, `DateField`, `CheckBoxField`, `RadioButtonField`, `GaugeField`, `ListField`, `SeparatorField`, `PasswordEditField`, `RichTextField`, `TreeField` | stated | pp. 31–32 |
| Browser design: put related content on few pages (easy trackwheel vertical scroll); keep navigation links in a non-scrolling top area; use CSS; never rely on images alone | stated | pp. 34–35 |

## Web adaptations

| Change | Original | Reason |
|---|---|---|
| Font: Pixelify Sans (body/UI) + Silkscreen (status banner clock) | Proprietary RIM bitmap font | Freely licensed Google Fonts (OFL) with crisp pixel geometry |
| Minimum interactive row height 32–40px (vs 14–16px on 240×160 LCD) | 240×160 / 240×240 handheld LCD | Modern viewport legibility and WCAG pointer targets |
| Gold `#D6B618` menu highlight with `#000000` text (contrast 10.6:1); `#2120BD` title text on `#EFEFFF` (8.5:1); `#FFFFFF` on `#2949E7` (6.1:1) | Same exact sampled hexes | All sampled 2003 hexes naturally exceed WCAG AA! |
| Trackwheel menu trigger button in title/banner + keyboard (`m` / Escape) + arrow keys | Physical side trackwheel + Escape key | Desktop/mobile browsers have no hardware trackwheel |
