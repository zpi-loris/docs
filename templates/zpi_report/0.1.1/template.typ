#let orcid(id) = super(link(
  "https://orcid.org/" + id,
  box(
    height: 0pt,
    baseline: 0%,
    move(dy: -0.42em, circle(radius: 0.38em, fill: rgb("#A6CE39"), inset: 0pt)[
      #align(center + horizon)[#text(0.42em, fill: white, weight: 700)[iD]]
    ]),
  ),
))

#let zpi_report(
  title: "",
  acronym: "",
  authors: (),
  mentor: "",
  affiliation: none,
  abstract: none,
  project-logo: none,
  zpi-day-logo: "images/zpi-day-logo.png",
  edition: "2000",
  lang: "pl",
  body,
) = {
  let labels = if lang == "pl" {
    (
      authors: "Autorzy",
      mentor: "Opiekun",
      affiliation: "Afiliacja",
      abstract: "Streszczenie",
      figure: "Rysunek",
      table: "Tabela",
      figure-ref: "rys.",
      table-ref: "tab.",
      bibliography: "Literatura",
    )
  } else {
    (
      authors: "Authors",
      mentor: "Supervisor",
      affiliation: "Affiliation",
      abstract: "Abstract",
      figure: "Figure",
      table: "Table",
      figure-ref: "fig.",
      table-ref: "tab.",
      bibliography: "References",
    )
  }

  let author-name(a) = if type(a) == dictionary { a.name } else { a }
  let author-content(a) = if type(a) == dictionary {
    if "orcid" in a { [#a.name#orcid(a.orcid)] } else { a.name }
  } else { a }
  let as-image(x) = if type(x) == str { image(x, width: 2cm) } else { x }

  set document(author: authors.map(author-name), title: title)
  set page(
    paper: "a4",
    margin: (top: 61.34pt, left: 2.5cm, right: 2.5cm, bottom: 50.9pt),
    header-ascent: 17.74pt,
    header: block(
      width: 100%,
      stroke: (bottom: 1pt),
      inset: (bottom: 8.9pt),
      align(center)[ZPI #edition],
    ),
  )
  set text(font: "Fira Sans", weight: 300, size: 10pt, lang: lang, hyphenate: true)
  show strong: set text(weight: 700)
  set par(justify: true, leading: 0.506em, spacing: 0.506em, first-line-indent: (amount: 15pt, all: false))

  set math.equation(numbering: "(1)")
  show math.equation: set text(weight: 400)

  set heading(numbering: (..n) => if n.pos().len() <= 3 { numbering("1.1.1", ..n) })
  show heading.where(level: 1): it => block(
    width: 100%,
    above: 22.8pt,
    below: 11pt,
    sticky: true,
    stroke: (bottom: 0.4pt),
    inset: (bottom: 5.6pt),
    {
      set par(first-line-indent: 0pt, justify: false)
      set text(size: 14.4pt, weight: 700)
      if it.numbering != none [#counter(heading).display(it.numbering)#h(1em)]
      upper(it.body)
    },
  )
  show heading.where(level: 2): it => block(above: 19.5pt, below: 11.5pt, sticky: true, {
    set par(first-line-indent: 0pt, justify: false)
    set text(size: 12pt, weight: 700)
    if it.numbering != none [#counter(heading).display(it.numbering)#h(1em)]
    it.body
  })
  show heading.where(level: 3): it => block(above: 19.5pt, below: 11.5pt, sticky: true, {
    set par(first-line-indent: 0pt, justify: false)
    set text(size: 10pt, weight: 700)
    if it.numbering != none [#counter(heading).display(it.numbering)#h(1em)]
    it.body
  })

  // Run-in heading, equivalent of \paragraph
  show heading.where(level: 4): it => {
    block(above: 19pt, below: 0pt, height: 0pt)[]
    text(weight: 700, it.body)
    h(1em)
  }

  set list(indent: 17pt, body-indent: 5.1pt, spacing: 12.9pt, marker: [•])
  set enum(indent: 12pt, body-indent: 5pt, spacing: 12.9pt)
  show list: set block(above: 12.8pt, below: 12.8pt)
  show enum: set block(above: 12.8pt, below: 12.8pt)

  set footnote.entry(
    separator: line(length: 40%, stroke: 0.4pt),
    clearance: 6pt,
    gap: 4pt,
    indent: 0pt,
  )
  show footnote.entry: it => pad(bottom: 2.8pt, text(size: 8pt, it))

  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: image): set figure(supplement: labels.figure)
  show figure.where(kind: table): set figure(supplement: labels.table)
  set figure.caption(separator: [. ])
  show figure.caption: it => {
    set text(size: 9pt)
    context {
      strong[#it.supplement #it.counter.display(it.numbering)]
      it.separator
      it.body
    }
  }
  set figure(gap: 10pt)
  show figure.where(kind: table): set figure(gap: 12.4pt)
  show figure: set block(above: 15.2pt, below: 0pt, breakable: false)
  show figure: it => {
    it
    v(10pt)
  }

  show ref: it => {
    let el = it.element
    if el != none and el.func() == figure and it.supplement == auto {
      let sup = if el.kind == table { labels.table-ref } else { labels.figure-ref }
      link(el.location(), [#sup~#numbering(el.numbering, ..counter(figure.where(kind: el.kind)).at(el.location()))])
    } else { it }
  }

  // Booktabs-like tables with zebra striping
  set table(
    inset: (x, y) => (
      x: 6pt,
      top: if y == 0 { 7.2pt } else if y == 1 { 7.3pt } else { 4.33pt },
      bottom: if y == 0 { 6.35pt } else { 4.33pt },
    ),
    align: left,
    stroke: (x, y) => if y == 0 { (top: 0.8pt, bottom: 0.5pt) },
    fill: (x, y) => if y > 0 and calc.even(y) { luma(242) },
  )
  show table: it => {
    set par(justify: false)
    block(stroke: (bottom: 0.8pt), inset: (bottom: 2.07pt), it)
  }
  show table.cell.where(y: 0): set text(weight: 700)

  set bibliography(style: "plain.csl", title: labels.bibliography)
  show bibliography: set par(first-line-indent: 0pt, hanging-indent: 15.1pt, spacing: 13pt)
  show bibliography: it => {
    show link: set text(font: ("Latin Modern Mono", "Fira Mono", "DejaVu Sans Mono"))
    show underline: u => u.body
    it
  }

  // Title block
  block(width: 100%, above: 0pt, below: 0pt, {
    v(-2.3pt)
    align(center, grid(
      columns: (2cm, 11cm, 2cm),
      column-gutter: 12pt,
      align: center + horizon,
      as-image(project-logo),
      {
        set par(leading: 0.47em, spacing: 0pt, justify: false, first-line-indent: 0pt)
        set text(hyphenate: false)
        text(size: 24.88pt, weight: 700, acronym)
        v(9pt)
        text(size: 17.28pt, weight: 700, title)
      },
      as-image(zpi-day-logo),
    ))
    v(6.5pt)
    line(length: 100%, stroke: 0.4pt)
  })
  v(12.4pt)

  {
    set par(justify: false, first-line-indent: 0pt, leading: 0.447em, spacing: 0.447em + 6pt)
    set text(size: 12pt)
    [*#labels.authors*: #authors.map(a => box(author-content(a))).join([~• ])]
    parbreak()
    [*#labels.mentor:* #mentor]
    if affiliation != none {
      parbreak()
      [*#labels.affiliation:* #affiliation]
    }
  }
  v(0.7pt)
  line(length: 100%, stroke: 0.4pt)

  if abstract != none {
    v(7.1pt)
    {
      set text(size: 9pt)
      set par(leading: 0.53em, spacing: 0.53em)
      pad(x: 0.2cm, {
        align(center, strong(labels.abstract))
        v(11pt)
        set par(first-line-indent: (amount: 15pt, all: true))
        abstract
      })
    }
  }

  body
}
