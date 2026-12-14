// Mirrors a beamer deck of edge cases, slide by slide, to compare measurements.
#import "@preview/touying:0.8.0": *
#import "../lib.typ": *

#show: tueai-theme.with(
  aspect-ratio: sys.inputs.at("aspect-ratio", default: "16-9"),
  config-info(
    title: [A Title],
    short-title: [Short],
    author: [An Author],
    short-author: [A. Author],
    date: [May 2026],
  ),
)

#slide(title: [No subtitle])[One line of text.]

#slide(
  title: [A very long frame title that certainly does not fit into a single line of the slide because it goes on and on and on],
  subtitle: [and a very long subtitle that also does not fit into a single line of the slide because it goes on and on and on and on and on and on and on and on],
)[One line of text.]

#slide(title: none)[No title at all, one line.]

#slide(title: [Nested], subtitle: [three levels])[
  - one
    - two
      - three
      - three b
    - two b
  - one b

  + one
    + two
      + three
]

#slide(title: [Table], subtitle: [and figure, quote])[
  #table(
    columns: 3,
    align: (left, right, right),
    table.hline(),
    table.header[Name][A][B],
    [x], [1], [2],
    [y], [3], [4],
  )

  #quote(block: true)[A quote in the quote font.]

  #figure(rect(width: 2cm, height: 1cm, fill: tueai.dark), caption: [A caption])

  Text with *bold* and _emph_ and footnote#footnote[Foot text.].
]

#slide(title: [Description], subtitle: [default])[
  / short: Some text.
  / longer label: Some text.

  Two paragraphs.

  Second paragraph.

  #definition[A definition.]

  #example[An example.]
]

#dark-slide(title: [Dark title], subtitle: [dark subtitle])[
  - one
    - two

  + one

  #tblock(title: [Block])[Body]
]

#slide(title: [One block])[
  #tblock(title: [Block])[Body]
]

#slide(title: [Items only], subtitle: [sub])[
  - one
  - two
]

#slide(title: [Top aligned], subtitle: [sub], align: top)[Top text.]

#slide(
  title: [Person east],
  background: {
    side-image(image("../example/figures/braitenberg.jpg"), side: left, fade: false, height: 100%)
    side-image(image("../example/figures/braitenberg.jpg"), side: right, caption: [Caption])
  },
)[]
