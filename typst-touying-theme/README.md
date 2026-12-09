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

## Setup

You need three things:

1. [Typst](https://typst.app) 0.15 or newer.
2. The fonts of the theme, which are not part of the repository: Roboto
   Condensed, Plus Jakarta Sans and Roboto Mono, all free under the SIL Open
   Font License.
3. The style pack itself.

On macOS with Homebrew:

```sh
brew install typst
brew install --cask font-roboto-condensed font-roboto-mono font-plus-jakarta-sans
git clone https://github.com/TuebingenAICenter/tueaistylepack.git
sh tueaistylepack/typst-touying-theme/setup.sh
```

On other systems, install Typst and the fonts (see [Fonts](#fonts)), clone
the repository and run the script. `setup.sh` links the theme as the local
Typst package `@local/touying-tueai`, on macOS and Linux, and tells you if
Typst is too old or a font is missing.

After that a new talk is two commands away, from any folder:

```sh
typst init @local/touying-tueai my-talk
cd my-talk && typst watch main.typ
```

`typst init` copies the starter from [`template`](template). A deck begins
like this:

```typst
#import "@preview/touying:0.8.0": *
#import "@local/touying-tueai:0.1.0": *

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
```

Typst downloads Touying by itself on the first compile. Editors with Typst
support, such as VS Code with Tinymist, find the package and the fonts in the
same way. Update the theme with `git pull`; run the script again only after
moving the repository. `sh setup.sh --uninstall` removes the link.

Git LFS is needed for the example, its figures, the test decks and the
images of this README; the theme itself and its logos are in plain Git.

### Without the setup script

The theme can also be used straight from the repository, for instance as a
submodule of the talk, like the LaTeX themes. Import it by its path:

```sh
git submodule add https://github.com/TuebingenAICenter/tueaistylepack.git theme
```

```typst
#import "@preview/touying:0.8.0": *
#import "theme/typst-touying-theme/lib.typ": *
```

```sh
typst compile talk.typ
```

This is also the way on Windows and in the web app at typst.app: clone or
upload the `typst-touying-theme` folder into the project. In the web app,
upload the font files into the project as well.

## Fonts

The theme uses
[Roboto Condensed](https://fonts.google.com/specimen/Roboto+Condensed) (Light
for text, Regular for bold, with italics),
[Plus Jakarta Sans](https://fonts.google.com/specimen/Plus+Jakarta+Sans)
(title slide, section slides, quotations) and
[Roboto Mono](https://fonts.google.com/specimen/Roboto+Mono) (code). As in
the beamer theme, they have to be installed; they are not in the repository.

- **macOS:** `brew install --cask font-roboto-condensed font-roboto-mono font-plus-jakarta-sans`
  installs all three for the current user.
- **Other systems:** download the families from Google Fonts with the links
  above and install the files.
- **Without installing:** put the `.ttf` files in a folder and pass it to
  Typst: `typst compile --font-path fonts talk.typ`.

Check the result with `typst fonts`: it should list `Plus Jakarta Sans`,
`Roboto` and `Roboto Mono`. Typst removes "Condensed" from family names, so
Roboto Condensed appears as `Roboto`, and the theme asks for `Roboto` at a
condensed stretch.

One thing to watch: if a regular (wide) Roboto is installed as well, both
count as `Roboto` and Typst may pick the wide one; the text is then visibly
wider than in the example. In that case keep the condensed files in a folder
and compile with `--font-path fonts --ignore-system-fonts`.

If a font is missing, Typst prints `warning: unknown font family` and falls
back to its default font.

## Using the theme

The theme follows the conventions of the themes that come with Touying, so
that a deck written for one of them needs little more than a new `#show:`
line, and the [Touying documentation](https://touying-typ.github.io)
applies. One thing differs on purpose: the page is 160 mm by 90 mm with
10 pt text, as in beamer, not Touying's larger default page. Sizes in `em`,
`%` and `fr` carry over; absolute sizes from other decks, such as
`text(size: 24pt)`, come out about twice as large here.

- **Slides.** `slide`, `title-slide`, `new-section-slide`, `focus-slide`,
  `outline-slide` and `empty-slide`, with the usual `config`, `repeat`,
  `setting`, `composer` and `align` arguments. Headings make slides, `---`
  continues one, `= Section` makes a section slide, `#show: appendix` works,
  and `config-common(slide-level: ..)` is respected.
- **Theme options.** `aspect-ratio`, `align`, `header`, `header-right`,
  `footer` and `footer-right`, for example
  `footer-right: context utils.slide-counter.display() + " / " + utils.last-slide-number`;
  the page tab grows with its text. `header` and `header-right` can be
  functions of `self` and see the current subslide.
- **Metadata.** `config-info` as usual. `logo` replaces the logo in the top
  right corner of the title slide, and `short-author` is an addition for the
  footline. `title-slide(extra: ..)` adds a line below the date. The title
  slide and focus slides are not counted.
- **Outline.** `outline-slide(level: .., ..)` passes its further arguments
  to Typst's `outline`.
- **Configuration.** `config-page`, `config-common`, `config-store` and
  `config-colors` apply to the whole deck or, through `config:`, to one
  slide. `config-colors(primary: .., secondary: .., tertiary: ..)` recolours
  alerts, links, list markers and numbers, headings, the title bar and the
  footline; the fills of blocks, ribbons and code blocks stay the colours of
  the AI Center.
- **Layout.** The title bar is a page header whose height follows the title:
  it grows with long titles and subtitles, repeats when a slide runs over to
  a second page, and `setting`, `#place(top)` and fractional lengths such as
  `#v(1fr)` or `utils.fit-to-height(1fr)` only ever see the area below it.
  Blocks and code blocks break across pages like any Typst block.
- **Formulas** look as in beamer: letters in the text font, symbols in
  Computer Modern. `math-letters: false` switches that off.
- **Text.** `*strong*` is alert; heading numbering shows in the title bar and
  on section slides. Line spacing comes from the height of the text lines
  (`top-edge` and `bottom-edge` of `text`), with a paragraph leading of zero,
  so `set par(leading: ..)` adds to it instead of replacing it. Nested
  enumerations are numbered "1.1" through `enum(full: true)`; set
  `full: false` along with a numbering pattern of your own.
- **Output.** Handouts (`config-common(handout: true)`), speaker notes on a
  second screen, the pdfpc export and the article export work as in other
  themes.

Only what Touying has no name for is specific to this theme:

| Function | Purpose |
| --- | --- |
| `slide(subtitle: .., background: ..)` | two extra arguments: the line below the title, and content behind the slide (short for `config: config-page(background: ..)`) |
| `dark-slide` | a content slide in dark colours |
| `tblock`, `alert-block`, `example-block` | blocks with a title line |
| `theorem`, `lemma`, `corollary`, `definition`, `example`, `proof` | blocks for mathematics |
| `ribbon` | a band across the slide |
| `color-box` | a framed box |
| `side-image`, `background-pattern` | backgrounds |
| `tueai`, `uni` | the colour palettes |

## Coming from beamer

The theme takes its look from the beamer theme, not its commands. This table
maps the beamer theme to what you write in Typst.

| beamer | Typst |
| --- | --- |
| `\usetheme{tueai}`, `aspectratio=169` | `#show: tueai-theme.with(aspect-ratio: "16-9")`; also `"4-3"`, `"16-10"`, `"14-9"`, `"3-2"`, `"5-4"` |
| `\title[short]{..}`, `\subtitle`, `\author[short]{..}`, `\institute`, `\date` | `config-info(title: .., short-title: .., subtitle: .., author: .., short-author: .., institution: .., date: ..)` |
| `\begin{frame}[plain]\titlepage\end{frame}` | `#title-slide()` |
| `\begin{frame}{Title}{Subtitle}` | `#slide(title: [Title], subtitle: [Subtitle])[...]`, or a heading `== Title` |
| `\begin{frame}` without title | `#slide(title: none)[...]` |
| `\begin{frame}[t]`, `[b]` | `#slide(align: top)[...]`, `bottom`; for all slides `tueai-theme.with(align: top)` |
| `\vfill` | `#v(1fr)` |
| `\begin{darkframe}` | `#dark-slide[...]`, optionally with `title:` and `subtitle:` |
| `\begin{frame}[plain]` | `#empty-slide[...]` |
| `\blackslide` | `#empty-slide(config: config-page(fill: black))[]` |
| `\begin{columns}\column{.6\textwidth}..` | `#slide(composer: (3fr, 2fr))[left][right]` |
| `\section{..}` | `= Section`; it makes a dark section slide, which beamer does not. Switch it off with `config-common(new-section-slide-fn: none)` |
| `\tableofcontents` | `#outline-slide()` |
| `itemize`, `enumerate`, `description` | `- item`, `+ item`, `/ term: text`, three levels |
| `\alert{..}`, `\emph{..}` | `#alert[..]` or `*..*`, `_.._` |
| `\textbf{..}` | `#text(weight: "regular")[..]`; see the note on bold below |
| `\link{url}{text}`, `\href` | `#link("url")[text]` |
| `\srccite{url}{text}` in a subtitle | `#h(1fr) #link("url")[text]` |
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
| `\BackgroundPattern{1}` | `#empty-slide(background: background-pattern("01B"))[]`; the names are `"01A"`, `"01B"`, `"01C"`, `"02A"`, ... `"03C"` for beamer's 0 to 8 |
| `\FullBackground{file}` | `#empty-slide(background: image("file", width: 100%, height: 100%, fit: "cover"))[]` |
| `\TueAITitleGraphic` | `image("theme/typst-touying-theme/assets/logos/TUEAI_Logo_hor-URL_RGB.svg")` |
| `\color{TueAIaccent}`, `TUred!30` | `text(fill: tueai.accent)[..]`, `uni.red.lighten(70%)`; all colours of the beamer theme, including the extended palette, are in `tueai` and `uni` |
| `\pause`, `\uncover<2->`, `\only<2>` | `#pause`, `#uncover("2-")[..]`, `#only("2")[..]`, `#alternatives[..][..]` |
| `\note{..}` | `#speaker-note[..]` |
| `\documentclass[handout]{beamer}` | `config-common(handout: true)` |

## Speaker notes and pdfpc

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

## Figures with tueplots

The slides are 160 mm by 90 mm with a text width of 396.85 pt, exactly as in
beamer with `aspectratio=169` at 10 pt. A figure made with
`bundles.beamer_tueai()` therefore fills the text width when it is included
without a size, and one made with `rel_width=0.4` fills a column of 40 %:

```typst
#image("figure.pdf")
```

## Known differences from the beamer theme

- **Maths.** As in beamer, Latin letters in formulas are set in the text
  font and everything else (digits, Greek, operators, symbols) in Computer
  Modern. Two details differ: single upright letters come out italic, so the
  d of `dif` is italic, and `bold(..)` uses the bold of the maths font, not
  of the text font. `tueai-theme.with(math-letters: false)` sets formulas
  entirely in the maths font; with it, another OpenType maths font can be
  chosen with `#show math.equation: set text(font: "Fira Math")`.
- **Paragraphs.** Paragraphs are 3 pt apart, the same distance as list items.
  In beamer they are not separated at all.
- **Links.** All links are in the accent colour and underlined, like
  `\link` in beamer; a plain `\href` is not underlined there.
- **Tables.** Tables have horizontal rules between all rows by default. In
  LaTeX every rule is an explicit `\hline`. Use `stroke: none` and
  `table.hline()` for the same control.
- **Bold.** As in all Touying themes, `*strong*` is alert, set in the accent
  colour. For beamer's distinction between `\textbf` and `\alert`, set
  `config-common(show-strong-with-alert: false)`: `*strong*` is then Roboto
  Condensed Regular, the bold face of the theme.
- **Section slides.** A level-one heading makes a dark section slide, as in
  other Touying themes. The beamer theme has none.
- **Focus slides** are an addition; they do not count as slides.
- **Columns.** Touying puts a gap of 1 em between columns and keeps them
  inside the margins. beamer's `columns` have no gap and start 3.3 mm left of
  the margin, so text in columns sits slightly further right here.
- **Vertical position.** Bodies are centred exactly between the title bar
  and the footline, as `align: horizon` does everywhere in Typst. beamer
  places them a little higher (it splits the free space 2 : 3), so sparse
  slides sit up to 5 mm lower here.
- **Long titles.** A title of several lines keeps the same distance to the
  top of the bar; beamer moves it up slightly. On the title slide the text
  column ends at the logo, in every aspect ratio, so long titles stay clear
  of it; in beamer they run into it.
- **Side images** are drawn behind the title bar and the footline. With
  `height: 100%` the title bar therefore covers the top of the image, where
  beamer draws the image over the bar.
- **Dark slides.** The text of blocks stays dark on dark slides (in beamer it
  turns white on the light block background). Alerted text in a ribbon keeps
  the accent colour.
- **Code.** Code is highlighted by Typst's syntax definitions with the colours
  of the beamer theme. The words that beamer's listings style emphasises
  individually (`grad`, `vmap`, `cholesky`, ...) are not treated specially.
- **Slide numbers.** The title slide is not counted, as in other Touying
  themes; beamer counts it, so all numbers are one lower here.
- **Ribbons** reach the edges of the page from the body of a slide. Inside a
  column they extend past the column instead.

## Files

```
typst-touying-theme/
├── lib.typ          the theme: slides, blocks, ribbons, images
├── colors.typ       the colour palettes `tueai` and `uni`
├── tueai.tmTheme    syntax colours for code
├── assets/          logos and background patterns (SVG)
├── docs/            the comparison image above
├── example/         the example deck and its rendered PDF
├── setup.sh         links the theme as a local package
├── template/        starter for `typst init`
├── tests/           decks for edge cases; `sh tests/run.sh` compiles them all
├── typst.toml       package manifest
├── thumbnail.png    preview of the starter, for the manifest
├── CHANGELOG.md
└── README.md
```

## License

The source code of the theme is under the MIT license of this repository.
The logos and patterns in `assets` and the images in `example/figures` are
"all rights reserved" and must only be used for the intended purpose. The
fonts are not included.
