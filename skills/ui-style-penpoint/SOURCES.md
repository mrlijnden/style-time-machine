# Sources

Primary source: **PenPoint™ UI Design Guidelines** (*PenPoint™ User Interface Design Guide*, Rev. 0.5, February 15, 1991, GO Corporation, 950 Tower Lane, Suite 1400, Foster City, CA 94404, 212 pages).
PDF mirror at <https://aresluna.org/ui-style-guides/PenPoint/PenPoint%20UI%20Design%20Guidelines%20(1991).pdf>.
Reference plates on aresluna.org: `penpoint/1.avif` (Notebook & Bookshelf, Figure 1), `penpoint/2.avif` (Contents with Scroll Margin and peel close corner), `penpoint/3.avif` (`Show` menu with single & double dotted checklists), `penpoint/4.avif` (Drawing Palette with 4 monochrome stipple swatches and boxed selection).

GO and PenPoint are trademarks of GO Corporation. All wording in this skill is paraphrased from the 1991 draft guidelines. This skill is not affiliated with or endorsed by GO Corporation or its successors.

Legend: **stated** = written explicitly in the 1991 guide text.
**observed** = measured or inspected from the scanned figures in the 1991 PDF and aresluna.org reference plates.
**adapted** = adjusted for modern web screens, responsive layouts, and WCAG accessibility.

## Visual style, chrome & layout

| Value | Status | Guide location |
|---|---|---|
| Monochrome 1-bit paper (`#FFFFFF`) & ink (`#000000`) with 4 visual tonal steps via stippling (white, light 25% stipple, dark 50–75% stipple, solid black) | observed | Plate 4 (`Drawing Palette` fill swatches), Figure 2 (p. 22 / PDF p. 36) |
| Notebook frame: dotted top/left hairline, thick stippled right & bottom stacked-page edge, centered solid black bottom grip, right-edge protruding **Notebook Tabs** with rounded outer corners and vertical text | observed / stated | Figure 1 (p. 12 / PDF p. 26), Ch. 2 (`The Notebook`) |
| Document layout: centered **Title Line** with `<1>` page-turn arrows on right, single dotted rule, **Menu Line** (`Document`, `Edit`, …), **double dotted rule**, Work Area, right-side **Scroll Margin**, optional bottom **Cork Margin** | stated / observed | Figure 1 (p. 12 / PDF p. 26), Figure 96 (pp. 181–182 / PDF pp. 195–196) |
| Bottom **Bookshelf** bar below the Notebook containing utility icons (`Help`, `Preferences`, `Tools`, `Stationery`, `Disks`, `Kbd.`, `Install`, `In`, `Out`) | stated / observed | Figure 1 (p. 12 / PDF p. 26), Ch. 2 |
| Table of Contents: section titles in **bold**, documents indented in regular weight, 16×16 document/folder icons, dotted leader lines to right-aligned page numbers | stated / observed | Figure 1 (p. 12 / PDF p. 26), Figure 68 (p. 99 / PDF p. 113) |
| Floating windows & palettes carry a diagonal stippled top-left close/peel corner and stippled bottom-right edges | observed | Plates 2 & 4 (`Contents`, `Drawing Palette`) |
| Application icons default to `16 × 16` pixels everywhere, with optional `32 × 32` pixels outside the Table of Contents | stated | Ch. 11 (`Application Icons`, p. 98 / PDF p. 112) |

## Controls, sheets & wording

| Value | Status | Guide location |
|---|---|---|
| **Raised Buttons on Grey Background**: pill/capsule shape with white top-left highlight and dark bottom-right shadow, restricted to the stippled grey **Command Line** of dialog/option sheets (never on flat paper surfaces) | stated / observed | Figure 2 (p. 22 / PDF p. 36), Ch. 6 (`Command Buttons`, pp. 55–57 / PDF pp. 69–71) |
| **Outlined Buttons on White Background**: dotted-outline capsule for Hyperlink buttons | stated / observed | Figure 3 (p. 23 / PDF p. 37) |
| **Half-Outlined Buttons in Text**: dotted bottom underline curving up at the right end so inline hyperlink buttons flow naturally in prose | stated / observed | Figure 4 (p. 23 / PDF p. 37) |
| **Square Buttons with Long Labels**: small shadowed square left of label text | stated / observed | Figure 5 (p. 24 / PDF p. 38) |
| **Unadorned Menu Buttons** & tap-tap menu model; active menu label highlighted with 50% stipple, menu bordered `1px solid #000` with solid black drop shadow | stated / observed | Figure 6 (p. 25 / PDF p. 39), Ch. 5 (pp. 45–47 / PDF pp. 59–61), Plate 3 |
| **Checklist** (single choice = **single** vertical dotted line beside checkmarks) vs **Multiple Checklist** (multi-choice = **double** vertical dotted line) | stated / observed | Figures 7–10 (pp. 26–27 / PDF pp. 40–41), Plate 3 |
| **Pop-up Checklist**: bold label + small right-pointing arrow (`▸`) + current value | stated / observed | Figure 9 (p. 27 / PDF p. 41), Figure 36 (p. 51 / PDF p. 65) |
| **Checkboxes**: dotted square with bold checkmark for single toggles, forms, or table columns | stated / observed | Figure 11 (p. 28 / PDF p. 42) |
| **Boxed Lists**: graphic tiles where the active choice is outlined with a crisp solid frame | stated / observed | Figures 13–14 (p. 29 / PDF p. 43), Plate 4 |
| **Overwrite Fields** (U-shaped dotted single-character comb boxes) & **Fill-in Fields** (bold label + dotted baseline underline) | stated / observed | Figures 12, 22, 23 (pp. 28, 37–38 / PDF pp. 42, 51–52) |
| **Scroll Margin**: borderless margin with hollow up/down arrowheads, stippled vertical track, and dark drag handle | stated / observed | Figures 15–17 (pp. 30–32 / PDF pp. 44–46), Plate 2 |
| **Option Sheets & Standard Control Layout**: two-column layout where **both columns are left-justified**, bold labels with colons aligned on the same baseline; multi-sheet title switcher (`Object ▸ Category`); modeless command line has `Apply`, `Apply&Close`, `Close`; modal has `<Action>`, `Cancel` | stated / observed | Figures 36, 42, 64 (pp. 51, 55–59, 92 / PDF pp. 65, 69–73, 106) |
| **Confirmation & Error Notes**: italic title (`Note from …`), bold mixed-case sentence without exclamation points, active verb button labels (never `Yes` / `No`) | stated / observed | Ch. 7 (`Wording Guidelines`, Figures 49–53, pp. 66–70 / PDF pp. 80–84) |
| **Standard Menus (`Document`, `Edit`)** & **11 Core Pen Gestures** (Tap, Press-Hold, Tap-Hold, Flick, `X`, `^` Caret, `O` Circle, `✓` Checkmark, `[ ]` Brackets, Pigtail, `L` Space) | stated | Ch. 3 (pp. 16–17 / PDF pp. 30–31), Ch. 9 (pp. 84–86 / PDF pp. 98–100) |

## Web adaptations

| Change | Original (1991) | Reason |
|---|---|---|
| Fonts: **IBM Plex Sans** (UI/prose) + **IBM Plex Mono** (comb boxes, page numbers, prices) | PenPoint System Sans / Courier bitmap & outline faces | Freely licensed (SIL OFL) geometric clarity matching PenPoint's open counters and crisp italic note headers |
| Disabled / secondary grey text `#767676` / `#4d4d4d` on `#ffffff` | Light stippled grey text | Meets WCAG AA 4.5:1 text contrast on modern screens |
| Right-edge protruding tabs reflow to a horizontal top binder strip below `720px` | Portrait pen-slate hardware with fixed right margin | Keeps narrow phone viewports usable without horizontal page clipping |
| Form fields sized at `16px` (`--pen-text-md`), tap targets ≥ `30–36px`, visible `:focus-visible` outline | Stylus point accuracy (pen tip, no keyboard focus ring on paper) | Prevents mobile Safari zoom and supports full keyboard navigation |
| Optional `data-theme="lcd"` warm-green reflective monochrome LCD paper tint | Passive-matrix reflective LCD hardware (e.g. NCR 3125) vs print plates | Honors both the crisp black-on-white print plates (default) and real 1991 tablet hardware |
| Option sheets opened with `<dialog>.showModal()` in `example.html` | Option sheets modeless by default (pp. 54–55) | Native focus trapping and Escape-to-close; `Apply` still keeps the sheet open |
| Menu ellipsis/capitalisation and verb rules applied to web menus and buttons | Ch. 5 `Menu Labels` (p. 45 / PDF p. 59) | Same convention, scoped in SKILL.md to sheet-opening commands only |
