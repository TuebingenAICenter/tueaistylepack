# tuebingen.ai Typst theme

A slide theme for [Typst](https://typst.app) in the style of the Tübingen AI
Center, built on [Touying](https://touying-typ.github.io). Slides are plain
Touying slides, so overlays, speaker notes, handouts and everything else from
the Touying documentation work; the theme adds the look of the AI Center and
a few building blocks of its own. Slides compile in a fraction of a second.

![Slides of the example deck](docs/slides.jpg)

All of these are in the [example deck](example/example.typ); its PDF is
[`example/example.pdf`](example/example.pdf).

The same rules apply as for the rest of the style pack: the logos are
"all rights reserved", for use by faculty, employees and students of the
AI Center.

## Start a deck

You need [Typst](https://typst.app) 0.15 or newer and the three fonts of the
theme: Roboto Condensed, Plus Jakarta Sans and Roboto Mono. On macOS with
Homebrew, this installs both, gets the style pack and sets the theme up:

```sh
brew install typst
brew install --cask font-roboto-condensed font-roboto-mono font-plus-jakarta-sans
git clone https://github.com/TuebingenAICenter/tueaistylepack.git
sh tueaistylepack/typst-touying-theme/setup.sh
```

On Linux, install Typst and the fonts by other means (see [Fonts](#fonts)),
then clone and run the script in the same way. The script links the theme as
the local Typst package `@local/touying-tueai` and tells you if Typst is too
old or a font is missing.

From then on, a new talk is two commands away, in any folder:

```sh
typst init @local/touying-tueai my-talk
cd my-talk && typst watch main.typ
```

`typst watch` rebuilds `main.pdf` whenever you save. Editors with Typst
support, such as VS Code with Tinymist, show a live preview and find the
theme and the fonts by themselves. Typst downloads Touying on the first
compile. To update the theme, `git pull` in the style pack.

<details>
<summary>Without the setup script, on Windows, or in the web app</summary>

The theme is a folder of Typst files and can be imported by its path, for
instance from a submodule of the talk, like the LaTeX themes:

```sh
git submodule add https://github.com/TuebingenAICenter/tueaistylepack.git theme
```

```typst
#import "@preview/touying:0.8.0": *
#import "theme/typst-touying-theme/lib.typ": *
```

In the web app at typst.app, upload the `typst-touying-theme` folder and the
font files into the project.

</details>

## Write slides

A deck starts with the theme and the data for the title slide. After that,
every level-two heading is a slide:

```typst
#import "@preview/touying:0.8.0": *
#import "@local/touying-tueai:0.1.0": *

#show: tueai-theme.with(
  config-info(
    title: [The title of the talk],
    short-title: [Short title],      // for the footline, optional
    subtitle: [A subtitle],
    author: [Ada Lovelace],
    short-author: [A. Lovelace],     // for the footline, optional
    institution: [Tübingen AI Center, Tübingen, Germany],
    date: datetime.today(),
  ),
)

#title-slide()

= A section

== A slide

Text with #alert[alerted] words and maths, $e^(i pi) = -1$.

- a list
  - with a second level

#pause

#tblock(title: [A block])[Shown on the second step.]

#slide(subtitle: [with a subtitle])[
  Left column.
][
  Right column.
]

#dark-slide[A dark slide marks a break.]
```

`= A section` makes a dark slide with the section title, `---` starts a new
slide under the same heading, and `#slide(..)[..]` is for slides that need a
subtitle, columns or a background. Everything else is Touying: see its
[documentation](https://touying-typ.github.io) for animations, layouts,
outlines and the appendix.

### Slides

| | |
| --- | --- |
| `== Title`, `#slide[..]` | A slide with title bar and footline. `subtitle:` adds the line below the title, `title:` sets or (with `none`) removes the title, `background:` puts content behind the slide, `align: top` starts the body at the top. Several bodies are columns: `#slide(composer: (3fr, 2fr))[..][..]`. |
| `#title-slide()` | The title slide, from `config-info`. `title-slide(title: [..])` overrides a field for this slide, for instance to open a new part. `config-info(logo: ..)` replaces the logo at the top right. |
| `#dark-slide[..]` | A slide in dark colours, without a title unless you pass one. |
| `#focus-slide[..]` | A dark slide with one statement in large type. |
| `#empty-slide[..]` | No title bar, no footline. `#empty-slide(config: config-page(fill: black))[]` is a black slide. |
| `#outline-slide()` | The table of contents. |
| `= Section` | A section slide. Switch these off with `config-common(new-section-slide-fn: none)`. |

### Building blocks

| | |
| --- | --- |
| `#alert[text]`, `*text*` | Alerted text, in the accent colour. |
| `#tblock(title: [..])[..]` | A block with a title line. `#alert-block` and `#example-block` are the same in red and green. |
| `#theorem[..]`, `#proof[..]` | Blocks for mathematics: the statement in italics, the proof with an end mark. Also `#lemma`, `#corollary`, `#definition`, `#example`. `name: [..]` adds a name, `title: [..]` replaces the word. |
| `#ribbon[..]` | A band across the slide for the one thing to remember: yellow, or white on dark slides. |
| `#color-box(title: [..])[..]` | A framed box, for instance for a takeaway on a pattern. |
| `side-image(image("photo.jpg"))` | An image along the edge of the slide that fades into the page, for `background:`. Options: `side: right`, `caption: [..]`, `fade: false`, `height: 100%`. |
| `background-pattern("01B")` | One of the nine patterns of the Graphic Toolkit, `"01A"` to `"03C"`, for the `background:` of an empty slide. |
| ` ```python ` | Code blocks get line numbers and the colours of the theme. |
| `tueai.accent`, `uni.red`, ... | All colours of the AI Center and the university, see [`colors.typ`](colors.typ). |

Lists, enumerations, term lists (`/ Term: text`), tables, block quotes,
figures with captions, footnotes and links are plain Typst and are styled by
the theme.

### Figures

The slides are 160 mm by 90 mm with a text width of 396.85 pt, the size of a
beamer slide. Plots made with [`tueplots`](https://tueplots.readthedocs.io)
therefore fit as they do in LaTeX, with text as large as the text of the
slide. Use the beamer bundle, save a PDF and include it without a size:

```python
plt.rcParams.update(bundles.beamer_tueai(rel_width=0.6))
...
plt.savefig("figures/plot.pdf")
```

```typst
#image("figures/plot.pdf")
```

## Present and share

- **PDF.** `typst compile main.typ` writes `main.pdf`, one page per step.
- **Handout.** `typst compile --input export-mode=handout main.typ` writes
  one page per slide, without the steps.
- **Speaker notes.** `#speaker-note[..]` attaches notes to a slide. For
  [pdfpc](https://pdfpc.github.io), write them next to the PDF with
  `typst eval --in main.typ 'query(<pdfpc-file>).first().value' > main.pdfpc`.
  Settings such as `#pdfpc.config(duration-minutes: 20)` go before the
  `#show: tueai-theme` line. For presenter tools that split the page,
  `config-common(show-notes-on-second-screen: right)` puts the notes next to
  each slide.

## Good to know

- **The page is small.** Slides are 160 mm wide with 10 pt text, not the
  larger page of other Touying themes. Sizes in `em`, `%` and `fr` behave as
  usual; absolute sizes copied from other decks, such as `text(size: 24pt)`,
  come out about twice as large.
- **`*strong*` is alert**, as in all Touying themes. For bold instead, set
  `config-common(show-strong-with-alert: false)`.
- **Formulas** have their letters in the text font and everything else in
  Computer Modern. `math-letters: false` sets them entirely in a maths font.
- **Line spacing** comes from the height of the text lines, with a paragraph
  leading of zero, so `set par(leading: ..)` adds to it. Nested enumerations
  are numbered "1.1"; with a numbering pattern of your own, also set
  `enum(full: false)`.
- **Used the beamer theme before?** [Coming from the beamer theme](docs/from-beamer.md)
  maps its commands to Typst and lists the differences.

## Adapt it

Options go into `tueai-theme.with(..)`, next to `config-info`:

- **Other formats:** `aspect-ratio: "4-3"`; also `"16-10"`, `"14-9"`,
  `"3-2"` and `"5-4"`.
- **Bodies at the top** of the slide instead of centred: `align: top`.
- **Footline:** `footer: [..]` replaces the text on the left, and
  `footer-right: context utils.slide-counter.display() + " / " + utils.last-slide-number`
  shows the number of slides as well.
- **Title bar:** `header-right: image("logo.svg", height: 1em)` replaces the
  symbol.
- **Colours:** `config-colors(primary: .., secondary: .., tertiary: ..)`
  recolours alerts, links, list markers, the title bar and the footline.
- **One slide only:** every slide takes `config:`, for instance
  `#slide(config: config-page(fill: tueai.gray))[..]`.

## Fonts

The theme uses
[Roboto Condensed](https://fonts.google.com/specimen/Roboto+Condensed) for
text, [Plus Jakarta Sans](https://fonts.google.com/specimen/Plus+Jakarta+Sans)
for the title slide and
[Roboto Mono](https://fonts.google.com/specimen/Roboto+Mono) for code, all
free under the SIL Open Font License. As with the beamer theme, they are not
part of the repository. Install them with the Homebrew command above, or
download them from Google Fonts with these links. Without installing, put the
`.ttf` files in a folder and compile with `--font-path <folder>`.

`typst fonts` should then list `Plus Jakarta Sans`, `Roboto` and
`Roboto Mono`: Typst drops "Condensed" from family names, so Roboto Condensed
appears as `Roboto`. If a regular Roboto is installed as well, Typst may pick
that one and the text comes out visibly wider; in that case use
`--font-path <folder> --ignore-system-fonts`. If a font is missing, Typst
prints `warning: unknown font family` and uses its default font.

## Files

```
typst-touying-theme/
├── lib.typ          the theme: slides, building blocks, set and show rules
├── colors.typ       the colour palettes `tueai` and `uni`
├── tueai.tmTheme    syntax colours for code
├── assets/          logos and background patterns
├── setup.sh         links the theme as a local package
├── template/        the starter that `typst init` copies
├── example/         the example deck and its PDF
├── docs/            the picture above, notes for users of the beamer theme
└── tests/           decks for edge cases
```

To work on the theme itself, run `sh tests/run.sh`: it compiles the example,
the starter and all test decks, and fails on any warning. The example, its
figures and the pictures are in Git LFS; the theme and its logos are in plain
Git. `sh setup.sh --uninstall` removes the package link.

The source code of the theme is under the MIT license of this repository.
The logos and patterns in `assets` and the images in `example/figures` are
"all rights reserved" and must only be used for the intended purpose.
