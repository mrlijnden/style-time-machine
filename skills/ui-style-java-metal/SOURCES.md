# Sources

Primary source: **Java Look and Feel Design Guidelines** (Sun Microsystems, Inc., Addison-Wesley, 1999, 1st Edition — Swing / Java 2 SDK "Metal" theme), full HTML edition mirrored at:
<https://aresluna.org/ui-style-guides/Java/Java%20Look%20and%20Feel%20Design%20Guidelines%20(1999)/products/jlf/ed1/dg/index.htm>

Companion references inspected:
- PDF mirror (1999 1st Edition): <https://aresluna.org/ui-style-guides/Java/Java%20Look%20and%20Feel%20Design%20Guidelines%20(1999).pdf>
- Reference plates on aresluna.org: `images/ui-style-guides/java-look-and-feel/1.avif`–`4.avif` and `java-look-and-feel-2/1.avif`–`4.avif`.

Java and Swing are trademarks of Oracle America, Inc. (originally Sun Microsystems, Inc.). All wording in this skill is paraphrased in original prose; no vendor logos, trademarked icons, or proprietary fonts are bundled. Not affiliated with or endorsed by Sun Microsystems or Oracle.

Legend: **stated** = written explicitly in the 1999 guide text/tables. **observed** = measured or pixel-sampled from the 1999 guide's inline figures and aresluna.org plates. **adapted** = adjusted for modern web browsers, responsive screens, and WCAG AA accessibility.

## Color model (`DefaultMetalTheme`)

All 8 base hex values are **stated** verbatim in Chapter 4 (*Visual Design*, `higg.htm`), **Table 2: Colors of the Default Java Look and Feel Theme**, and pixel-verified against inline figures (`higf8.gif`, `hig19a.gif`, `hig11.gif`, `java-look-and-feel/1–3`):

| Token | Name in Table 2 | Exact RGB / Hex | Status | Documented Roles (Ch. 4, Table 2) |
|---|---|---|---|---|
| `--jmetal-primary-1` | Primary 1 | `102-102-153` / `#666699` | stated | Active window borders, shadows of selected items, system text (labels) |
| `--jmetal-primary-2` | Primary 2 | `153-153-204` / `#9999CC` | stated | Selected menu titles & items, keyboard focus indicator, active scroll boxes, progress bar fill |
| `--jmetal-primary-3` | Primary 3 | `204-204-255` / `#CCCCFF` | stated | Large colored areas (active internal frame title bar), text/row selection, tooltips |
| `--jmetal-secondary-1` | Secondary 1 | `102-102-102` / `#666666` | stated | Dark border for the Flush 3D style |
| `--jmetal-secondary-2` | Secondary 2 | `153-153-153` / `#999999` | stated | Inactive window borders, shadows, button mousedown, dimmed text, unselected tabs |
| `--jmetal-secondary-3` | Secondary 3 | `204-204-204` / `#CCCCCC` | stated | Normal canvas/control background, inactive title bars, noneditable text fields |
| `--jmetal-black` | Black | `000-000-000` / `#000000` | stated | User text, control text, menu titles, window titles, button text, tab text |
| `--jmetal-white` | White | `255-255-255` / `#FFFFFF` | stated | Flush 3D highlights, menu highlights, editable text field & document backgrounds |

Optional theme variants in `tokens.css`:
- `data-theme="emerald"` — inspired by Ch. 4, **Figure 25: Green Color Theme** (`higa41.gif`).
- `data-theme="high-contrast"` — inspired by Ch. 4, **Figure 26: High-Contrast Color Theme** (`higa42.gif`).

## Typography, layout & component geometry

| Value / Rule | Status | Chapter / Figure |
|---|---|---|
| Type styles (`Dialog` logical font): Control `12pt bold` (buttons, checkboxes, menus, window titles), System `12pt plain` (trees, tooltips), User `12pt plain` (text fields, tables), Small `10pt plain` (menu shortcuts, tooltips) | stated | Ch. 4 (`higg.htm`), Table 3 |
| Flush 3D border anatomy: 1px `#666666` outer box + 1px `#ffffff` inner top/left + 1px `#ffffff` outer bottom/right highlight (no drop shadows); pressed toggles invert to `#999999` face | stated / observed | Ch. 1 Fig. 1 (`higk12.gif`), `java-look-and-feel-2/3.avif` |
| Metal bump drag texture: 4×4 repeating diagonal dot pair (highlight pixel top-left, shadow pixel bottom-right) on title bars, scrollbar thumbs, toolbar drag grips, split-pane dividers, and slider thumbs | stated / observed | Ch. 1 Fig. 2 (`hig11.gif`), Ch. 7 Fig. 64 (`hig19a.gif`), Fig. 67 (`hig26.gif`), Fig. 70 (`higf8.gif`) |
| 6px spacing system minus 1px for Flush 3D white edges: `5px` within groups (buttons, checkboxes, radio buttons), `11px` between component groups and at bottom/right dialog borders, `12px` top/left margins, label-to-control gaps, and command button horizontal padding, `17px` above dialog button row, `2px` between toolbar buttons (`11px` between groups) | stated | Ch. 4 (`higg.htm`) Figs. 27–31, Ch. 8 Fig. 76, Ch. 9 Fig. 107, Ch. 10 Figs. 120, 125, 127, Ch. 11 Fig. 139 |
| Diagonal 45° cut on top-left corner of `JTabbedPane` tabs; selected tab `#cccccc` merges seamlessly into pane, inactive tabs `#999999` | observed / stated | Ch. 7 (`higk.htm`), Figs. 65–66 (`hig31.gif`, `hig24.gif`) |
| Scrollbars: minimum `16×16px` scroll box, bumped `#9999cc` thumb, `#cccccc` recessed track, square `16×16` flush-3D arrow buttons | stated / observed | Ch. 7 (`higk.htm`), Fig. 64 (`hig19a.gif`) |
| Default command button: heavier double border, placed leftmost in right-aligned dialog button row, no mnemonic; never assign destructive actions as default; Help button rightmost | stated / observed | Ch. 8 (`higl.htm`) Figs. 74–81, Ch. 10 (`hign.htm`) Fig. 117 |
| Alert boxes (`JOptionPane`): four symbols (Info blue circle `i`, Warning yellow triangle `!`, Error red octagon, Question green square `?`); bold heading line + sentence-case body on new line | stated / observed | Ch. 8 (`higl.htm`), Figs. 86–90, Ch. 1 Fig. 11 (`higa3.gif`) |
| Menus: `#666699` border, `#9999cc` active highlight, `#666699` shortcuts in Small font, `1px #666699` + `1px #ffffff` separators; ellipsis `...` only when a dialog is needed to finish specifying a command (not merely opening Preferences) | stated / observed | Ch. 9 (`higm.htm`), Figs. 93, 98, `java-look-and-feel/3.avif` |
| Capitalization: Headline Capitalization for labels, controls, tabs, menus, window titles; Sentence Capitalization for dialog messages, errors, status labels | stated | Ch. 4 (`higg.htm`), *Capitalization of Text in the Interface* |
| Tables & Trees: white cells, `#999999` gridlines, bold header on sorted column, `#ccccff` selected rows, `#666699` focused cell inner border; tree turners (`+`/`-`) and `Angled` hierarchy lines | stated / observed | Ch. 12 (`higp.htm`), Table 11, Figs. 156, 158, 167–168 |

## Web adaptations

| Change | Original (1999) | Reason |
|---|---|---|
| Fonts: **Noto Sans** (UI/controls) + **IBM Plex Mono** (numeric readouts, addresses, code) | Platform-mapped `Dialog` (Helvetica/Arial/Lucida) | Freely licensed (OFL), crisp geometric humanist strokes at small bold weights |
| Label & shortcut ink `--jmetal-ink-label: #44446e` (5.69:1 on `#cccccc`) and link ink `#333366` (matching the 1999 HTML guide's own `higtoc.htm` `link="333366"`) | Raw `#666699` on `#cccccc` (3.33:1) | Preserves the exact steel-periwinkle hue while passing WCAG AA (≥ 4.5:1); `#666699` remains verbatim on all borders, bumps, and icons |
| Responsive single-column stack & horizontal mobile nav bar at `≤ 780px`, `36px` touch control height | Fixed 72–100 PPI desktop viewport | Usable on 390px mobile viewports without horizontal overflow |
| Native `<dialog>`, semantic `<address>`, `aria-invalid`/`aria-describedby` inline errors, `prefers-reduced-motion` | Swing `JOptionPane`, `AccessibleContext`, system beep | Standards-compliant web accessibility |
