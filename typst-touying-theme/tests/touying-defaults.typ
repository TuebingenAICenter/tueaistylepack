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

// Per-slide configuration reaches the header and the footline.
#slide(config: config-store(footer: [A footer for this slide], header-right: [Right]))[
  A slide with its own footer and header mark.
]

// `setting` and margins affect the body only; the title bar stays full width.
#slide(setting: body => { set align(center); body }, config: config-page(margin: (x: 2cm)))[
  Centred, with wider margins.
  #place(top + left)[Placed at the top left of the body.]
]

== Fractions

#utils.fit-to-height(1fr)[BIG]

== A slide that runs over

#lorem(350)

#show: appendix

== Backup

Backup.
