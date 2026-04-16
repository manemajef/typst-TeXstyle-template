# TeXstyle

Local Typst package for homework and other assays documents. As the name suggests, it applies $\text{LaTeX}$ like style, but with some more modern defaults. for a more direct approximation of $\text{LaTeX}$, use `#show: article` instead of `#show: style`. 

## Hebrew / Arabic compatibility 
The template uses the package [bidi-flow](https://typst.app/universe/package/bidi-flow/) that makes text align according to it's language, meaning that arabic and hebrew are aligned RTL. to cancel this behaviour-simply use `#set text(dir: ltr)` or `rtl`. 

Additionaly, since the typst web-app uses $\text{New Computer Modern}$ font, the template expliclty sets a more decent hebrew font then the one that comes with NewComputerModern. 
## Current scope
This is intended to be installed only as a local Typst package on this machine.

## Install

Copy this directory to:

`~/.local/share/typst/packages/local/TeXstyle/0.1.0`

## Use

```typst
#import "@local/TeXstyle:0.1.0": article, style, maketitle

#show: article
#maketitle(
  author: "Your Name",
  date: "today",
)[Assignment Title]

= Question 1
#lorem(20)
```

## Exports

- `style`
- `article`
- `maketitle`
- `cable`
- `toprule`
- `midrule`
- `bottomrule`
- `addline`
- `smartbreak`
