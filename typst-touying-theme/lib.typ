// Tübingen AI Center slide theme for Typst, built on Touying.
//
// A port of the beamer theme in `../beamer-theme`. Lengths are taken from that
// theme and from its rendered example, so that slides come out the same size
// and figures made for the beamer theme (for instance with `tueplots`) fit.

#import "@preview/touying:0.8.0": *
#import "colors.typ": tueai, uni

// ---------------------------------------------------------------- metrics

// One TeX point. LaTeX measures in TeX points (72.27 to the inch), Typst in
// PostScript points (72 to the inch).
#let _pt = 72pt / 72.27

// The font sizes of LaTeX at 10pt, as (size, baselineskip) in TeX points.
#let _sizes = (
  tiny: (5, 6),
  scriptsize: (7, 8),
  footnotesize: (8, 9.5),
  small: (9, 11),
  normalsize: (10, 12),
  Large: (14.4, 18),
)

// Text arguments for a LaTeX font size. The top and bottom edges are those of
// a LaTeX strut (70 % and 30 % of the baselineskip), so that with a paragraph
// leading of zero lines are exactly one baselineskip apart and boxes around
// text get the height they have in beamer.
#let _font(name) = {
  let (size, skip) = _sizes.at(name)
  (
    size: size * _pt,
    top-edge: 0.7 * skip / size * 1em,
    bottom-edge: -0.3 * skip / size * 1em,
  )
}

#let _margin = 1cm // left and right text margin of beamer
#let _bar-sep = 0.3cm // padding of the title bar and the footline
#let _bottom-margin = 20.8pt // space below the body, holds the footline
#let _list-indent = 20 * _pt // \leftmargini: where the text of a list item starts
#let _label-sep = 5 * _pt // \labelsep

// Page sizes of beamer's aspect ratios.
#let _papers = (
  "16-9": (width: 160mm, height: 90mm),
  "16-10": (width: 160mm, height: 100mm),
  "14-9": (width: 140mm, height: 90mm),
  "3-2": (width: 135mm, height: 90mm),
  "4-3": (width: 128mm, height: 96mm),
  "5-4": (width: 125mm, height: 100mm),
)

// ---------------------------------------------------------------- fonts

// Typst removes "Condensed" from family names: Roboto Condensed is the family
// "Roboto" at a condensed stretch.
#let _body-font = (font: "Roboto", stretch: 75%, weight: "light")
#let _title-font = "Plus Jakarta Sans"
#let _mono-font = "Roboto Mono"
// beamer scales the title font to the cap height of the text font.
#let _title-scale = 0.9313

// ---------------------------------------------------------------- small parts

#let _is-dark() = page.fill == tueai.dark

// A colour mixed with white, like `color!20!white` in LaTeX.
#let _tint(color, amount) = std.color.mix((color, amount), (white, 100% - amount), space: rgb)

// The slanted bar that marks list items.
#let _marker(fill) = box(width: 0.3764em, align(right, polygon(
  fill: fill,
  (0em, 0.1526em),
  (0.3764em, 0em),
  (0.3764em, 0.6579em),
  (0em, 0.7447em),
)))

#let _markers = (tueai.accent, tueai.lightblue, tueai.oceanblue).map(_marker)

// Numbers of enumerations: "1.", then "1.1", "1.1.1", set flush right in a
// box as wide as the space beamer leaves for the label.
#let _enum-numbering(fill) = (..numbers) => {
  let numbers = numbers.pos().map(str)
  let label = if numbers.len() == 1 { numbers.first() + "." } else { numbers.join(".") }
  box(width: _list-indent - _label-sep, align(right, text(fill: fill, label)))
}

#let _symbol(dark) = image(
  if dark { "assets/logos/TUEAI_Symbol_white_RGB.svg" } else { "assets/logos/TUEAI_Symbol_inv_RGB.svg" },
  height: 14.4 * _pt,
  alt: "Tübingen AI Center",
)

// ---------------------------------------------------------------- frame parts

// Title bar across the top of a slide.
#let _title-bar(title, subtitle, dark, mark) = pad(x: -_margin, block(
  width: 100%,
  fill: if dark { tueai.dark } else { tueai.darkblue },
  inset: (x: _bar-sep, top: 6.3pt, bottom: 0.95pt),
  {
    set par(leading: 0pt, spacing: 0pt)
    set text(fill: white, .._font("Large"))
    // The symbol stands on the baseline of the last line of the title.
    // On dark slides it is part of the page background.
    block(width: 100%, inset: (right: 14.4 * _pt + _bar-sep), {
      title
      if not dark {
        place(bottom + right, dx: 14.4 * _pt + _bar-sep, dy: -0.3 * 18 * _pt, mark)
      }
    })
    if subtitle != none {
      v(1 * _pt)
      set text(
        fill: _tint(if dark { tueai.dark } else { tueai.darkblue }, 30%),
        .._font("footnotesize"),
      )
      block(width: 100%, subtitle)
    }
  },
))

// Footline with page tab and slide number. It fills the bottom margin.
#let _footline(self, dark) = {
  set text(.._font("tiny"), fill: if dark { _tint(tueai.dark, 30%) } else { tueai.dark })
  set align(left)
  block(width: 100%, height: _bottom-margin, {
    place(bottom + left, dx: _bar-sep, dy: -2.15pt, utils.call-or-display(self, self.store.footer))
    place(bottom + right, dx: -2.5mm, polygon(
      fill: if dark { tueai.accent } else { tueai.lightblue },
      (0mm, 3.75mm),
      (0mm, 0.75mm),
      (2.5mm, 0mm),
      (2.5mm, 3.75mm),
    ))
    place(bottom + right, dx: -_bar-sep + 0.25pt, dy: -2.15pt, text(
      fill: white,
      utils.call-or-display(self, self.store.footer-right),
    ))
  })
}

// The default footline text: short title, author and date.
#let _footer(self) = {
  let info = self.info
  let short(key, fallback) = {
    let value = info.at(key, default: auto)
    if value == auto { info.at(fallback, default: none) } else { value }
  }
  let date = if info.date == none { none } else { utils.display-info-date(self) }
  text(fill: tueai.accent, short("short-title", "title"))
  for part in (short("short-author", "author"), date).filter(it => it != none) [ --- #part]
}

// Lays out the body of a slide below the title bar. Like beamer, it centres
// the body a little above the middle (free space is split 2 : 3).
#let _frame(title: none, subtitle: none, dark: false, align: horizon, header: none, header-right: none, body) = {
  let bar(title) = {
    if title == none {
      v(8.4pt)
    } else {
      _title-bar(title, subtitle, dark, header-right)
      v(11.7pt)
    }
  }
  if title == auto {
    context {
      // `header` displays the current heading; show the bar only if there is one.
      bar(if utils.current-heading(level: 2) != none { header })
    }
  } else {
    bar(title)
  }
  if align.y != top { v(if align.y == bottom { 1fr } else { 2fr }) }
  set std.align(align.x) if align.x != none
  body
  if align.y != bottom { v(if align.y == top { 1fr } else { 3fr }) }
}

// Set and show rules that only apply on dark slides (\darkcolors in beamer).
#let _dark-rules(body) = {
  set text(fill: white)
  set enum(numbering: _enum-numbering(white))
  show <tueai-ribbon>: set block(fill: white)
  show <tueai-ribbon>: set text(fill: tueai.dark)
  show <tueai-ribbon>: set enum(numbering: _enum-numbering(tueai.dark))
  body
}

// Common machinery of all slide functions.
#let _slide(
  self,
  frame: (:),
  footline: true,
  background: none,
  page: (:),
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  bodies,
) = {
  let dark = frame != none and frame.at("dark", default: false)
  let header-right = if self.store.header-right == auto { _symbol(dark) } else {
    utils.call-or-display(self, self.store.header-right)
  }
  let self = utils.merge-dicts(
    self,
    config-page(
      fill: if dark { tueai.dark } else { white },
      background: {
        background
        if dark {
          place(top + right, dx: -_bar-sep, dy: 4.55pt, header-right)
        }
      },
      footer: if footline { _footline(self, dark) },
      ..page,
    ),
    config,
  )
  touying-slide(
    self: self,
    repeat: repeat,
    setting: body => {
      show: if dark { _dark-rules } else { it => it }
      show: setting
      if frame == none { body } else {
        _frame(
          header: utils.call-or-display(self, self.store.header),
          header-right: header-right,
          align: self.store.align,
          ..frame,
          body,
        )
      }
    },
    composer: composer,
    ..bodies,
  )
}

// ---------------------------------------------------------------- slides

/// A slide with a title bar and a footline: beamer's `frame`.
///
/// ```typst
/// #slide(title: [Welcome!], subtitle: [to the theme])[
///   Some content.
/// ]
/// ```
///
/// A level-two heading starts such a slide as well, with the heading as title:
///
/// ```typst
/// == Welcome!
/// Some content.
/// ```
///
/// - title (content, auto, none): Title in the bar at the top. With `auto` it
///   is the current level-two heading; with `none` the slide has no title bar.
/// - subtitle (content, none): Smaller line below the title.
/// - align (alignment): Alignment of the body. `horizon` centres it like beamer
///   does, `top` is beamer's `[t]`, `bottom` is `[b]`.
/// - background (content, none): Content behind the slide, placed relative to
///   the whole page, such as `side-image` or `background-pattern`.
/// - config (dictionary): Touying configuration for this slide.
/// - repeat (int, auto): Number of subslides, see Touying.
/// - setting (function): Set and show rules for this slide, see Touying.
/// - composer (function, array, auto): Column layout, see Touying.
/// - bodies (content): Content of the slide. Several bodies are set side by
///   side: `#slide[left][right]`.
#let slide(
  title: auto,
  subtitle: none,
  align: auto,
  background: none,
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  ..bodies,
) = touying-slide-wrapper(self => _slide(
  self,
  frame: (
    title: title,
    subtitle: subtitle,
    ..if align != auto { (align: align) },
  ),
  background: background,
  config: config,
  repeat: repeat,
  setting: setting,
  composer: composer,
  bodies,
))

/// A slide in dark colours: beamer's `darkframe`.
///
/// Dark slides have no title unless one is passed. Use them sparingly, to
/// mark a break in the talk.
///
/// The arguments are those of `slide`.
#let dark-slide(
  title: none,
  subtitle: none,
  align: auto,
  background: none,
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  ..bodies,
) = touying-slide-wrapper(self => _slide(
  self,
  frame: (
    title: title,
    subtitle: subtitle,
    dark: true,
    ..if align != auto { (align: align) },
  ),
  background: background,
  config: config,
  repeat: repeat,
  setting: setting,
  composer: composer,
  bodies,
))

/// A slide without title bar and footline: beamer's `frame[plain]`. It
/// replaces Touying's `empty-slide` and, as in beamer, still counts as a slide.
///
/// ```typst
/// #empty-slide(background: background-pattern("01B"))[]
/// #empty-slide(config: config-page(fill: black))[]   // beamer's \blackslide
/// ```
///
/// - align (alignment): Alignment of the body.
/// - background (content, none): Content behind the slide, such as
///   `background-pattern`.
#let empty-slide(
  align: auto,
  background: none,
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  ..bodies,
) = touying-slide-wrapper(self => _slide(
  self,
  frame: if align == auto { (:) } else { (align: align) },
  footline: false,
  background: background,
  // Without a footline the body may use the space down to the page edge.
  page: (margin: (x: _margin, top: 0pt, bottom: 6.2pt)),
  config: config,
  repeat: repeat,
  setting: setting,
  composer: composer,
  bodies,
))

/// The title slide: beamer's `\titlepage` in a plain frame.
///
/// It shows the title, subtitle, author, institution and date given with
/// `config-info`. Named arguments override these for this slide.
///
/// ```typst
/// #show: tueai-theme.with(config-info(title: [A talk], author: [A. Author]))
/// #title-slide()
/// ```
///
/// - top-logo (content, auto, none): Logo in the top right corner. With `auto`
///   it is the `logo` given to `config-info`, or else the AI Center logo.
/// - bottom-logo (content, none): Logo in the bottom right corner.
#let title-slide(
  top-logo: auto,
  bottom-logo: image(
    "assets/logos/Uni-coop-MPI.svg",
    width: 8cm,
    alt: "University of Tübingen, in cooperation with the Max Planck Institute for Intelligent Systems",
  ),
  config: (:),
  ..args,
) = touying-slide-wrapper(self => {
  let self = utils.merge-dicts(self, (info: args.named()))
  let info = self.info
  let node-sep = 10 * _pt / 3 // inner sep of a TikZ node
  // One line of the title block, in the title font at a LaTeX font size.
  let entry(size, body, ..args) = {
    let (size, skip) = _sizes.at(size)
    text(
      font: _title-font,
      size: _title-scale * size * _pt,
      top-edge: 0.7 * skip * _pt,
      bottom-edge: -0.3 * skip * _pt,
      ..args,
      body,
    )
  }
  let body = {
    set std.align(center)
    set par(leading: 0pt, spacing: 0pt)
    v(1fr)
    block(inset: 8 * _pt, spacing: 0pt, {
      entry("Large", weight: "bold", fill: tueai.darkblue, info.title)
      if info.subtitle != none {
        v(1.55pt)
        entry("normalsize", fill: tueai.lightblue, info.subtitle)
      }
    })
    if info.author != none {
      v(3.1pt)
      block(inset: 8 * _pt, spacing: 0pt, entry("normalsize", fill: tueai.accent, info.author))
    }
    if info.institution != none {
      v(-1.2pt)
      block(inset: 4 * _pt, spacing: 0pt, entry("scriptsize", info.institution))
      v(1.7pt)
    }
    if info.date != none {
      block(inset: 8 * _pt, spacing: 0pt, entry("normalsize", fill: tueai.lightblue, utils.display-info-date(self)))
    }
    v(1fr)
  }
  _slide(
    self,
    frame: none,
    footline: false,
    page: (margin: (x: _margin, y: 0pt)),
    background: {
      place(left + horizon, dx: -3mm + node-sep, image("assets/logos/Logo_rotated_color.svg", height: 100%, alt: ""))
      place(top + right, dx: -5mm - node-sep, dy: 3mm + node-sep, if top-logo != auto {
        top-logo
      } else if info.logo != none {
        info.logo
      } else {
        image("assets/logos/TUEAI_Logo_hor-URL_RGB.svg", width: 2.5cm, alt: "Tübingen AI Center")
      })
      place(bottom + right, dx: -3mm - node-sep, dy: -3mm - node-sep, bottom-logo)
    },
    config: config,
    (
      // The text block is centred a tenth of the page width right of the
      // middle and leaves room for the logos above and below. It is narrower
      // than in beamer, so that long titles stay clear of the logo on the left.
      context place(horizon + center, dx: 0.1 * page.width, block(
        width: 0.58 * page.width,
        height: page.height - 0.1062 * page.width - 2em,
        body,
      )),
    ),
  )
})

// Large text in the title font, for section and focus slides.
#let _display(body) = text(font: _title-font, weight: "bold", size: _title-scale * 14.4 * _pt, body)

/// A dark slide that announces a new section. Every level-one heading makes
/// one. The beamer theme has no such slide; switch it off with
/// `config-common(new-section-slide-fn: none)`.
///
/// - level (int): Level of the heading shown.
/// - numbered (bool): Whether to show the number of the heading.
#let new-section-slide(config: (:), level: 1, numbered: true, body) = touying-slide-wrapper(self => _slide(
  self,
  frame: (dark: true),
  config: config,
  (_display(utils.display-current-heading(level: level, numbered: numbered)) + body,),
))

/// A dark slide with one statement in large type, to focus the audience.
/// Like the focus slides of other Touying themes, it has no footline and
/// does not count as a slide.
///
/// - align (alignment): Alignment of the statement.
#let focus-slide(config: (:), align: horizon + center, body) = touying-slide-wrapper(self => _slide(
  self,
  frame: (dark: true, align: align),
  footline: false,
  config: utils.merge-dicts(config-common(freeze-slide-counter: true), config),
  (_display(body),),
))

/// A slide with the table of contents.
///
/// - title (content): Title of the slide.
/// - args (arguments): Arguments for `outline`, such as `depth: 1`.
#let outline-slide(config: (:), title: utils.i18n-outline-title, ..args) = touying-slide-wrapper(self => _slide(
  self,
  frame: (title: title),
  config: config,
  (components.adaptive-columns(outline(title: none, indent: 1em, ..args)),),
))

/// The panel for speaker notes, in the colours of the theme.
#let notes(self: none, ..args) = touying-notes(
  self: self,
  header: self => pad(x: _margin, y: _bar-sep, text(fill: white, utils.display-current-heading(depth: self.slide-level))),
  header-fill: tueai.darkblue,
  fill: tueai.gray,
  ..args,
)

// ---------------------------------------------------------------- backgrounds

/// One of the nine background patterns of the Graphic Toolkit, for the
/// `background` of a plain slide: beamer's `\BackgroundPattern`.
///
/// ```typst
/// #empty-slide(background: background-pattern("02B"))[...]
/// ```
///
/// - name (str): `"01A"`, `"01B"`, `"01C"`, `"02A"`, ... `"03C"`. beamer
///   numbers the same patterns from 0 to 8.
#let background-pattern(name) = place(top + center, dy: -1mm, image(
  "assets/patterns/TUEAI_Toolkit-Visual_AI-Pattern_" + name + ".svg",
  width: 104.3%,
  alt: "",
))

/// An image at the left or right edge of the slide that fades into the page,
/// for the `background` of a slide: beamer's `\WestGradImage`,
/// `\EastGradImage`, `\WestGradPerson` and `\EastGradPerson`.
///
/// ```typst
/// #slide(
///   title: [Welcome!],
///   background: side-image(image("floor.jpg"), side: right),
///   composer: (3fr, 2fr),
/// )[Text on the left.][]
/// ```
///
/// - body (content): The image, as `image("file.jpg")`.
/// - side (alignment): `left` or `right`.
/// - fade (bool): Whether the image fades out towards the middle of the slide.
/// - height (ratio): Height of the image, relative to the page. The default of 86 % ends below
///   a title bar with subtitle; `100%` gives beamer's `...FullHeight` variants.
/// - caption (content, none): Label on the image, for instance the name of
///   the person shown.
#let side-image(body, side: left, fade: true, height: 86%, caption: none) = context {
  let fill = if page.fill in (auto, none) { white } else { page.fill }
  let picture = {
    set image(height: height * page.height)
    body
  }
  place(bottom + side, dx: if side == left { -1mm } else { 1mm }, box(
    width: measure(picture).width,
    {
      picture
      if fade {
        // The image fades into the colour of the page towards the middle.
        place(top + left, rect(width: 100%, height: 100%, fill: gradient.linear(
          fill.transparentize(100%),
          fill,
          dir: if side == left { ltr } else { rtl },
        )))
      }
    },
  ))
  if caption != none {
    place(bottom + side, dy: -1cm, block(
      fill: white,
      inset: 10 * _pt / 3,
      text(.._body-font, .._font("scriptsize"), fill: uni.dark, caption),
    ))
  }
}

// ---------------------------------------------------------------- boxes

// A box with a coloured title line, the base of all block environments.
#let _titled-block(title, color, tint, body) = block(
  width: 100%,
  breakable: false,
  spacing: 10 * _pt,
  // As in beamer, the box is wider than the text by its padding.
  pad(x: -4 * _pt, {
    if title != none {
      block(
        width: 100%,
        fill: color,
        inset: (x: 4 * _pt, top: 3.05pt, bottom: 0.45pt),
        spacing: 0pt,
        text(fill: white, title),
      )
    }
    block(
      width: 100%,
      fill: _tint(color, tint),
      inset: (x: 4 * _pt, top: 3.1pt, bottom: 2.45pt),
      spacing: 0pt,
      {
        // Block bodies are light on every slide, so their text stays dark.
        set text(fill: tueai.dark)
        set enum(numbering: _enum-numbering(tueai.accent))
        body
      },
    )
  }),
)

/// A block with a title: beamer's `block`.
///
/// ```typst
/// #tblock(title: [Remark])[Some text.]
/// ```
#let tblock(title: none, body) = _titled-block(title, tueai.lightblue, 20%, body)

/// A block in the accent colour: beamer's `alertblock`.
#let alert-block(title: none, body) = _titled-block(title, tueai.accent, 20%, body)

/// A block in green: beamer's `exampleblock`.
#let example-block(title: none, body) = _titled-block(title, tueai.springgreen, 10%, body)

#let _theorem-title(kind, name) = if name == none { kind } else [#kind (#name)]

/// A theorem: beamer's `theorem`. The statement is set in italics.
///
/// - name (content, none): Shown in parentheses after the title.
/// - title (content): Replaces the word "Theorem", for other languages.
#let theorem(name: none, title: [Theorem], body) = tblock(title: _theorem-title(title, name), emph(body))

/// A lemma, set like a theorem.
#let lemma = theorem.with(title: [Lemma])

/// A corollary, set like a theorem.
#let corollary = theorem.with(title: [Corollary])

/// A definition: beamer's `definition`. The text is upright.
#let definition(name: none, title: [Definition], body) = tblock(title: _theorem-title(title, name), body)

/// An example: beamer's `example`, in the colours of `example-block`.
#let example(name: none, title: [Example], body) = example-block(title: _theorem-title(title, name), body)

/// A proof: beamer's `proof`. It ends with a square.
#let proof(title: [Proof.], body) = tblock(title: title, {
  body
  h(1fr)
  box(width: 6.4pt, height: 6.7pt, stroke: 0.4 * _pt + tueai.darkblue)
})

/// A band across the full width of the slide that calls out important
/// content: beamer's `ribbon`. It is yellow, and white on dark slides.
#let ribbon(body) = pad(x: -_margin)[
  #block(
    width: 100%,
    inset: (x: _margin, top: 2.1pt, bottom: 0.7pt),
    above: 5pt,
    below: 5pt,
    body,
  )<tueai-ribbon>
]

/// A framed box with an optional title: the `tcolorbox` of the beamer theme.
///
/// - title (content, none): Title line in the frame colour.
/// - fill (color): Background of the box.
#let color-box(title: none, fill: tueai.gray, body) = block(
  width: 100%,
  fill: tueai.darkblue,
  inset: 0.5mm,
  breakable: false,
  {
    set text(fill: tueai.darkblue)
    set enum(numbering: _enum-numbering(tueai.accent))
    if title != none {
      block(width: 100%, inset: (x: 2mm, top: 1.2mm, bottom: 0.9mm), spacing: 0pt, text(fill: white, title))
    }
    block(width: 100%, fill: fill, inset: (x: 2mm, y: 2mm), spacing: 0pt, body)
  },
)

// ---------------------------------------------------------------- document rules

// Set and show rules for the whole presentation.
#let _init(self: none, body) = {
  set text(.._body-font, .._font("normalsize"), fill: tueai.dark)
  set par(leading: 0pt, spacing: 3pt)
  // The bold face of the theme is Roboto Condensed Regular.
  set strong(delta: 100)
  // Typst sets raw text at 0.8em; the theme wants 0.9em (Scale=0.9 in beamer).
  show raw: set text(font: _mono-font, size: 0.9em / 0.8)
  // Bold in code is Roboto Mono Bold; the text font uses a smaller step.
  show raw: set strong(delta: 300)
  show heading: set text(fill: tueai.darkblue, weight: "regular")

  // Links: accent colour, underlined (\link in beamer).
  show link: set text(fill: tueai.accent)
  show link: underline.with(offset: 1.8 * _pt, stroke: 0.4 * _pt)

  // Itemisations and enumerations.
  set list(
    marker: _markers,
    indent: _list-indent - _label-sep - 0.3764em,
    body-indent: _label-sep,
    spacing: 3pt,
  )
  set enum(
    numbering: _enum-numbering(tueai.accent),
    full: true,
    indent: 0pt,
    body-indent: _label-sep,
    spacing: 3pt,
  )
  // beamer counts the depth of itemisations and enumerations together.
  show enum: set list(marker: _markers.slice(1) + _markers.slice(2))
  // Nested lists are a point smaller per level and set tighter.
  let nested(it) = context {
    let items = selector.or(list, enum)
    show items: set text(size: text.size - 1 * _pt, top-edge: 0.7 * 11 / 9 * 1em, bottom-edge: -0.3 * 11 / 9 * 1em)
    show items: set block(above: 1.8pt)
    show list: set list(spacing: 0pt)
    show enum: set enum(spacing: 0pt)
    it
  }
  show list: nested
  show enum: nested

  // Descriptions: labels in the accent colour, flush right in one column.
  show terms: it => grid(
    columns: (auto, 1fr),
    column-gutter: _label-sep,
    row-gutter: 3pt,
    align: (right, left),
    ..it.children.map(item => (text(fill: tueai.accent, item.term), item.description)).flatten(),
  )

  // Ribbons. Dark slides override these colours.
  show <tueai-ribbon>: set block(fill: tueai.brightyellow)
  show <tueai-ribbon>: set text(fill: tueai.darkblue)
  show <tueai-ribbon>: set enum(numbering: _enum-numbering(tueai.darkblue))

  // Displayed equations.
  show math.equation.where(block: true): set block(spacing: 7.5pt)

  // Quotations in the title font.
  show quote.where(block: true): set text(font: _title-font, weight: "medium")
  show quote.where(block: true): set pad(x: _list-indent)

  // Tables: yellow horizontal rules (\arrayrulecolor in beamer).
  set table(stroke: (x: none, y: 0.4 * _pt + tueai.brightyellow), inset: (x: 6 * _pt, y: 1pt))
  set table.hline(stroke: 0.4 * _pt + tueai.brightyellow)
  set table.vline(stroke: 0.4 * _pt + tueai.brightyellow)

  // Figures and footnotes.
  set figure(gap: 6pt)
  show figure.caption: set text(.._font("small"))
  show figure.caption: it => context [
    #text(fill: if _is-dark() { white } else { tueai.darkblue })[#it.supplement#it.separator]#it.body
  ]
  set figure.caption(separator: [: ])
  set footnote.entry(separator: line(length: 2in, stroke: 0.4 * _pt), gap: 2pt)
  show footnote.entry: set text(.._font("footnotesize"))

  // Code blocks with line numbers (\pythonblock in beamer).
  set raw(theme: "tueai.tmTheme")
  show raw.where(block: true): it => block(
    width: 100%,
    fill: tueai.darkblue,
    inset: 0.3mm,
    breakable: false,
    {
      set text(size: 0.9 * 7 * _pt, top-edge: 0.7 * 8 * _pt, bottom-edge: -0.3 * 8 * _pt)
      grid(
        columns: (10pt - 0.3mm, 1fr),
        inset: (x, y) => (
          left: if x == 0 { 0pt } else { 5.7pt },
          right: if x == 0 { 2.3pt } else { 5.7pt },
          top: if y == 0 { 3.2pt } else { 0pt },
          bottom: if y == it.lines.len() - 1 { 3.2pt } else { 0pt },
        ),
        fill: (x, _) => if x == 1 { tueai.gray },
        // A hairline in the fill colour closes the seams between the rows.
        stroke: (x, _) => if x == 1 { 0.3pt + tueai.gray },
        align: (right, left),
        ..it
          .lines
          .map(line => (
            text(.._body-font, size: 5 * _pt, fill: tueai.brightyellow, str(line.number)),
            line,
          ))
          .flatten(),
      )
    },
  )

  body
}

// ---------------------------------------------------------------- theme

/// The Tübingen AI Center theme for Touying.
///
/// ```typst
/// #import "@preview/touying:0.8.0": *
/// #import "lib.typ": *
///
/// #show: tueai-theme.with(
///   config-info(
///     title: [The title],
///     short-title: [Short title],
///     subtitle: [A subtitle],
///     author: [Ada Lovelace],
///     short-author: [A. Lovelace],
///     institution: [Tübingen AI Center],
///     date: datetime.today(),
///   ),
/// )
///
/// #title-slide()
///
/// == First slide
/// Hello!
/// ```
///
/// - aspect-ratio (str): `"16-9"` (160 mm by 90 mm, as in beamer), `"4-3"`,
///   `"16-10"`, `"14-9"`, `"3-2"` or `"5-4"`.
/// - align (alignment): Alignment of slide bodies. `horizon` centres them as
///   beamer does; `top` starts them below the title bar.
/// - header (content, function): Title of a slide; by default the current
///   level-two heading.
/// - header-right (content, function, auto): Right end of the title bar; by
///   default the symbol of the AI Center.
/// - footer (content, function): Left part of the footline; by default the
///   short title, the author and the date.
/// - footer-right (content, function): Text on the page tab; by default the
///   slide number.
/// - args (arguments): Touying configuration, such as `config-info(..)` and
///   `config-common(handout: true)`.
#let tueai-theme(
  aspect-ratio: "16-9",
  align: horizon,
  header: utils.display-current-heading(level: 2),
  header-right: auto,
  footer: _footer,
  footer-right: context utils.slide-counter.display(),
  ..args,
  body,
) = {
  assert(
    aspect-ratio in _papers,
    message: "unknown aspect ratio \"" + aspect-ratio + "\", expected one of " + _papers.keys().join(", "),
  )
  show: touying-slides.with(
    config-page(
      .._papers.at(aspect-ratio),
      margin: (x: _margin, top: 0pt, bottom: _bottom-margin),
      header: none,
      footer-descent: 0pt,
    ),
    config-common(
      slide-fn: slide,
      new-section-slide-fn: new-section-slide,
      notes-fn: notes,
      datetime-format: "[month repr:long] [year]",
    ),
    config-methods(
      init: _init,
      alert: utils.alert-with-primary-color,
    ),
    config-colors(
      primary: tueai.accent,
      secondary: tueai.darkblue,
      tertiary: tueai.lightblue,
      neutral-lightest: white,
      neutral-lighter: tueai.gray,
      neutral-darkest: tueai.dark,
    ),
    config-store(
      align: align,
      header: header,
      header-right: header-right,
      footer: footer,
      footer-right: footer-right,
    ),
    ..args,
  )

  body
}
