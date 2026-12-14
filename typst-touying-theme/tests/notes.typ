// Speaker notes and pdfpc export. Export the notes with
//   typst eval --root . --in tests/notes.typ 'query(<pdfpc-file>).first().value' > notes.pdfpc
// Compile with `--input notes=right` to put the notes next to the slides.
#import "@preview/touying:0.8.0": *
#import "../lib.typ": *

// Settings for pdfpc go before the theme, so that they do not start a slide.
#pdfpc.config(duration-minutes: 20, last-minutes: 5)

#show: tueai-theme.with(
  config-info(title: [Notes], author: [A. Author], date: [2026]),
  config-common(
    show-notes-on-second-screen: if sys.inputs.at("notes", default: "") == "right" { right } else { none },
  ),
)

#title-slide()

#speaker-note[Welcome everybody.]

#slide(title: [A slide with notes])[
  Content.

  #speaker-note[
    - Mention the first point.
    - Then the second.
  ]

  #pause

  More content.
]

#slide(title: [A slide without notes])[Content.]

#dark-slide[
  Dark.
  #speaker-note[Notes on a dark slide.]
]
