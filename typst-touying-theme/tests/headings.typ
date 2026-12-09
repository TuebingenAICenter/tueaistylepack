// Title bars made from headings of different lengths, header and footer
// callbacks that depend on the subslide, and margins given as one length.
#import "@preview/touying:0.8.0": *
#import "../lib.typ": *

#show: tueai-theme.with(
  footer-right: context utils.slide-counter.display() + " / " + utils.last-slide-number,
  config-info(title: [Headings], author: [A. Author], date: [2026]),
)

#set heading(numbering: "1.1")

#title-slide()

#outline-slide()

= Section

== Short

One line of title.

== A very long heading that needs two lines in the title bar because it goes on and on and on and on and on

Two lines of title; the bar grows and the body starts below it.

---

A second slide under the long heading.

== Short again

One line again.

=== A heading inside the slide

It is not listed in the outline.

#slide(config: config-store(header: self => [Subslide #self.subslide of the slide]))[
  A header that depends on the subslide.

  #pause

  Second subslide.
]

#slide(config: config-page(margin: 1.5cm))[
  A margin given as one length keeps the title bar in place.
]

#dark-slide(title: [Dark])[
  === A heading on a dark slide

  Text with a footnote#footnote[Readable on the dark page.] and code:

  ```python
  x = 1
  ```

  #tblock(title: [Block])[
    + numbered
    + items
  ]
]

== A code block longer than the slide

```python
# line 1
# line 2
# line 3
# line 4
# line 5
# line 6
# line 7
# line 8
# line 9
# line 10
# line 11
# line 12
# line 13
# line 14
# line 15
# line 16
# line 17
# line 18
# line 19
# line 20
# line 21
# line 22
# line 23
# line 24
# line 25
# line 26
# line 27
# line 28
```

== Figures

#figure(rect(width: 2cm, height: 5mm), caption: [Numbered.])

#figure(rect(width: 2cm, height: 5mm), caption: [Without a number.], numbering: none)
