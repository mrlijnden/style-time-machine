# Sources

Primary source: **Apple Human Interface Guidelines: The Apple Desktop Interface** (Apple Computer, Inc., Addison-Wesley Publishing Company, Inc., 1987; 2nd printing February 1988, ISBN 0-201-17753-6), 160-page PDF mirror at
<https://aresluna.org/ui-style-guides/Apple%20historic/Apple%20Human%20Interface%20Guidelines%20-%20The%20Apple%20Desktop%20Interface%20(2nd%20printing,%201987).pdf>.

Page numbers below cite book page numbers first, with PDF page numbers in parentheses (`PDF = book + 14` for Chapters 1–3 and Appendix B). All wording in this skill is paraphrased. Inspired by the 1987 Apple Desktop Interface; not affiliated with or endorsed by Apple Inc.

Legend: **stated** = explicitly written in the guide text.
**observed** = inspected from the scanned figures in the 1987 PDF and the reference plates (`images/ui-style-guides/apple-1987/1.avif`–`6.avif` on aresluna.org).
**adapted** = adjusted for modern web screens, responsive touch layouts, and WCAG accessibility.

## Visual style, measurements & components

| Value / Rule | Status | Book page (PDF page) / Figure |
|---|---|---|
| 50% gray stippled desktop surface, white menu bar at top, Finder icons on desktop with white caption pills | observed / stated | p. 21 (PDF p. 35), Fig. 2-1 *The Finder desktop*; p. 41 (PDF p. 55), Fig. 3-1, 3-2 |
| Finder window double-ruled info/status bar beneath title bar (`3 items`, disk space) | observed | p. 21 (PDF p. 35), Fig. 2-1 |
| Monochrome chrome rule: design first in black and white; keep menus, window frames, title bars, scroll bars, and alert/dialog boxes white with black outlines | stated | Ch. 2 *Color*, pp. 32–35 (PDF pp. 46–49) |
| Standard document window: sharp rectangle, 1px black frame + 1px drop shadow, active title bar with **6 horizontal 1px pinstripes**, white cutouts around square left **close box**, centered title, and nested-square right **zoom box** | observed / stated | p. 43 (PDF p. 57), Fig. 3-3 *Standard document window* |
| Active vs. inactive windows: inactive windows drop title-bar pinstripes, hide close/zoom boxes, and show empty white scroll-bar channels | observed / stated | p. 44 (PDF p. 58), Fig. 3-4 *Multiple windows* |
| Scroll bar: 16px-scale vertical/horizontal channel with hollow square scroll arrows, stippled "gray area" shaft, white square scroll box, and bottom-right overlapping-squares **size box** | observed / stated | p. 43 (PDF p. 57), Fig. 3-3; p. 49 (PDF p. 63), Fig. 3-7 *Vertical scroll bar*; `apple-1987/4.avif` |
| Push buttons: rounded rectangles, 1px black border; **default button** has bold thick outer rounded outline separated by a 1px white gap, placed at lower right | observed / stated | p. 56 (PDF p. 70), Fig. 3-10 *Buttons*; p. 59 (PDF p. 73), Fig. 3-13; p. 61 (PDF p. 75), Fig. 3-15; `apple-1987/5.avif` |
| Check boxes draw a **diagonal `X`** inside a square box; radio buttons draw a solid black dot inside a circle; multiple button groups must be visually distinct | observed / stated | pp. 56–57 (PDF pp. 70–71), Fig. 3-11 *Check boxes and radio buttons* |
| Modal dialog & alert boxes: double-line rectangular outer frame (1px outer border, white gap, 2px inner border), left-side Note/Caution/Stop icon, concise message on right, buttons below with safest default lower-right | observed / stated | pp. 58–62 (PDF pp. 72–76), Fig. 3-13, Fig. 3-15, Fig. 3-16 *Alert box icons*; `apple-1987/5.avif` |
| Modeless dialog boxes carry a striped title bar with close box and stay open alongside documents | observed / stated | pp. 59–60 (PDF pp. 73–74), Fig. 3-14 *A modeless dialog box* |
| Desk accessories: Note Pad window with stacked-page double bottom edge, centered page number, and bottom-left folded dog-ear corner | observed / stated | p. 63 (PDF p. 77), Fig. 3-17 *Some desk accessories* |
| Menu bar & pull-down menus: standard height `MBarHeight = 20` px; solid black inversion on active title and hovered item; 1px border + drop shadow; dotted dividing lines; dimmed gray disabled items stay visible; `✓` checkmarks; right-aligned `⌘` equivalents; ellipsis `...` for commands requiring more input | stated / observed | pp. 65–70 (PDF pp. 79–84), Fig. 3-18, Fig. 3-19, Fig. 3-20, Fig. 3-21; p. 128 (PDF p. 142); `apple-1987/6.avif` |
| Standard system font: plain 12-point Chicago for menus/chrome; Geneva & Monaco in standard Font menu | stated | pp. 84–86 (PDF pp. 98–100) |
| Pop-up menus: 1px-bordered box around current value with a 1px drop shadow; label title inverts white-on-black while menu is active | stated / observed | pp. 88–89 (PDF pp. 102–103), Fig. 3-43, Fig. 3-44 |
| Palettes: grid of 1px-bordered symbol/pattern cells; selected cell inverts solid black | stated / observed | p. 90 (PDF p. 104), Fig. 3-45 *Two palettes* |
| Core philosophy & writing rules: 10 design principles, plain language, user-centered alert wording, reversible actions, forgiveness | stated | Ch. 1 *Philosophy*, pp. 3–14 (PDF pp. 17–28) |

## Web adaptations

| Adaptation | 1987 Original | Reason |
|---|---|---|
| Fonts: **Pixelify Sans** (chrome) + **IBM Plex Sans** (body) + **IBM Plex Mono** (data) | 12pt Chicago, Geneva, Monaco bitmaps | Freely licensed (OFL), no proprietary Apple binaries, readable on modern HiDPI screens |
| Menu bar `28px`, title bar `24px`, buttons `30px` tall | `20px` menu bar, ~`19px` title bar, `20px` buttons | Comfortable pointer & touch targets while preserving crisp 1987 proportions |
| Dimmed disabled ink `#767676` | 50% stippled black/white pixel mask | Meets WCAG AA 4.5:1 contrast without subpixel flicker on LCD/OLED panels |
| Subtle `#f0f0f0` button hover & `2px` `:focus-visible` outline | No hover state; pointer-driven inversion on press only | Clear keyboard accessibility and modern web affordance without diluting 1-bit monochrome |
| Desk-accessory menu uses `❖` instead of the Apple logo | Solid black Apple mark in top-left menu bar | Avoids Apple trademarked logo while retaining the iconic leftmost menu slot |
| Bordered view tabs `.mac87-tabs` | View menu / palettes (no folder tabs in 1987) | Familiar in-window web section switching styled strictly in 1987 1px inverted-cell grammar |
