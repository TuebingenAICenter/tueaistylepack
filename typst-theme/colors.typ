// Colour palette of the Tübingen AI Center style pack.
//
// The names and values follow `beamercolorthemetueai.sty`: a beamer colour
// `TueAIdarkblue` is `tueai.darkblue` here, and `TUred` is `uni.red`.

/// Colours of the Tübingen AI Center.
#let tueai = (
  // black and white
  dark: rgb("#383838"),
  gray: rgb("#f6f6f6"),
  // primary colours
  darkblue: rgb("#1a3a5b"),
  accent: rgb("#ea4b2e"),
  lightblue: rgb("#85cbd2"),
  // secondary colours
  oceanblue: rgb("#77ddcc"),
  oceangreen: rgb("#77dd9f"),
  springgreen: rgb("#bad548"),
  brightyellow: rgb("#ffdd00"),
  // Extended palette from the logo of the All-Hands Meeting of the German AI
  // competence centres, designed by Franziska Schwarz.
  // blues and navies
  deepnavy: rgb("#003063"),
  indigo: rgb("#1d3a8f"),
  steelblue: rgb("#1275ac"),
  azure: rgb("#007fff"),
  skyblue: rgb("#009ee3"),
  lightazure: rgb("#59bdf7"),
  palesky: rgb("#7fcce0"),
  iceblue: rgb("#b1deeb"),
  // teals and greens
  cyan: rgb("#2ebad5"),
  teal: rgb("#0098a6"),
  mint: rgb("#00ebb5"),
  sage: rgb("#6abfa3"),
  moss: rgb("#56af31"),
  // purples and pinks
  violet: rgb("#8c78ff"),
  plum: rgb("#983082"),
  raspberry: rgb("#e82e82"),
  rose: rgb("#ec619f"),
)

/// Colours of the University of Tübingen. The corporate design allows them to
/// be lightened in steps of 10 %, for example `uni.red.lighten(70%)`.
#let uni = (
  // primary colours
  red: rgb("#a51e37"),
  gold: rgb("#b4a069"),
  dark: rgb("#32414b"),
  gray: rgb("#afb3b7"),
  // secondary colours
  darkblue: rgb("#415a8c"),
  blue: rgb("#0069aa"),
  lightblue: rgb("#50aac8"),
  lightgreen: rgb("#82b9a0"),
  green: rgb("#7da54b"),
  darkgreen: rgb("#326e1e"),
  ocre: rgb("#c8503c"),
  violet: rgb("#af6e96"),
  mauve: rgb("#b4a096"),
  beige: rgb("#d7b469"),
  orange: rgb("#d29600"),
  brown: rgb("#916946"),
)
