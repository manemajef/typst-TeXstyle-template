// Markdown support via cmarker.
//
// cmarker 0.1.8 is the latest release that runs on Typst 0.14.
// (0.1.9+ require Typst 0.15.)
#import "@preview/cmarker:0.1.8"
#import "@preview/mitex:0.2.7": mitex

// A leading `---` ... `---` YAML block.
#let _frontmatter-re = regex("\\A\\s*---[ \\t]*\\r?\\n(?s:.*?)\\r?\\n---[ \\t]*(?:\\r?\\n|\\z)")
#let _strip-frontmatter(s) = s.replace(_frontmatter-re, "", count: 1)

// Drop a leading H1 and what follows it, up to the next heading.
#let _strip-title(s) = {
  let s = s.trim(at: start)
  if s.match(regex("\\A#[ \\t]")) == none { return s }
  let nl = s.position("\n")
  if nl == none { return "" }
  let rest = s.slice(nl + 1)
  let m = rest.match(regex("(?m)^#{1,6}[ \\t]"))
  if m == none { "" } else { rest.slice(m.start) }
}

// Thematic breaks: 3+ of the same `-`, `*` or `_`, optionally spaced.
#let _strip-rules(s) = s.replace(
  regex("(?m)^[ \\t]{0,3}(?:(?:-[ \\t]*){3,}|(?:\\*[ \\t]*){3,}|(?:_[ \\t]*){3,})\\r?$"),
  "",
)

/// Render Markdown (a string, a raw block, or bytes) as Typst content.
///
/// - source: `read("file.md")`, a string, or a ```` ```md ...``` ```` raw block.
/// - image: callback used for `![alt](path)` / `<img>`. Typst 0.14 resolves
///   image paths relative to the file where `image(...)` is *called*, so to
///   resolve paths next to your document the closure must be written in your
///   file:  `md(read("a.md"), image: (p, ..a) => image(p, ..a))`
///   (or once: `#let md = md.with(image: (p, ..a) => image(p, ..a))`).
///   `auto` calls `image` from this package: fine when the package is imported
///   by relative path (paths then resolve from the project root), but
///   relative paths won't resolve under `@local/...`.
/// - h1-level: level Markdown `#` maps to. `auto` nests under the current
///   section: inside a `==` section, `#` becomes `===`.
/// - math: LaTeX math callback; defaults to mitex. `none` keeps `$...$` as text.
/// - with-metadata: use `render-with-metadata` and return `(meta, body)`.
///   Reads YAML front matter by default (`metadata-block: "frontmatter-yaml"`).
///   When false, a leading YAML front matter block is stripped, so it never
///   shows up in the output.
/// - title: `false` drops a leading `# Title` line and everything after it up
///   to the next heading (byline, `---`), for when the title is set in Typst.
/// - rules: `false` drops thematic breaks (`---`, `***`, `___` lines). Note: a
///   `---` right under a text line is a setext heading in Markdown and is
///   dropped too.
/// - ..args: any other `cmarker.render` / `render-with-metadata` argument
///   (`smart-punctuation`, `html`, `label-prefix`, `heading-labels`,
///   `scope`, `metadata-block`, `show-source`, ...).
#let md(
  source,
  image: auto,
  h1-level: auto,
  math: mitex,
  with-metadata: false,
  title: true,
  rules: true,
  scope: (:),
  ..args,
) = {
  if type(source) == bytes { source = str(source) }
  if type(source) == content and source.func() == raw { source = source.text }

  if not with-metadata {
    source = _strip-frontmatter(source)
  }
  if not title { source = _strip-title(_strip-frontmatter(source)) }
  if not rules { source = _strip-rules(source) }
  if with-metadata and "metadata-block" not in args.named() {
    args = arguments(..args, metadata-block: "frontmatter-yaml")
  }

  // The user's closure goes into the scope untouched: re-wrapping it here
  // would make the path resolve relative to this package.
  let img = if image == auto { (src, ..a) => std.image(src, ..a) } else { image }
  let scope = (image: img) + scope

  let go(level) = {
    let opts = (h1-level: level, math: math, scope: scope) + args.named()
    if with-metadata {
      cmarker.render-with-metadata(source, ..opts)
    } else {
      cmarker.render(source, ..opts)
    }
  }

  if h1-level != auto { return go(h1-level) }

  // Auto level: one below the last heading before this call, ignoring
  // headings produced by earlier `md` calls (delimited by marker labels).
  let body = {
    [#metadata(none)<texstyle-md-begin>]
    context {
      let begins = query(selector(<texstyle-md-begin>).before(here()))
      let ends = query(selector(<texstyle-md-end>).before(here()))
      let inside-md = ()
      for (b, e) in begins.zip(ends) {
        inside-md += query(selector(heading).after(b.location()).before(e.location()))
          .map(h => h.location())
      }
      let prev = query(selector(heading).before(here()))
        .filter(h => h.location() not in inside-md)
      let level = if prev.len() == 0 { 1 } else { prev.last().level + 1 }
      if with-metadata { go(level).at(1) } else { go(level) }
    }
    [#metadata(none)<texstyle-md-end>]
  }

  // Metadata doesn't depend on heading level, so it can be read outside
  // `context` and returned as a plain value next to the body.
  if with-metadata { (go(1).at(0), body) } else { body }
}
