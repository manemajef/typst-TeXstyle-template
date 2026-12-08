#let ENUM_PAR_SPACE = 1.3em
#let ENUM_INDENT = 0em



// provide usefull enums
#let hnum = (..body) => {
  set text(lang: "he")
  set par(spacing: ENUM_PAR_SPACE)
  enum(numbering: "א. ", indent: ENUM_INDENT, ..body.pos())
}
#let anum = (..body, spacing: ENUM_PAR_SPACE) => {
  set par(spacing: spacing)
  enum(numbering: "a. ", indent: ENUM_INDENT, ..body.pos())
}

#let inum = (..body) => {
  set par(spacing: ENUM_PAR_SPACE)
  enum(numbering: "(i) ", indent: ENUM_INDENT, ..body.pos())
}


// TABLE stuff=============================
// TABLE stuff=============================
// TABLE stuff=============================

#let toprule = () => table.hline(stroke: .8pt)
#let midrule = () => table.hline(stroke: .5pt)
#let hline = () => midrule()
#let bottomrule = () => table.hline(stroke: .8pt)


// Internal strokes only (both rows and columns)

#let grid-table(..args) = table(
  stroke: (x, y) => (
    left: if x > 0 { 0.5pt } else { none },
    top: if y > 0 { 0.5pt } else { none },
    right: none,
    bottom: none,
  ),
  ..args,
)


// Internal row strokes only (horizontal lines between rows)
#let rows-table(..args) = table(
  stroke: (x, y) => (
    top: if y > 0 { 0.5pt } else { none },
    rest: none,
  ),
  ..args,
)

// Internal column strokes only (vertical lines between columns)
#let cols-table(..args) = table(
  stroke: (x, y) => (
    left: if x > 0 { 0.5pt } else { none },
    rest: none,
  ),
  ..args,
)


#let cable(frame: true, header: true, center: true, ..args) = {
  set align(if center { std.center } else { start })
  block(
    stroke: if frame { (top: .75pt, bottom: .75pt) } else { none },
    above: 2em,
    below: 2em,

    outset: 0pt,
  )[
    #set table(
      stroke: (x, y) => if header and y == 1 {
        (top: 0.5pt)
      } else {
        none
      },
    )
    #table(..args)
  ]
}





#let callout = (label: none, body) => block(
  stroke: .5pt + black,
  {
    let use-label = label != none
    if use-label {
      place(top + start, dx: .8em, dy: -.5em + 1pt, block(
        inset: (left: .25em, right: .25em),
        fill: white,
        strong(label),
      ))
    }
    block(inset: .5em, width: 100%, body)
  },
)


