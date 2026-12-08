# TeXstyle

Local Typst package for homework and other assays documents. As the name suggests, it applies $\text{LaTeX}$ like style, but with some more modern defaults. for a more direct approximation of $\text{LaTeX}$, use `#show: article` instead of `#show: style`. 

## Road Map
- [ ] add footer/header support and style 
- [ ] refine `maketitle` to better match `TeX` style. 

## Hebrew / Arabic compatibility 
The template uses the package [bidi-flow](https://typst.app/universe/package/bidi-flow/) that makes text align according to it's language, meaning that arabic and hebrew are aligned RTL. to cancel this behaviour-simply use `#set text(dir: ltr)` or `rtl`. 

Additionaly, since the typst web-app uses $\text{New Computer Modern}$ font, the template expliclty sets a more decent hebrew font then the one that comes with NewComputerModern. 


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
- `md`, `cmarker`

## Markdown

`md` wraps [cmarker](https://typst.app/universe/package/cmarker) (v0.1.8, the latest that runs on Typst 0.14). It has LaTeX math via mitex and headings that nest automatically.

```typst
#import "@local/TeXstyle:0.1.0": *

// Once per document, so image paths in the Markdown resolve next to *your* file:
#let md = md.with(image: (p, ..a) => image(p, ..a))

= Chapter
#md(read("notes.md"))          // `#` -> `==` because we're inside `=`
#md("Inline *markdown* and $\alpha^2$")
#md(```md
## from a raw block
```)

#let (meta, body) = md(read("post.md"), with-metadata: true, metadata-block: "frontmatter-yaml")
```

- `h1-level: auto` (default) puts Markdown `#` one level below the last heading before the call (headings from earlier `md` calls are ignored). Pass an integer to fix it.
- Front matter: with `with-metadata: false` (default) a leading YAML block is stripped, so it never shows in the output. With `with-metadata: true`, `metadata-block` defaults to `"frontmatter-yaml"`.
- `title: false` drops a leading `# Title` and everything up to the next heading (byline, `---`), when the title is set in Typst.
- `rules: false` drops thematic breaks (`---`, `***`, `___`).
- `math: mitex` (default). Pass `none` to keep `$...$` as plain text.
- Any other `cmarker.render` / `render-with-metadata` argument is passed through (`html`, `scope`, `label-prefix`, `smart-punctuation`, ...).
- Why the `image` line: Typst 0.14 resolves image paths relative to the file that *calls* `image`, so a package can't do it for you. Use a named first parameter (`p`), not just `..a`.
