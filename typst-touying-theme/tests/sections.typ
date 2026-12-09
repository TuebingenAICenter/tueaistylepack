// Slides made from headings, sections, an outline and an appendix.
#import "@preview/touying:0.8.0": *
#import "../lib.typ": *

#show: tueai-theme.with(
  config-info(title: [Sections], author: [A. Author], date: [2026]),
)

#title-slide()

#outline-slide()

= Introduction

== A slide from a heading

The level-two heading is the title of this slide.

=== A heading inside the slide

Level-three headings stay on the slide.

---

A second slide under the same title, started with `---`.

= Methods

== Another slide

#slide(subtitle: [with a subtitle])[
  An explicit `slide` after a heading takes the heading as its title.
]

#show: appendix

= Appendix

== Backup slide

Backup.

#focus-slide[A statement to focus on.]
