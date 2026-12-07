// Shared layout for resume-backend.typ and resume-system-programmer.typ.
// Usage: #import "resume-layout.typ": *  then  #show: resume.with(title: "...")
#import "resume-icon-in-use.typ": icon

#let resume(title: "Karim Taha — Resume", body) = {
  set document(title: title, author: "Karim Taha")
  set page(paper: "us-letter", margin: (x: 0.45in, y: 0.35in), numbering: none)
  set text(
    font: "New Computer Modern",
    size: 10pt,
    lang: "en",
    hyphenate: false,
    top-edge: 0.7em,
    bottom-edge: -0.2em,
  )
  set par(justify: false, leading: 3pt, spacing: 0pt)
  set list(indent: 10pt, body-indent: 5pt, spacing: 3pt, marker: [•])
  body
}

// Sections may span pages; individual entries below stay together.
#let section(title, body) = block(
  width: 100%,
  breakable: true,
  above: 12pt,
  below: 0pt,
)[
  #text(size: 12pt, weight: "bold", title)
  #v(2pt)
  #line(length: 100%, stroke: 0.5pt)
  #v(6pt)
  #body
]

#let entry(
  title,
  date,
  organization: none,
  impact: none,
  url: none,
  project: false,
  body,
) = block(
  width: 100%,
  breakable: false,
  above: 0pt,
  below: 8pt,
)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 8pt,
    align: (left, right),
    text(size: 11.5pt, weight: "bold")[
      #if url == none { title } else {
        link(url)[#if project { underline(title) } else { title } #icon(
            "external",
            size: 8pt,
          )]
      }
    ],
    strong(date),
  )
  #if organization != none {
    v(2pt)
    organization
  }
  // Optional italic line above the bullets: what the role added for users.
  #if impact != none {
    v(2pt)
    emph(impact)
  }
  #v(4pt)
  #body
]

#let contact(kind, url, label) = link(url)[#icon(kind) #underline(label)]
