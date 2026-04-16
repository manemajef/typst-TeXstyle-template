# TeXstyle

Local Typst package for homework documents.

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
