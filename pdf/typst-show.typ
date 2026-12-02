// typst-show.typ: the PDF's look. Replaces the page design of Quarto's
// default Typst book template (orange-book).
//
// Quarto fills in the template variables from _quarto.yml. Text on the cover that
// isn't in _quarto.yml is set in the "Cover text" section below.

// ---- Cover text -------------------------------------------------------

#let cover-kicker = [User guide]
#let cover-subtitle = [Send messages over LoRa radios with the MeshCore app]
// The last published date. Shown on the cover and on the right side of
// every footer.
#let cover-date = [December 2026]
#let cover-scope = [Covers the MeshCore app through version 1.51.1]
#let cover-notice = [Not an official MeshCore project.]

// ---- Colors and type ---------------------------------------------------

#let accent = rgb("#1d5c8a")
#let ink = rgb("#1f2328")
#let muted = rgb("#5f6b76")
#let rule-color = rgb("#d0d7de")

#set text(font: "Source Sans 3", size: 10.5pt, fill: ink, lang: "en")
#set par(first-line-indent: 0pt, spacing: 0.9em, leading: 0.62em, justify: false)
#set heading(numbering: none)
#show link: set text(fill: accent)
// Captions show only their text, with no "Figure 1:" label.
#show figure.caption: it => text(size: 9.5pt, fill: muted, it.body)

// ---- Labeled blocks -----------------------------------------------------

// Before you begin, Result, Note, and Warning. The layout filter wraps each
// block in labeled-block. No background fill, to save ink when printed:
// just a colored rule down the left side and a colored label.
#let block-colors = (
  prereq: accent,
  result: rgb("#2e7d32"),
  note: rgb("#2a8fb8"),
  warning: rgb("#b26a00"),
)

#let labeled-block(kind, label, body) = {
  let color = block-colors.at(kind, default: muted)
  block(
    width: 100%,
    stroke: (left: 2pt + color),
    inset: (left: 10pt, top: 3pt, bottom: 3pt),
    above: 1.1em,
    below: 1.2em,
  )[
    #text(weight: "bold", fill: color, label)
    #v(-0.4em)
    #body
  ]
}

// ---- Parts and chapters ------------------------------------------------

// Heading levels, which also set the PDF bookmark levels:
//   level 1: parts (sections such as Get started)
//   level 2: chapters (pages such as Flash your radio)
//   level 3 and 4: ## and ### headings on a page
// Quarto writes a chapter's title as a level-1 heading and its ## headings
// as level 2, so every heading is moved down one level. Parts set their
// level directly, so they stay at level 1. Quarto also sets the level of a
// part file's own ## headings directly, so the offset doesn't move them;
// filters/layout.lua moves them to level 3 (see part_headings there).
// They appear in the bookmarks under the part, before its chapters.
#set heading(offset: 1)

// Quarto's book filter turns each part file's title into #part[...].
// A part is a level-1 heading with the supplement "Part", so the table of
// contents and the running header can tell parts from chapters.
#let part(title) = heading(level: 1, supplement: [Part], title)
#let chapter(title) = heading(level: 2, title)
#let appendices(title, ..args, body) = body

#let is-part(h) = h.supplement == [Part]

// Part title page.
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  v(1.6in)
  block(text(size: 30pt, weight: "bold", fill: accent, it.body))
  v(2pt)
  line(length: 100%, stroke: 1.5pt + accent)
  v(20pt)
}
// Chapter title. Also used for the Contents title.
#show heading.where(level: 2): it => {
  pagebreak(weak: true)
  v(0.3in)
  block(text(size: 22pt, weight: "bold", it.body))
  v(2pt)
  line(length: 100%, stroke: 0.75pt + rule-color)
  v(14pt)
}
// ## heading on a page.
#show heading.where(level: 3): it => {
  v(14pt, weak: true)
  block(sticky: true, text(size: 14pt, weight: "semibold", it.body))
  v(4pt)
}
// ### heading on a page.
#show heading.where(level: 4): it => {
  v(10pt, weak: true)
  block(sticky: true, text(size: 11.5pt, weight: "semibold", it.body))
  v(2pt)
}

// ---- Cover -------------------------------------------------------------

// A small mesh of nodes and links, drawn in the accent color.
#let mesh-art = {
  let nodes = ((0, 40), (70, 0), (150, 30), (60, 95), (165, 115), (105, 160), (20, 150))
  let links = ((0, 1), (1, 2), (0, 3), (1, 3), (2, 4), (3, 4), (3, 5), (4, 5), (3, 6), (5, 6))
  box(width: 180pt, height: 175pt, {
    for (a, b) in links {
      let (x1, y1) = nodes.at(a)
      let (x2, y2) = nodes.at(b)
      place(line(start: (x1 * 1pt + 6pt, y1 * 1pt + 6pt), end: (x2 * 1pt + 6pt, y2 * 1pt + 6pt), stroke: 1.2pt + accent.lighten(55%)))
    }
    for (i, (x, y)) in nodes.enumerate() {
      let r = if i == 3 { 8pt } else { 6pt }
      let fill = if i == 3 { accent } else { white }
      place(dx: x * 1pt + 6pt - r, dy: y * 1pt + 6pt - r, circle(radius: r, fill: fill, stroke: 1.8pt + accent))
    }
  })
}

#page(margin: (x: 1in, top: 1in, bottom: 0.9in), numbering: none, header: none, footer: none)[
  #align(right, mesh-art)
  #v(1fr)
  #text(size: 11pt, weight: "semibold", fill: accent, tracking: 0.12em, upper(cover-kicker))
  #v(6pt)
  #text(size: 40pt, weight: "bold", [$title$])
  #v(2pt)
  #text(size: 15pt, fill: muted, cover-subtitle)
  #v(16pt)
  #line(length: 2.2in, stroke: 3pt + accent)
  #v(1.2in)
$if(by-author)$
  #text(size: 12pt, weight: "semibold", [$for(by-author)$$it.name.literal$$sep$, $endfor$])
$endif$
  #v(4pt)
  #text(size: 10.5pt, fill: muted)[#cover-date \ #cover-scope]
  #v(0.5in)
  #text(size: 9pt, fill: muted, cover-notice)
]

// ---- Pages -------------------------------------------------------------

#set page(
  paper: $if(papersize)$"$papersize$"$else$"us-letter"$endif$,
  margin: (x: 1in, top: 1in, bottom: 0.9in),
  header: context {
    // No header on a page where a part or chapter starts.
    let here-page = here().page()
    let starts = query(heading).filter(h => h.level <= 2 and h.location().page() == here-page)
    if starts.len() > 0 { return }
    let before = query(heading.where(level: 2).before(here()))
    if before.len() == 0 { return }
    set text(size: 9pt, fill: muted)
    align(right, before.last().body)
    v(-6pt)
    line(length: 100%, stroke: 0.5pt + rule-color)
  },
  footer: context {
    set text(size: 9pt, fill: muted)
    line(length: 100%, stroke: 0.5pt + rule-color)
    v(-4pt)
    grid(
      columns: (1fr, auto, 1fr),
      align(left, [$title$]),
      align(center, counter(page).display("1")),
      align(right, cover-date),
    )
  },
)
#counter(page).update(1)

// ---- Contents ----------------------------------------------------------

// Parts and chapters only. Sections inside chapters aren't listed.
#show outline.entry: it => {
  if it.level == 1 {
    v(10pt, weak: true)
    text(weight: "bold", fill: accent, it)
  } else {
    pad(left: 1.2em, it)
  }
}
#outline(title: [Contents], depth: 2, indent: 0pt)
