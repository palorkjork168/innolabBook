// Shared Chapter 1 functions preserved from the approved production baseline.
#import "/styles.typ": *
#let kpi-stroke = 0.4pt + c-charcoal.transparentize(72%)

#set text(font: "Kantumruy Pro", weight: 400, lang: "km")

// ==============================================================================
// INNOLAB KAMPONG THOM — CHAPTER 1 PRODUCTION (HYBRID APPROVED DIRECTION)
// Pages 01–04: Approved Version 02 (Editorial Opener, Hero & 1.1 Geography/Economy)
// Pages 05–24: Approved Version 03 (Documentary Editorial Atlas 1.2–1.7)
// Folios: ០១–២៤ (Production PDF Pages 10–33)
// Master Editorial Design System V2.2 · Strict Khmer-Only Identity
// ==============================================================================

#let c-teal = rgb("#114554")
#let c-teal-dark = rgb("#0A2B35")
#let c-sand-dark = rgb("#B39246")
#let c-sand-light = rgb("#D8B86C")
#let c-paper = rgb("#FBFBFA")
#let c-charcoal = rgb("#2B2D2F")
#let c-muted = rgb("#5A5E63")

#let body-size = 12pt
#let caption-size = 9.5pt
// Typst leading is the extra space between lines, not the baseline interval.
#let body-leading = 10.5pt
#let compact-leading = 10pt
#let title-leading = 13.5pt
#let section-leading = 11pt
#let caption-leading = 6.5pt
#let heading-gap = 2.8mm
#let group-gap = 4mm
#let caption-gap = 3.2mm

#set par(justify: false, linebreaks: "optimized", leading: body-leading, spacing: 11pt)

#let kh-em(txt) = text(weight: 500)[#txt]

#let body-paragraph(fill: c-charcoal, narrow: false, content) = par(
  justify: true,
  linebreaks: if narrow { "optimized" } else { "simple" },
  text(size: body-size, fill: fill, content),
)

#let lucide(name, color: c-teal, size: 14pt) = {
  let raw-svg = read("/assets/icons/lucide/" + name + ".svg")
  let hex-str = color.to-hex()
  let colored-svg = raw-svg.replace("stroke=\"currentColor\"", "stroke=\"" + hex-str + "\"")
  box(width: size, height: size, baseline: 15%)[
    #image(bytes(colored-svg), width: size, height: size)
  ]
}

// Quiet floating running header (Khmer only, zero horizontal divider lines)
#let ch-header(left-txt, right-txt) = {
  grid(
    columns: (1fr, auto),
    align: horizon,
    text(size: 9.0pt, fill: c-muted)[#left-txt],
    text(size: 9.0pt, fill: c-muted)[#right-txt],
  )
}

// Single clean running footer (Khmer folios ០១–២៤, zero rules)
#let ch-footer(side, section-txt, folio-kh, on-photo: false) = {
  let folio-color = if on-photo { white } else { c-teal }
  let footer-color = if on-photo { white } else { c-muted }
  if side == "left" {
    grid(
      columns: (auto, 1fr),
      align: horizon,
      text(size: 9.5pt, fill: folio-color)[#folio-kh],
      align(right)[#text(size: 9.0pt, fill: footer-color)[#section-txt]],
    )
  } else {
    grid(
      columns: (1fr, auto),
      align: horizon,
      text(size: 9.0pt, fill: footer-color)[#section-txt],
      text(size: 9.5pt, fill: folio-color)[#folio-kh],
    )
  }
}


// Each pair uses the same image scale and origin. The page box clips the facing half.
#let facing-photo(path, right: false, visible-from: 0mm, image-top: 0mm, image-height: 297mm) = {
  place(top + left, dy: visible-from)[
    #block(width: 210mm, height: 297mm - visible-from, clip: true, spacing: 0pt)[
      #place(top + left, dx: if right { -210mm } else { 0mm }, dy: image-top - visible-from)[
        #image(path, width: 420mm, height: image-height, fit: "cover")
      ]
    ]
  ]
}

#let photo-fade(start, height) = place(top + left, dy: start)[
  #rect(
    width: 210mm,
    height: height,
    stroke: none,
    fill: gradient.linear(angle: 90deg, (c-teal-dark.transparentize(100%), 0%), (c-teal-dark.transparentize(6%), 30%), (c-teal-dark, 100%)),
  )
]

#let finale-background(right: false) = {
  if right {
    place(top + left, dx: 16.5mm, dy: 135mm)[
      #image("/assets/finalPitch.jpg", width: 177mm, height: 118mm, fit: "contain")
    ]
  }
}

// A shared footer rule meets at the gutter on every facing pair.
#let spread-rule(right: false, on-photo: false) = place(top + left, dx: if right { 0mm } else { 28mm }, dy: 274mm)[
  #line(length: 182mm, stroke: 0.55pt + if on-photo { c-sand-light } else { c-sand-dark.transparentize(40%) })
]

#let bleed-photo(path, width: 210mm, height: 74mm, shift: 0mm, cap: none) = {
  block(height: height, below: 0pt)[
    #place(top + left, dx: shift)[
      #image(path, width: width, height: height, fit: "cover")
    ]
  ]
  v(caption-gap)
  set par(leading: caption-leading, justify: false)
  text(size: caption-size, fill: c-muted, cap)
}


// The four existing ecosystem labels run continuously across folios 11 and 12.
#let ecosystem-background = place(top + left, dy: 240mm)[
  #rect(width: 210mm, height: 57mm, fill: c-teal, stroke: none)
]

#let ecosystem-band(right: false, first, second) = {
  let inset = if right { 22mm } else { 28mm }
  place(top + left, dx: inset, dy: 245mm)[
    #grid(columns: (76mm, 76mm), gutter: 8mm, first, second)
  ]
  place(top + left, dx: if right { 0mm } else { inset }, dy: 270mm)[
    #line(length: 182mm, stroke: 0.6pt + c-sand-light)
  ]
  for offset in (0mm, 84mm) {
    place(top + left, dx: inset + offset, dy: 268.9mm)[
      #circle(radius: 1.1mm, fill: c-sand-light)
    ]
  }
}

#let ecosystem-label(number, heading, detail) = [
  #text(size: 13.5pt, weight: 600, fill: c-sand-light)[#number]
  #v(1mm)
  #text(size: 10.5pt, weight: 600, fill: white)[#heading]
  #v(0.5mm)
  #text(size: 10.5pt, fill: white)[#detail]
]

// The same crop occupies the left page and the first 16 mm of the facing page.
// The same teal field and interview crop run through the fold on folios 15–16.
#let challenge-spread-art(right: false) = {
  place(top + left, dy: 59mm)[
    #rect(width: 210mm, height: 76mm, fill: c-teal, stroke: none)
  ]
  if right {
    place(top + left, dx: 36mm, dy: 50mm)[
      #block(width: 25mm, height: 24mm, clip: true, spacing: 0pt)[
        #for stripe in range(-9, 9) {
          place(top + left, dx: stripe * 3.7mm)[
            #line(start: (0mm, 24mm), end: (24mm, 0mm), stroke: 0.9mm + c-sand-light)
          ]
        }
      ]
    ]
  }
  place(top + left, dx: if right { 0mm } else { 28mm }, dy: 54mm)[
    #block(width: if right { 43mm } else { 182mm }, height: 94mm, clip: true, spacing: 0pt)[
      #place(top + left, dx: if right { -182mm } else { 0mm })[
        #image("/assets/training/fieldVisit/image.png", width: 256mm, height: 94mm, fit: "cover")
      ]
    ]
  ]
  if right {
    place(top + left, dx: 55mm, dy: 58mm)[
      #block(width: 127mm, height: 90mm, clip: true, spacing: 0pt)[
        #image("/assets/photos/12.jpg", width: 100%, height: 100%, fit: "cover")
      ]
    ]
  }
}

// Confirmed Global Primary Title Rule: exact same size (19pt), color (c-teal), weight (650); 1 line preferred
#let ch-section-title(num, title) = {
  grid(
    columns: (auto, 1fr),
    gutter: 3.5mm,
    align: top,
    text(size: 19pt, weight: 650, fill: c-teal)[#num],
    [
      #set par(leading: section-leading, justify: false)
      #text(size: 19pt, weight: 650, fill: c-teal)[#title]
    ],
  )
}

#let atlas-section-head(num, title) = ch-section-title(num, title)

// Confirmed Global Subtitle Rule: exact same size & color (13.5pt, weight 600, c-teal); 1 line preferred
#let sub-title(num, title, size: 13.5pt, color: c-teal) = {
  grid(
    columns: (auto, 1fr),
    gutter: 2.5mm,
    align: top,
    text(size: size, weight: 600, fill: color)[#num],
    [
      #set par(leading: 7.2pt, justify: false)
      #text(size: size, weight: 600, fill: color)[#title]
    ],
  )
}

// V03 Photo Frame with face-first top+center crop & caption strictly BELOW
#let doc-photo(img-path, w: 100%, h: 60mm, fit-mode: "cover", cap: none) = {
  block(width: w, height: h, clip: true, below: 0pt)[
    #place(top + center)[
      #image(img-path, width: 100%, height: 100%, fit: fit-mode)
    ]
  ]
  if cap != none [
    #v(caption-gap)
    #set par(leading: caption-leading, justify: false)
    #text(size: caption-size, fill: c-muted)[#cap]
  ]
}

// Minimal North Compass Rose Decor for Geographic Maps
#let compass-rose(size: 13mm, color: c-sand-dark, text-color: c-teal) = {
  box(width: size, height: size)[
    #place(center + horizon)[#circle(radius: size * 0.42, stroke: 0.5pt + color.transparentize(35%))]
    #place(center + horizon)[#line(start: (0mm, -size * 0.48), end: (0mm, size * 0.48), stroke: 0.55pt + color.transparentize(25%))]
    #place(center + horizon)[#line(start: (-size * 0.48, 0mm), end: (size * 0.48, 0mm), stroke: 0.55pt + color.transparentize(25%))]
    #place(top + center, dy: -0.6mm)[#text(size: 6.4pt, weight: 650, fill: text-color)[ជើង]]
  ]
}

// Dashed Circular Stat Badge for Map Callout
#let ring-stat(num, label, fill-col: c-paper, ring-col: c-teal, num-col: c-teal, label-col: c-charcoal, size: 22mm, num-size: 10pt) = {
  box(width: size, height: size)[
    #circle(
      radius: size / 2,
      fill: fill-col.transparentize(6%),
      stroke: (paint: ring-col, thickness: 0.9pt, dash: "dashed"),
    )
    #place(center + horizon)[
      #block(width: size - 2.5mm)[
        #align(center)[
          #text(size: num-size, weight: 650, fill: num-col)[#num]
          #if label != none [
            #v(-0.4mm)
            #set par(leading: 4.8pt, justify: false)
            #text(size: 6.2pt, weight: 500, fill: label-col)[#label]
          ]
        ]
      ]
    ]
  ]
}

// Clean Map Pin + Dotted Leader Line
#let pin-leader(from-pt, to-pt, dot-col: c-teal, line-col: c-teal) = {
  place(top + left, dx: to-pt.at(0) - 0.9mm, dy: to-pt.at(1) - 0.9mm)[
    #circle(radius: 0.9mm, fill: dot-col, stroke: 0.5pt + white)
  ]
  place(top + left)[
    #line(start: from-pt, end: to-pt, stroke: (paint: line-col.transparentize(35%), thickness: 0.65pt, dash: "dotted"))
  ]
}

// Replaceable Image Placeholder Slot (preserves exact layout height & caption position)
#let placeholder-slot(num, current-img, issue-tag, needed-desc, box-w: 100%, box-h: 65mm, cap: none) = {
  block(
    width: box-w,
    height: box-h,
    fill: rgb("#EEF3F4"),
    stroke: (paint: c-teal, thickness: 1.1pt, dash: "dashed"),
    radius: 2mm,
    inset: (x: 4mm, y: 3.5mm),
    below: 0pt,
  )[
    #text(size: 8.4pt, weight: 650, fill: c-teal)[PLACEHOLDER #num]
    #h(1.5mm)
    #text(size: 7.8pt, weight: 600, fill: rgb("#922E3E"))[· #issue-tag]
    #linebreak()
    #text(size: 7.4pt, fill: c-muted)[រូបចាស់៖ #current-img]
    #v(1fr)
    #align(center)[
      #text(size: 9.5pt, weight: 650, fill: c-teal)[ជំនួសរូបភាពថ្មីនៅទីនេះ]
      #v(1.2mm)
      #set par(leading: 6.2pt, justify: false)
      #text(size: 8.3pt, fill: c-charcoal)[#needed-desc]
    ]
    #v(1fr)
  ]
  if cap != none [
    #v(caption-gap)
    #set par(leading: caption-leading, justify: false)
    #text(size: caption-size, fill: c-muted)[#cap]
  ]
}

// ==============================================================================
// Chapter 1 opener · folios ០១–០២
