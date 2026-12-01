#import "colortheme_tueai.typ": *
#import "itemize.typ": tueitem
#import "state.typ": *

#import "declarations.typ": declarationofai, declarationofauthorship

#let thesis_template(
  _degree: "master",
  _language: "english",
  _theme: "AI",
  _thesistitle: none,
  _thesisauthor: none,
  _studentid: none,
  _degreecourse: none,
  _advisors: none,
  _examinerone: none,
  _examinertwo: none,
  _startdate: none,
  _submissiondate: none,
  _abstractenglish: none,
  _abstractgerman: none,
  _acknowledgments: none,
  body,
) = {
  degree.update(_degree)
  language.update(_language)
  theme.update(_theme)
  thesistitle.update(_thesistitle)
  thesisauthor.update(_thesisauthor)
  studentid.update(_studentid)
  degreecourse.update(_degreecourse)
  advisors.update(_advisors)
  examinerone.update(_examinerone)
  examinertwo.update(_examinertwo)
  startdate.update(_startdate)
  submissiondate.update(_submissiondate)
  abstractenglish.update(_abstractenglish)
  abstractgerman.update(_abstractgerman)
  acknowledgments.update(_acknowledgments)


  // =============================================================================
  // Styling
  // =============================================================================

  // itemization
  set list(
    marker: level => context {
      let colors = if theme.get() == "AI" {
        (TueAIaccent, TueAIlightblue, TueAIoceanblue)
      } else {
        (TUred, TUlightblue, TUblue)
      }
      let color = colors.at(level - 1, default: colors.last())
      [#tueitem(color: color)]
    },
    indent: 1.5em,
    body-indent: 0.8em,
  )

  // links
  show link: it => context {
    let link_color = if theme.get() == "AI" { TueAIlightblue } else { TUlightblue }
    underline(text(fill: link_color, it))
  }

  set text(
    font: "CMU Serif"
  )
  set heading(numbering: "1.1")

  show heading.where(level: 1): it => context {
    let heading_color = if theme.get() == "AI" { TueAIdarkblue } else { TUred }
    set text(font: "CMU Sans Serif", weight: "bold", size: 22pt, fill: heading_color)
    v(4em)
    if it.numbering != none [
      Chapter #counter(heading).display(it.numbering)
    ]
    linebreak()
    v(0.4em)
    it.body
    v(0.8em)
  }

  // Section = heading level 2 (run-in style, number + space + title)
  show heading.where(level: 2): it => context {
    let heading_color = if theme.get() == "AI" { TueAIdarkblue } else { TUred }
    set text(font: "CMU Sans Serif", weight: "bold", size: 16pt, fill: heading_color)
    v(0.4em)
    if it.numbering != none [
      #counter(heading).display(it.numbering) #h(1em)
    ]
    it.body
  }

  // Subsection = heading level 3
  show heading.where(level: 3): it => context {
    let heading_color = if theme.get() == "AI" { TueAIdarkblue } else { TUdarkblue }
    v(0.4em)
    set text(font: "CMU Sans Serif", weight: "bold", size: 12pt, fill: heading_color)
    if it.numbering != none [
      #counter(heading).display(it.numbering) #h(1em)
    ]
    it.body
  }
  // -----------------------------------------------------------------------
  // Captions in sans (small)
  // -----------------------------------------------------------------------
  show figure.caption: it => {
    set text(font: "CMU Sans Serif", size: 9pt) // \small
    it
  }

  // -----------------------------------------------------------------------
  // Headers and footers
  // -----------------------------------------------------------------------
  set page(
    margin: (left: 2.5cm, right: 2.54cm, top: 2.5cm, bottom: 2.5cm),
    header: context {
      let pg = here().page()
      let chapter-start-pages = query(heading.where()).map(h => h.location().page())

      if chapter-start-pages.contains(pg) or pg < 3 {
        none
      } else {
        let header_color = if theme.get() == "AI" { TueAIdarkblue } else { TUred }
        set text(font: "CMU Sans Serif", fill: header_color, size: 9pt)
        grid(
          columns: (1fr, 1fr),
          align(left)[
            // LE: title on even pages · LO: author on odd pages
            #if calc.even(pg) [#thesistitle.get()] else [#thesisauthor.get() ]
          ],
          align(right)[
            // RE: "Master/Bachelor Thesis" on even pages · RO: logo on odd pages
            #if calc.even(pg) [
              #_thesis_label()
            ] else [
              #image("assets/TUEAI_Symbol_RGB.pdf", height: 1em)
            ]
          ],
        )
      }
    },
    footer: context {
      if here().page() < 5 {
        none
      } else {
        align(right)[
          p. #here().page() of #counter(page).final().first()
        ]
      }
    },
  )


  // -----------------------------------------------------------------------
  // Misc Overrides
  // -----------------------------------------------------------------------

  show figure.where(
    kind: table,
  ): set figure.caption(position: top)


  context {
    if language.get() == "german" {
      set text(lang: "de")
      set smartquote(alternative: true)
    } else {
      set text(lang: "en")
    }
  }


  body
}


#let makeTueAIfrontmatter() = context {
  align(center)[
    #text(fill: if theme.get() == "AI" { TueAIdarkblue } else { TUred }, weight: "bold", size: 2.6em)[#thesistitle.get()]
    #v(1cm)
    #text(fill: if theme.get() == "AI" { TueAIdark } else { TUdark }, size: 1.5em)[#_thesis_label() in #degreecourse.get()]
    #v(2cm)
    #text(fill: if theme.get() == "AI" { TueAIaccent } else { TUdarkblue }, size: 1.5em)[#thesisauthor.get()]
    #v(1fr)
    #image("assets/TUEAI_Logo_stacked-URL-maxi_RGB.pdf", width: 30%)
    #v(1fr)
    #text(fill: if theme.get() == "AI" { TueAIdark } else { TUdark }, size: 1.2em)[University of Tübingen]
    #v(1cm)
    #text(fill: if theme.get() == "AI" { TueAIdark } else { TUdark })[#submissiondate.get().display("[day].[month].[year]")]
  ]

  pagebreak()
  [#text(thesisauthor.get(), if theme.get() == "AI" { TueAIaccent } else { TUred }, weight: "bold")]
  [\ ]
  [#text(thesistitle.get(), if theme.get() == "AI" { TueAIdarkblue } else { TUdarkblue }, weight: "bold")]
  [\ ]
  [#text([#_thesis_label()], if theme.get() == "AI" { TueAIdark } else { TUdark })]
  [\ ]
  [#text([University of Tübingen], if theme.get() == "AI" { TueAIdark } else { TUdark })]
  [\ ]
  [#text([Tübingen AI Center], if theme.get() == "AI" { TueAIdark } else { TUdark })]

  v(1fr)
  let styled-table(..rows) = {
    show grid.cell.where(x: 0): set text(if theme.get() == "AI" { TueAIdarkblue } else { TUdarkblue })
    show grid.cell.where(x: 1): set text(if theme.get() == "AI" { TueAIaccent } else { TUred })
    grid(
      columns: (auto, 1fr),
      gutter: 0.6em,
      column-gutter: 1.2em,
      align: (right, left),
      ..rows
    )
  }
  styled-table[
    *Matriculation Number:*
  ][
    #studentid.get()
  ][
    *Degree Course:*
  ][
    #degreecourse.get()
  ][
    *Advisors:*
  ][
    #advisors.get()
  ][
    *First Examiner:*
  ][
    #examinerone.get()
  ][
    *Second Examiner:*
  ][
    #examinertwo.get()
  ][
    *Start Date:*
  ][
    #startdate.get().display("[month repr:long] [day], [year]")
  ][
    *Submission Date:*
  ][
    #submissiondate.get().display("[day].[month].[year]")
  ]

  declarationofauthorship()

  declarationofai()

  align(center)[#text([Abstract], weight: "bold", fill: if theme.get() == "AI" { TueAIaccent } else { TUred }, 14pt)]
  abstractenglish.get()

  v(1fr)
  align(center)[#text([Zusammenfassung], weight: "bold", fill: if theme.get() == "AI" { TueAIaccent } else { TUred }, 14pt)]
  abstractgerman.get()
  v(1fr)

  pagebreak()
  if acknowledgments.get() != none {
    align(center)[
      #text(
        [#if language.get() == "german" { "Danksagung" } else { "Acknowledgments" }],
        weight: "bold",
        fill: TUdark,
      )
    ]
    acknowledgments.get()
    pagebreak()
  }

  text(if theme.get() == "AI" { TueAIaccent } else { TUred }, outline())
  pagebreak()
}
