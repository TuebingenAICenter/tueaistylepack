// Overlays: pause, uncover, only, alternatives. Compile with
// `--input handout=true` for the handout version (one page per slide).
#import "@preview/touying:0.8.0": *
#import "../lib.typ": *

#show: tueai-theme.with(
  config-info(title: [Overlays], author: [A. Author], date: [2026]),
  config-common(handout: sys.inputs.at("handout", default: "false") == "true"),
)

#slide(title: [Pauses])[
  First.

  #pause

  - Second, in a list.

  #pause

  #tblock(title: [Third])[In a block.]
]

#slide(title: [Uncover, only and alternatives])[
  #uncover("2-")[Uncovered from the second subslide on; it reserves its space.]

  #only("2")[Only on the second subslide; it takes no space otherwise.]

  #alternatives[First alternative.][Second alternative.][Third alternative.]

  The slide number in the footline stays the same on all subslides.
]

#slide(title: [Pauses in maths and in a ribbon])[
  $ a^2 + b^2 pause = c^2 $

  #ribbon[One #pause two #pause three.]
]

#dark-slide[
  Dark #pause and paused.
]
