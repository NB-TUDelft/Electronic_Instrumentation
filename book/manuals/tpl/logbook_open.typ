// Open-ended scaffolding for NB2420 log book entries.
//
// Unlike logbook_common.typ, this template keeps only titles and empty fields:
// no guiding questions in Preparation or Reflection, no prompts, and no task
// notes. Students decide on their own what notes, tables, calculations,
// sketches, and conclusions to record in each space.

#import "/_typst_lib/capture_field.typ": capture_field, checkbox_field, text_field, textarea_field

// capture_field's text_field sizes its widget with measure(), which cannot
// resolve a relative width, so a "width: 100%" box yields a 20pt interactive
// area inside a full width outline. fill_cell routes through layout(), which
// sees the real container width. Never size a field with a percentage.
#let line_field(name, height: 16pt) = capture_field(
  field_name: name,
  field_type: "text",
  fill_cell: true,
  min_height: height,
)[
  #box(width: 100%, height: height, stroke: 0.5pt + gray, fill: rgb("#f7f9fb"), inset: 2pt)
]

#let area(name, height: 80pt) = textarea_field(name, height: height)
#let check(name) = checkbox_field(name)

#let rule = line(length: 100%, stroke: 0.6pt + rgb("#333333"))

#let band(title) = block(
  width: 100%,
  fill: rgb("#e8eef4"),
  inset: (x: 6pt, y: 4pt),
  radius: 2pt,
  above: 0pt,
  below: 0pt,
  text(weight: "bold", size: 10.5pt, title),
)

// Each section emits a hidden, bookmarked heading so the PDF outline lists the
// sections with their page. The logbook editor reads that outline to tag
// inserted images and added pages.
#let section(title) = {
  v(6pt)
  place(hide(heading(level: 1, outlined: true, bookmarked: true, title)))
  band(title)
  v(4pt)
}

// A sub-heading inside a section. Renders a bold title and adds a level-2 PDF
// bookmark under its section for the logbook editor.
#let subsection(title) = {
  place(hide(heading(level: 2, outlined: true, bookmarked: true, title)))
  [*#title*]
}

// Reserved image slot for the logbook editor. It is a named text field
// `img_<name>` sized to the box, so the editor can read its position from the
// PDF widget and place a chosen image there. The height is fixed, so the text
// below never reflows when an image is added.
#let image_slot(name, height: 150pt) = capture_field(
  field_name: "img_" + name,
  field_type: "text",
  fill_cell: true,
  min_height: height,
)[
  #box(width: 100%, height: height, stroke: 0.5pt + gray, fill: rgb("#f7f9fb"), inset: 2pt)
]

// A sketch or figure area: an image slot where students can insert a plot,
// screenshot, or photo, or draw directly with the editor's Draw tool.
#let sketchbox(name, height: 150pt) = block(
  breakable: false,
  width: 100%,
  image_slot(name, height: height),
)

// A top-level section paired with a single open text area.
#let open_section(title, name, height: 140pt) = block(breakable: false, width: 100%)[
  #section(title)
  #area(name, height: height)
]

// A subsection title paired with an open text area, kept together on one page.
#let topic(title, name, height: 110pt) = block(
  breakable: false,
  width: 100%,
  above: 6pt,
  below: 4pt,
)[
  #subsection(title)
  #v(3pt)
  #area(name, height: height)
]

// A subsection title paired with an empty image or sketch box.
#let open_figure(title, name, height: 160pt) = block(
  breakable: false,
  width: 100%,
  above: 6pt,
  below: 4pt,
)[
  #subsection(title)
  #v(3pt)
  #sketchbox(name, height: height)
]

// Two empty image or sketch boxes side by side.
#let figure_pair(left_title, left_name, right_title, right_name, height: 190pt) = block(
  breakable: false,
  width: 100%,
  above: 4pt,
  below: 4pt,
)[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 8pt,
    [
      #subsection(left_title)
      #v(3pt)
      #sketchbox(left_name, height: height)
    ],
    [
      #subsection(right_title)
      #v(3pt)
      #sketchbox(right_name, height: height)
    ],
  )
]

// ----------------------------------------------------------- open Preparation
#let preparation(height: 150pt) = open_section("PREPARATION", "preparation", height: height)

// ----------------------------------------------------------------- page frame
#let logbook(
  title: "",
  subtitle: "",
  prep_height: 150pt,
  include_preparation: true,
  body,
) = {
  set document(title: title)
  set page(paper: "a4", margin: (x: 14mm, y: 12mm), numbering: "1 / 1")
  set text(font: ("Libertinus Serif", "DejaVu Serif"), size: 9.5pt)
  set par(spacing: 4pt)
  set table(stroke: 0.4pt + rgb("#888888"), inset: 4pt)

  grid(
    columns: (1fr, auto),
    align: (left + horizon, right + horizon),
    [
      #text(size: 13pt, weight: "bold")[#title] \
      #text(size: 10pt)[#subtitle]
    ],
    text(
      font: ("Maple Mono", "DejaVu Sans Mono"),
      style: "italic",
      size: 8pt,
      fill: rgb("#555555"),
      [Hand in via BrightSpace],
    ),
  )
  v(2pt)
  rule
  v(4pt)

  grid(
    columns: (auto, 1fr, auto, 1fr),
    column-gutter: 6pt,
    row-gutter: 5pt,
    align: horizon,
    [Name(s):], line_field("name", height: 15pt), [Partner:], line_field("partner", height: 15pt),
    [Date:], line_field("date", height: 15pt), [Group:], line_field("group", height: 15pt),
  )
  if include_preparation {
    preparation(height: prep_height)
  }
  body
}

// --------------------------------------------------------------- open closing
#let closing(
  reflect_height: 150pt,
  include_reflection: true,
) = block(breakable: false, width: 100%)[
  #if include_reflection [
    #section("REFLECTION")
    #area("reflection", height: reflect_height)
  ]

  #v(5pt)
  #rule
  #v(3pt)
  #grid(
    columns: (auto, 1fr, auto, 1fr),
    column-gutter: 6pt,
    align: horizon,
    [#text(size: 8pt)[TA check-off:]],
    line_field("ta_sign", height: 14pt),
    [#text(size: 8pt)[Date:]],
    line_field("ta_date", height: 14pt),
  )
]
