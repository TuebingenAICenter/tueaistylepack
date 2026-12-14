// Other aspect ratios. Compile with `--input aspect-ratio=4-3` (the default
// here), `16-10`, `14-9`, `3-2`, `5-4` or `16-9`.
#import "@preview/touying:0.8.0": *
#import "../lib.typ": *

#show: tueai-theme.with(
  aspect-ratio: sys.inputs.at("aspect-ratio", default: "4-3"),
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

#slide(title: [A slide], subtitle: [in another aspect ratio])[
  - The title bar, the footline and the margins keep their size.
  - The body is centred in the remaining space.

  #ribbon[A ribbon spans the page.]
]

#slide(
  title: [Side image],
  background: side-image(image("../example/figures/braitenberg.jpg"), caption: [A caption]),
  composer: (1fr, 1fr),
)[][Text next to the image.]

#empty-slide(background: background-pattern("01A"))[]

#dark-slide[Dark.]
