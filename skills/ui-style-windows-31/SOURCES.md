# Sources

## Editions used

| Short name | Document | Link | Notes |
|---|---|---|---|
| **1992** | *The Windows Interface: An Application Design Guide*, Microsoft, 1992 (Windows 3.1) | [aresluna.org PDF](https://aresluna.org/ui-style-guides/Windows/The%20Windows%20Interface%20%E2%80%93%20An%20Application%20Design%20Guide%20(1992).pdf) | 244-page scan with an OCR text layer. Pages are JPEG scans only: `pdfimages` found no embedded screen bitmaps, so no exact pixel colours can be read. Screenshots are **printed in greyscale**. Book page = PDF page − 14. Primary source. |
| **1987** | *Microsoft Windows Software Development Kit: Application Style Guide*, 1987 (Windows 2.0) | [aresluna.org PDF](https://aresluna.org/ui-style-guides/Windows/Microsoft%20Windows%20Software%20Development%20Kit%20Application%20Style%20Guide%20(1987,%202.0).pdf) | Used only for context and to fill one gap (dialog size limit). |

Below, "p.131 (PDF 145)" means printed page 131, page 145 of the PDF file.

## Status labels

- **stated**: the guide's text gives the value or rule.
- **observed**: seen or measured in the guide's figures (rendered with `pdftoppm` at 100–300 dpi and inspected).
- **convention**: the guide names a system colour or metric without a number; the value is the Windows 3.1 default (colour scheme or VGA system metric). Consistent with the figures but not readable from a greyscale print.
- **derived**: calculated from stated rules.
- **web addition**: no counterpart in the guide.

## Values

### Frames and window anatomy
| Item | Value | Status | Where |
|---|---|---|---|
| Every window has a frame, title bar and control-menu box | | stated | p.55 (PDF 69) |
| Modal dialog frame: 1px line (default black) with a thicker border inside in the title-bar colour (default blue) | 1px + 4px | stated; 4px thickness observed (Figs. 6.1, 6.4, 6.7) | p.55 (PDF 69) |
| Modeless dialog frame: single 1px black line | 1px | stated | p.55 (PDF 69) |
| Sizable frame: parallel 1px lines with a thicker border between; colour and width set in Control Panel | 1px / 3px / 1px | stated (structure); 3px width and `#c0c0c0` colour convention | p.56 (PDF 70) |
| The figures print the sizing border dark, not light grey | | observed (Fig. 4.4) — see Not determined | p.55 |
| Title bar: control-menu box left, title, Minimize and Maximize/Restore buttons right; fixed-size windows have no Maximize | | stated + observed | p.56–57 (PDF 70–71), Fig. 4.4 |
| Title text centred, bold, white on dark; 1px black line under the title bar; no close button | | observed | Figs. 4.4, 5.5, 6.1, 7.1 |
| Control-menu box: grey square with a white horizontal bar, separated by a 1px black line | | observed | Figs. 4.4, 6.1 |
| Caption buttons: grey, bevelled, black down/up triangles | | observed | Figs. 4.4, 5.5 |
| Title = app name + hyphen + file name; dialog title = command name without ellipsis | | stated | p.56–57, p.125 (PDF 139) |
| Menu bar directly under the title bar; white, separated by a 1px line | | stated (position) + observed (look) | p.57 (PDF 71), Figs. 4.4, 5.5 |
| Status bar optional, not for essential info, mode indicators at right; grey with sunken panes | | stated + observed | p.60–62 (PDF 74–76), Figs. 4.4, 4.7 |
| Dialog and window work-area background white | `#ffffff` | observed (all dialog figures) + convention (Window colour) | Figs. 6.1–6.12, 7.1–7.8 |
| Title bar height 20px, caption buttons 18 × 18, scroll bar 17px | | convention (VGA system metrics; guide gives no numbers) | — |

### Controls
| Item | Value | Status | Where |
|---|---|---|---|
| Push button: grey face, rounded black outline, thin white top-left, thicker grey bottom-right | 1px / 1px / 2px, radius ≈2px | observed (300 dpi crop of Fig. 6.4) | p.106 (PDF 120) |
| Default button "distinguished with a heavy border" | 2px outline | stated + observed | p.131 (PDF 145), Figs. 6.1, 6.4 |
| Heavy border moves to a focused command button | | stated | p.131 |
| Pressed button look (shadow line top-left, 1px label shift) | | convention (not described in the guide) | — |
| 3D buttons that set a property stay depressed while it is on | | stated | p.103 (PDF 117) |
| Unavailable controls: label dimmed | grey `#808080` | stated + convention | p.103, 107, 108, 114 |
| Option buttons are circles, filled when selected | | stated + observed | p.105 (PDF 119), Fig. 6.2; dialog on p.120 (PDF 134) |
| Check box shows an X when on; grey pattern for mixed state | | stated + observed | p.106–107 (PDF 120–121), Figs. 6.4, 6.5 |
| Check box and text box: single 1px black line, white, no bevel | | observed | Figs. 6.1, 6.4, 6.7, 6.10 |
| Check box size ≈13px | | observed (approx.) | Fig. 6.4 |
| Focus: dotted box around the label of buttons, check boxes, option buttons, list items; insertion point (+ highlight) in text boxes | | stated + observed | p.29–30 (PDF 43–44), Fig. 3.6, Fig. 6.4 |
| Focused drop-down shows its value highlighted with a dotted box | | observed | Fig. 6.7 (PDF 124) |
| Drop-down list arrow abuts the box; combo box has a gap | | stated | p.110 (PDF 124), p.116 (PDF 130) |
| Drop-down arrow glyph = arrow over a bar | | observed | Fig. 6.7 |
| Lists show 3–8 items; >4–5 choices → list instead of option buttons | | stated | p.105, 108–109 |
| Group box: 1px frame, label at upper left replacing part of the top line | | stated + observed | p.119–121 (PDF 133–135), Communication Preferences figure p.120 |
| Selection: highlight colour on colour screens | `#000080` | stated (role) + convention (hex) | p.21–22 (PDF 35–36) |
| Value sets: adjacent rectangular option buttons, selected item shown depressed (basis for `.w31-tab`) | | stated | p.22, p.106 (PDF 36, 120) |
| Menus: white, 1px black outline, full-width solid separator lines, check mark left of active settings | | stated (separators, check marks) + observed (look) | p.80–82 (PDF 94–96), Fig. 5.5 |
| Menu titles single words, no spaces or numbers, unique access letter | | stated | p.79–80 (PDF 93–94) |
| Scroll arrows dimmed at the end; scroll box position meaning | | stated | p.58 (PDF 72) |
| Scroll bar look (grey bevelled arrows and box, 1px black lines) | | observed (Figs. 4.4, 5.5) | p.55, 81 |
| Message dialog: title bar, icon (Information, Warning, Critical), buttons only, OK centred at bottom | | stated + observed | p.128–130 (PDF 142–144), Table 7.2, Figs. 7.1–7.3 |
| Progress: Pause/Resume, Cancel vs Stop | | stated | p.40–41 (PDF 54–55) |

### Typography
| Item | Value | Status | Where |
|---|---|---|---|
| Dialog measurements assume 8-point MS Sans Serif Bold | | stated (footnote) | p.133 (PDF 147) |
| Bold font for control labels so dimmed labels stay legible | | stated | p.121 (PDF 135), p.138 (PDF 152) |
| Title bars, menus, labels, message text bold | | observed | all screen figures |
| Arimo / Arial stack, 14px UI, 16px body | | web addition | — |

### Colour
| Item | Value | Status | Where |
|---|---|---|---|
| Modal frame black + title colour "default blue"; modeless frame black | | stated | p.55 |
| Whole palette (`#fff` window, `#000080` title, `#fff` inactive title with black text, `#c0c0c0` face/border/scroll bar/desktop, `#808080` shadow and grey text) | | convention: Windows 3.1 default scheme | — |
| Standard colour list: black, white, red, green, blue, yellow, cyan, magenta | | stated | p.160 (PDF 174) |
| Don't rely on colour alone | | stated | p.206 (PDF 220), p.213 |

### Layout and sizes
| Item | Value | Status | Where |
|---|---|---|---|
| Stacked buttons: ≥3 DU apart, ≥8 DU between groups, ≥6 DU from dialog edges | 5 / 13 / 10px | stated → derived | p.133 (PDF 147), Figs. 7.4–7.6 |
| Row of buttons: ≥4 DU apart, ≥9 DU between groups, ≥6 DU from edges | 6 / 14 / 10px | stated → derived | p.134–135 (PDF 148–149), Figs. 7.7–7.9 |
| Minimum OK/Cancel 40 × 14 DU | 60 × 23px | stated → derived | p.137 (PDF 151) |
| Label-to-button-edge space ≈ width of lowercase "n" | ≈8px at 14px type | stated → derived | p.137 |
| Button order: default first, OK + Cancel together, verbs, GoTo/GoSub, unfold, Help last; vertical stack preferred except message dialogs | | stated | p.133–137 |
| Button rows in figures are centred | | observed | Figs. 7.1–7.3, 7.7–7.8 |
| Control labels: above or left, colon, left-aligned; check/option labels right; group label in top line | | stated | Table 6.1, p.121 (PDF 135) |
| 1 hDU = 1.5px, 1 vDU = 1.625px (6 × 13px base units for 8pt MS Sans Serif at 96 dpi) | | derived (common value; not in the guide) | — |
| Max dialog 320 DU wide for an 80-column screen | 480px | stated in 1987 → derived | 1987 guide §8.9 |

### Copy
| Item | Status | Where |
|---|---|---|
| Label capitalisation: first, last and all words except articles, conjunctions, prepositions, infinitive "to" | stated | p.120 (PDF 134) |
| Access characters: first letter or strong consonant; none for OK/Cancel | stated | p.120, p.131 |
| Ellipsis for commands that need more information; GoTo/GoSub buttons get one; message-dialog commands and "sometimes a dialog" commands don't | stated | p.81 (PDF 95) + footnote, p.132 (PDF 146) |
| Unfold button with chevrons ("Options >>") | stated | p.126 (PDF 140) |
| Message titles = app name; never "Error"; system messages "<Product> Message" | stated | p.125, p.128 (PDF 139, 142) |
| Message wording: plain, 2–3 lines, remedy, no blame, "Cannot", no colons, left-aligned | stated | p.41–42 (PDF 55–56) |
| Yes/No preferred, verb buttons otherwise, Yes/No/Cancel for save-before-close, safest = default, destructive never default | stated | p.131, 137–138 (PDF 145, 151–152) |
| Cancel → Close after an irreversible action | stated | p.104, p.131 |
| 1987: only the first letter of a push-button name capitalised (superseded) | stated (secondary) | 1987 guide §8.11.1 |
| Principles: user control, directness, consistency, clarity, feedback, forgiveness, human limits | stated (paraphrased) | p.3–5 (PDF 17–19) |

## Not determined

- **Exact hex values.** The book prints screenshots in greyscale halftone, and no original bitmaps are embedded, so every hex value is the Windows 3.1 default scheme (convention).
- **Sizing border colour.** Fig. 4.4 prints the thick frame almost black, while the default scheme makes it light grey `#c0c0c0`. The figures may come from a different scheme or from greyscale capture. tokens.css uses the default; set `--w31-border` darker to match the print.
- **Scroll-bar shaft.** The figures print the shaft nearly white; the default scheme value `#c0c0c0` is used. Override `--w31-scrollbar` if you prefer the printed look.
- **Pressed push-button rendering** is not described; the 1px top-left shadow + label shift is the usual 3.1 behaviour (convention).
- **System metrics** (title bar, caption buttons, scroll bar, menu height, check box size) are not given in the guide; values are VGA defaults or estimates from the figures.
- **Tabs and tooltips** did not exist in Windows 3.1. Tabs are mapped to the guide's value sets; tooltips are left out (use the status bar or visible labels).
- **Corner notches** on the sizing border (small marks dividing the corner resize zones) are not reproduced.
