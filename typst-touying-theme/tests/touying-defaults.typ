// A deck written the way Touying users write for any theme: only standard
// Touying and Typst markup, and the theme's options for header and footer.
#import "@preview/touying:0.8.0": *
#import "../lib.typ": *

#show: tueai-theme.with(
  aspect-ratio: "16-9",
  footer: self => self.info.institution,
  footer-right: context utils.slide-counter.display() + " / " + utils.last-slide-number,
  config-info(
    title: [A generic Touying deck],
    subtitle: [Subtitle],
    author: [Authors],
    date: datetime(year: 2026, month: 12, day: 9),
    institution: [Institution],
    logo: emoji.school,
  ),
)

#set heading(numbering: "1.1")

#title-slide()

#outline-slide()

= First section

== A slide

Text with *strong text as alert* and _emphasis_.

#pause

- a
- b

#slide[Left][Right]

== Hidden from the outline <touying:hidden>

#lorem(20)

---

Continued.

#focus-slide[Focus!]

#empty-slide[An empty slide.]

#slide(config: config-page(background: side-image(image("../example/figures/floor_5.jpg"), side: right)))[
  A background given through `config-page`.
]

#show: appendix

== Backup

Backup.
