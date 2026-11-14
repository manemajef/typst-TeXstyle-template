// #import "../style.typ": *
#import "@preview/mitex:0.2.6": *
#import "/lib.typ": *

#show: article
#maketitle(date: "today", author: "Some Author")[Title]
#set text(costs: (hyphenation: 50%))
#set par(
  justify: true,
  justification-limits: (
    spacing: (
      min: 47%,  
      max: 150%
    )
  )
)


= Heading
#lorem(16)

#lorem(29)

$
  e^1 approx T_0(x)
$

#lorem(20)
= One thing
#lorem(28)
== One point one
#lorem(60)
$
  f(x) = sum_i^oo 1/n_i
$

numbered:
$
  g(x) = integral_0^1 f(x) " "d\x
$<eq1>

The second equation is numbered and therefore can be referenced. @eq1 