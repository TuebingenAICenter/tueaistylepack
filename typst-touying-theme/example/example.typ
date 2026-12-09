// Example presentation of the Tübingen AI Center theme for Typst.
// It follows `beamer-theme/example/example.tex` slide by slide.
//
// Compile from the `typst-touying-theme` directory with
//   typst compile --root . example/example.typ

#import "@preview/touying:0.8.0": *
#import "../lib.typ": *

#show: tueai-theme.with(
  aspect-ratio: "16-9",
  config-info(
    title: [The Tübingen.ai Typst Theme],
    short-title: [Tübingen.ai Typst Theme],
    subtitle: [A style pack for presentations and publications],
    author: [Philipp Hennig],
    short-author: [P. Hennig],
    institution: [Tübingen AI Center, Tübingen, Germany],
    date: datetime(year: 2026, month: 1, day: 1),
  ),
)

#title-slide()

#slide(
  title: [Welcome!],
  subtitle: [to the tue ai Typst theme],
  background: side-image(image("figures/floor_5.jpg"), side: right),
  composer: (1.6fr, 1fr),
)[
  - This is the example presentation for the `tueai` Typst theme of the
    #link("https://tuebingen.ai")[Tübingen AI Center].
  - The style pack is intended for use by all faculty, employees, _and students_
    of the AI Center (yes, this includes BSc/MSc students, if affiliated with a
    research group at the center).
  - If you have any proposals for improvements, please file a PR in the
    #link("https://github.com/TuebingenAICenter/tueaistylepack")[repo].
  - #alert[Important note:] All graphics, logos, and other assets are the
    property of their respective owners, and "all rights reserved". Faculty,
    employees and students of the AI center are allowed to use the logo for
    scientific presentations and publications. If you are in doubt about proper
    use, contact the AI center executive office.
][]

#slide(
  title: [Itemizations, Enumerations, and Descriptions],
  subtitle: [Itemizations and Enumerations],
)[
  There are three #alert[important] points:

  + A first one,
  + a second one with a bunch of subpoints,
    - first subpoint.
    - second subpoint.
    - third subpoint.
  + and a third one.

  Here is some math:
  $ p(D | mu, k) = integral cal(N)(D; f(X), sigma^2 I) dot cal(G P)(f | mu, k) dif f = cal(N)(D; mu_X, k_(X X) + sigma^2 I) $
]

#slide(
  title: [Itemizations, Enumerations, and Descriptions],
  subtitle: [Descriptions],
)[
  / short: Some text.
  / longest label: Some text.
  / long label: Some text.
]

#slide(
  title: [Plots with `tueplots`],
  subtitle: [plots that fit the slide. Every time.
    #h(1fr) #link("https://tueplots.readthedocs.io")[pip install tueplots]],
)[
  #align(center, image("figures/tueplots_example.pdf"))
]

#slide(
  title: [Plots with `tueplots`],
  subtitle: [plots that fit the slide. Every time.],
  composer: (3fr, 2fr),
)[
  The #link("https://tueplots.readthedocs.io")[`tueplots` package] generates
  stylesheets for matplotlib. Making this plot is as easy as
  #raw(read("tueplots_minimal_example.py").trim(), lang: "python", block: true)
  By the way, this is a python code block.
][
  #align(center, image("figures/tueplots_example_narrow.pdf"))
]

#slide(title: [Block Environments], subtitle: [in different styles])[
  #tblock(title: [Block])[
    A #alert[regular] block.
  ]

  #alert-block(title: [Alerted Block])[
    An #alert[alerted] block.
  ]

  #example-block(title: [Example Block])[
    An #alert[example] block.
  ]
]

#slide(
  title: [Theorem Environments],
  subtitle: [Theorems and Proofs #h(1fr) Test],
)[
  #theorem[
    There is #alert[no largest] prime number.
  ]

  #proof[
    // Items two and three appear on the second and third subslide. Wrapping
    // the whole item hides its number as well, as beamer's `\item<2->` does.
    1. #alternatives[#alert[Suppose $p$ were the largest prime number.]][Suppose $p$ were the largest prime number.]
    #uncover("2-", enum.item(2)[Let $q$ be the product of the first $p$ numbers.])
    #uncover("3-", enum.item(3)[Then $q + 1$ is not divisible by any of them.])
    4. But $q + 1$ is greater than $1$, thus divisible by some prime number not
      in the first $p$ numbers.
  ]
]

#slide(
  title: [Images],
  subtitle: [with and without gradient, in matched colors],
  background: side-image(
    image("figures/braitenberg.jpg"),
    side: left,
    caption: [Valentin Braitenberg (1926--2011)],
  ),
  composer: (3fr, 7fr),
)[][
  Images can be put on the left side of the page by passing
  `side-image(image("file.jpg"), caption: [...])` as the `background` of a
  slide. With `side: right` the image is on the right side, and without a
  `caption` it has no label. `fade: false` disables the fading to transparency,
  and `height: 100%` makes the image as high as the page.

  You can use the little utility script `change_image_color.py` to make an
  image B/W and match the tone to the tue ai color theme (see the docstring of
  that file for more information).
]

#slide(
  title: [Ribbons],
  subtitle: [can be used to call out important information],
)[
  #ribbon[
    There are three #alert[important] points:

    + A first one,
    + a second one with a bunch of subpoints,
      - first subpoint.
      - second subpoint.
      - third subpoint.
    + and a third one.
  ]
]

// You can use these background patterns from Franziska Schwarz's Graphic
// Toolkit instead of a black slide to add breaks to your presentation. There
// are nine patterns to choose from: "01A", "01B", "01C", "02A", ... "03C".
#empty-slide(background: background-pattern("01B"))[]

#empty-slide(background: background-pattern("02B"))[
  #color-box(title: [Takeaway slides], fill: white)[
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 2em,
      align: horizon,
      [
        #set par(justify: true, spacing: 1em)
        The background patterns and color boxes offer an alternative to dark
        slides, if you want to convey a break in the flow of the presentation.

        For example, this can be used to present some main takeaway.

        Note that the backgrounds are very busy, though. This works best if
        the takeaway box is large and covers most of the frame. For example, a
        QR code.
      ],
      image("figures/qr.png", width: 100%),
    )
  ]
]

#dark-slide[
  // Fractional space distributes the free height, like \vfill in beamer.
  #v(1fr)

  On dark slides, normal text is white. #alert[Alerted text] remains accented.
  Dark slides also take a `title` and a `subtitle`, but their use is not
  encouraged, to increase visual contrast.

  #v(1fr)

  #ribbon[
    Ribbons become white, with dark text
  ]

  #v(1.5fr)
]

#empty-slide(config: config-page(fill: black))[]
