# Sources — Mac OS X Aqua (2001)

## Primary (initial full edition)
- **Aqua Human Interface Guidelines**, Apple Computer, Inc., October 2001 (Mac OS X 10.1), 284 pp.
  https://aresluna.org/ui-style-guides/Apple%20Mac/Aqua%20Human%20Interface%20Guidelines%20(2001).pdf
  PDF page numbers match the printed page numbers.

## Secondary (one feature only)
- **Aqua Human Interface Guidelines**, June 2002 (Mac OS X 10.2): "Textured Windows", pp. 72–73, Fig 5-4. This is the only source for `.aqua-window--textured` (brushed metal) and the 10 px content inset.
  https://aresluna.org/ui-style-guides/Apple%20Mac/Aqua%20Human%20Interface%20Guidelines%20(2002).pdf
- aresluna.org preview images for the "Mac" section (`images/ui-style-guides/apple-mac-aqua-early/1–8`): Save Changes sheet, International Preferences with layout callouts, the 10.1 Finder desktop (menu bar, column view, Dock), Save dialog, About-box metrics. These are screen-resolution captures and were used for colour sampling.

## Signature traits and where they come from
1. **Gel push buttons** (pill, 20 px, 14 px end caps, 69 px OK/Cancel, black 13 pt text, blue default that pulses): pp. 116–117, Figs 7-1 to 7-3; preview img 1.
2. **Default button placement** (lower right, Cancel to its left, alternate far left with >12 px gap): p. 117.
3. **Pinstripe window background** (4 px rhythm): every dialog figure, e.g. Fig 6-2 (p. 96), Fig 8-4 (p. 148); colours measured from img 2.
4. **Traffic-light controls** (close/minimize/zoom, grey when inactive): Fig 5-1 (p. 69), Fig 5-5 (p. 72), Fig 5-8 (p. 78).
5. **Active vs. inactive windows** (colour only on the active window's controls): p. 78, Fig 5-8.
6. **Blue gel scroller with both arrows at one end**: Fig 5-11 (p. 82); measured from img 4.
7. **Translucent pinstripe menu bar, bold app menu, blank-space separators, sticky menus**: Fig 4-1 and bullets (p. 44); blue highlighted menu title, Fig 4-4 (p. 49); 14 pt Lucida Grande Bold app name (p. 54).
8. **Sheets dropping from the title bar**, one per window: Fig 6-1 and "Sheet Behavior" (p. 94).
9. **Standard alert layout**: Fig 6-2 (p. 96), dimensions in Fig 8-4 (p. 148): 64 px icon, 24/16/15/8/10/20/12 px spacings, 13 pt bold message (16 pt leading), 11 pt informative text (13 pt leading).
10. **Tabs on a 6 px accent bar**: 23 px tall (20 small), 12 px text padding (10 small): Figs 7-21 and 7-22 (p. 133).
11. **Text fields**: 22 px (19 small), 3 px inner shadow, blue focus halo, 16 px selection: Figs 7-27 and 7-28 (p. 139).
12. **Checkbox and radio**: 18×18 px including shadow, 8 px label gap, 8 px stacking, dash for mixed state: Figs 7-4 to 7-6 (pp. 119–120).
13. **Pop-up menu** with blue double-triangle cap: Fig 7-7 (p. 120); 20 px tall, 9 px text inset (p. 122 text).
14. **Progress bars** (16 px / 10 px; striped blue determinate fill, barber-pole indeterminate): Fig 7-25 (p. 136).
15. **Scrolling lists**: 12 pt text, 19 pt baseline-to-baseline, 3 px frame: Fig 7-29 (p. 140).
16. **Layout rules**: 2 px grid, 20 px window margins, 16 px between control groups, 20 px groups / 16 px subgroups, 16 px group-box inset, centre-biased layout: ch. 8, pp. 143–144.
17. **About window**: centred 64 px icon, 14 pt bold title, 10 pt version and copyright, 11 pt description flush left: Fig 5-14 (p. 89).
18. **Ellipsis and capitalisation rules**: "Using Ellipses in Menus" (p. 64); Table 14-2 (pp. 231–232).
19. **Toolbar icons** (32×32 recommended, straight-on perspective) and photo-illustrative icon genres: ch. 11 (Figs 11-16 to 11-23); preview img 3.

## Stated vs. measured / approximated values
**Stated in the guide [S]:** all font sizes (13 / 11 / 10 / 12 / 14 pt) and leadings (16 / 13 / 19 pt); button 20/17 px, end caps 14/10 px, 69 px width, 12/8 px button spacing; field 22/19 px; checkbox/radio 18 px with shadow, 8 px gaps; tab 23/20 px, accent 6/5 px, padding 12/10 px; placard 15 px; toolbar icon 32 px; app icon 64 px; layout spacings 2/8/12/14/16/20/24 px; textured-window inset 10 px (2002).

**Measured with PIL from the screenshots [M]:**
- Desktop `#cadaea` (img 4).
- Menu bar pinstripe `#fdffff / #f4f7f6 / #e7eae9` (img 4, x=600, y=0–19).
- Window pinstripe `#ffffff / #f0f0f0 / #e6e6e6 / #efefef`, 4 px period (img 2, x=30).
- Title-bar edge `#a2a2a2` (img 4); title bar 22 px; traffic lights 14 px with 7 px gaps (img 4).
- Traffic-light ramps: red `#bb564a → #fac3c1`, yellow `#d89f2e → #fffd92`, green `#6ead44 → #dfffa3` (img 4, vertical samples).
- Blue scroller cross-section `#264477` edge, `#90b9ef` highlight, `#528bdd` core, `#a5d4f0` glow (img 4, y=300).
- Clear button `#696969` edge, `#adadad → #d4d4d4 → #ffffff` (img 2, Cancel). Default button `#2f4d6f` edge, pale-blue highlight, cyan glow `#c3e9f6` (img 1, Save).
- Popup body `#dcdcdc → #ffffff` (img 2). Text-field top shadow `#737373 / #c0c0c0` (img 2).
- Inactive selection grey `#c4c4c4–#d4d4d4` (img 4). Scroll bar 15 px.

**Approximated [A]:** blue highlight gel stops (from the menu figure p. 49, which is a print render); exact gloss opacity; window shadow blur; desktop "swirl" picture (soft gradients standing in for the 10.0 default picture, not a copy); brushed-metal streak pattern and LCD tint (from 2002 Fig 5-4); sheet animation timing; pulse period; error red `#b0141b` and invalid halo (web additions, not in Aqua); 24 px `<h1>` size (web addition).

## Not used
No Apple artwork, logos, icons or fonts are reproduced. All icons in `example.html` are original inline SVG drawings. Guide text is paraphrased throughout.
