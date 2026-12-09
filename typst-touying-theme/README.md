# tuebingen.ai Typst theme

A [Typst](https://typst.app) slide theme in the style of the Tübingen AI
Center. It is a port of the [beamer theme](../beamer-theme) of this style pack
and renders like it: the same page size, fonts, colours and spacing, so that
figures made for the beamer theme, for instance with `tueplots`, fit without
changes. The theme is built on [Touying](https://touying-typ.github.io), the
most widely used slide package for Typst, which provides overlays, speaker
notes, handouts and the export for pdfpc.

The rendered example is [`example/example.pdf`](example/example.pdf), made
from [`example/example.typ`](example/example.typ). It follows the example of
the beamer theme slide by slide.

![The example deck in LaTeX and in Typst](docs/comparison.jpg)

The same rules apply as for the rest of the style pack: the logos are
"all rights reserved", for use by faculty, employees and students of the
AI Center.

## Requirements

- Typst 0.15 or newer (`typst --version`). Touying 0.8.0, which the theme
  uses, does not run on older versions. Typst downloads Touying by itself on
  the first compile.
- The fonts of the theme, see [Fonts](#fonts).
- Git LFS, as for the beamer theme, for the example PDF and its figures. The
  theme itself (`lib.typ`, `colors.typ`, the logos and patterns) is in plain
  Git.

## Quick start

The theme is used straight from this repository, in the same way as the LaTeX
themes: add the style pack as a submodule and import the theme by its path.

```sh
mkdir my-talk && cd my-talk && git init
git submodule add https://github.com/TuebingenAICenter/tueaistylepack.git theme
```

`talk.typ`:

```typst
#import "@preview/touying:0.8.0": *
#import "theme/typst-touying-theme/lib.typ": *

#show: tueai-theme.with(
  aspect-ratio: "16-9",
  config-info(
    title: [The title of the talk],
    short-title: [Short title],       // for the footline, optional
    subtitle: [A subtitle],
    author: [Ada Lovelace],
    short-author: [A. Lovelace],      // for the footline, optional
    institution: [Tübingen AI Center, Tübingen, Germany],
    date: datetime.today(),
  ),
)

#title-slide()

== A first slide

- A level-two heading starts a slide.
- #alert[Alerted text] is set in the accent colour.

#slide(title: [A second slide], subtitle: [with a subtitle])[
  #tblock(title: [A block])[Some text.]
]
```

```sh
typst compile talk.typ      # or: typst watch talk.typ
```

### As a local package

Alternatively, link the theme into Typst's local package directory once. It
can then be imported from any project as `@local/touying-tueai:0.1.0`, and
`typst init` creates a new talk from the starter in [`template`](template).

```sh
# macOS; on Linux the directory is ~/.local/share/typst/packages/local
mkdir -p ~/Library/Application\ Support/typst/packages/local/touying-tueai
ln -s "$PWD/typst-touying-theme" ~/Library/Application\ Support/typst/packages/local/touying-tueai/0.1.0

typst init @local/touying-tueai:0.1.0 my-talk
```

## Fonts

As in the beamer theme, the fonts are not part of the repository and have to
be installed:
[Roboto Condensed](https://fonts.google.com/specimen/Roboto+Condensed) (Light
for text, Regular for bold, with italics),
[Plus Jakarta Sans](https://fonts.google.com/specimen/Plus+Jakarta+Sans)
(title slide and quotations) and
[Roboto Mono](https://fonts.google.com/specimen/Roboto+Mono) (code). All three
are free, under the SIL Open Font License.

On macOS with Homebrew:

```sh
brew install --cask font-roboto-condensed font-roboto-mono font-plus-jakarta-sans
```

Otherwise download the families from Google Fonts and install them, or put
the `.ttf` files in a folder next to the talk and pass it to Typst:

```sh
typst compile --font-path fonts talk.typ
```

Two things are worth knowing:

- Typst removes "Condensed" from family names. It lists Roboto Condensed as
  the family `Roboto` (check with `typst fonts --variants`), and the theme
  asks for `Roboto` at a stretch of 75 %. The static files of Google's
  "Roboto Condensed" download report a stretch of 100 %; the condensed files
  in Google's "Roboto" download report 75 %. Both work.
- If the regular (wide) Roboto is installed as well, Typst may pick it instead
  of the "Roboto Condensed" files, because both then are `Roboto` at 100 %.
  The text is then visibly wider than in the example. Use
  `--font-path fonts --ignore-system-fonts` in that case, or install the
  condensed files from the "Roboto" download.

If a font is missing, Typst prints `warning: unknown font family` and falls
back to its default font.

## From beamer to Typst

| beamer | Typst |
| --- | --- |
| `\usetheme{tueai}`, `aspectratio=169` | `#show: tueai-theme.with(aspect-ratio: "16-9")`; also `"4-3"`, `"16-10"`, `"14-9"`, `"3-2"`, `"5-4"` |
| `\title[short]{..}`, `\subtitle`, `\author[short]{..}`, `\institute`, `\date` | `config-info(title: .., short-title: .., subtitle: .., author: .., short-author: .., institution: .., date: ..)` |
| `\begin{frame}[plain]\titlepage\end{frame}` | `#title-slide()` |
| `\begin{frame}{Title}{Subtitle}` | `#slide(title: [Title], subtitle: [Subtitle])[...]`, or a heading `== Title` |
| `\begin{frame}` without title | `#slide(title: none)[...]` |
| `\begin{frame}[t]`, `[b]` | `#slide(align: top)[...]`, `bottom`; for all slides `tueai-theme.with(align: top)` |
| `\begin{darkframe}` | `#dark-slide[...]`, optionally with `title:` and `subtitle:` |
| `\begin{frame}[plain]` | `#plain-slide[...]` |
| `\blackslide` | `#black-slide()` |
| `\begin{columns}\column{.6\textwidth}..` | `#slide(composer: (3fr, 2fr))[left][right]` |
| `\section{..}` | `= Section`; without a section slide, as in beamer. Opt in with `config-common(new-section-slide-fn: new-section-slide)` |
| `\tableofcontents` | `#components.adaptive-columns(outline(title: none, indent: 1em))` |
| `itemize`, `enumerate`, `description` | `- item`, `+ item`, `/ term: text`, three levels |
| `\alert{..}`, `\textbf{..}`, `\emph{..}` | `#alert[..]`, `*..*`, `_.._` |
| `\link{url}{text}`, `\href` | `#link("url")[text]` |
| `\srccite{url}{text}` in a subtitle | `#srccite("url")[text]` |
| `block`, `alertblock`, `exampleblock` | `#tblock(title: [..])[..]`, `#alert-block(..)`, `#example-block(..)` |
| `theorem`, `lemma`, `corollary`, `definition`, `example`, `proof` | `#theorem[..]`, `#lemma[..]`, `#corollary[..]`, `#definition[..]`, `#example[..]`, `#proof[..]`; `name:` adds a name, `title:` replaces the word |
| `\begin{ribbon}` | `#ribbon[..]` |
| `\begin{tcolorbox}[title=..]` | `#color-box(title: [..])[..]` |
| `\begin{python}`, `\pythonblock{file.py}` | a raw block ` ```python ... ``` `, or `#raw(read("file.py"), lang: "python", block: true)` |
| `\texttt{..}` | `` `..` `` |
| `\begin{quote}` | `#quote(block: true)[..]` |
| `\hline` in the rule colour | tables have yellow horizontal rules by default; `table.hline()` adds one |
| `\WestGradImage{file}`, `\EastGradImage{file}` | `#slide(background: side-image(image("file"), side: left))[..]`, `side: right` |
| `\WestGradPerson{file}{caption}`, `\EastGradPerson` | `side-image(image("file"), caption: [..])` |
| `\WestGradImage[0]{file}` | `side-image(.., fade: false)` |
| `\WestGradImageFullHeight`, `\EastGradImageFullHeight` | `side-image(.., height: 100%)` |
| `\BackgroundPattern{1}` | `#plain-slide(background: background-pattern("01B"))[]`; the names are `"01A"`, `"01B"`, `"01C"`, `"02A"`, ... `"03C"` for beamer's 0 to 8 |
| `\FullBackground{file}` | `#plain-slide(background: image("file", width: 100%, height: 100%, fit: "cover"))[]` |
| `\TueAITitleGraphic` | `image("theme/typst-touying-theme/assets/logos/TUEAI_Logo_hor-URL_RGB.svg")` |
| `\color{TueAIaccent}`, `TUred!30` | `text(fill: tueai.accent)[..]`, `uni.red.lighten(70%)`; all colours of the beamer theme, including the extended palette, are in `tueai` and `uni` |
| `\pause`, `\uncover<2->`, `\only<2>` | `#pause`, `#uncover("2-")[..]`, `#only("2")[..]`, `#alternatives[..][..]` |
| `\note{..}` | `#speaker-note[..]` |
| `\documentclass[handout]{beamer}` | `config-common(handout: true)` |

Everything else is Touying and plain Typst; see the
[Touying documentation](https://touying-typ.github.io) for animations, layouts
and further options.

### Speaker notes and pdfpc

`#speaker-note[..]` attaches notes to a slide. Touying collects them in the
format of [pdfpc](https://pdfpc.github.io). Write the `.pdfpc` file next to
the PDF with

```sh
typst eval --in talk.typ 'query(<pdfpc-file>).first().value' > talk.pdfpc
```

Settings for pdfpc, such as `#pdfpc.config(duration-minutes: 20)`, go before
the `#show: tueai-theme` line. To show the notes next to each slide instead,
for presenter tools that split the page, use
`config-common(show-notes-on-second-screen: right)`.

### Figures with tueplots

The slides are 160 mm by 90 mm with a text width of 396.85 pt, exactly as in
beamer with `aspectratio=169` at 10 pt. A figure made with
`bundles.beamer_tueai()` therefore fills the text width when it is included
without a size, and one made with `rel_width=0.4` fills a column of 40 %:

```typst
#image("figure.pdf")
```

## Known differences from the beamer theme

- **Maths.** Formulas are set in New Computer Modern Math, the default of
  Typst. beamer sets the letters in formulas in the text font. To use another
  OpenType maths font: `#show math.equation: set text(font: "Fira Math")`.
- **Paragraphs.** Paragraphs are 3 pt apart, the same distance as list items.
  In beamer they are not separated at all.
- **Links.** All links are in the accent colour and underlined, like
  `\link` in beamer; a plain `\href` is not underlined there.
- **Tables.** Tables have horizontal rules between all rows by default. In
  LaTeX every rule is an explicit `\hline`. Use `stroke: none` and
  `table.hline()` for the same control.
- **Bold.** `*bold*` is bold and `#alert[..]` is the accent colour, as in
  beamer. In other Touying themes `*bold*` means alert; set
  `config-common(show-strong-with-alert: true)` for that behaviour.
- **Columns.** Touying puts a gap of 1 em between columns and keeps them
  inside the margins. beamer's `columns` have no gap and start 3.3 mm left of
  the margin, so text in columns sits slightly further right here.
- **Vertical position.** Bodies are centred as in beamer, with the free space
  split 2 : 3 above and below. `#v(1fr)` in the body takes a smaller share of
  the free space than `\vfill` does in beamer; `#v(2fr)` matches it.
- **Long titles.** A title of several lines keeps the same distance to the
  top of the bar; beamer moves it up slightly. The title block of the title
  slide is narrower than in beamer, so that long titles stay clear of the
  logo.
- **Side images** are drawn behind the title bar and the footline. With
  `height: 100%` the title bar therefore covers the top of the image, where
  beamer draws the image over the bar.
- **Dark slides.** The text of blocks stays dark on dark slides (in beamer it
  turns white on the light block background). Alerted text in a ribbon keeps
  the accent colour.
- **Code.** Code is highlighted by Typst's syntax definitions with the colours
  of the beamer theme. The words that beamer's listings style emphasises
  individually (`grad`, `vmap`, `cholesky`, ...) are not treated specially.
- **Section slides** and the six aspect ratios are additions; the beamer
  theme has no section slide.

## Files

```
typst-touying-theme/
├── lib.typ          the theme: slides, blocks, ribbons, images
├── colors.typ       the colour palettes `tueai` and `uni`
├── tueai.tmTheme    syntax colours for code
├── assets/          logos and background patterns (SVG)
├── docs/            the comparison image above
├── example/         the example deck and its rendered PDF
├── template/        starter for `typst init`
├── tests/           decks for edge cases; `sh tests/run.sh` compiles them all
└── typst.toml       package manifest
```

## License

The source code of the theme is under the MIT license of this repository.
The logos and patterns in `assets` and the images in `example/figures` are
"all rights reserved" and must only be used for the intended purpose. The
fonts are not included.
