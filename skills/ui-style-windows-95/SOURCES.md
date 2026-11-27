# Sources

## Editions used

| Short name | Document | Link | Notes |
|---|---|---|---|
| **Final** | *The Windows Interface Guidelines for Software Design*, Microsoft Press, 1995 (ISBN 1-55615-679-0) | [aresluna.org PDF](https://aresluna.org/ui-style-guides/Windows/The%20Windows%20Interface%20Guidelines%20for%20Software%20Design%20(1995).pdf) | Colour scan with an OCR text layer, 580 PDF pages. Book page = PDF page − 22. Primary source. |
| **Prelim** | *The Windows Interface Guidelines: A Guide for Designing Software*, preliminary edition, Feb 1995 | [aresluna.org PDF](https://aresluna.org/ui-style-guides/Windows/The%20Windows%20Interface%20Guidelines%20%E2%80%93%20A%20Guide%20for%20Designing%20Software%20(preliminary,%201995).pdf) | Clean text layer, figures mostly missing. Used to cross-check wording. |

Below, "Final p.372 (PDF 394)" means printed page 372, which is page 394 of the PDF file.

## Status labels

- **stated**: the guide's text gives the value or rule.
- **observed**: measured or seen in the guide's figures, which were rendered with `pdftoppm` and inspected.
- **convention**: the guide uses a named system colour or metric but gives no number. The value is the default Windows 95 setting. It is consistent with the figures but cannot be read exactly from a printed scan.
- **derived**: calculated from stated rules.
- **web addition**: no counterpart in the guide; added for websites.

## Values

### Border construction
| Item | Value | Status | Where |
|---|---|---|---|
| Four basic borders (raised/sunken × outer/inner) and their top-left / bottom-right colours | see SKILL.md table | stated + observed | Final p.372–373 (PDF 394–395), Fig. 13.2; Prelim p.300 |
| Window border = raised outer + raised inner | | stated + observed | Final p.373, Fig. 13.3 |
| Button border swaps the top-left colours (outer highlight, inner face). Pressed: outer frame/highlight, inner shadow/face | | stated + observed | Final p.374–375 (PDF 396–397), Figs. 13.4–13.5 |
| Field = sunken outer + sunken inner. Interior is button highlight (white), or face when read-only/disabled | | stated + observed | Final p.375, Fig. 13.6 |
| Status field = sunken outer only | | stated + observed | Final p.376 (PDF 398), Fig. 13.7 |
| Grouping (group box, menu separator) = sunken outer + raised inner | | stated + observed | Final p.376, Fig. 13.8 |
| Light source upper left. 3D only for interactive elements | | stated | Final p.371 (PDF 393) |
| Note: Fig. 13.2 labels its lower pair "Sunken Outer/Inner *Button* Border". This is a caption slip; the colours shown are the basic sunken ones | | observed | Final p.372 |

### Control states
| Item | Value | Status | Where |
|---|---|---|---|
| Pressed command button: button-down border, label moves 1px right and 1px down | 1px | stated | Final p.377 (PDF 399), Fig. 13.10 |
| Pressed check box / option button: interior drawn in button face | | stated | Final p.377, Fig. 13.9 |
| Option-set button: button-down border + checkerboard of face and highlight | 1px dither | stated + observed | Final p.378–379, Fig. 13.12 |
| Mixed-value check box: shadow-coloured mark on a checkerboard | | stated | Final p.380 |
| Unavailable: engraved label (highlight copy offset under a shadow copy) | 1px offset | stated (offset size observed) | Final p.381 (PDF 403), Fig. 13.17 |
| Input focus: dotted outline around the control or its label, at least 1px clear | 1px dotted | stated + observed | Final p.382 (PDF 404), Fig. 13.20 |
| Focus inset ~4px inside command buttons | 4px | observed (Fig. 13.22/13.23 screenshots) | Final p.385, 388 |
| Default command button: bold (1px black) outer frame | 1px extra ring | stated (bold outline) + observed (thickness) | Final p.386, Fig. 13.22 (PDF 407) |
| Default menu item shown in bold | | stated | Final p.385–386, Fig. 13.22 |
| Flat appearance for controls nested in scrolling areas | | stated | Final p.383 |
| Selection uses the system highlight colour | | stated | Final p.396 (PDF 418) |

### Colour
| Item | Value | Status | Where |
|---|---|---|---|
| Use colour as a secondary cue, limited muted palette, neutral light-grey backgrounds, design in monochrome first | | stated | Final p.368–369 (PDF 390–391) |
| Button face | `#c0c0c0` | convention; observed ratio face/white ≈ 0.74 in the Fig. 13.22 scan (0.75 expected) | Final p.385 |
| Button highlight / shadow / window frame | `#fff` / `#808080` / `#000` | convention; named as roles in Fig. 13.2 | Final p.372 |
| Active title bar and selection highlight | `#000080` | convention; observed as dark navy (sampled ≈ rgb(3,4,78) on the printed page) | Final p.385 Fig. 13.22, p.96 Fig. 6.1 |
| Inactive title bar `#808080`, text `#c0c0c0` | | convention (the guide only says the colour distinguishes inactive windows) | Final p.103 (PDF 125) |
| Desktop teal `#008080`, tooltip `#ffffe1`, VGA accents | | convention, not in the guide | — |
| Title bar is a solid colour, not a gradient | | observed | Figs. 6.1, 8.17, 13.22, 13.23 |

### Typography
| Item | Value | Status | Where |
|---|---|---|---|
| MS Sans Serif 8pt for menu bar, menus, labels, status bar and dialog text | 8pt | stated | Final p.384–385 (PDF 406–407), Fig. 13.22 |
| Title bar text MS Sans Serif 8pt **bold** | | stated | same |
| Avoid italic and serif faces; limit the number of fonts | | stated | Final p.370–371 |
| 8pt = 10.67px at 96 dpi | | derived | — |
| Web sizes 13/15/20/28px, Arimo/Arial stack | | web addition | — |

### Layout and sizes
| Item | Value | Status | Where |
|---|---|---|---|
| DLU definition (¼ average char width, ⅛ char height) | | stated | Final p.386 (PDF 408) |
| Base units for 8pt MS Sans Serif at 96 dpi = 6 × 13px → 1.5 / 1.625 px per DLU | | derived (common Win32 value; not in the guide) | — |
| Single-line control height 14 DLU → 23px | | stated → derived | Final p.386, Fig. 13.23 |
| Margin from window edge 7 DLU → 11px | | stated → derived | Final p.388 (PDF 410), Fig. 13.23 |
| Space between controls ≥ 4 DLU → 6px (Prelim says 3 DLU) | | stated → derived | Final p.388; Prelim p.315 |
| Command button 50 × 14 DLU (75 × 23px) | | **convention**: not found in either edition; the 23px height is stated, the width is from later Microsoft practice. Fig. 13.23 buttons are consistent with it | — |
| Max secondary window 263 × 263 DLU; property sheets 252×218, 227×215, 212×188 DLU (Prelim: 234 × 263 DLU = 415 × 452px) | | stated | Final p.386; Prelim ch.13 "Font and Size" |
| Toolbar buttons 24 × 22px (glyph 16) and 32 × 30px (glyph 24); inset from toolbar edge by the window border width; related buttons touch | | stated | Final p.386–387, 389 |
| Button placement: top right or bottom row, default first, OK+Cancel adjacent, Help last | | stated | Final p.389–390 (PDF 411–412), Fig. 13.24 |
| Left-align fields; labels above or left, aligned with text inside the box | | stated | Final p.389 |
| Title bar ≈ 18px, caption buttons 16 × 14px, scroll bar 16px, check box 13px | | observed (proportions in Figs. 6.1, 13.22; the guide says these are user-adjustable system metrics with no numbers) | Final p.96, p.385 |
| Menu item padding ~20px left and right | | observed | Fig. 13.22 |
| Icon sizes 16/32/48px; no black outline; no anti-aliasing on the outer edge | | stated | Final p.390–394; Prelim p.318–319 |

### Components and copy
| Item | Status | Where |
|---|---|---|
| Primary window anatomy (title bar icon, text, buttons, menu bar, status bar, size grip) | observed | Final p.96 (PDF 118), Fig. 6.1 |
| Tabs: one row, consistent width, arrow keys and Ctrl+Tab, **book title** capitalisation (final). The Prelim and Final p.388 list tabs under sentence case, so the guide contradicts itself | stated | Final p.165 (PDF 187), Fig. 7.25; Final p.388; Prelim ch.7 "Tabs" |
| Menu titles are single words with unique access keys | stated | Final p.134 (PDF 156) |
| Ellipsis only when more input is needed | stated | Final p.136 (PDF 158); Prelim (Command Buttons) |
| Disable rather than remove unavailable menu items | stated | Prelim ch.7 "Menu Items" |
| Capitalisation: book title for commands, sentence for field labels | stated | Final p.387–388 (PDF 409–410) |
| Message box: title is the object or app name, never "error" or "warning"; Information/Warning/Critical icons; Yes/No or verb buttons; Cancel vs Stop; text gives problem, cause and remedy; don't blame the user | stated + observed (Table 8.1 screenshots) | Final p.209–214 (PDF 231–236), Fig. 8.17; Prelim p.175 ff. |
| Tooltips show the name of an unlabelled control after a short delay | stated | Prelim ch.12 "Tooltips" |
| Design principles (user in control, directness, consistency, forgiveness, feedback, aesthetics, simplicity) | stated (paraphrased) | Final ch.1, p.4–8 (PDF 26–30) |

## Not determined

- Exact hex values cannot be read from the printed scan. Grey ratios and the navy are consistent with the defaults above, which are marked as convention.
- The guide gives no pixel sizes for the title bar, scroll bar, check box or menu height (all user-adjustable system metrics). The values in tokens.css are approximations from the figures.
- The command-button 50 DLU width is not in either 1995 edition.
- Pressed default-button appearance is not described. `--w95-bevel-button-default-pressed` (black ring + shadow ring) is the usual Windows 95 behaviour, marked as convention.
- The tab corner shape and the selected-tab 2px overlap are approximated from Fig. 7.25.
