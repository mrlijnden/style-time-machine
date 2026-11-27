# Sources

Primary source: **Object-Oriented Interface Design: IBM Common User Access Guidelines** (IBM Corporation, published by Que Corporation, First Edition December 1992 / 1993, ISBN 1-56529-170-0, 740 PDF pages), hosted at
<https://aresluna.org/ui-style-guides/IBM/Object-Oriented%20Interface%20Design%20IBM%20Common%20User%20Access%20Guidelines%20(1993).pdf>.

Companion context inspected: `images/ui-style-guides/ibm-cua-guidelines/{1,2,3,6}.avif` and `images/ui-style-guides/ibm-cua-saa/{1,3,4}.avif` on <https://aresluna.org>.

IBM, SAA, Common User Access (CUA), and OS/2 are trademarks of International Business Machines Corporation. All guidance in this skill is written in original wording. Not affiliated with or endorsed by IBM.

Legend:
- **stated** = explicitly specified in the 1993 CUA book text.
- **sampled / observed** = measured from the book's figures and aresluna.org screenshots (`ibm-cua-guidelines-1.png`, `3.png`, `6.png`) and classic OS/2 2.x Workplace Shell palette.
- **adapted** = adjusted for modern CSS, responsive screens, and WCAG accessibility.

## Visual tokens, geometry & components

| Value / rule | Status | Primary source location |
|---|---|---|
| Window chrome grey `#cccccc` (`#cecacb` / `#cfcbcc` sampled) & client area `#ffffff` (`#fefefe` sampled) | sampled | `ibm-cua-guidelines-1.png`, `3.png`, `6.png`; Fig. 142 (PDF p. 205, book p. 179) |
| Active title bar & selection highlight deep IBM navy `#000080` with `#ffffff` ink; Workplace backdrop slate-teal `#5b7c94` (with `mono` fallback `#525252` / `#b8b8b8`) | observed | OS/2 2.x Workplace Shell CUA '91 color scheme; grayscale book plates (Figs. 34, 58, 142) |
| Primary window anatomy: 3D sizing border, `[▾_]` system menu symbol, 16px object icon, `Object - View` title, Minimize/Maximize boxes, Menu Bar, Status Area, Client Area, vertical/horizontal scroll bars, bottom Information Area | stated / observed | Fig. 142 *Primary Window* (PDF p. 205, book p. 179); *Window Layout* (PDF pp. 526–527, book pp. 500–501) |
| Window title formatting (`Object name - view name`, Title Case, clipped from right when narrowed) | stated | *Window Title* & Fig. 204 (PDF pp. 536–537, book pp. 510–511) |
| CUA Notebook control: dark binding spine, white pages with fanned stacked paper edges, protruding tabbed divider pages, `Page N of M` indicator with `[◀][▶]` arrow buttons; never nest notebooks; page buttons inside page, notebook-wide buttons below notebook | stated / observed | Fig. 34 *Settings View* (PDF p. 78, book p. 52); Fig. 58 *Notebook* (PDF p. 97, book p. 71); Fig. 210 (PDF p. 550, book p. 524); *Notebook (Control)* (PDF pp. 389–390, book pp. 363–364) |
| Push buttons: raised 3D grey rectangle, underlined mnemonic, thick dark outer border on default action, **placed horizontally at bottom of window and left-justified** | stated / observed | Fig. 50 (PDF p. 92, book p. 66); `ibm-cua-guidelines-3.png`; *Push Button (Control)* (PDF p. 428, book p. 402); Fig. 193 *Predefined Push Buttons* (PDF p. 431, book p. 405) |
| Ellipsis rule: append `…` on push buttons and menu items that are routing choices opening another window | stated | *Push Button (Control)* (PDF p. 428, book p. 402); *New (Choice)* (PDF p. 387, book p. 361) |
| Sentence case capitalization for check boxes, radio buttons, push buttons, and menu choices | stated | *Check Box (Control)* (PDF p. 243, book p. 217); *Push Button (Control)* (PDF p. 427, book p. 401); Figs. 39, 52, 54 |
| Shaded recessed entry fields on white notebook pages (`#e2e2e2`) vs crisp bordered fields on grey surfaces | observed | Fig. 58 (PDF p. 97, book p. 71); Fig. 143 (PDF p. 206, book p. 180) |
| Drop-down combination box (`[▾_]` cap button) and Spin button (stacked `[▲][▼]` arrows) | stated / observed | Figs. 48–49 (PDF p. 91, book p. 65); Fig. 143 (PDF p. 206, book p. 180) |
| Radio buttons (3D beveled circles with center dot), Check boxes (3D beveled squares with check mark), Value set (recessed matrix of 3D tiles, thick border on selection), Slider (scale ticks + arm + `[◂][▸]` buttons) | stated / observed | Figs. 52–55 (PDF pp. 93–95, book pp. 67–69); `ibm-cua-guidelines-6.png` |
| Container views (Icon, Tree, Details) & In-use diagonal hatching emphasis | stated / observed | `ibm-cua-guidelines-1.png`; Fig. 33 *Details View* (PDF p. 77, book p. 51); *Visible Cues / Emphasis* (PDF pp. 225–226, book pp. 199–200); *Unavailable-State Emphasis* (PDF p. 511, book p. 485) |
| Message windows (Information `i`, Warning `!`, Action `?`) classified by required user action, plus "no user errors" design principle | stated / observed | Ch. 3 (PDF pp. 49–50, book pp. 23–24); Figs. 145–148 (PDF pp. 209–210, book pp. 183–184) |

## Web adaptations

| Adaptation | Original CUA '91 | Rationale |
|---|---|---|
| **IBM Plex Sans** + **IBM Plex Mono** (SIL OFL) | IBM System Proportional / Helv & System Monospaced bitmap fonts | Freely licensed, crisp grotesque geometry with clear tabular numerals |
| Right-side tabs collapse to horizontal top tabs below `760px` | Fixed desktop VGA/XGA window dimensions | Clean mobile usability at `390px` with zero horizontal clipping |
| Explicit `*` required markers, `aria-invalid`, and `.cua-error` inline alerts | Modal action messages on field exit (e.g., `ibm-cua-guidelines-3.png`) | Non-blocking WCAG-compliant web form validation |
| Enforced `16px` (`--cua-space-group`) bottom spacing on `.cua-optgroup` | Visual whitespace between control groups (Fig. 143) | Consistent scannability across form sections |
