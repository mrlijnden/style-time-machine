# Sources

Primary source: **Amiga User Interface Style Guide** (Commodore-Amiga, Inc., Addison-Wesley Publishing Company, 1991, ISBN 0-201-57757-7, Amiga Technical Reference Series, 229 PDF pages), mirrored at:
<https://aresluna.org/ui-style-guides/Commodore%20Amiga/Amiga%20User%20Interface%20Style%20Guide%20(1991).pdf>

Reference plates inspected from the aresluna.org gallery (`images/ui-style-guides/amiga/cover.avif`, `1.avif`–`4.avif`) and direct renders of PDF pages 28–30, 42, 48, 50, 54, 57–58, 63–77, 84–85, 97, 100, and 169.

Amiga and Workbench are historical trademarks of Commodore-Amiga, Inc. / current trademark holders. All guidelines in this skill are paraphrased in our own words; no affiliation or endorsement is implied.

Legend:
- **stated** = written explicitly in the 1991 guide text.
- **observed** = inspected from scanned figures in the 1991 guide and aresluna.org plates.
- **measured / hardware spec** = standard AmigaOS Release 2.0 (Kickstart/Workbench 2.04) 12-bit hardware RGB palette registers (`$000`–`$FFF`), since the printed book was reproduced in black-and-white halftone.
- **adapted** = adjusted for modern web browsers, square-pixel displays, and WCAG accessibility.

## Palette & 3-D bevel rules

| Value / Rule | Status | Citation |
|---|---|---|
| 4-color Workbench 2.0 default palette: `#aaaaaa` (`$AAA` background grey), `#000000` (`$000` black ink/shadow), `#ffffff` (`$FFF` white shine), `#6688bb` (`$68B` active blue fill) | hardware spec / observed | AmigaOS 2.0 default 4-color screen pens; tonal relationships confirmed across Figs. 3.1, 4.1, 4.2, 4.5, 5.3, 12.1 |
| Subdued colors preferred over fully saturated primaries; never use color as the sole cue (must remain readable on 2-color and grey-scale displays) | stated | Ch. 2 (*Color*, *Color as a Cue*, *Check Visibility*), book pp. 15–16 (PDF pp. 23–24) |
| A2024 high-resolution grey-scale monitor solid-grey 4-color sample palette (`Color 0: RGB 10,8,6`, `Color 1: 0,0,2`, `Color 2: 15,15,15`, `Color 3: 7,7,9`) | stated | Ch. 2 (*Check Visibility*), book p. 17 (PDF p. 25) |
| Upper-left light source: raised objects have light (white) top & left edges and dark (black) bottom & right edges; recessed objects reverse those pens | stated / observed | Ch. 2 (*The 3-D Look*), book pp. 20–21, Figs. 2.1–2.2 (PDF pp. 28–29) |
| Horizontal bevels appear `1px` tall while vertical bevels appear `2px` wide on 640×200 non-square pixels | observed | Ch. 2, Fig. 2.2 magnified pixel grid, book p. 20 (PDF p. 28) |
| Raised = interactive/modifiable; recessed = unmodifiable display-only or currently pressed; highlighted icons use distinct/complementary imagery | stated / observed | Ch. 2 (*The 3-D Look*), book p. 21, Fig. 2.3 (PDF p. 29) |
| Disabled / unavailable controls overlaid with a 50% dot-grid ghosting pattern in the shadow/background color | stated / observed | Ch. 2 (*Ghosting*), book p. 22, Fig. 2.4 (PDF p. 30); Ch. 5 Fig. 5.2 (PDF p. 63); Ch. 6 Fig. 6.3 (PDF p. 84) |

## Screens, windows, menus & gadgets

| Component / Rule | Status | Citation |
|---|---|---|
| Baseline screen target `640 × 200` NTSC with **Topaz 8** monospaced font; honor user's proportional screen font when space permits, else revert to Topaz 8 | stated | Ch. 2 p. 18 (PDF p. 26), Ch. 3 p. 31 (PDF p. 39), Ch. 4 p. 40 (PDF p. 48), Ch. 5 p. 54 (PDF p. 62), Ch. 6 p. 73 (PDF p. 81) |
| Workbench screen title bar with memory readout (`graphics mem`, `other mem`) and upper-right **screen depth gadget** | observed / stated | Ch. 3 (*Defining Screens*), book p. 34, Fig. 3.1 (PDF p. 42); Ch. 7 Fig. 7.1 (PDF p. 97) |
| Window system gadgets: **Close** (upper-left), **Zoom** (upper-right, left of depth), **Depth** (upper-right), **Sizing** (lower-right); active window frame filled in accent pen vs grey when inactive | stated / observed | Ch. 4 Figs. 4.1–4.2, book pp. 40–42 (PDF pp. 48, 50); Ch. 5 (*System Gadgets*), book p. 53 (PDF p. 61) |
| Modified project requester (`Letter.18 has been changed.`), single choice per gadget (no duplicate `Continue`/`Continue`), always include a safe `Cancel` | stated / observed | Ch. 4 (*Requesters*), book pp. 46–50, Figs. 4.5, 4.8–4.10 (PDF pp. 54–58); aresluna `2.avif` |
| **Action gadget placement**: positive/continuing choice on the **lower left**, negative/Cancel choice on the **lower right**; `...` suffix when opening another window/requester; underlined keyboard mnemonic | stated / observed | Ch. 5 (*Action Gadget*), book pp. 55, 58–59, Figs. 5.3, 5.6–5.7 (PDF pp. 63, 66–67) |
| **Check box**: raised slightly-wide square toggling a bold black checkmark | stated / observed | Ch. 5 (*Check Box*), book p. 60, Fig. 5.8 (PDF p. 68) |
| **Scroll gadget**: recessed scroll box, solid proportional scroll bar thumb, and **two stacked arrow buttons grouped at the bottom** | stated / observed | Ch. 5 (*Scroll Gadget*), book p. 61, Fig. 5.9 (PDF p. 69); aresluna `3.avif` |
| **Scrolling list**: recessed list pane paired with scroll gadget on right and selected-value readout | stated / observed | Ch. 5 (*Scrolling List*), book p. 62, Fig. 5.10 (PDF p. 70) |
| **Radio buttons**: chamfered 3-D squares with filled inner indicator; mutually exclusive short list | stated / observed | Ch. 5 (*Radio Buttons*), book p. 63, Fig. 5.11 (PDF p. 71) |
| **Cycle gadget**: raised rectangle split vertically with circular loop-arrow glyph on the left and active value on the right; unshifted cycles forward, Shift cycles backward; never used for boolean on/off | stated / observed | Ch. 5 (*Cycle Gadget*), book pp. 64–65, Fig. 5.12 (PDF pp. 72–73) |
| **Color selection (palette) gadget** and **Slider gadget** (trough without arrows, single-increment clicks) | stated / observed | Ch. 5, book pp. 65–66, Figs. 5.13–5.14 (PDF pp. 73–74) |
| **Text gadget** (double-grooved 3-D channel, `Tab` / `Shift+Tab` traversal) vs **Display box** (single recessed border for read-only values like `Colors = 4096`) | stated / observed | Ch. 5, book pp. 67–68, Figs. 5.15–5.16 (PDF pp. 75–76) |
| **Menus**: dark text on light background recommended (note on p. 74 explains beta screenshots used white-on-black), Right-Amiga `[A]` shortcuts, `»` flush-right submenu mark, indented checkmarked toggles ending in `?` (`Create Icons?`), ghosted unavailable items | stated / observed | Ch. 6 (*Menus*), book pp. 74–78, Figs. 6.3, 6.5 (PDF pp. 82–86); aresluna `4.avif` |
| **Workbench icons**: 4-color pixel artwork in drawer/tool/project frames (`Ram Disk`, `Work`, `Prefs` drawer) | observed / stated | Ch. 7, book pp. 89–92, Figs. 7.1, 7.3 (PDF pp. 97, 100); Ch. 12 Fig. 12.1 (PDF p. 169) |

## Web adaptations

| Change | Original | Reason |
|---|---|---|
| **Pixelify Sans** + **IBM Plex Mono** (Google Fonts, OFL) | Topaz 8/9 ROM bitmap font | Freely licensed; Pixelify Sans captures Topaz's crisp bitmap UI geometry while IBM Plex Mono keeps multi-line paragraphs and forms comfortable to read |
| Persistent top menu bar with click-to-open dropdowns & `.amiga-mobnav` below `700px` | Menus hidden until right mouse button held | Discoverability, keyboard access, and touch navigation on the web |
| Native `<select>` styled with Cycle Gadget groove + loop arrow alongside true button Cycle Gadget | GadTools `CYCLE_KIND` gadget | Semantic HTML form support while preserving the unmistakable Amiga cycle aesthetic |
| Monochrome-safe recessed error strip (`#8c0000` on `#ffffff` + `[!]` prefix) | No red pen in 4-color Workbench 2.0 | Achieves 10:1 contrast in color mode and stays clear in A2024 greyscale mode |
| Visible `2px` keyboard `:focus-visible` outlines and `prefers-reduced-motion` | Intuition gadget activation & pointer cues | WCAG 2.1 AA keyboard accessibility |
