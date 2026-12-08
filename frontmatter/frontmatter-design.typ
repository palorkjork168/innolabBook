#let ink = rgb("#0A2B35")
#let teal = rgb("#114554")
#let gold = rgb("#B39246")
#let sand = rgb("#D8B86C")
#let margin-left = (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm)
#let margin-right = (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm)

#let narrative(body) = par(justify: true, linebreaks: "simple", leading: 10.5pt, text(size: 12pt, weight: 400, fill: rgb("#2B2D2F"), body))

#let paired-rule(right: false, dark: false) = place(top + left, dx: if right { 0mm } else { 22mm }, dy: 274mm)[
  #line(length: 188mm, stroke: 0.55pt + if dark { sand } else { gold.transparentize(35%) })
]

#let field(y, height, color: teal) = place(top + left, dy: y)[
  #rect(width: 210mm, height: height, fill: color, stroke: none)
]

#let section-title(body) = {
  set par(leading: 11pt, justify: false)
  text(size: 20pt, weight: 650, fill: teal, body)
}

#let caption(body, color: rgb("#5A5E63")) = {
  set par(leading: 6.5pt, justify: false)
  text(size: 9.5pt, weight: 400, fill: color, body)
}

// The image canvas stays fixed while the two page windows reveal adjacent crops.
#let crop(path, x: 0mm, y: 0mm, w: 210mm, h: 105mm, offset-x: 0mm, offset-y: 0mm, canvas-w: 230mm, canvas-h: 110mm) = place(top + left, dx: x, dy: y)[
  #block(width: w, height: h, clip: true, spacing: 0pt)[
    #place(top + left, dx: offset-x, dy: offset-y)[
      #image(path, width: canvas-w, height: canvas-h, fit: "cover")
    ]
  ]
]

// Both crops come from one panorama, with the same fade on each side of the fold.
#let campus(right: false) = {
  place(top + left, dy: 118mm)[
    #block(width: 210mm, height: 131mm, clip: true)[
      #image(if right { "/assets/frontmatter/campus-soft-2.png" } else { "/assets/frontmatter/campus-soft-1.png" }, width: 210mm, height: 131mm)
    ]
  ]
  field(249mm, 18mm, color: rgb("#E8ECED"))
  field(267mm, 30mm)
}

#let cohort(right: false) = {
  let start = if right { 119mm } else { 169mm }
  crop(
    "/assets/photos/18.jpg", y: start, h: 297mm - start,
    offset-x: if right { -210mm } else { 0mm }, offset-y: 96mm - start,
    canvas-w: 420mm, canvas-h: 210mm,
  )
  place(top + left, dy: 236mm)[
    #rect(width: 210mm, height: 61mm, stroke: none, fill: gradient.linear(
      angle: 90deg,
      (ink.transparentize(100%), 0%),
      (ink.transparentize(9%), 45%),
      (ink, 100%),
    ))
  ]
}

#let summary-photo(right: false) = {
  if right {
    crop("/assets/photos/03.jpg", y: 120mm, w: 17mm, h: 132mm, offset-x: -188mm, canvas-w: 205mm, canvas-h: 132mm)
  } else {
    crop("/assets/photos/03.jpg", x: 22mm, y: 120mm, w: 188mm, h: 132mm, canvas-w: 205mm, canvas-h: 132mm)
  }
}
