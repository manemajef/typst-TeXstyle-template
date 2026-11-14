#import "../lib.typ": *
#show: style
// #maketitle(date: "today")[Title]
#title[Title]
#set heading(numbering: "1.1 ")

= Heading one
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


#lorem(40)

= New Page
= חלק בעברית


חלק גדול ממה שאנחנו מנסים לבנות פה, זה *בעיה* אמיתית. $x$ וכו. נקח את xyz או



