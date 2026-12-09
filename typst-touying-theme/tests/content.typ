// Blocks with maths, lists and figures; tables; code; links; quotes.
#import "@preview/touying:0.8.0": *
#import "../lib.typ": *

#show: tueai-theme.with(config-info(title: [Content], author: [A. Author], date: [2026]))

#slide(title: [Blocks], subtitle: [containing maths and lists])[
  #tblock(title: [Bayes' theorem, $p(x | y)$])[
    For a prior $p(x)$ and a likelihood $p(y | x)$,
    $ p(x | y) = (p(y | x) p(x)) / (integral p(y | x') p(x') dif x') . $
  ]

  #alert-block(title: [Steps])[
    + Choose a prior,
    + observe data,
      - carefully,
      - and more than once,
    + compute the posterior.
  ]

  #tblock[A block without a title.]
]

#slide(title: [Blocks], subtitle: [containing a figure, side by side])[
  #example-block(title: [A figure])[
    #figure(
      rect(width: 4cm, height: 1.5cm, fill: tueai.lightblue),
      caption: [A rectangle in a block],
    )
  ]
][
  #theorem(name: [Pythagoras])[
    In a right triangle, $a^2 + b^2 = c^2$.
  ]
  #proof[
    By rearrangement.
  ]
  #lemma[A lemma.]
  #corollary[A corollary.]
]

#slide(title: [Tables])[
  #figure(
    table(
      columns: 4,
      align: (left, right, right, right),
      table.header[Method][Accuracy][Time (s)][Memory (GB)],
      [Baseline], [0.81], [12.0], [1.5],
      [Ours], [*0.93*], [14.2], [1.7],
      [Oracle], [0.99], [--], [--],
    ),
    caption: [Rules are yellow, as in the beamer theme],
  )

  #table(
    columns: (1fr, 1fr),
    stroke: none,
    table.hline(),
    [A table without default rules], [and two explicit ones],
    table.hline(),
  )
]

#slide(title: [Code, links and quotes])[
  Inline code such as `x = np.linspace(0, 1)` and a #link("https://tuebingen.ai")[link].

  ```python
  import jax.numpy as jnp
  from jax import grad

  def loss(w, x, y):
      """Squared error."""
      return jnp.sum((x @ w - y) ** 2)  # no regulariser

  g = grad(loss)
  ```

  #quote(block: true, attribution: [Valentin Braitenberg])[
    Get used to a way of thinking in which the hardware of the realization of
    an idea is much less important than the idea itself.
  ]
]

#slide(title: [Three columns])[
  First column with some text that wraps.
][
  - a
  - b
][
  $ sum_(i=1)^n i = (n (n + 1)) / 2 $
]

#dark-slide(title: [Dark content])[
  Text, #alert[alert], *bold*, _emphasis_, `code` and a #link("https://tuebingen.ai")[link].

  / Term: Description on a dark slide.

  #tblock(title: [Block])[Text in blocks stays dark.]

  #ribbon[A ribbon with #alert[alert] and a list:
    + one
    + two
  ]
]

#slide(title: [Formulas])[
  Inline $x_i + f(X)$, $a^2 + b^2 = c^2$, vectors $bold(v)$ and $vec(a, b)$, sets $RR^n$, text $"if" x > 0$ and functions $sin(x) + log n$.

  $ p(D | mu, k) = integral cal(N)(D; f(X), sigma^2 I) dot cal(G P)(f | mu, k) dif f = sum_(i=1)^n alpha_i e^(i pi) / sqrt(x y) $ <eq>

  #set math.equation(numbering: "(1)")
  $ nabla dot bold(E) = rho / epsilon_0 $

  #pause

  $ A x = lambda x pause quad => quad det(A - lambda I) = 0 $
]
