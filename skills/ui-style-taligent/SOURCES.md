# Sources

Primary source: **Taligent CommonPoint Human Interface Guidelines** (Taligent, Inc., Cupertino, CA, 1995), HTML mirror at
<https://aresluna.org/ui-style-guides/Taligent%20CommonPoint/Human%20Interface%20Guidelines%20(1995)/Docs/books/HI/HI_1.html>
(chapters `HI_1.html` through `HI_71.html`, plus inline GIF figures `HI101CON`–`HI107COM`), together with the four preview plates on aresluna.org (`images/ui-style-guides/taligent/1.avif`–`4.avif`).

Taligent, CommonPoint, and People, Places, and Things were trademarks of Taligent, Inc. (the Apple / IBM / HP joint venture). All guidelines in this skill are paraphrased in original wording. Not affiliated with or endorsed by Apple, IBM, HP, or Taligent.

Legend:
- **stated** = written explicitly in the 1995 HIG text.
- **observed** = measured/sampled directly from the guide's inline GIF figures and aresluna.org preview plates (`1.png`–`4.png`).
- **adapted** = adjusted for modern responsive web browsers, freely licensed fonts, and WCAG accessibility.

## Visual style, colors & measurements

| Value | Status | Chapter / figure |
|---|---|---|
| Organizing metaphor: **People, Places, and Things** (Components, Documents, Stationery, Containers, Tools, Appliances, Links & References, Place representations, People business cards) | stated | Ch. 1 (`HI_12.html`–`HI_22.html`) |
| System default font: **TaligentSans Regular 14 point**, `19 points` line spacing, `0.02` tracking; bold for title tabs (`TaligentSans 14 point bold`); `Taligent Sans 12 point` centered below Workspace icons | stated | Ch. 3 (`HI_31.html`), Ch. 4 (`HI_42.html`), Ch. 6 (`HI_55.html`) |
| Workspace icons: flat 2D documents (folded upper-right corner) and folders max `30×30 pt`; Stationery adds pad thickness (`-stationery`, `-new` suffixes); 3D Appliances and Places max `40×40 pt`; folder info region (`2 of 4 items shown`) | stated / observed | Ch. 3 (`HI_31.html`, `HI_36.html`, `HI_39.html`; `HI103WSO.DOC_AFrame_5.gif`, `_8.gif`, `_17.gif`, `_28.gif`, `_40.gif`) |
| Window chrome: 1px `#000000` outer border, sharp `0px` corners, `#dddddd` title tab (`#ffffff` top/left bevel, `#545454` bottom/right bevel), Close box `[×]`, Proxy icon, left-aligned bold title (truncates with ellipsis), Minimizer `[—]` (reduces window to title tab), Zoom box `[┘]`, 4-corner resize indicators, bottom **Drag bar**; inactive windows hide controls | stated / observed | Ch. 4 (`HI_41.html`–`HI_47.html`; `1.png`, `2.png`, `HI104WIN.DOC_AFrame_1.gif`, `_7.gif`, `_30.gif`, `_33.gif`, `_44.gif`, `_53.gif`) |
| Scrollbars: `#bbbbbb` scroll channel, proportional `#dddddd` raised thumb with centered grip bar, **opposing scroll arrows grouped together** at bottom/right end separated by a pause gap | stated / observed | Ch. 4 (`HI_45.html`; `2.png`, `HI104WIN.DOC_AFrame_39.gif`, `_76.gif`) |
| Compound documents & frames: active embedded frame has a **4-point wide border** (`#bbbbbb` track edged in `#000000`) with solid `#000000` square corner handles; selected frame has thin border + handles; unselected has no border unless Show Borders is on; clicking nested frames activates deepest frame; active text selection highlights in **`#ffff00` yellow** | stated / observed | Ch. 5 (`HI_49.html`–`HI_53.html`; `3.png`, `HI105DOC.DOC_AFrame_6.gif`, `_9.gif`, `_34.gif`) |
| Command buttons: sharp `#dddddd` beveled rectangle (`#ffffff` / `#545454` bevels), bold centered Title Case verb; **Default command button** carries a heavy `2px` deep navy outer frame (`#000066` / `#003299`), safest data-preserving choice activated by `Return` | stated / observed | Ch. 6 (`HI_56.html`; `HI106CTR.DOC_AFrame_1.gif`, `_8.gif`, `_12.gif`) |
| Radio buttons, check boxes & border areas: 3D shaded circle with black dot (2–7 exclusive choices), 3D square with black checkmark (up to 7 non-exclusive choices), Border Area grouping box with label | stated / observed | Ch. 6 (`HI_57.html`, `HI_58.html`, `HI_65.html`; `HI106CTR.DOC_AFrame_14.gif`, `_27.gif`, `_42.gif`, `_44.gif`) |
| Pop-up menu: beveled `#dddddd` button with **centered downward triangle `▾` along bottom edge**; opens list centered over control | stated / observed | Ch. 6 (`HI_59.html`; `HI106CTR.DOC_AFrame_49.gif`, `_51.gif`) |
| Scrolling lists, sliders & text entry fields: white bordered list with grouped-arrow scrollbar and **bright `#ffff00` yellow row selection**; recessed slider track with tick marks and rectangular beveled thumb; white recessed text entry field turning `#ffff00` when active/selected | stated / observed | Ch. 6 (`HI_60.html`–`HI_62.html`; `HI106CTR.DOC_AFrame_7.gif`, `_55.gif`, `_62.gif`, `_63.gif`, `_67.gif`, `_69.gif`) |
| Floating Menu Palette & tear-off menus: vertical floating list (`Services`, `Document`, `Edit`, `Window`, `File`, `Special`, `Filter`, `CleanUp`) under `#ababab` top drag bar, `#efefef` menu face, `#898989` disabled items, `▶` pull-right triangles, tear-off title bar with `[×]`, `1px` separators, right-aligned shortcuts; ellipsis `…` only when additional user input is required | stated / observed | Ch. 7 (`HI_67.html`–`HI_70.html`; `4.png`, `HI107COM.DOC_AFrame_2.gif`, `_6.gif`, `_8.gif`, `_9.gif`, `_45.gif`, `_47.gif`) |
| Floating Tool Palette: narrow vertical strip with `[×]` header and stacked square tool buttons, each with a right-side `▸` sub-tool disclosure strip | stated / observed | Ch. 7 (`HI_71.html`; `1.png`, `HI107COM.DOC_AFrame_33.gif`, `_37.gif`) |
| Capitalization & copy rules: Title Case for control/menu labels (lowercase articles, coordinating conjunctions, ≤3-letter prepositions unless part of verb phrase); no busy cursors in multitasking environment | stated | Ch. 2 (`HI_29.html`), Ch. 6 (`HI_55.html`), Ch. 7 (`HI_67.html`, `HI_69.html`) |

## Web adaptations

| Change | Original | Reason |
|---|---|---|
| Fonts: **IBM Plex Sans** (UI/headings) + **IBM Plex Mono** (shortcuts, tabular prices, link badges) | TaligentSans Regular / Bold | Freely licensed (SIL OFL) geometric-humanist grotesque closely matching 14pt TaligentSans |
| Disabled ink darkened from `#898989` to `#767676` | `#898989` in `4.png` | Improves legibility while preserving dimmed hierarchy |
| Active text input focus uses soft yellow wash `#fff89c` + `2px #000066` focus ring (while `::selection` and selected list rows keep pure `#ffff00`) | Pure `#ffff00` selected field in `HI106CTR_63` | Preserves signature CommonPoint yellow cue while remaining comfortable for multi-field form entry |
| Notebook / Place tabs (`.tal-tabs`) and Place presence header bar (`.tal-place-bar`) | Conceptual Place & Container views in Ch. 1 (`HI_17`, `HI_21`) | Unifies multi-view web navigation with Taligent's crisp 1995 title-tab bevel geometry |
| Responsive single-column stacking below `820px`, sticky `.tal-mobilenav`, `36px` touch buttons, `16px` mobile inputs | Fixed desktop monitor coordinates | Modern phone usability and prevention of iOS input auto-zoom |
