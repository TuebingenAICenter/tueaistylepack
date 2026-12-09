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

// Lengths measured in the rendered example of the beamer theme.
#let _symbol-size = 14.4 * _pt // height of the symbol: 1em of the title
#let _bar-top = 6.3pt // top of the title bar to the first line of the title
#let _bar-bottom = 0.95pt // last line of the bar to its lower edge
#let _body-skip = 11.7pt // title bar to the body
#let _top-skip = 8.4pt // top of the page to the body, without a title bar
#let _symbol-top = 4.55pt // top of the page to the symbol on dark slides
#let _foot-rise = 2.15pt // bottom of the page to the footline text

// The slanted bar that marks list items.
#let _marker(fill) = box(polygon(
  fill: fill,
  (0em, 0.1526em),
  (0.3764em, 0em),
  (0.3764em, 0.6579em),
  (0em, 0.7447em),
))
#let _marker-width = 0.3764em

// Numbers of enumerations: "1.", then "1.1", "1.1.1", set flush right in a
// box as wide as the space beamer leaves for the label.
#let _enum-numbering(fill) = (..numbers) => {
  let numbers = numbers.pos().map(str)
  let label = if numbers.len() == 1 { numbers.first() + "." } else { numbers.join(".") }
  box(width: _list-indent - _label-sep, align(right, text(fill: fill, label)))
}

// Figure captions: supplement and number in a colour, then the text. A
// figure without numbering has no label, as in plain Typst.
#let _caption(fill) = it => {
  if it.numbering != none {
    text(fill: fill, {
      if it.supplement != none [#it.supplement~]
      context it.counter.display(it.numbering)
      it.separator
    })
  }
  it.body
}

// The symbol of the AI Center. It repeats on every slide, so it is marked as
// decoration for assistive technology.
#let _symbol(dark) = pdf.artifact(image(
  if dark { "assets/logos/TUEAI_Symbol_white_RGB.svg" } else { "assets/logos/TUEAI_Symbol_inv_RGB.svg" },
  height: _symbol-size,
))

// ---------------------------------------------------------------- frame parts

// Title bar across the top of a slide, used as the page header.
#let _title-bar(self, title, subtitle, dark, mark) = block(
  width: 100%,
  fill: if dark { self.colors.neutral-darkest } else { self.colors.secondary },
  inset: (x: _bar-sep, top: _bar-top, bottom: _bar-bottom),
  {
    set align(left)
    set par(leading: 0pt, spacing: 0pt)
    set text(fill: self.colors.neutral-lightest, .._font("Large"))
    // The symbol stands on the baseline of the last line of the title; on
    // dark slides it keeps its place in the top right corner.
    block(width: 100%, inset: (right: _symbol-size + _bar-sep), {
      title
      if not dark {
        place(bottom + right, dx: _symbol-size + _bar-sep, dy: -0.3 * 18 * _pt, mark)
      }
    })
    if subtitle != none {
      v(1 * _pt)
      set text(
        fill: (if dark { self.colors.neutral-darkest } else { self.colors.secondary }).lighten(70%),
        .._font("footnotesize"),
      )
      block(width: 100%, subtitle)
    }
    if dark {
      place(top + right, dy: _symbol-top - _bar-top, mark)
    }
  },
)

// Footline with page tab and slide number. It fills the bottom margin.
#let _footline(self, dark) = {
  set text(
    .._font("tiny"),
    fill: if dark { self.colors.neutral-darkest.lighten(70%) } else { self.colors.neutral-darkest },
  )
  set align(left)
  block(width: 100%, height: _bottom-margin, {
    place(bottom + left, dx: _bar-sep, dy: -_foot-rise, utils.call-or-display(self, self.store.footer))
    // The tab is 2.5 mm wide for a slide number and grows to the left for
    // longer text, such as "3 / 12".
    context {
      let number = text(fill: self.colors.neutral-lightest, utils.call-or-display(self, self.store.footer-right))
      let width = calc.max(2.5mm, std.measure(number).width + 3.2pt)
      place(bottom + right, dx: -2.5mm, pdf.artifact(polygon(
        fill: if dark { self.colors.primary } else { self.colors.tertiary },
        (0mm, 3.75mm),
        (0mm, 0.75mm),
        (width, 0mm),
        (width, 3.75mm),
      )))
      place(bottom + right, dx: -_bar-sep + 0.25pt, dy: -_foot-rise, number)
    }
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
  text(fill: self.colors.primary, short("short-title", "title"))
  for part in (short("short-author", "author"), date).filter(it => it != none) [ --- #part]
}

// Set and show rules that only apply on dark slides (\darkcolors in beamer).
#let _dark-rules(self, body) = {
  let (light, dark) = (self.colors.neutral-lightest, self.colors.neutral-darkest)
  set text(fill: light)
  set enum(numbering: _enum-numbering(light))
  show heading: set text(fill: light)
  show figure.caption: _caption(light)
  show <tueai-ribbon>: set block(fill: light)
  show <tueai-ribbon>: set text(fill: dark)
  show <tueai-ribbon>: set enum(numbering: _enum-numbering(dark))
  body
}

// Common machinery of all slide functions.
//
// The title bar is the page header. Its height depends on the title and the
// subtitle, so it is measured here and the top margin set to fit: the bar
// grows with a long title, repeats if a slide runs over to a second page, and
// the body, `setting` and `place` only ever see the area below it.
#let _slide(
  self,
  title: none,
  subtitle: none,
  dark: false,
  align: auto,
  footline: true,
  background: none,
  page: (:),
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  bodies,
) = if self.at("article-mode", default: false) {
  // An article has no pages to lay out; Touying takes the text of the slide.
  touying-slide(self: self, config: config, repeat: repeat, setting: setting, composer: composer, ..bodies)
} else {
  context {
    // The slide's own configuration comes first, so that `config-store` and
    // `config-colors` given for one slide reach the header and the footline.
    let self = utils.merge-dicts(self, config)
    // The current heading is looked up here, once. Content that looks it up
    // by itself cannot be measured: it would find the heading of another
    // slide.
    let current = utils.current-heading(depth: self.slide-level)
    let has-title = if title == auto { current != none } else { title != none }
    assert(has-title or subtitle == none, message: "a slide with a subtitle needs a title")
    let title-of(self) = if title != auto {
      title
    } else if self.store.header != auto {
      utils.call-or-display(self, self.store.header)
    } else {
      if current.numbering != none {
        numbering(current.numbering, ..counter(heading).at(current.location()))
        h(0.3em)
      }
      current.body
    }
    // Touying calls the header for every subslide, with that subslide's `self`.
    let header(self) = {
      let mark = if self.store.header-right == auto { _symbol(dark) } else {
        utils.call-or-display(self, self.store.header-right)
      }
      if has-title {
        _title-bar(self, title-of(self), subtitle, dark, mark)
      } else if dark {
        place(top + right, dx: -_bar-sep, dy: _symbol-top, mark)
      }
    }
    let (width, _) = utils.get-page-dimensions(self)
    let skip = if has-title { _body-skip } else { _top-skip }
    let top = skip + if has-title { std.measure(width: width, header(self + (subslide: 1))).height } else { 0pt }
    // A margin may have been given as one length for all sides.
    let margin(page) = {
      let margin = page.at("margin", default: (:))
      if type(margin) == dictionary { margin } else { (x: margin, bottom: margin) }
    }
    let margin = margin(self.page) + (top: top) + margin(page)
    let self = utils.merge-dicts(
      self,
      config-page(
        fill: if dark { self.colors.neutral-darkest } else { self.colors.neutral-lightest },
        header: header,
        header-ascent: skip,
        footer: if footline { self => _footline(self, dark) },
        background: background,
      ),
      config-page(..page),
      config,
    )
    self.page.margin = margin
    let align = if align == auto { self.store.align } else { align }
    touying-slide(
      self: self,
      repeat: repeat,
      setting: body => {
        show: if dark { _dark-rules.with(self) } else { it => it }
        show: std.align.with(align)
        show: setting
        body
      },
      composer: composer,
      ..bodies,
    )
  }
}

// ---------------------------------------------------------------- slides

/// A slide with a title bar and a footline.
///
/// ```typst
/// == Welcome!
/// Some content.
///
/// #slide(subtitle: [to the theme])[
///   A slide under the same heading, with a subtitle.
/// ]
/// ```
///
/// - title (content, auto, none): Title in the bar at the top. With `auto` it
///   is the current heading; with `none` the slide has no title bar.
/// - subtitle (content, none): Smaller line below the title.
/// - align (alignment, auto): Alignment of the body; `auto` takes the
///   alignment of the theme.
/// - background (content, none): Content behind the slide, placed relative to
///   the whole page, such as `side-image` or `background-pattern`. Short for
///   `config: config-page(background: ..)`.
/// - config (dictionary): Touying configuration for this slide.
/// - repeat (int, auto): Number of subslides, see Touying.
/// - setting (function): Set and show rules for the body, see Touying.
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
  title: title,
  subtitle: subtitle,
  align: align,
  background: background,
  config: config,
  repeat: repeat,
  setting: setting,
  composer: composer,
  bodies,
))

/// A slide in dark colours, to mark a break in the talk. It has no title
/// unless one is passed. The arguments are those of `slide`.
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
  title: title,
  subtitle: subtitle,
  dark: true,
  align: align,
  background: background,
  config: config,
  repeat: repeat,
  setting: setting,
  composer: composer,
  bodies,
))

/// A slide without title bar and footline. It replaces Touying's
/// `empty-slide` and counts as a slide.
///
/// ```typst
/// #empty-slide(background: background-pattern("01B"))[]
/// #empty-slide(config: config-page(fill: black))[]
/// ```
///
/// - align (alignment, auto): Alignment of the body.
/// - background (content, none): Content behind the slide, such as
///   `background-pattern`.
/// - config, repeat, setting, composer, bodies: As for `slide`.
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
  align: align,
  footline: false,
  background: background,
  // Without a footline the body may use the space down to the page edge.
  page: (margin: (bottom: 6.2pt)),
  config: config,
  repeat: repeat,
  setting: setting,
  composer: composer,
  bodies,
))

/// The title slide. It shows the title, subtitle, author, institution and
/// date given with `config-info`. Named arguments override these for this
/// slide.
///
/// ```typst
/// #show: tueai-theme.with(config-info(title: [A talk], author: [A. Author]))
/// #title-slide()
/// ```
///
/// - top-logo (content, auto, none): Logo in the top right corner. With `auto`
///   it is the `logo` given to `config-info`, or else the AI Center logo.
/// - bottom-logo (content, none): Logo in the bottom right corner.
/// - extra (content, none): A further line below the date.
/// - config (dictionary): Touying configuration for this slide.
/// - args (arguments): Fields of `config-info` to override, such as
///   `title: [..]` or `author: [..]`.
#let title-slide(
  top-logo: auto,
  bottom-logo: image(
    "assets/logos/Uni-coop-MPI.svg",
    width: 8cm,
    alt: "University of Tübingen, in cooperation with the Max Planck Institute for Intelligent Systems",
  ),
  extra: none,
  config: (:),
  ..args,
) = touying-slide-wrapper(self => {
  assert(
    args.pos().len() == 0,
    message: "title-slide takes only named arguments, such as `title:` and `author:`",
  )
  let self = utils.merge-dicts(self, (info: args.named()), config)
  let (info, colors) = (self.info, self.colors)
  let (width, height) = utils.get-page-dimensions(self)
  let node-sep = 10 * _pt / 3 // inner sep of a TikZ node
  // One entry of the title block, in the title font at a LaTeX font size.
  let entry(name, sep, body, ..args) = {
    let (size, skip) = _sizes.at(name)
    block(inset: sep * _pt, spacing: 0pt, text(
      font: _title-font,
      size: _title-scale * size * _pt,
      top-edge: 0.7 * skip * _pt,
      bottom-edge: -0.3 * skip * _pt,
      ..args,
      body,
    ))
  }
  _slide(
    self,
    align: center + horizon,
    footline: false,
    // The text stands between the logo on the left, whose shapes reach
    // 51.3 % of the page height into the page, and the right margin. On a
    // 16:9 page its centre is a tenth of the page width right of the middle,
    // as in beamer.
    page: (margin: (left: 0.513 * height + 9.7pt, right: 0.11 * width, top: 0pt, bottom: 0pt)),
    background: {
      place(left + horizon, dx: -3mm + node-sep, pdf.artifact(image(
        "assets/logos/Logo_rotated_color.svg",
        height: 100%,
      )))
      place(top + right, dx: -5mm - node-sep, dy: 3mm + node-sep, if top-logo != auto {
        top-logo
      } else if info.logo != none {
        info.logo
      } else {
        image("assets/logos/TUEAI_Logo_hor-URL_RGB.svg", width: 2.5cm, alt: "Tübingen AI Center")
      })
      place(bottom + right, dx: -3mm - node-sep, dy: -3mm - node-sep, bottom-logo)
    },
    // As in other Touying themes, the title slide is not counted.
    config: utils.merge-dicts(config-common(freeze-slide-counter: true), config),
    setting: body => {
      set par(leading: 0pt, spacing: 0pt)
      body
    },
    (
      {
        entry("Large", 8, weight: "bold", fill: colors.secondary, {
          info.title
          if info.subtitle != none {
            // Same block as the title, in the size of the other entries.
            parbreak()
            v(1.55pt)
            let (size, skip) = _sizes.normalsize
            text(
              weight: "regular",
              fill: colors.tertiary,
              size: _title-scale * size * _pt,
              top-edge: 0.7 * skip * _pt,
              bottom-edge: -0.3 * skip * _pt,
              info.subtitle,
            )
          }
        })
        if info.author != none {
          v(3.1pt)
          entry("normalsize", 8, fill: colors.primary, info.author)
        }
        if info.institution != none {
          v(-1.2pt)
          entry("scriptsize", 4, info.institution)
          v(1.7pt)
        }
        if info.date != none {
          entry("normalsize", 8, fill: colors.tertiary, utils.display-info-date(self))
        }
        if extra != none {
          entry("scriptsize", 4, extra)
        }
      },
    ),
  )
})

// Large text in the title font, for section and focus slides.
#let _display(body) = text(font: _title-font, weight: "bold", size: _title-scale * 14.4 * _pt, body)

/// A dark slide that announces a new section. Every level-one heading makes
/// one; switch it off with `config-common(new-section-slide-fn: none)`.
///
/// - level (int): Level of the heading shown.
/// - numbered (bool): Whether to show the number of the heading.
#let new-section-slide(config: (:), level: 1, numbered: true, body) = touying-slide-wrapper(self => _slide(
  self,
  dark: true,
  config: config,
  (
    {
      block(_display(utils.display-current-heading(level: level, numbered: numbered)))
      body
    },
  ),
))

/// A dark slide with one statement in large type, to focus the audience.
/// As in other Touying themes, it has no footline and does not count as a
/// slide.
///
/// - align (alignment): Alignment of the statement.
#let focus-slide(config: (:), align: horizon + center, body) = touying-slide-wrapper(self => _slide(
  self,
  dark: true,
  align: align,
  footline: false,
  config: utils.merge-dicts(config-common(freeze-slide-counter: true), config),
  (_display(body),),
))

/// A slide with the table of contents.
///
/// - title (content): Title of the slide.
/// - level (int, auto): Deepest heading level to list; `auto` lists the
///   headings that make slides, down to the slide level.
/// - args (arguments): Further arguments for Typst's `outline`.
#let outline-slide(config: (:), title: utils.i18n-outline-title, level: auto, ..args) = touying-slide-wrapper(self => _slide(
  self,
  title: title,
  config: config,
  (
    {
      // A heading of its own, so that the notes and the bookmarks of the PDF
      // do not show the heading of the previous slide.
      place(hide(heading(level: self.slide-level, numbering: none, outlined: false, title)))
      components.adaptive-columns(outline(
        title: none,
        indent: 1em,
        depth: if level == auto { self.slide-level } else { level },
        ..args,
      ))
    },
  ),
))

/// The panel for speaker notes, in the colours of the theme.
#let notes(self: none, ..args) = touying-notes(
  self: self,
  header: self => pad(x: _margin, y: _bar-sep, text(
    fill: self.colors.neutral-lightest,
    .._font("Large"),
    utils.display-current-heading(depth: self.slide-level),
  )),
  header-fill: self.colors.secondary,
  fill: self.colors.neutral-lighter,
  note-setting: note => pad(x: _margin, y: _body-skip, text(.._font("Large"), note)),
  ..args,
)

// ---------------------------------------------------------------- backgrounds

/// One of the nine background patterns of the Graphic Toolkit, for the
/// `background` of an empty slide.
///
/// ```typst
/// #empty-slide(background: background-pattern("02B"))[...]
/// ```
///
/// - name (str): `"01A"`, `"01B"`, `"01C"`, `"02A"`, ... `"03C"`.
#let background-pattern(name) = place(top + center, dy: -1mm, pdf.artifact(image(
  "assets/patterns/TUEAI_Toolkit-Visual_AI-Pattern_" + name + ".svg",
  width: 104.3%,
)))

/// An image at the left or right edge of the slide that fades into the page,
/// for the `background` of a slide.
///
/// ```typst
/// #slide(background: side-image(image("floor.jpg"), side: right))[
///   Text on the left.
/// ][]
/// ```
///
/// - body (content): The image, as `image("file.jpg")`.
/// - side (alignment): `left` or `right`.
/// - fade (bool): Whether the image fades out towards the middle of the slide.
/// - height (ratio): Height of the image, relative to the slide. The default
///   of 86 % ends below a title bar with subtitle.
/// - caption (content, none): Label on the image, for instance the name of
///   the person shown.
#let side-image(body, side: left, fade: true, height: 86%, caption: none) = context {
  assert(type(height) == ratio, message: "the height of a side image is a ratio of the slide height, such as 86%")
  let fill = if page.fill in (auto, none) { white } else { page.fill }
  // The background of a page is as large as one slide, also when speaker
  // notes are shown next to it.
  layout(slide => block(width: slide.width, height: slide.height, {
    let picture = {
      set image(height: height * slide.height)
      body
    }
    place(bottom + side, dx: if side == left { -1mm } else { 1mm }, box(
      width: std.measure(picture).width,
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
  }))
}

// ---------------------------------------------------------------- boxes

// A box with a coloured title line, the base of all block environments.
#let _titled-block(title, color, tint, body) = block(
  width: 100%,
  spacing: 10 * _pt,
  // As in beamer, the box is wider than the text by its padding.
  pad(x: -4 * _pt, {
    if title != none {
      block(
        width: 100%,
        fill: color,
        inset: (x: 4 * _pt, top: 3.05pt, bottom: 0.45pt),
        spacing: 0pt,
        sticky: true,
        text(fill: white, title),
      )
    }
    // The label keeps the text dark on dark slides, see `_init`.
    [#block(
        width: 100%,
        fill: color.lighten(100% - tint),
        inset: (x: 4 * _pt, top: 3.1pt, bottom: 2.45pt),
        spacing: 0pt,
        body,
      )<tueai-light>]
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
    spacing: 5pt,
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
  {
    set text(fill: tueai.darkblue)
    set enum(numbering: _enum-numbering(tueai.accent))
    if title != none {
      block(
        width: 100%,
        inset: (x: 2mm, top: 1.2mm, bottom: 0.9mm),
        spacing: 0pt,
        sticky: true,
        text(fill: white, title),
      )
    }
    block(width: 100%, fill: fill, inset: (x: 2mm, y: 2mm), spacing: 0pt, body)
  },
)

// ---------------------------------------------------------------- document rules

// Set and show rules for the whole presentation.
#let _init(self: none, body) = {
  set text(.._body-font, .._font("normalsize"), fill: self.colors.neutral-darkest)
  set par(leading: 0pt, spacing: 3pt)
  // The bold face of the theme is Roboto Condensed Regular.
  set strong(delta: 100)
  // Typst sets raw text at 0.8em; the theme wants 0.9em (Scale=0.9 in beamer).
  show raw: set text(font: _mono-font, size: 0.9em / 0.8)
  // Bold in code is Roboto Mono Bold; the text font uses a smaller step.
  show raw: set strong(delta: 300)
  show heading: set text(fill: self.colors.secondary, weight: "regular")

  // Links: accent colour, underlined (\link in beamer).
  show link: set text(fill: self.colors.primary)
  show link: underline.with(offset: 1.8 * _pt, stroke: 0.4 * _pt)

  // Itemisations and enumerations.
  let markers = (self.colors.primary, self.colors.tertiary, tueai.oceanblue).map(_marker)
  set list(
    marker: markers,
    indent: _list-indent - _label-sep - _marker-width,
    body-indent: _label-sep,
    spacing: 3pt,
  )
  set enum(
    numbering: _enum-numbering(self.colors.primary),
    full: true,
    indent: 0pt,
    body-indent: _label-sep,
    spacing: 3pt,
  )
  // beamer counts the depth of itemisations and enumerations together.
  show enum: set list(marker: markers.slice(1) + markers.slice(2))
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
  // The list stays a term list, so that it keeps its structure in the PDF;
  // the label marks the restyled list, which this rule then leaves alone.
  show terms: it => context {
    if it.at("label", default: none) == <tueai-terms> { return it }
    let width = calc.max(..it.children.map(item => std.measure(item.term).width))
    set terms(hanging-indent: width + _label-sep, separator: h(_label-sep), spacing: 3pt)
    // Typst sets terms in bold; here they are in the weight of the text.
    set strong(delta: 0)
    [#terms(..it.children.map(item => terms.item(
      h(width - std.measure(item.term).width) + text(fill: self.colors.primary, item.term),
      {
        set strong(delta: 100)
        item.description
      },
    )))<tueai-terms>]
  }

  // Light surfaces (the bodies of blocks, code blocks): on dark slides their
  // text keeps the colours of a light slide.
  show <tueai-light>: set text(fill: self.colors.neutral-darkest)
  show <tueai-light>: set enum(numbering: _enum-numbering(self.colors.primary))

  // Ribbons. Dark slides override these colours.
  show <tueai-ribbon>: set block(fill: tueai.brightyellow)
  show <tueai-ribbon>: set text(fill: self.colors.secondary)
  show <tueai-ribbon>: set enum(numbering: _enum-numbering(self.colors.secondary))

  // Formulas. As in beamer, Latin letters are set in the text font, upright
  // or italic as the formula asks, and everything else (digits, Greek,
  // operators, symbols) comes from the maths font. The text font has no
  // glyphs for the italic letters of Unicode maths, so single letters are
  // set as italic text instead. This also reaches letters that a formula
  // asks to be upright or bold, such as the d of `dif`.
  show math.equation.where(block: true): set block(spacing: 7.5pt)
  show math.equation: it => {
    if not self.store.math-letters { return it }
    // Typst sets formulas at a weight of its own; the letters keep the
    // weight of the text.
    set text(
      .._body-font,
      font: ((name: _body-font.font, covers: regex("[A-Za-z]")), "New Computer Modern Math"),
    )
    show regex("^[A-Za-z]$"): letter => math.upright(text(style: "italic", letter))
    it
  }

  // Quotations in the title font.
  show quote.where(block: true): set text(font: _title-font, weight: "medium")
  // Typst indents block quotes by 1em; the theme indents them like lists.
  show quote.where(block: true): it => pad(x: _list-indent - 1em, it)

  // Tables: yellow horizontal rules (\arrayrulecolor in beamer).
  set table(stroke: (x: none, y: 0.4 * _pt + tueai.brightyellow), inset: (x: 6 * _pt, y: 1pt))
  set table.hline(stroke: 0.4 * _pt + tueai.brightyellow)
  set table.vline(stroke: 0.4 * _pt + tueai.brightyellow)

  // Figures and footnotes.
  set figure(gap: 6pt)
  show figure.caption: set text(.._font("small"))
  show figure.caption: _caption(self.colors.secondary)
  // Footnotes are laid out by the page, outside the body of the slide, so the
  // rules for dark slides do not reach them: they take the text colour that
  // suits the fill of their page.
  let on-page() = {
    let fill = if page.fill in (auto, none) { white } else { page.fill }
    if oklch(fill).components().first() < 50% { self.colors.neutral-lightest } else { self.colors.neutral-darkest }
  }
  set footnote.entry(separator: context line(length: 2in, stroke: 0.4 * _pt + on-page()), gap: 2pt)
  show footnote.entry: set text(.._font("footnotesize"))
  show footnote.entry: it => context {
    set text(fill: on-page())
    it
  }

  // Code blocks with line numbers (\pythonblock in beamer): a grey box in a
  // dark frame whose left side is a band for the numbers.
  set raw(theme: "tueai.tmTheme")
  show raw.where(block: true): it => {
    let (band, frame, pad) = (10pt, 0.3mm, 5.7pt)
    set text(size: 0.9 * 7 * _pt, top-edge: 0.7 * 8 * _pt, bottom-edge: -0.3 * 8 * _pt)
    // Each line starts with its number, set flush right in the band. The
    // box takes no room in the line, so the code wraps as without numbers.
    // Numbers are decoration: they stay out of copied text.
    show raw.line: line => {
      let number = text(.._body-font, size: 5 * _pt, fill: tueai.brightyellow, str(line.number))
      box(width: 0pt, align(right, box(pdf.artifact(number) + h(pad + 2.3pt))))
      // No line break between the number and the code.
      sym.wj
      line.body
    }
    block(
      width: 100%,
      fill: tueai.darkblue,
      inset: (left: band, rest: frame),
      [#block(width: 100%, fill: tueai.gray, inset: (x: pad, y: 3.2pt), it)<tueai-light>],
    )
  }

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
/// - header (content, function, auto): Title of a slide; by default the
///   current heading with its number. A function gets `self`. Content that
///   depends on its position, such as `utils.display-current-heading(..)`,
///   does not work here, because the title is measured before it is placed.
/// - header-right (content, function, auto): Right end of the title bar; by
///   default the symbol of the AI Center. It stands on the baseline of the
///   title and is meant for a small image.
/// - footer (content, function): Left part of the footline; by default the
///   short title, the author and the date.
/// - footer-right (content, function): Text on the page tab; by default the
///   slide number.
/// - math-letters (bool): Whether Latin letters in formulas are set in the
///   text font, as in beamer. Switch it off to set formulas entirely in a
///   maths font, your own or Typst's default.
/// - args (arguments): Touying configuration, such as `config-info(..)` and
///   `config-common(handout: true)`.
#let tueai-theme(
  aspect-ratio: "16-9",
  align: horizon,
  header: auto,
  header-right: auto,
  footer: _footer,
  footer-right: context utils.slide-counter.display(),
  math-letters: true,
  ..args,
  body,
) = {
  assert(
    type(aspect-ratio) == str and aspect-ratio in _papers,
    message: "unknown aspect ratio " + repr(aspect-ratio) + ", expected one of " + _papers.keys().map(repr).join(", "),
  )
  show: touying-slides.with(
    config-page(
      .._papers.at(aspect-ratio),
      margin: (x: _margin, top: _top-skip, bottom: _bottom-margin),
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
      math-letters: math-letters,
    ),
    ..args,
  )

  body
}
