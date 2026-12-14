// A deck without images and equations, compiled as PDF/UA-1 by tests/run.sh:
// the theme itself must not break the tagging of the PDF.
#import "@preview/touying:0.8.0": *
#import "../lib.typ": *

#set document(title: [Accessibility])
#set text(lang: "en")

#show: tueai-theme.with(config-info(title: [Accessibility], author: [A. Author], date: [2026]))

#title-slide(bottom-logo: none)

= Section

== Lists and blocks

- one
  + two
    - three

/ Term: Description.
/ Longer term: Another description.

#tblock(title: [Block])[Text.]

#ribbon[A ribbon.]

#slide(subtitle: [with a subtitle])[
  ```python
  print("code with line numbers")
  ```

  #table(columns: 2, table.header[A][B], [1], [2])

  #quote(block: true)[A quotation.]
]

#dark-slide(title: [Dark])[Text.]

#focus-slide[Focus.]

#empty-slide(background: background-pattern("01A"))[]
