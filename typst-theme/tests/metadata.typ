// Title slide and footline with missing or long metadata, and umlauts.
#import "@preview/touying:0.8.0": *
#import "../lib.typ": *

// Only a title: no subtitle, author, institution, date or short title.
#show: tueai-theme.with(config-info(title: [Nur ein Titel]))

#title-slide()

#slide(title: [Footline with a title only])[
  The footline shows the full title, and nothing else.
]

// Named arguments of `title-slide` override the metadata for that slide.
#title-slide(
  title: [Größenordnungen: Über die Schätzung äußerst großer Modelle für natürliche Sprache in Tübingen und anderswo],
  subtitle: [Ein außergewöhnlich langer Untertitel, der ganz sicher nicht in eine einzige Zeile der Titelfolie passt],
  author: [Jürgen Müller, Zoë Çelik, Søren Ångström und Łukasz Żółć],
  institution: [Tübingen AI Center, Eberhard Karls Universität Tübingen, Maria-von-Linden-Straße 6],
  date: datetime(year: 2026, month: 12, day: 1),
)

#slide(title: [Umlaute: ÄÖÜ äöü ß], subtitle: [Straße, Größe, Übung, „Anführungszeichen“ -- und Gedankenstriche])[
  Fließtext mit Umlauten: Tübingen, Größenordnung, *Übergrößenträger*, _Maßstäbe_.

  - Änderungen, Öffnungen, Überraschungen
  - `größe = 3`

  #tblock(title: [Äußerst wichtig])[Schöne Grüße aus Tübingen.]
]

#title-slide(title: [No logos], author: [A. Author], top-logo: none, bottom-logo: none)
