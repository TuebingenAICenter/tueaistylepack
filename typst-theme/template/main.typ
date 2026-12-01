#import "@preview/touying:0.8.0": *
#import "@local/touying-tueai:0.1.0": *

#show: tueai-theme.with(
  aspect-ratio: "16-9",
  config-info(
    title: [The title of the talk],
    short-title: [Short title],
    subtitle: [A subtitle],
    author: [Ada Lovelace],
    short-author: [A. Lovelace],
    institution: [Tübingen AI Center, Tübingen, Germany],
    date: datetime.today(),
  ),
)

#title-slide()

== A first slide

- A level-two heading starts a slide.
- #alert[Alerted text] is set in the accent colour, *strong text* in bold.

#speaker-note[Notes for the presenter are not shown on the slide.]

#slide(title: [A second slide], subtitle: [with a subtitle])[
  #tblock(title: [A block])[
    Use `slide` when a slide needs a subtitle, columns or a background.
  ]

  #pause

  #ribbon[Ribbons call out the #alert[important] bits.]
]

#dark-slide[
  A dark slide marks a break in the talk.
]
