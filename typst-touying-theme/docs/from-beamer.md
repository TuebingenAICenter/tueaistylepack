# Coming from the beamer theme

The Typst theme takes its look from the [beamer theme](../../beamer-theme) of
this style pack, not its commands: slides are written the way Touying slides
are written. This page maps the commands of the beamer theme to their
counterparts and lists where the result differs.

## From beamer to Typst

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

## Differences from the beamer theme

The lengths of the theme are those of the LaTeX sources or were measured in
the PDF of the beamer example: page size, title bar, footline, list indents,
line pitch and the geometry of blocks agree to a tenth of a point. The
following differs, mostly because Typst and Touying do it differently and
the theme follows them.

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
