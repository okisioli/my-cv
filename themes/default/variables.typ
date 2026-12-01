
#import "palettes/light.typ"
#import "palettes/dark.typ"
#import "palettes/print.typ" as print-palette

// Select the visual treatment without changing the order or layout of the résumé.
#let mode = sys.inputs.at("mode", default: "light")
#let dark-mode = mode == "dark"
#let print-mode = mode == "print"
#let palette = if print-mode { print-palette } else if dark-mode { dark } else { light }

// Extra breathing room at the top of every page (independent of section padding).
#let page-top-padding = 0.5cm

// Retain the section insets horizontally and tighten vertical spacing on paper.
#let section-padding = (
  top: if print-mode { 0.5cm } else { 0.65cm },
  bottom: if print-mode { 0.55cm } else { 0.75cm },
  left: 1.5cm, right: 1.5cm
)

#let heading-padding = (
  left: 1.5cm, right: 1.5cm,
  top: 1cm, bottom: 0cm
)

#let accent-color = palette.accent
// Marker text for the two skills lists only. Replace "//" with "#", etc.
#let skills-list-marker = "#"
// Marker text for achievement lists. Change independently of the skills marker.
#let achievement-list-marker = "//"
// Shared by skills and achievement lists. Negative values move lists left.
#let skills-list-left-margin = -1.9em
// Leave all section backgrounds unpainted for print.
#let section-color = if print-mode { none } else { palette.background }
#let alternate-section-color = if print-mode {
  none
} else if dark-mode {
  section-color.lighten(5.9%)
} else {
  section-color.darken(5.9%)
}
// Approximately 1px, at 25% opacity to keep the section boundaries subtle.
// Use a thin, solid rule for print and a subtle color boundary on screen.
#let section-border-color = if print-mode { black } else if dark-mode {
  alternate-section-color.lighten(20%)
} else {
  alternate-section-color.darken(20%)
}
#let section-border = if print-mode { 0.5pt + black } else {
  0.75pt + section-border-color.transparentize(75%)
}

#let page-paper = "a4"
#let cv-text = (font: "Bahnschrift", spacing: 0.35em, fill: palette.body-text)
#let section-title-text = (size: 1.8em, fill: accent-color)
#let experience-heading-inset = (top: 1.6em, bottom: 0.5em)
#let project-title-inset = (top: 0em)
#let skills-grid-gutter = 1.2cm
#let footer-grid-column-gutter = 1em
#let footer-contact-style = (inset: (top: 1.5em), text-size: 2em)

#let company-heading-style = (
  below: 1.25em,
  marker: text(fill: accent-color)[█],
)
#let project-separator-spacing = (above: 0.65em, below: 1.5em)
#let tip-style = (
  fill: if print-mode { none } else { rgb("#eef6ff") },
  inset: 0.8em,
  radius: 4pt,
  stroke: if print-mode { section-border } else { rgb("#b6d4fe") },
)
#let header-style = (
  // Extend the background into the top margin while keeping the content inset.
  outset: (top: page-top-padding),
  below: 1em,
  inset: (top: 0.5cm, bottom: if print-mode { 0.45cm } else { 0.95cm }, left: 1.5cm, right: 1.5cm),
  fill: if print-mode { none } else if dark-mode { accent-color.darken(65%) } else { accent-color },
)
#let header-text-color = if print-mode { black } else { rgb("#f0f0f0") }
#let section-block-style = (width: 100%, above: 0em, below: 0em, inset: section-padding)
#let experience-entry-inset = (top: 0.2em, bottom: 0.5em, left: 0em, right: 0em)

#let project-intro-spacing = 1.75em
#let project-details-style = (
  inset: (top: 0em, bottom: 0.5em, left: 1.75em, right: 0.75em),
  table: (stroke: 0em, inset: 0em, row-gutter: 0.6em),
  role-inset: (bottom: 0em),
  dates-inset: (bottom: 1em),
  tech-inset: (top: 0em),
  label-color: accent-color,
)
#let role-details-style = (
  inset: (top: 0.5em, bottom: 0.5em, left: 1.75em, right: 0.75em),
  table: (stroke: 0em, inset: 0em, row-gutter: 0.75em),
  dates-inset: (bottom: 0.5em),
  tech-inset: (top: 0.5em),
)
#let details-label = strong
#let details-tech = emph

#let profile-title-style = (
  block: (below: 2em, inset: (top: 0.5em)),
  name: (size: 36pt, weight: "light"),
  role: (size: 14pt, style: "italic"),
  role-spacing: 2.25em,
  location: (size: 12pt),
  location-spacing: 0.75em,
)
#let profile-photo-width = 4.5cm
#let skills-column-style = (
  heading-block: (below: 1.8em, inset: (top: 0.5em, left: -0.125em)),
  heading-text: (size: 1.3em, fill: accent-color),
  list-inset: (left: skills-list-left-margin, top: 0em),
  body-size: 1.1em,
)
#let info-table-style = (inset: 0pt, gutter: 1em, column-gutter: 1em, stroke: 0pt)
