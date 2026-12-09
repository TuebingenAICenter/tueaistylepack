// Figures made with the tueplots bundle `beamer_tueai`, and full-bleed images.
#import "@preview/touying:0.8.0": *
#import "../lib.typ": *

#show: tueai-theme.with(config-info(title: [Figures], author: [A. Author], date: [2026]))

#slide(title: [Full text width], subtitle: [`bundles.beamer_tueai()`])[
  // The frame shows the text area: the figure fills it exactly.
  #block(stroke: 0.2pt + tueai.accent, image("../example/figures/tueplots_example.pdf"))
]

#slide(title: [Relative width 0.4], subtitle: [`bundles.beamer_tueai(rel_width=0.4)`], composer: (60%, 40%))[
  The figure on the right is 40 % of the text width wide and fills its column.
][
  #block(stroke: 0.2pt + tueai.accent, image("../example/figures/tueplots_example_narrow.pdf"))
]

#empty-slide(background: image("../example/figures/floor_5.jpg", width: 100%, height: 100%, fit: "cover"))[
  #color-box(title: [Full-bleed image])[An image as the background of a plain slide.]
]

#dark-slide(
  title: [Side image on a dark slide],
  background: side-image(image("../example/figures/braitenberg.jpg"), side: right, caption: [A caption]),
  composer: (1fr, 1fr),
)[
  The image fades into the dark page.
][]

#slide(
  title: [No fade, full height],
  background: side-image(image("../example/figures/floor_5.jpg"), side: left, fade: false, height: 100%),
  composer: (1fr, 1fr),
)[][
  `fade: false, height: 100%`
]

#empty-slide(background: background-pattern("03C"))[]

#empty-slide(config: config-page(fill: black))[]
