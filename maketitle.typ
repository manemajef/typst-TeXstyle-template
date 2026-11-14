
#import "@preview/datify:1.0.1": *
#import "@preview/bidi-flow:0.1.1": *

#let _resolve-date = (date, pattern: auto) => context {
  if type(date) == none { return none }
  let english-pattern = "MMMM d, yyyy"
  let other-pattern = "d MMMM, yyyy"
  let d = date
  block(width: 100%, above: 1em, {
    set text(size: 1.1em)
    if type(date) != date and date != "today" { return date }
    if type(date) == auto or date == "today" { d = datetime.today() }
    let p = pattern
    if p == auto {
      if text.lang == "en" { p = english-pattern } else { p = other-pattern }
    }
    custom-date-format(d, pattern: p, lang: text.lang)
  })
}


#let _resolve-authors = authors => {
  set text(size: 1.1em)
  if authors == none { return none }
  block(width: 100%, {
    if type(authors) == array {
      let rows = authors.chunks(3)
      let grids = rows.map(r => {
        grid(
          columns: range(r.len()).map(_ => 1fr), ..r.map(c => { c })
        )
      })
      grids.join()
    } else { authors }
  })
}


#let maketitle = (author: none, date: none, date-pattern: auto, it) => {
  set align(center)
  v(.5em)
  // show title: set text(size: 1.2em, weight: "regular")
  // block(title(it))
  block(text(weight: 400, 20pt, it))
  v(1.5em, weak: true)

  // text(size: 2em, it)

  _resolve-authors(author)
  v(1.2em, weak: true)
  _resolve-date(date)
  v(2em)
}
