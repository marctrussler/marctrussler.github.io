#set text(font: "IBM Plex Sans", size: 10pt, fill: rgb("#1A1A1A"))
#set par(leading: 0.55em, justify: false)
#show heading.where(level: 1): it => block(above: 1.2em, below: 0.6em, width: 100%)[
  #line(length: 100%, stroke: 0.6pt + rgb("#1A1A1A"))
  #v(-0.3em)
  #text(font: "IBM Plex Mono", size: 9pt, weight: "medium", tracking: 0.08em, fill: rgb("#6B6B66"), upper(it.body))
]
#show heading.where(level: 2): it => block(above: 0.9em, below: 0.4em, text(size: 10.5pt, weight: "bold", it.body))
#show link: set text(fill: rgb("#1F5F8B"))
#set list(indent: 0.4em, body-indent: 0.5em, spacing: 0.45em)
#show heading: set text(font: "IBM Plex Sans")
#show heading.where(level: 2): set text(weight: "bold", size: 10.5pt)
#show heading.where(level: 2): set block(above: 1em, below: 0.5em)
