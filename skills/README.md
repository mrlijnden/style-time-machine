# UI style skills

Claude Code skills that let an agent style (brand) a modern website in the visual language of a historic UI style guide. They are built from the guides archived at Marcin Wichary's [aresluna.org/ui-style-guides](https://aresluna.org/ui-style-guides/).

| Skill | Style | Primary source |
|---|---|---|
| `ui-style-gem-tos` | GEM / Atari TOS (1985) | GEM User Interface Guidelines (Atari Compendium) |
| `ui-style-macintosh-1987` | Classic Macintosh (1987) | Human Interface Guidelines: The Apple Desktop Interface (1987) |
| `ui-style-decwindows-xui` | DECwindows XUI (1988) | XUI Style Guide (1988) |
| `ui-style-open-look` | OPEN LOOK (1990) | OPEN LOOK Application Style Guidelines (1990) |
| `ui-style-amiga-workbench` | Amiga Workbench 2.0 (1991) | Amiga User Interface Style Guide (1991) |
| `ui-style-penpoint` | PenPoint (1991) | PenPoint UI Design Guidelines (1991) |
| `ui-style-windows-31` | Windows 3.1 (1992) | The Windows Interface: An Application Design Guide (1992) |
| `ui-style-ibm-cua` | IBM CUA / OS/2 (1993) | Object-Oriented Interface Design: IBM CUA Guidelines (1993) |
| `ui-style-nextstep` | NeXTSTEP (1993) | NeXTSTEP User Interface Guidelines (1993) |
| `ui-style-risc-os` | RISC OS 3 (1993) | RISC OS 3 Style Guide (1993) |
| `ui-style-sgi-indigo-magic` | SGI Indigo Magic (1994) | Indigo Magic User Interface Guidelines (1994) |
| `ui-style-magic-cap` | Magic Cap (1995) | Magic Cap Concepts (1995) |
| `ui-style-taligent` | Taligent CommonPoint (1995) | Taligent CommonPoint Human Interface Guidelines (1995) |
| `ui-style-windows-95` | Windows 95 (1995) | The Windows Interface Guidelines for Software Design (1995) |
| `ui-style-apple-newton` | Apple Newton 2.0 (1996) | Newton 2.0 User Interface Guidelines (1996) |
| `ui-style-cde-motif` | CDE / Motif (1996) | CDE Style Guide and Certification Checklist (1996) |
| `ui-style-mac-os-8` | Mac OS 8 Platinum (1997) | Mac OS 8 Human Interface Guidelines (1997) |
| `ui-style-beos` | BeOS R4 (1999) | BeOS User Interface Guidelines (1999) |
| `ui-style-java-metal` | Java Metal (1999) | Java Look and Feel Design Guidelines (1999) |
| `ui-style-nokia-9110` | Nokia 9110 Communicator (1999) | The User Interface of the Nokia 9110 Communicator (1999) |
| `ui-style-mac-os-x-aqua` | Mac OS X Aqua (2001) | Aqua Human Interface Guidelines (2001) |
| `ui-style-windows-xp` | Windows XP Luna (2001) | Windows XP Visual Guidelines (2001) |
| `ui-style-gnome-2` | GNOME 2 (2002) | GNOME Human Interface Guidelines 1.0 (2002) |
| `ui-style-blackberry-2003` | BlackBerry 1.0 (2003) | BlackBerry Wireless Handheld UI Style Guide (1.0, 2003) |
| `ui-style-palm-os` | Palm OS (2003) | Palm OS User Interface Guidelines (2003) |
| `ui-style-office-2007` | Office 2007 Fluent (2007) | 2007 Microsoft Office System UI Design Guidelines (2006) |
| `ui-style-iphone-os-2008` | iPhone OS 2 (2008) | iPhone Human Interface Guidelines (2008) |
| `ui-style-surface-2008` | Microsoft Surface (2008) | Microsoft Surface User Experience Guidelines 1.0 (2008) |
| `ui-style-webos` | Palm webOS (2009) | Palm webOS User Interface Design Guidelines v0.9 (2009) |
| `ui-style-sony-ericsson` | Sony Ericsson (2009) | Sony Ericsson UI Rulebook (2009) |
| `ui-style-windows-phone-7` | Windows Phone 7 Metro (2010) | UI Design and Interaction Guide for Windows Phone 7 (2010) |
| `ui-style-android-holo` | Android Holo (2012) | Android Design (2012) |
| `ui-style-blackberry-10` | BlackBerry 10 (2015) | BlackBerry 10 UI Guidelines (2015) |
| `ui-style-samsung-gear` | Samsung Gear (2015) | The Gear UI Design Guidelines (draft, 2015) |
| `ui-style-kde-breeze` | KDE Plasma Breeze (2021) | KDE Human Interface Guidelines (2021) |

Each skill folder contains:

- `SKILL.md`: the guide the agent follows
- `tokens.css`: design tokens
- `components.css`: component classes
- `example.html`: a demo site
- `specimen.html`: the component sheet, with every standard component in this style (contract in `_SPECIMEN.md`)
- `SOURCES.md`: where each value comes from (stated in the guide, or observed in its figures)

`_TEMPLATE.md` defines that structure for new styles.

## Install

To make the skills available in every project, symlink them into your personal skills folder:

From the repository root:

```sh
for d in "$PWD"/skills/ui-style-*; do ln -sfn "$d" ~/.claude/skills/"$(basename "$d")"; done
```

Then ask for something like "make my site look like Windows 95".

## Adding a style

1. Copy the structure from `_TEMPLATE.md`.
2. Extract values from the guide. Render the PDF pages with `pdftoppm`, and use `pdfimages` to get the original screen bitmaps.
3. Run a baseline without the skill, then test the skill on a different site, and add what goes wrong to **Common mistakes**.

## Legal

The guides themselves are © their vendors. These skills contain our own paraphrase plus extracted measurements. They contain no vendor fonts, logos or icons, and no copied guide text. Sites built with them should say "inspired by" and never imply affiliation.
