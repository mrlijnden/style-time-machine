# Sources

Primary source (the only edition): **KDE Human Interface Guidelines (2021)**, the KDE community's web HIG for Plasma 5 and Kirigami, mirrored as HTML at
<https://aresluna.org/ui-style-guides/KDE/KDE%20Human%20Interface%20Guidelines%20(2021)/index.html>

Supplementary: the aresluna.org preview plates `images/ui-style-guides/kde/1.avif`–`4.avif` (the Breeze palette sheet, the base-unit grid mockup, the list view with Plasma Blue selection, and System Settings › Look and Feel).

All prose in the skill is paraphrased. The skill is not affiliated with or endorsed by KDE e.V.

Legend: **stated** = given in the guide's text or tables. **measured** = pixel-sampled with PIL from the guide's own screenshots. **adapted** = changed for the web, responsive layout or WCAG.

## Pages crawled

`layout/metrics`, `layout/units`, `layout/alignment`, `style/color` (+ `default`, `light`, `dark`), `style/typography`, `style/elevation`, `style/icons` (+ `monochrome`), `style/animations`, `style/writing/capitalization`, `style/writing/labels`, `style/writing/wording`, `components/navigation/{pushbutton, toolbar, globaldrawer, contextdrawer, tab, dialog, menubar}`, `components/editing/{checkbox, radiobutton, combobox, lineedit, list, tableview, togglebutton, card, slider}`, `components/formating/groupbox`, `components/assistance/{message, inline}`, `patterns-content/form`, `patterns-navigation/column`, `patterns-command/{drawer, toolbar}`.

## Figures studied (from the guide)

`Systemsettings.png` and `Systemsettings-dark.png` (Color page), `dolphin-settings-dialog.png` (the main reference for the titlebar, tabs, checkboxes, radios, buttons and sidebar), `Dialog1.png` (Dialog), `Globaldrawer1/2/3.png` (Global Drawer), `Toolbar1.png` (Toolbar), `Contextdrawer1.png`, `Card2.png`, `Listview5.png`, `Shadows_with_background.png` (Elevation), `Typography1.png`, `Button-HIG.png`, `Combobox1.png`, `Lineedit1.png`, `Tabs-HIG.png`, `MenuButton-open.png`, `Button_SplitButton.png`, `Message1.png` and `Message2.png` (Inline Message), `HIGMonoIcons.png`, `Slider.qml.png`, `Form3.png`, `SpacingPadding.qml.png`, `Breeze_Color_Palette.png`.

## Signature traits → evidence

| # | Trait | Evidence |
|---|---|---|
| 1 | Cardboard Gray window `#eff0f1` with Paper White views `#fcfcfc` | stated: Style › Color › Breeze table (Window/View BackgroundNormal). measured: Dolphin dialog |
| 2 | Plasma Blue `#3daee9` for selection, focus and checked indicators; Hover Blue `#93cee9` | stated: color table (Selection, DecorationFocus/Hover). measured: sidebar, radio and checkbox pixels in `dolphin-settings-dialog.png` |
| 3 | Slate titlebar gradient `#545f67 → #475057`, centred caption, round help/min/max buttons, close as a light disc | measured: `dolphin-settings-dialog.png` (y 54–80), `Systemsettings.png`, `Dialog1.png` |
| 4 | Raised push button: border `#b0b2b3`–`#b3b5b6`, face `#f1f2f3 → #e9eaeb`, 1px lower line `#d6d7d8`, ≈3px radius, 32px tall | measured: OK/Cancel in the Dolphin dialog. stated: height 32, minimum width 96 (Metrics; Push Button) |
| 5 | Checkbox: 16px, 1px `#757778` outline, 2px radius; checked = blue outline + solid blue inner square. Radio: blue ring + dot | measured: Dolphin dialog, rows 355–373 and 166–185 |
| 6 | Tabs: North only, text only, inactive `#d7dadd`/`#cdcfd0`, active tab joins the `#f3f4f4` frame with border `#bcbebf` | measured: `Tabs-HIG.png`, Dolphin dialog. stated: Tabs page (North only, no icons, don't expand) |
| 7 | Group box caption centred inside the frame | measured: `Dialog1.png` ("Ansichtsdesign") |
| 8 | Base units: gridUnit 18px, smallSpacing 4px, largeSpacing 8px; padding and spacing tables | stated: Units and Measurements; Metrics and Placement |
| 9 | Noto Sans 10pt, Hack for code; H1 180%, H2 130%, H3 120%, H4 110%, Small 80%; Light weight for exceptional large text | stated: Typography page and `Typography1.png` |
| 10 | Toolbar: icons beside text, separators, overflow; Kirigami app title in large light gray | stated: Toolbar page. measured: `Toolbar1.png` |
| 11 | Global drawer on mobile (hamburger, scrim, close button) | stated + figures: Global Drawer page, `Globaldrawer1.png`, `Globaldrawer3.png` |
| 12 | Inline message: `#cbe3f0` fill, `#6db7dd` border | measured: `Message1.png` |
| 13 | Shadows: black, centred, offset downward, 48px for windows and 20px for menus | stated: Depth, Elevation and Shadows |
| 14 | Monochrome line icons, 16/22px | stated: Icons › Monochrome. figure: `HIGMonoIcons.png` (glyphs redrawn originally) |

## Values: stated vs measured vs adapted

| Value | Status |
|---|---|
| Full Breeze, Breeze Dark and complementary colour tables | stated |
| Titlebar, button gradient, borders, frame fill, inactive tab, check outline, message colours | measured |
| Error/OK/Warning message tints (the info-message mix rule applied to Icon Red, Noble Fir and Beware Orange) | adapted |
| Breeze Dark chrome (titlebar, button, frame values) | adapted, using the Breeze Dark table as the base |
| Control height 32, button minimum width 96, checkbox/radio row ≥ 24, group box ≥ 120×96 | stated |
| Checkbox 16px, radius 3px/2px, titlebar 30px, toolbar 40px, row 36px, panel 44px | measured / approximated |
| Spacing: related 8, label 4, unrelated ≥ 12, option-group spacer 18, frame padding ≥ 8 | stated |
| Type sizes in `pt` (10pt base) | stated (the guide also lists "px" values as design shorthand; this skill follows the 10pt default) |
| `--breeze-text-muted` `#5d6467`, `--breeze-negative-ink` `#b0263a`, `--breeze-link` `#1f6fa3` | adapted for WCAG AA |
| Desktop wallpaper gradient, panel task underline | adapted (original artwork, not KDE's wallpaper) |
| Switch, slider and scrollbar shapes | approximated from `Checkbox_Switch_Mobile.qml.png`, `Slider.qml.png` and aresluna plate 3 |
