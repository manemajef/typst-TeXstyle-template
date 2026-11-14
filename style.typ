#import "constructors.typ": *
#import "@preview/bidi-flow:0.1.1": *
#import "@preview/mitex:0.2.7": *
#import "@preview/pillar:0.3.3" 


#let smartbreak = (thresh: 30%, it) => {
  // a util function to avoid breaking to new page after heading
  block(breakable: false, height: thresh)
  v(-thresh, weak: true)
  it
}

#let addline = it => {
  grid(
    columns: (auto, 1fr),
    column-gutter: 1em,
    it, pad(top: 50%, line(length: 100%, stroke: .5pt)),
  )
}



#let _INDENT = 1.2em
#let _LI_INDENT = 1em
#let _PAR_SPACING = 1.5em
#let _LEADING = .5em
#let _FONTSIZE = 11pt

#let style = body => {
  // Generic style providing LaTex Defaults but without heading-numberings and smaller margins. 
  // use the `article` for full copy. 

  
  // add ```math ``` support for latex syntax math
  show raw.where(lang: "math"): body => mitex(body)
  show raw.where(lang: "math"): set text(size: 1.2em)
  
  // microtype, reduce hypehnation cost to match LaTeX style 
  set text(costs: (hyphenation: 50%))
  set par(
    justify: true,
    leading: _LEADING, 
    justification-limits: (
      spacing: (
        min: 47%,  
        max: 150%
      )
    )
  )
  
  // Use NewComputerModern Font.
  // Overide it's build-in Hebrew font with standart 'David CLM; / fallback to 'Libertinus'
   let fonts = (
       ..("David CLM", "Libertinus Math") 
       .map(f => (name: f, covers: regex("\p{Hebrew}"))
       ),
    "New Computer Modern",
  )
  set text(font: fonts, size: _FONTSIZE)
  show raw: set text(font: "New Computer Modern Mono")
  
  // style headings, Lists, and Tables like LaTeX 
  show heading: set block(above: 1.4em, below: 1em)
  show heading.where(level: 1): it => smartbreak(thresh: 20%, it)
  show heading.where(level: 2): it => smartbreak(thresh: 10%, it)
  show title: it => block(below: 3em, width: 100%, {
    set text(weight: "regular")
    set align(center)
    it.body
  })
  
  set list(indent: _LI_INDENT, tight: false)
  set enum(indent: _LI_INDENT, tight: false)
  
  set table(stroke: (x,y) => if y == 1 {(top: .5pt)})
  show math.equation: set block(above: 1.25em, below: 1.25em)
  
  // allow to conditinonaly number equations
  set math.equation(numbering: "(1)")
  show math.equation: it => {
    if it.block and not it.has("label") [
      #counter(math.equation).update(v => v - 1)
      #math.equation(it.body, block: true, numbering: none)#label("___NOLABEL")
    ] else {
      it
    }
  }
  
  // built-in BIDI support 
  show: bidi-flow
  body
}

#let article = (first-line-indent: 1.8em, heading-numbering: "1.1 ", body) => {
  show: style
  set par(first-line-indent: first-line-indent, spacing: .55em)
  set heading(numbering: heading-numbering)
  set page(margin: 1.5in)
  set list(indent: 1.5em)
  set enum(indent: 1.5em)
  show list: set block(above: 1.5em)
  show enum: set block(above: 1.5em)
  body
}
