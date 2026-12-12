#import "../styles.typ": *

// ==============================================================================
// INNOLAB KAMPONG THOM — CHAPTER 2 PRODUCTION (APPROVED V03 DESIGN)
// "THE LIVING LABORATORY — មន្ទីរពិសោធន៍ជាក់ស្តែង"
// Chapter 1 V4 Unified System · 24 Pages (Folios ២៥–៤៨) · 12 Connected Spreads
// Strict Khmer-Only Identity · Zero Excess Bottom Space
// ==============================================================================

#let c-teal = rgb("#114554")
#let c-teal-dark = rgb("#0A2B35")
#let c-aqua-top = rgb("#9EC8CC")
#let c-aqua-mid = rgb("#D6E7E4")
#let c-sand = rgb("#B39246")
#let c-sand-dark = rgb("#B39246")
#let c-sand-light = rgb("#D8B86C")
#let c-sand-cream = rgb("#EFE5CA")
#let c-sand-pale = rgb("#F4E8C1")
#let c-paper = rgb("#FBFBFA")
#let c-charcoal = rgb("#2B2D2F")
#let c-muted = rgb("#5A5E63")
#let c-track = rgb("#E5E7E5")
#let c-white = rgb("#FFFFFF")
#let kpi-stroke = 0.4pt + c-charcoal.transparentize(72%)

#let font-display = "Kantumruy Pro"
#let font-body = "Kantumruy Pro"

#set text(font: "Kantumruy Pro", size: 12pt, weight: 400, fill: c-charcoal, lang: "km")
#set par(leading: 10.5pt, spacing: 11pt, justify: false)

#let to-khmer-num(n) = {
  let s = str(n)
  let kh = ("០", "១", "២", "៣", "៤", "៥", "៦", "៧", "៨", "៩")
  let out = ""
  for c in s.clusters() {
    if c >= "0" and c <= "9" {
      out += kh.at(int(c))
    } else {
      out += c
    }
  }
  out
}

#let kh-em(txt) = text(weight: 500)[#txt]

#let lucide(name, color: c-teal, size: 14pt) = {
  let raw-svg = read("/assets/icons/lucide/" + name + ".svg")
  let hex-str = color.to-hex()
  let colored-svg = raw-svg.replace("stroke=\"currentColor\"", "stroke=\"" + hex-str + "\"")
  box(width: size, height: size, baseline: 15%)[
    #image(bytes(colored-svg), width: size, height: size)
  ]
}

#let body-leading = 10.5pt
#let caption-size = 9.5pt
#let compact-leading = 10pt
#let section-leading = 11pt
#let caption-leading = 6.5pt
#let heading-gap = 2.8mm
#let group-gap = 4mm
#let caption-gap = 3.2mm

#let narrative(fill: c-charcoal, content) = par(
  justify: true,
  linebreaks: "simple",
  text(size: 12pt, weight: 400, fill: fill, content),
)

// Quiet floating running header matching Chapter 1
#let ch2-header(left-txt, right-txt) = {
  grid(
    columns: (1fr, auto),
    align: horizon,
    text(font: font-display, size: 9.0pt, fill: c-muted)[#left-txt],
    text(font: font-body, size: 9.0pt, fill: c-muted)[#right-txt],
  )
}

// Single clean running footer matching Chapter 1 (274mm rule, 9.5pt folio, 9pt section label)
#let ch2-footer(side, section-txt, dark: false, light-photo: false) = {
  context {
    let p-kh = to-khmer-num(counter(page).get().first())
    let num-col = if dark { white } else { c-teal }
    let num-wt = if light-photo { 600 } else { 400 }
    let txt-col = if dark { white } else if light-photo { c-teal-dark } else { c-muted }
    if side == "left" {
      grid(
        columns: (auto, 1fr),
        align: horizon,
        text(font: font-display, size: 9.5pt, weight: num-wt, fill: num-col)[#p-kh],
        align(right)[#text(font: font-body, size: 9.0pt, fill: txt-col)[#section-txt]],
      )
    } else {
      grid(
        columns: (1fr, auto),
        align: horizon,
        text(font: font-body, size: 9.0pt, fill: txt-col)[#section-txt],
        text(font: font-display, size: 9.5pt, weight: num-wt, fill: num-col)[#p-kh],
      )
    }
  }
}

#let doc-photo(img-path, w: 100%, h: 65mm, align-pos: top + center, cap: none) = {
  block(width: w, height: h, clip: true, below: 0pt)[
    #place(align-pos)[
      #image(img-path, width: 100%, height: 100%, fit: "cover")
    ]
  ]
  if cap != none [
    #v(caption-gap)
    #set par(leading: 6.5pt, justify: false)
    #text(font: font-body, size: 9.5pt, fill: c-muted)[#cap]
  ]
}

#let cropped-photo(
  img-path,
  w: 160mm,
  aspect: 1.5,
  y-start-frac: 0.14,
  y-end-frac: 0.78,
  x-start-frac: 0.0,
  x-end-frac: 1.0,
  cap: none,
) = {
  let full-w = w / (x-end-frac - x-start-frac)
  let full-h = full-w / aspect
  let clip-h = full-h * (y-end-frac - y-start-frac)
  block(width: w, height: clip-h, clip: true, below: 0pt)[
    #place(top + left, dx: -full-w * x-start-frac, dy: -full-h * y-start-frac)[
      #image(img-path, width: full-w, height: full-h)
    ]
  ]
  if cap != none [
    #v(caption-gap)
    #set par(leading: 6.5pt, justify: false)
    #text(font: font-body, size: 9.5pt, fill: c-muted)[#cap]
  ]
}

#let focal-photo(
  img-path,
  w: 100%,
  h: 52mm,
  aspect: 1.5,
  x-min: 0.0,
  x-max: 1.0,
  y-min: 0.0,
  y-max: 1.0,
  x-center: 0.5,
  y-center: 0.5,
  fill: none,
  stroke: none,
  cap: none,
) = {
  block(width: w, height: h, fill: fill, stroke: stroke, clip: true, below: 0pt)[
    #layout(avail => {
      let bw = avail.width
      let bh = h
      let x-span = calc.max(0.05, x-max - x-min)
      let y-span = calc.max(0.05, y-max - y-min)
      let img-w = calc.max(bw / x-span, aspect * bh / y-span)
      let img-h = img-w / aspect

      let x-left-ideal = x-center * img-w - bw / 2
      let x-left-min = x-min * img-w
      let x-left-max = x-max * img-w - bw
      let x-left = calc.max(x-left-min, calc.min(x-left-max, x-left-ideal))

      let y-top-ideal = y-center * img-h - bh / 2
      let y-top-min = y-min * img-h
      let y-top-max = y-max * img-h - bh
      let y-top = calc.max(y-top-min, calc.min(y-top-max, y-top-ideal))

      place(top + left, dx: -x-left, dy: -y-top)[
        #image(img-path, width: img-w, height: img-h)
      ]
    })
  ]
  if cap != none [
    #v(3.2mm)
    #set par(leading: 6.5pt, justify: false)
    #text(font: font-body, size: 9.5pt, fill: c-muted)[#cap]
  ]
}

#let placeholder-slot(num, current-img, issue-tag, needed-desc, box-w: 100%, box-h: 58mm, cap: none) = {
  let is-mini = box-h <= 32mm
  block(
    width: box-w,
    height: box-h,
    fill: rgb("#EEF3F4"),
    stroke: (paint: c-teal, thickness: 1pt, dash: "dashed"),
    radius: 1.5mm,
    inset: (x: if is-mini { 2.5mm } else { 4mm }, y: if is-mini { 2mm } else { 3mm }),
    below: 0pt,
  )[
    #text(size: if is-mini { 7.5pt } else { 8.2pt }, weight: 650, fill: c-teal)[#num]
    #h(1mm)
    #text(size: if is-mini { 6.8pt } else { 7.6pt }, weight: 600, fill: rgb("#922E3E"))[· #issue-tag]
    #if not is-mini [
      #linebreak()
      #text(size: 7.2pt, fill: c-muted)[រូបចាស់៖ #current-img]
    ]
    #v(1fr)
    #align(center)[
      #set par(leading: if is-mini { 5pt } else { 6pt }, justify: false)
      #if not is-mini [
        #text(size: 8.5pt, weight: 600, fill: c-teal)[ជំនួសរូបភាពថ្មីនៅទីនេះ]
        #linebreak()
      ]
      #text(size: if is-mini { 7.1pt } else { 8pt }, fill: c-charcoal)[#if is-mini [#needed-desc (#current-img)] else [#needed-desc]]
    ]
    #v(1fr)
  ]
  if cap != none [
    #v(caption-gap)
    #set par(leading: 6.5pt, justify: false)
    #text(font: font-body, size: 9.5pt, fill: c-muted)[#cap]
  ]
}

#let leader-portrait(img-path, name, role, w: 70mm, h: 94mm) = {
  block(width: w)[
    #block(width: w, height: h, clip: true)[
      #place(top + center)[
        #image(img-path, width: 100%, height: 100%, fit: "contain")
      ]
    ]
    #v(3.5mm)
    #align(center)[
      #set par(leading: 7pt, justify: false)
      #text(font: font-display, size: 13pt, weight: 600, fill: c-teal)[#name]
      #v(1.2mm)
      #set par(leading: 11.5pt, justify: false)
      #text(font: font-body, size: 9.5pt, fill: c-muted)[#role]
    ]
  ]
}

// Confirmed Light-Blend Leader Portrait Page ("Leading Interview" inspired, Folios ២៧, ៣០, ៣១)
#let light-leader-portrait(
  portrait-path,
  name,
  role,
  footer-label,
  watermark-top,
  watermark-mid,
  side: "left",
  portrait-dy: 25mm,
  portrait-h: 240mm,
  portrait-w: 192mm,
  portrait-dx: 4mm,
) = {
  let is-right = side == "right"
  let page-m = if is-right {
    (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm)
  } else {
    (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm)
  }
  page(
    paper: "a4",
    margin: page-m,
    fill: c-aqua-mid,
    background: [
      #rect(
        width: 210mm,
        height: 297mm,
        stroke: none,
        fill: gradient.linear(
          angle: 112deg,
          (c-aqua-top, 0%),
          (c-aqua-mid, 48%),
          (c-sand-cream, 100%),
        ),
      )
      #place(top + right, dx: -16mm, dy: 26mm)[
        #set par(leading: 9pt, justify: false)
        #align(right)[
          #text(font: font-display, size: 27pt, weight: 650, fill: c-teal.transparentize(84%))[#watermark-top]
        ]
      ]
      #place(top + left, dx: 14mm, dy: 126mm)[
        #set par(leading: 9pt, justify: false)
        #text(font: font-display, size: 26pt, weight: 650, fill: c-teal.transparentize(86%))[#watermark-mid]
      ]
      #place(top + left, dx: 0mm, dy: portrait-dy)[
        #block(width: 210mm, height: 297mm - portrait-dy, clip: true)[
          #place(top + left, dx: portrait-dx)[
            #image(portrait-path, width: portrait-w, height: portrait-h)
          ]
        ]
      ]
      #place(top + left, dy: 188mm)[
        #rect(
          width: 210mm,
          height: 109mm,
          stroke: none,
          fill: gradient.linear(
            angle: 90deg,
            (c-sand-cream.transparentize(100%), 0%),
            (c-sand-cream.transparentize(12%), 45%),
            (c-sand-cream, 64%),
            (c-sand-cream, 100%),
          ),
        )
      ]
    ],
    foreground: place(top + left, dx: if is-right { 0mm } else { 22mm }, dy: 274mm)[
      #line(length: 188mm, stroke: 0.55pt + c-sand-dark.transparentize(35%))
    ],
    header: none,
    footer: ch2-footer(if is-right { "right" } else { "left" }, footer-label, light-photo: true),
  )[
    #place(top + left, dy: 204mm)[
      #line(length: 24mm, stroke: 1.8pt + c-sand-dark)
      #v(3mm)
      #text(font: font-display, size: 24pt, weight: 650, fill: c-teal)[#name]
      #v(1.8mm)
      #set par(leading: 7pt, justify: false)
      #text(font: font-body, size: 11pt, weight: 500, fill: c-charcoal)[#role]
    ]
  ]
}

// Unified Leader Text-Page System (Locked Y-Grid across Folios ២៨, ២៩, ៣២, clean full-width)
#let leader-editorial-top(title, eyebrow, quote-txt, height: 68mm) = {
  block(width: 100%, height: height)[
    #v(6mm)
    #text(font: font-display, size: 19pt, weight: 650, fill: c-teal)[#title]
    #v(4.5mm)
    #block(width: 100%, stroke: (left: 2pt + c-sand-dark), inset: (left: 4.5mm, top: 1.8mm, bottom: 1.8mm))[
      #text(font: font-display, size: 9.5pt, weight: 600, fill: c-sand-dark)[#eyebrow]
      #v(1.8mm)
      #set par(leading: 11pt, justify: false)
      #text(font: font-display, size: 13pt, weight: 600, fill: c-teal)[#quote-txt]
    ]
    #place(bottom + left)[
      #line(length: 100%, stroke: 0.45pt + c-sand-dark.transparentize(40%))
    ]
  ]
}

#let leader-pillar-row(num, title, desc, layout: "columns", gap: 6mm) = {
  v(gap)
  if layout == "stacked" {
    block(width: 100%)[
      #text(font: font-display, size: 13.5pt, weight: 600, fill: c-teal)[#num · #title]
      #v(2mm)
      #set par(leading: 10.5pt, justify: true, linebreaks: "simple")
      #text(font: font-body, size: 12pt, fill: c-charcoal)[#desc]
    ]
  } else {
    grid(
      columns: (54mm, 1fr),
      column-gutter: 6mm,
      align: top,
      [
        #set par(leading: 9.5pt, justify: false)
        #text(font: font-display, size: 12.4pt, weight: 600, fill: c-teal)[#num · #title]
      ],
      [
        #set par(leading: 10.5pt, justify: false)
        #text(font: font-body, size: 11.2pt, fill: c-charcoal)[#desc]
      ],
    )
  }
  v(gap)
}

#let leader-text-page(
  side: "right",
  header-left: "",
  header-right: "",
  footer-label: "",
  title: "",
  quote-eyebrow: "",
  quote-txt: "",
  top-height: 68mm,
  lead-eyebrow: "",
  lead-body: [],
  body-content: [],
) = {
  let is-right = side == "right"
  let page-m = if is-right {
    (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm)
  } else {
    (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm)
  }
  page(
    paper: "a4",
    margin: page-m,
    fill: white,
    foreground: place(top + left, dx: if is-right { 0mm } else { 22mm }, dy: 274mm)[
      #line(length: 188mm, stroke: 0.55pt + c-sand-dark.transparentize(40%))
    ],
    header: ch2-header(header-left, header-right),
    footer: ch2-footer(side, footer-label),
  )[
    #leader-editorial-top(title, quote-eyebrow, quote-txt, height: top-height)
    #v(7.5mm)
    #text(font: font-display, size: 11.2pt, weight: 600, fill: c-sand-dark)[#lead-eyebrow]
    #v(2.5mm)
    #set par(leading: 10.2pt, justify: true, linebreaks: "simple")
    #text(font: font-body, size: 11.2pt, fill: c-charcoal)[#lead-body]
    #v(6.5mm)
    #body-content
  ]
}

// Confirmed Ch1 Primary Title Rule: exact same size (19pt), color (c-teal), weight (650), hanging indent
#let section-head(num-label, title) = {
  grid(
    columns: (auto, 1fr),
    gutter: 3.5mm,
    align: top,
    text(font: font-display, size: 19pt, weight: 650, fill: c-teal)[#num-label],
    [
      #set par(leading: section-leading, justify: false)
      #text(font: font-display, size: 19pt, weight: 650, fill: c-teal)[#title]
    ],
  )
}

// Confirmed Ch1 Subtitle Rule: exact same size & color (13.5pt / 12.5-13pt, weight 600, c-teal), hanging indent
#let sub-title(num, title, size: 13.5pt, color: c-teal) = {
  grid(
    columns: (auto, 1fr),
    gutter: 2.5mm,
    align: top,
    text(font: font-display, size: size, weight: 600, fill: color)[#num],
    [
      #set par(leading: 7.2pt, justify: false)
      #text(font: font-display, size: size, weight: 600, fill: color)[#title]
    ],
  )
}

// Standard Ch1 274mm bottom hairline rule
#let join-rule(right: false, dark: false) = place(top + left, dx: if right { 0mm } else { 22mm }, dy: 274mm)[
  #line(length: 188mm, stroke: 0.55pt + if dark { c-sand-light } else { c-sand-dark.transparentize(40%) })
]

#let spread-crop(path, right: false, visible-top: 0mm, image-top: 0mm, canvas-width: 420mm, image-height: 210mm, visible-width: 210mm, image-left: 0mm) = place(top + left, dy: visible-top)[
  #block(width: visible-width, height: 297mm - visible-top, clip: true, spacing: 0pt)[
    #place(top + left, dx: image-left + (if right { -210mm } else { 0mm }), dy: image-top - visible-top)[
      #image(path, width: canvas-width, height: image-height, fit: "cover")
    ]
  ]
]

// Exact Chapter 1 Opener dark atmospheric dim + lower teal fade
#let opening-crop() = {
  place(top + left)[
    #block(width: 210mm, height: 297mm, clip: true)[
      #image("/assets/photos/04.jpg", width: 210mm, height: 297mm, fit: "cover")
    ]
  ]
  place(top + left)[
    #rect(width: 210mm, height: 297mm, stroke: none, fill: gradient.linear(
      angle: 90deg,
      (c-teal-dark.transparentize(22%), 0%),
      (c-teal-dark.transparentize(36%), 42%),
      (c-teal.transparentize(8%), 70%),
      (c-teal, 100%),
    ))
  ]
}

// Replacement panorama across folios 47-48, framed to keep faces clear of the gutter and edges.
#let mentoring-crop(right: false) = {
  let vis = if right { 156mm } else { 132mm }
  spread-crop(
    "/assets/replace.jpg",
    right: right,
    visible-top: vis,
    image-top: 124mm,
    canvas-width: 390mm,
    image-height: 260mm,
    image-left: 35mm,
  )
  place(top + left, dy: vis)[
    #rect(
      width: 210mm,
      height: if right { 24mm } else { 44mm },
      stroke: none,
      fill: gradient.linear(
        angle: 90deg,
        (c-paper, 0%),
        (c-paper.transparentize(22%), 36%),
        (c-paper.transparentize(68%), 70%),
        (c-paper.transparentize(100%), 100%),
      ),
    )
  ]
  place(top + left, dy: 244mm)[
    #rect(width: 210mm, height: 53mm, stroke: none, fill: gradient.linear(
      angle: 90deg,
      (c-teal-dark.transparentize(100%), 0%),
      (c-teal-dark.transparentize(48%), 34%),
      (c-teal-dark.transparentize(6%), 60%),
      (c-teal-dark, 80%),
      (c-teal-dark, 100%),
    ))
  ]
}

#let margin-left-page = (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm)
#let margin-right-page = (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm)

// ==============================================================================
// SPREAD 01 — PAGES 01–02 (FOLIOS ២៥–២៦)
// EXACT CHAPTER 1 OPENER ARCHITECTURE: 40pt top-left white title, 400pt two-tone '០២',
// dark-teal atmospheric blend, dy=274mm gold hairline, Folio 26 TOC index (២.១–២.៧) + Launch
// ==============================================================================

// PAGE 01 (LEFT · FOLIO ២៥) — OPENER MATCHING CHAPTER 1 FOLIO ០១
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm),
  fill: c-teal,
  background: [
    #opening-crop()
    #place(top + left, dx: 5mm, dy: 154mm)[
      #grid(
        columns: (auto, auto),
        gutter: 4mm,
        text(size: 400pt, weight: 400, fill: c-teal.transparentize(100%), stroke: 1.25pt + rgb("#9CB7B9"))[០],
        text(size: 400pt, weight: 400, fill: rgb("#9CB7B9"))[២],
      )
    ]
  ],
  foreground: place(top + left, dx: 22mm, dy: 274mm)[
    #line(length: 188mm, stroke: 0.55pt + c-sand-light)
  ],
  header: none,
  footer: ch2-footer("left", "ជំពូក ០២ · យុទ្ធសាស្ត្រ និងដំណាក់កាលនៃគម្រោង", dark: true),
)[
  #metadata([យុទ្ធសាស្ត្រ និងដំណាក់កាលនៃគម្រោង]) <ch-02>
  #v(26mm)
  #let opener-size = 40pt
  #text(size: opener-size, weight: 650, fill: white)[ជំពូក ០២]
  #v(5mm)
  #set par(leading: 13.5pt, justify: false)
  #text(size: opener-size, weight: 650, fill: white)[
    យុទ្ធសាស្ត្រ និង\
    ដំណាក់កាលនៃគម្រោង
  ]
]

// PAGE 02 (RIGHT · FOLIO ២៦) — CHAPTER 2 INDEX & LAUNCH OVERVIEW MATCHING CHAPTER 1 FOLIO ០២
#page(
  paper: "a4",
  margin: margin-right-page,
  fill: white,
  foreground: place(top + left, dy: 274mm)[
    #line(length: 188mm, stroke: 0.55pt + c-sand-dark.transparentize(40%))
  ],
  header: none,
  footer: ch2-footer("right", "១១ តុលា ២០២៥ · អ្នកចូលរួម ២០០ នាក់"),
)[
  #v(3mm)
  #narrative[
    ជំពូកទី ២ នេះ គឺជាការចងក្រង និងកត់ត្រាទុកនូវសកម្មភាពប្រតិបត្តិការស្នូលយ៉ាងលម្អិត ដែលបានប្រព្រឹត្តទៅក្នុងរដូវកាលទី ១ នៃគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ ក្រោមការដឹកនាំ និងអនុវត្តដោយ #kh-em[ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP)] ក្នុងគោលបំណងកសាង និងពង្រឹងប្រព័ន្ធអេកូឡូស៊ីសហគ្រិនភាពក្នុងខេត្តកំពង់ធំ តាមរយៈដំណាក់កាលស្នូលទាំង ៧ ការបណ្តុះបណ្តាលជាង ១២០ ម៉ោង និងការគាំទ្រសហគ្រាសឆ្នើម ២០ រូប។
  ]

  #v(4mm)
  #text(size: 14.5pt, weight: 600, fill: c-teal)[មាតិកាសំខាន់ៗក្នុងជំពូក ០២]
  #v(2mm)

  #let ch2-idx-item(num, label, folio-ref) = block(width: 100%, inset: (bottom: 1.5mm))[
    #grid(
      columns: (13mm, 1fr, auto),
      gutter: 3mm,
      align: horizon,
      text(size: 11.5pt, fill: c-sand-dark)[#num],
      text(size: 11.5pt, fill: c-charcoal)[#label],
      text(size: 10.5pt, fill: c-muted)[#folio-ref],
    )
  ]

  #ch2-idx-item("២.១", "ដំណាក់កាលទី ១៖ ការជ្រើសរើសសហគ្រាសធុនតូច និងមធ្យម", "៣៣")
  #ch2-idx-item("២.២", "ដំណាក់កាលទី ២៖ សកម្មភាពចុះផ្សព្វផ្សាយផ្ទាល់", "៣៧")
  #ch2-idx-item("២.៣", "ដំណាក់កាលទី ៣៖ វគ្គបណ្តុះបណ្តាលសមត្ថភាពស្នូល (វគ្គ ១–៣)", "៣៨")
  #ch2-idx-item("២.៤", "ដំណាក់កាលទី ៤៖ ដំណើរទស្សនកិច្ចសិក្សា InnoTour", "៤៣")
  #ch2-idx-item("២.៥", "ដំណាក់កាលទី ៥៖ កម្រងរូបភាពឯកសារសហគ្រាស (i-Stories)", "៤៥")
  #ch2-idx-item("២.៦", "ដំណាក់កាលទី ៦៖ វគ្គពិសោធន៍នវានុវត្តន៍ និងការប្រឹក្សា", "៤៧")
  #ch2-idx-item("២.៧", "ដំណាក់កាលទី ៧៖ ទិវាប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ និងជ័យលាភី", "៤៩")

  #v(3mm)
  #line(length: 100%, stroke: 0.55pt + c-sand-dark.transparentize(45%))
  #v(3mm)

  #text(size: 9.5pt, fill: c-muted)[១១ តុលា ២០២៥ · វិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ]
  #v(1.5mm)
  #text(size: 19pt, weight: 650, fill: c-teal)[ពិធីប្រកាសបើកដំណើរការជាផ្លូវការ]
  #v(heading-gap)

  #grid(
    columns: (1fr, 1fr),
    gutter: 6mm,
    align: top,
    [
      #set par(leading: 9.8pt, justify: false)
      #narrative[
        ប្រារព្ធឡើងនាថ្ងៃទី ១១ ខែតុលា ឆ្នាំ ២០២៥ នៅវិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ ដោយមានអ្នកចូលរួមប្រមាណ ២០០ នាក់ ដើម្បីណែនាំសហគ្រាសទាំង ២០ និងភ្ជាប់ទំនាក់ទំនងជាមួយមន្ទីរជំនាញខេត្ត។
      ]
    ],
    [
      #set par(leading: 9.8pt, justify: false)
      #narrative[
        ទទួលបានការគាំទ្រពេញទំហឹងពីថ្នាក់ដឹកនាំថ្នាក់ជាតិ និងខេត្ត ព្រមទាំងផ្សព្វផ្សាយដោយ #kh-em[Khmer Times, Kiripost, BTV, Fresh News, CNC Hot News] និង #kh-em[Cambonomist]។
      ]
    ],
  )

  #v(2.5mm)
  #focal-photo(
    "/assets/chapters/ch02/ph01_booth_visit.jpg",
    w: 160mm,
    h: 53mm,
    y-min: 0.05,
    y-max: 0.90,
    x-center: 0.50,
    y-center: 0.30,
    cap: "ថ្នាក់ដឹកនាំ និងភ្ញៀវកិត្តិយសដើរទស្សនាស្តង់តាំងបង្ហាញផលិតផលរបស់សហគ្រាសទាំង ២០ ក្នុងពិធីបើកដំណើរការ ថ្ងៃទី ១១ តុលា ២០២៥។",
  )

  #v(7mm)
]

// ==============================================================================
// SPREADS 02–04 — PAGES 03–08 (FOLIOS ២៧–៣២): THREE CONNECTED LEADER SPREADS (APPROVED LIGHT DESIGN)
// ==============================================================================

// SPREAD 02 — LEADER 1: H.E. VONGSEY VISSOTH (២៧ LEFT LIGHT PORTRAIT + ២៨ RIGHT CONTENT)
#light-leader-portrait(
  "/assets/photos/ឯកឧត្តម វង្សី វិស្សុត.png",
  "ឯកឧត្តម វង្សី វិស្សុត",
  [ឧបនាយករដ្ឋមន្ត្រីប្រចាំការ\ រដ្ឋមន្ត្រីទទួលបន្ទុកទីស្តីការគណៈរដ្ឋមន្ត្រី],
  "ប្រសាសន៍គន្លឹះថ្នាក់ជាតិ · ឯកឧត្តម វង្សី វិស្សុត",
  [\#នវានុវត្តន៍ជាតិ],
  [\#សសរស្តម្ភទាំងបី],
  side: "left",
  portrait-dy: 25mm,
  portrait-h: 240mm,
  portrait-w: 192mm,
  portrait-dx: 4mm,
)

#leader-text-page(
  side: "right",
  header-left: "ប្រសាសន៍គន្លឹះថ្នាក់ជាតិ",
  header-right: "ឯកឧត្តម វង្សី វិស្សុត",
  footer-label: "សសរស្តម្ភទាំងបីនៃនវានុវត្តន៍",
  title: "ប្រសាសន៍គន្លឹះថ្នាក់ជាតិ",
  quote-eyebrow: "ខ្លឹមសារសង្ខេបនៃប្រសាសន៍គន្លឹះ",
  quote-txt: "«នវានុវត្តន៍សម្រាប់សហគ្រាសធុនតូច និងមធ្យម ត្រូវពឹងផ្អែកលើសសរស្តម្ភគន្លឹះទាំងបី គឺបច្ចេកវិទ្យា គំរូអាជីវកម្ម និងផ្នត់គំនិតសហគ្រិន។»",
  top-height: 50mm,
  lead-eyebrow: "ទិសដៅយុទ្ធសាស្ត្រ",
  lead-body: [ក្នុងឱកាសអញ្ជើញជាអធិបតីពិធីបើកដំណើរការ\u{200B}ជាផ្លូវការ ឯកឧត្តមបានលើកឡើងពីការរួមបញ្ចូលគ្នានៃធាតុសំខាន់ទាំងបី ដើម្បីប្រែក្លាយគំនិតច្នៃប្រឌិតឱ្យទៅជាតម្លៃសេដ្ឋកិច្ចប្រកបដោយចីរភាព។],
  body-content: [
    #line(length: 100%, stroke: 1.2pt + c-teal)
    #v(3mm)
    #text(font: font-display, size: 13.5pt, weight: 600, fill: c-teal)[សសរស្តម្ភទាំងបីនៃនវានុវត្តន៍]
    #v(2.5mm)
    #line(length: 100%, stroke: 0.45pt + c-sand-dark.transparentize(45%))
    #leader-pillar-row("០១", [បច្ចេកវិទ្យា], [បច្ចេកវិទ្យាដែលវិវត្តយ៉ាងរហ័ស បើកបង្ហាញលទ្ធភាពថ្មីៗ និងជួយសហគ្រាសទាញយកផលប្រយោជន៍ឱ្យអស់ពីសក្តានុពលនៃធនធានខ្លួន។], layout: "stacked", gap: 8mm)
    #line(length: 100%, stroke: 0.45pt + c-sand-dark.transparentize(45%))
    #leader-pillar-row("០២", [គំរូអាជីវកម្ម], [ផ្តល់នូវរចនាសម្ព័ន្ធ និងយុទ្ធសាស្ត្រច្បាស់លាស់ សម្រាប់បំប្លែងគំនិតឱ្យទៅជាតម្លៃសេដ្ឋកិច្ចប្រកបដោយចីរ\u{2060}ភាពយូរអង្វែង។], layout: "stacked", gap: 8mm)
    #line(length: 100%, stroke: 0.45pt + c-sand-dark.transparentize(45%))
    #leader-pillar-row("០៣", [ផ្នត់គំនិតសហគ្រិន], [ផ្តល់នូវចក្ខុវិស័យវែងឆ្ងាយ ភាពធន់នឹងឧបសគ្គ និងការប្តេជ្ញាចិត្តខ្ពស់ ដែលចាំបាច់ដើម្បីជំរុញនវានុវត្តន៍ឱ្យជោគជ័យ។], layout: "stacked", gap: 8mm)
    #line(length: 100%, stroke: 0.45pt + c-sand-dark.transparentize(45%))
  ],
)

// SPREAD 03 — LEADER 2: GOVERNOR H.E. NUON PHARAT (២៩ LEFT CONTENT + ៣០ RIGHT LIGHT PORTRAIT)
#leader-text-page(
  side: "left",
  header-left: "ភាពជាអ្នកដឹកនាំថ្នាក់ខេត្ត",
  header-right: "ឯកឧត្តម នួន ផារ័ត្ន",
  footer-label: "ចក្ខុវិស័យអភិវឌ្ឍន៍ប្រព័ន្ធអេកូឡូស៊ីខេត្តកំពង់ធំ",
  title: "ភាពជាអ្នកដឹកនាំ និងទស្សនវិស័យខេត្ត",
  quote-eyebrow: "ទស្សនវិស័យប្រព័ន្ធអេកូឡូស៊ីខេត្ត",
  quote-txt: "«ប្រព័ន្ធអេកូឡូស៊ីគាំទ្រគឺចាំបាច់ណាស់សម្រាប់ភាពជោគជ័យរបស់ SMEs ហើយគម្រោង InnoLab គឺជា «វេទិកាតភ្ជាប់សហគ្រាសទៅកាន់អ្នករៀបចំគោលនយោបាយ»។»",
  lead-eyebrow: "ស្ពានតភ្ជាប់ថ្នាក់ខេត្ត",
  lead-body: [ឯកឧត្តមអភិបាលខេត្តកំពង់ធំបានចង្អុលបង្ហាញថា ការដោះស្រាយបញ្ហាមូលដ្ឋានទាមទារឱ្យមានស្ពានភ្ជាប់ដោយផ្ទាល់រវាងវិស័យឯកជន និងស្ថាប័នរដ្ឋ ដើម្បីរួមគ្នាពង្រឹងភាពប្រកួតប្រជែងក្នុងខេត្ត។],
  body-content: [
    #line(length: 100%, stroke: 1.2pt + c-teal)
    #v(3mm)
    #text(font: font-display, size: 13pt, weight: 650, fill: c-teal)[បញ្ហាប្រឈមធំៗទាំង ៣ ដែលត្រូវរួមគ្នាដោះស្រាយ]
    #v(2.5mm)
    #line(length: 100%, stroke: 0.45pt + c-sand-dark.transparentize(45%))
    #leader-pillar-row("ក", [ប្រព័ន្ធអេកូឡូស៊ី], [ការតភ្ជាប់រវាងសហគ្រាស ស្ថាប័នគាំទ្រ អ្នកវិនិយោគ និងបណ្តាញទីផ្សារក្នុងតំបន់ ឱ្យដើរទន្ទឹមគ្នា។])
    #line(length: 100%, stroke: 0.45pt + c-sand-dark.transparentize(45%))
    #leader-pillar-row("ខ", [ជំនាញ និងបច្ចេកវិទ្យា], [ការលើកកម្ពស់សមត្ថភាពកែច្នៃ ការវេចខ្ចប់ទំនើប និងការទទួលយកឧបករណ៍ថ្មីៗក្នុងសង្វាក់#box[ផលិតកម្ម។]])
    #line(length: 100%, stroke: 0.45pt + c-sand-dark.transparentize(45%))
    #leader-pillar-row("គ", [ការគ្រប់គ្រងអាជីវកម្ម], [ការរៀបចំផែនការយុទ្ធសាស្ត្រ គណនេយ្យ\u{2060}ភាព និងការអភិវឌ្ឍធនធានមនុស្សរឹងមាំប្រកបដោយ#box[ចីរភាព។]])
    #line(length: 100%, stroke: 0.45pt + c-sand-dark.transparentize(45%))
  ],
)

#light-leader-portrait(
  "/assets/photos/ឯកឧត្តម នួន ផារ័ត្ន.png",
  "ឯកឧត្តម នួន ផារ័ត្ន",
  [អភិបាលនៃគណៈអភិបាលខេត្តកំពង់ធំ],
  "ភាពជាអ្នកដឹកនាំថ្នាក់ខេត្ត · ឯកឧត្តម នួន ផារ័ត្ន",
  [\#ខេត្តកំពង់ធំ],
  [\#ប្រព័ន្ធអេកូឡូស៊ី],
  side: "right",
  portrait-dy: 10mm,
  portrait-h: 294mm,
  portrait-w: 230mm,
  portrait-dx: -3mm,
)

// SPREAD 04 — LEADER 3: SDF DIRECTOR H.E. KY SOKKIM (៣១ LEFT LIGHT PORTRAIT + ៣២ RIGHT CONTENT)
#light-leader-portrait(
  "/assets/photos/ឯកឧត្ដម គី សុខគីម.png",
  "ឯកឧត្ដម គី សុខគីម",
  [នាយកប្រតិបត្តិនៃមូលនិធិអភិវឌ្ឍន៍ជំនាញ (SDF)],
  "ភាពជាដៃគូអភិវឌ្ឍន៍ជំនាញ · ឯកឧត្ដម គី សុខគីម",
  [\#ការអភិវឌ្ឍជំនាញ],
  [\#ភាពជាដៃគូ],
  side: "left",
  portrait-dy: 6mm,
  portrait-h: 297mm,
  portrait-w: 416mm,
  portrait-dx: -108mm,
)

#leader-text-page(
  side: "right",
  header-left: "ភាពជាដៃគូអភិវឌ្ឍន៍ជំនាញ",
  header-right: "ឯកឧត្ដម គី សុខគីម",
  footer-label: "ការអភិវឌ្ឍធនធានមនុស្ស និងសម្ព័ន្ធភាពស្ថាប័ន",
  title: "ទស្សនវិស័យអភិវឌ្ឍន៍ជំនាញ និងសមត្ថភាព",
  quote-eyebrow: "សមត្ថភាព និងធនធានមនុស្សសម្រាប់នវានុវត្តន៍",
  quote-txt: "«ការអភិវឌ្ឍជំនាញ និងការស្ថាបនាសមត្ថភាព គឺជារឿងខ្វះមិនបានសម្រាប់សហគ្រាស ដើម្បីរក្សាភាពប្រកួតប្រជែង និងក្លាយជាកម្លាំងចលករនៃនវានុវត្តន៍ និងការលូតលាស់សេដ្ឋកិច្ចប្រកបដោយចីរ\u{2060}ភាព។»",
  lead-eyebrow: "សម្ព័ន្ធភាពស្ថាប័ន និងភាពជាដៃគូអភិវឌ្ឍន៍",
  lead-body: [គាំទ្រដោយកិច្ចសហការយ៉ាងជិតស្និទ្ធរវាង #kh-em[មូលនិធិអភិវឌ្ឍន៍ជំនាញ (SDF)], #kh-em[សហគ្រិនខ្មែរ (KE)] ដឹកនាំដោយ #kh-em[ឯកឧត្តមបណ្ឌិត ឈៀង វណ្ណមុនិណ្ឌ] និង #kh-em[ASIP] ដើម្បីកសាងគ្រឹះធនធានមនុស្សដល់#box[សហគ្រិន\u{200B}កំពង់ធំ។]],
  body-content: [
    #line(length: 100%, stroke: 1.2pt + c-teal)
    #v(7mm)
    #focal-photo(
      "/assets/chapters/ch02/ph02_partners_stage.jpg",
      w: 100%,
      h: 84mm,
      y-min: 0.08,
      y-max: 0.75,
      x-center: 0.50,
      y-center: 0.42,
      cap: [ស្លាកសញ្ញាភាពជាដៃគូរួមគ្នារបស់គម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ រួមមាន SDF, KE, ASIP និងដៃគូពាក់ព័ន្ធ។],
    )
  ],
)

// ==============================================================================
// SECTION ២.១ SELECTION PROCESS (FOLIOS ៣៣–៣៤): REDESIGNED 2-PAGE SPREAD (REDESIGNED 2-PAGE SPREAD)
// Large crisp 160x90mm innolabPoster hero + 2x2 Funnel Grid on 33;
// Two full-width 160x86mm site verification plates (07.jpg, 15.jpg) on 34!
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: c-paper,
  foreground: join-rule(),
  header: ch2-header("២.១ · ដំណាក់កាលទី ១", "ការជ្រើសរើសសហគ្រាសធុនតូច និងមធ្យម"),
  footer: ch2-footer("left", "១ កក្កដា – ១៥ សីហា ២០២៥ · ផ្ទាំងប្រកាសទទួលពាក្យផ្លូវការ"),
)[
  #section-head("២.១", "ដំណាក់កាលទី ១៖ ការជ្រើសរើសសហគ្រាស")
  #v(heading-gap)
  #narrative[
    ការជ្រើសរើសសហគ្រាសទាំង ២០ ត្រូវបានអនុវត្តជា ៤ ជំហានដោយប្រើលក្ខវិនិច្ឆ័យច្បាស់លាស់ និងយុត្តិធម៌៖
  ]

  #v(4.5mm)
  #block(width: 160mm, height: 90mm, stroke: kpi-stroke, clip: true, below: 0pt)[
    #image("/assets/photos/innolabPoster.jpg", width: 160mm, height: 90mm, fit: "cover")
  ]
  #v(caption-gap)
  #set par(leading: caption-leading, justify: false)
  #text(font: font-body, size: 9.5pt, fill: c-muted)[
    ផ្ទាំងប្រកាសទទួលពាក្យចូលរួមគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ ផ្សព្វផ្សាយជាសាធារណៈតាមបណ្តាញ ASIP, SDF និង KE។
  ]

  #v(5.5mm)
  #text(font: font-display, size: 13.5pt, weight: 600, fill: c-teal)[
    ជំហានជម្រុះសហគ្រាសទាំង ៤ ដំណាក់កាល
  ]
  #v(3.5mm)

  #let funnel-card(num, title, date-txt, desc) = block(
    width: 100%,
    height: 46mm,
    stroke: kpi-stroke,
    radius: 0pt,
    inset: (x: 4mm, y: 3.5mm),
  )[
    #grid(
      columns: (auto, 1fr),
      gutter: 3mm,
      align: horizon,
      text(font: font-display, size: 18pt, weight: 650, fill: c-teal)[#num],
      text(font: font-display, size: 12.5pt, weight: 600, fill: c-teal)[#title],
    )
    #v(1.2mm)
    #text(font: font-body, size: 9pt, fill: c-sand-dark)[#date-txt]
    #v(1.8mm)
    #set par(leading: 9.2pt, justify: false)
    #text(size: 10.8pt, fill: c-charcoal)[#desc]
  ]

  #grid(
    columns: (1fr, 1fr),
    gutter: 4.5mm,
    align: top,
    funnel-card("១១១", [ពាក្យសុំចូលរួមសរុប], "១ កក្កដា – ១៥ សីហា ២០២៥", [ប្រកាសទទួលពាក្យជាសាធារណៈតាមហ្វេសប៊ុក និងតេឡេក្រាមរបស់ ASIP, SDF និង KE។]),
    funnel-card("៥០", [ជាប់វាយតម្លៃបឋម], "១៥ – ១៨ សីហា ២០២៥", [ពិនិត្យឯកសារពាក្យសុំទាំង ១១១ ដើម្បីជម្រុះបឋមបាន ៥០ សហគ្រាស។]),
    funnel-card("២៥", [សម្ភាសនិម្មិត], "២៣ សីហា ២០២៥", [សម្ភាសន៍តាមអនឡាញដើម្បីផ្ទៀងផ្ទាត់សមត្ថភាពប្រតិបត្តិការ និងបញ្ហាប្រឈម។]),
    funnel-card("២០", [ជាប់ជម្រុះចុងក្រោយ], "២ – ៦ កញ្ញា · ប្រកាស ១៣ កញ្ញា", [ចុះជួបផ្ទាល់នៅទីតាំងសហគ្រាសទាំង ២៥ មុនជ្រើសរើសបាន ២០ សហគ្រាស។]),
  )
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: c-paper,
  foreground: join-rule(right: true),
  header: ch2-header("២.១ · ការវាយតម្លៃដល់ទីតាំង", "ពី ២៥ មក ២០ សហគ្រាស"),
  footer: ch2-footer("right", "២–១៣ កញ្ញា ២០២៥ · កម្រងសំណួរ ៥ ផ្នែក"),
)[
  #v(1mm)
  #text(font: font-display, size: 19pt, weight: 650, fill: c-teal)[
    ការចុះផ្ទៀងផ្ទាត់ និងសម្ភាសន៍ផ្ទាល់នៅទីតាំង
  ]
  #v(heading-gap)
  #narrative[
    ចន្លោះថ្ងៃទី ២ ដល់ថ្ងៃទី ៦ ខែកញ្ញា ឆ្នាំ ២០២៥ ក្រុមការងារគម្រោងបានចុះជួបម្ចាស់សហគ្រាសទាំង ២៥ រូបដោយផ្ទាល់ដល់ទីតាំងផលិតកម្ម និងអាជីវកម្ម តាមរយៈ#kh-em[កម្រងសំណួរ ៥ ផ្នែក] មុនប្រកាសលទ្ធផលជាផ្លូវការនៃសហគ្រាសឆ្នើមទាំង ២០ រូបនៅថ្ងៃទី ១៣ ខែកញ្ញា ឆ្នាំ ២០២៥។
  ]

  #v(5mm)

  #focal-photo(
    "/assets/chapters/ch02/ph03_sacha_plant.jpg",
    w: 160mm,
    h: 88mm,
    y-min: 0.02,
    y-max: 0.98,
    x-center: 0.50,
    y-center: 0.44,
    cap: [ការចុះផ្ទៀងផ្ទាត់ផ្ទាល់ដល់ទីតាំងផលិតប្រេងសណ្ដែកផ្កាយ ដើម្បីពិនិត្យដំណើរការផលិតកម្មជាក់ស្តែង។],
  )

  #v(5mm)

  #focal-photo(
    "/assets/chapters/ch02/ph04_sacha_interview.jpg",
    w: 160mm,
    h: 88mm,
    y-min: 0.02,
    y-max: 0.98,
    x-center: 0.50,
    y-center: 0.45,
    cap: [ការសម្ភាសន៍ម្ចាស់សហគ្រាស និងពិនិត្យប្រតិបត្តិការជាក់ស្តែងនៅមូលដ្ឋានខេត្តកំពង់ធំ។],
  )
]

// ==============================================================================
// SPREAD 04 — PAGES 07–08 (FOLIOS ៣៥–៣៦)
// REDESIGNED ZERO-BOX 20-SME CANDIDATE SHOWCASE (NORMALIZED BORDERLESS STUDIO PORTRAITS)
// ==============================================================================

#let c-studio-top = rgb("#D5EAEB")
#let c-studio-mid = rgb("#E9F2F0")
#let c-studio-bot = rgb("#F4ECDA")

#let sme-norm = (
  "10limSaphea.png": (scale_w: 1.1629, h_over_bw: 1.2404, cx: 0.5017, crown: 0.0625),
  "11thongKuy.png": (scale_w: 1.1070, h_over_bw: 1.1807, cx: 0.5092, crown: 0.0625),
  "12vonVong.png": (scale_w: 1.2035, h_over_bw: 1.2837, cx: 0.4733, crown: 0.0703),
  "13nhibSarun-Photoroom.png": (scale_w: 1.1250, h_over_bw: 1.2000, cx: 0.4800, crown: 0.0594),
  "14somSitha-Photoroom.png": (scale_w: 1.1436, h_over_bw: 1.2199, cx: 0.5825, crown: 0.0625),
  "15chemThida-Photoroom.png": (scale_w: 1.3127, h_over_bw: 1.4002, cx: 0.5483, crown: 0.0609),
  "16inLaihout-Photoroom.png": (scale_w: 1.2969, h_over_bw: 1.3833, cx: 0.5283, crown: 0.0609),
  "17pinPhirom-Photoroom.png": (scale_w: 1.1677, h_over_bw: 1.2455, cx: 0.5025, crown: 0.0609),
  "18ouongChanThorn-Photoroom.png": (scale_w: 1.1250, h_over_bw: 1.2000, cx: 0.5400, crown: 0.0750),
  "19youSokunThea-Photoroom.png": (scale_w: 1.2516, h_over_bw: 1.3351, cx: 0.5533, crown: 0.0594),
  "1songSeng.png": (scale_w: 1.3975, h_over_bw: 1.2643, cx: 0.5422, crown: 0.1002),
  "20suongSophorn-Photoroom.png": (scale_w: 1.0906, h_over_bw: 1.1634, cx: 0.5383, crown: 0.0641),
  "2lonChaung.png": (scale_w: 1.6000, h_over_bw: 1.4175, cx: 0.5469, crown: 0.1852),
  "3maoSai.png": (scale_w: 1.2066, h_over_bw: 1.3668, cx: 0.5070, crown: 0.1531),
  "4anLihian.png": (scale_w: 1.5660, h_over_bw: 1.5268, cx: 0.4789, crown: 0.1426),
  "5saoBunO.png": (scale_w: 1.5441, h_over_bw: 1.5561, cx: 0.4664, crown: 0.1566),
  "6oulChomNab.png": (scale_w: 1.5228, h_over_bw: 1.3657, cx: 0.4945, crown: 0.0819),
  "7ponSreyNeang.png": (scale_w: 1.4819, h_over_bw: 1.5097, cx: 0.5164, crown: 0.1656),
  "8sangSokkhieng.png": (scale_w: 1.0350, h_over_bw: 1.1040, cx: 0.5000, crown: 0.0625),
  "9lokKienSry.png": (scale_w: 0.9681, h_over_bw: 1.0326, cx: 0.5442, crown: 0.0594),
)

#let normalized-studio-portrait(
  fname,
  box-w,
  box-h,
  accent: c-teal,
  badge-num: none,
  crown-frac-target: 0.075,
) = {
  let m = sme-norm.at(fname)
  let img-w = box-w * m.scale_w
  let img-h = box-w * m.h_over_bw
  let dx = 0.5 * box-w - m.cx * img-w
  let dy = crown-frac-target * box-h - m.crown * img-h
  block(
    width: box-w,
    height: box-h,
    clip: true,
    stroke: (bottom: 1.5pt + accent),
    fill: gradient.linear(
      angle: 105deg,
      (c-studio-top, 0%),
      (c-studio-mid, 48%),
      (c-studio-bot, 100%),
    ),
  )[
    #if badge-num != none [
      #place(top + left, dx: 2.2mm, dy: 2mm)[
        #text(font: font-display, size: 8.5pt, weight: 650, fill: c-teal.transparentize(38%))[#badge-num]
      ]
    ]
    #place(top + left, dx: dx, dy: dy)[
      #image("/assets/20SME-bgRemove/" + fname, width: img-w, height: img-h)
    ]
  ]
}

#let sme-clean-portrait(fname, num-kh, name, biz, accent: c-teal) = block(width: 35.5mm)[
  #normalized-studio-portrait(fname, 35.5mm, 39.5mm, accent: accent, badge-num: num-kh)
  #v(2mm)
  #set par(leading: 10.5pt, justify: false)
  #text(font: font-display, size: 9.5pt, weight: 650, fill: c-teal)[#name]
  #v(0.7mm)
  #set par(leading: 9.2pt, justify: false)
  #text(font: font-body, size: 8.2pt, fill: c-muted)[#biz]
]

#let sme-spread-masthead(kicker, title, subtitle) = block(width: 100%, height: 27mm)[
  #text(font: font-display, size: 9pt, weight: 600, fill: c-sand-dark)[#kicker]
  #v(1.2mm)
  #text(font: font-display, size: 18.5pt, weight: 650, fill: c-teal)[#title]
  #v(1.2mm)
  #text(font: font-body, size: 9.5pt, fill: c-muted)[#subtitle]
  #place(bottom + left)[
    #line(length: 100%, stroke: 0.6pt + c-sand-dark.transparentize(35%))
  ]
]

// PAGE 07 (LEFT · FOLIO ៣៥) — CANDIDATES ០១–១០ (OPENING OF CONNECTED SHOWCASE)
#page(
  paper: "a4",
  margin: margin-left-page,
  fill: c-paper,
  foreground: join-rule(),
  header: ch2-header("សហគ្រាសឆ្នើមទាំង ២០ នៃរដូវកាលទី ១", "បេក្ខជនលេខ ០១ – ១០"),
  footer: ch2-footer("left", "កម្រងរូបភាពបេក្ខជនជាប់ជម្រុះទាំង ២០ រូប"),
)[
  #sme-spread-masthead(
    "ដំណាក់កាលទី ១ · បេក្ខជនលេខ ០១ – ១០",
    "សហគ្រាសទាំង ២០ ដែលបានជាប់ជម្រុះ",
    "បេក្ខជនចុងក្រោយទាំង ២០ រូប តំណាងឱ្យ ៤ វិស័យស្នូលទូទាំង ៨ ស្រុក-ក្រុងនៃខេត្តកំពង់ធំ។",
  )
  #v(6.5mm)

  #pad(x: 20.75mm)[
    #grid(
      columns: (35.5mm, 35.5mm, 35.5mm),
      gutter: 6mm,
      align: top,
      sme-clean-portrait("1songSeng.png", "០១", "លោក សុង សេង", [សិប្បកម្មផលិតប្រេង#box[សណ្ដែកផ្កាយ]]),
      sme-clean-portrait("2lonChaung.png", "០២", "លោក ឡូន ឆួង", [សហគមន៍ទេសចរណ៍#box[សំបូរព្រៃគុក]]),
      sme-clean-portrait("3maoSai.png", "០៣", "លោក ម៉ៅ សៃ", [កសិដ្ឋាន ម៉ៅ សៃ]),
    )
  ]
  #v(6.5mm)
  #grid(
    columns: (35.5mm, 35.5mm, 35.5mm, 35.5mm),
    gutter: 6mm,
    align: top,
    sme-clean-portrait("4anLihian.png", "០៤", "លោក អាន លីហ៊ាន់", [LCDC Eco Green]),
    sme-clean-portrait("5saoBunO.png", "០៥", "លោក សៅ ប៊ុនអ៊ូ", [អាហារដ្ឋាន #box[តាអូជំនោរស្ទឹងសែន]]),
    sme-clean-portrait("6oulChomNab.png", "០៦", "លោក អុល ចំណាប់", [បច្ចេកវិទ្យាគ្រឿងយន្ត #box[007 AI]]),
    sme-clean-portrait("7ponSreyNeang.png", "០៧", "លោកស្រី ប៉ុង ស្រីនាង", [សហគ្រាសធុនតូច #box[មេគង្គអូឌឺ]]),
  )
  #v(6.5mm)
  #pad(x: 20.75mm)[
    #grid(
      columns: (35.5mm, 35.5mm, 35.5mm),
      gutter: 6mm,
      align: top,
      sme-clean-portrait("8sangSokkhieng.png", "០៨", "លោក សាំង សុខឃៀង", [សិប្បកម្មកែច្នៃចន្ទី #box[អេសអេស ខេអេច]]),
      sme-clean-portrait("9lokKienSry.png", "០៩", "លោក ឡុក គៀនស្រ៊ី", [ក្រុមហ៊ុន #box[ខេ អេស ស៊ីដ] ឯ.ក]),
      sme-clean-portrait("10limSaphea.png", "១០", "លោក លឹម សភា", [សិប្បកម្ម ស្រេង ហ៊ុន]),
    )
  ]
]

// PAGE 08 (RIGHT · FOLIO ៣៦) — CANDIDATES ១១–២០ (MATCHED HORIZONTAL ROWS)
#page(
  paper: "a4",
  margin: margin-right-page,
  fill: c-paper,
  foreground: join-rule(right: true),
  header: ch2-header("សហគ្រាសឆ្នើមទាំង ២០ នៃរដូវកាលទី ១", "បេក្ខជនលេខ ១១ – ២០"),
  footer: ch2-footer("right", "កម្រងរូបភាពបេក្ខជនជាប់ជម្រុះទាំង ២០ រូប"),
)[
  #sme-spread-masthead(
    "បន្ត · បេក្ខជនលេខ ១១ – ២០",
    "សហគ្រាសទាំង ២០ (បេក្ខជនលេខ ១១–២០)",
    "បេក្ខជនឆ្នើមបន្តតំណាងឱ្យកសិ-កែច្នៃ ផលិតផលសហគមន៍ និងសិប្បកម្មច្នៃប្រឌិត។",
  )
  #v(6.5mm)

  #pad(x: 20.75mm)[
    #grid(
      columns: (35.5mm, 35.5mm, 35.5mm),
      gutter: 6mm,
      align: top,
      sme-clean-portrait("11thongKuy.png", "១១", "លោក ថោង កុយ", [សហគមន៍កសិកម្មទំនើប #box[ស្វាយចន្ទីទំរឹង]]),
      sme-clean-portrait("12vonVong.png", "១២", "លោក វន វ៉ុង", [ផលិតជីធម្មជាតិ ១០០% #box[ប្រាសាទសាមគ្គី]]),
      sme-clean-portrait("13nhibSarun-Photoroom.png", "១៣", "លោក ញឹប សារ៉ុន", [សហគ្រាសសហគមន៍ #box[សណ្ដាន់សាមគ្គី]]),
    )
  ]
  #v(6.5mm)
  #grid(
    columns: (35.5mm, 35.5mm, 35.5mm, 35.5mm),
    gutter: 6mm,
    align: top,
    sme-clean-portrait("14somSitha-Photoroom.png", "១៤", "លោកស្រី សោម ស៊ីថា", [កែច្នៃកសិកម្មសហគមន៍ #box[តាំង ក្រូច]]),
    sme-clean-portrait("15chemThida-Photoroom.png", "១៥", "លោកស្រី ចែម ធីតា", [Khmer Pantry]),
    sme-clean-portrait("16inLaihout-Photoroom.png", "១៦", "លោកស្រី អ៉ិន ឡៃហួត", [កែច្នៃស្វាយចន្ទី #box[ជ័យសំបូរ]]),
    sme-clean-portrait("17pinPhirom-Photoroom.png", "១៧", "លោកស្រី ពិន ភិរម្យ", [សិប្បកម្មសុវណ្ណភូមិ]),
  )
  #v(6.5mm)
  #pad(x: 20.75mm)[
    #grid(
      columns: (35.5mm, 35.5mm, 35.5mm),
      gutter: 6mm,
      align: top,
      sme-clean-portrait("18ouongChanThorn-Photoroom.png", "១៨", "លោកស្រី អ៊ួង ចាន់ថន", [សិប្បកម្មកំប្លោក និងអាហារដ្ឋាន #box[បណ្ដែតទឹក]]),
      sme-clean-portrait("19youSokunThea-Photoroom.png", "១៩", "លោកស្រី យូ សុគន្ធា", [ជីទឹកកសិករយើង]),
      sme-clean-portrait("20suongSophorn-Photoroom.png", "២០", "លោក សួង សោភ័ណ", [សិប្បកម្មកែច្នៃត្រី #box[សោភ័ណសុម៉េង]]),
    )
  ]
]

// ==============================================================================
// SPREAD 05 — PAGES 09–10 (FOLIOS ៣៣–៣៤)
// Clean light editorial pages matching Chapter 1 + 0.4pt stroke module triad on Folio 34
// ==============================================================================

// PAGE 09 (LEFT · FOLIO ៣៣) — ២.២ DIRECT PHYSICAL OUTREACH
#page(
  paper: "a4",
  margin: margin-left-page,
  fill: c-paper,
  foreground: join-rule(),
  header: ch2-header("២.២ · ដំណាក់កាលទី ២", "សកម្មភាពចុះផ្សព្វផ្សាយផ្ទាល់"),
  footer: ch2-footer("left", "២៥ កក្កដា ២០២៥ · វិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ"),
)[
  #section-head("២.២", "ដំណាក់កាលទី ២៖ សកម្មភាពចុះផ្សព្វផ្សាយផ្ទាល់")
  #v(4mm)

  #grid(
    columns: (1.02fr, 0.98fr),
    gutter: 6mm,
    align: top,
    [
      #text(font: font-display, size: 10pt, weight: 600, fill: c-sand-dark)[២៥ កក្កដា ២០២៥ · កំឡុងពេលបើកទទួលពាក្យ]
      #v(2.5mm)
      #set par(leading: 10.5pt, justify: false)
      #narrative[
        ត្រូវបានរៀបចំឡើងនៅវិទ្យាស្ថាន\u{200B}ពហុបច្ចេកទេស\u{200B}ខេត្ត\u{200B}កំពង់ធំ ដើម្បីពង្រីកការយល់ដឹងអំពីគម្រោង InnoLab បង្ហាញពីអត្ថប្រយោជន៍ និងតម្លៃសម្រាប់ការអភិវឌ្ឍ SMEs និងជំរុញឱ្យមានការចុះឈ្មោះចូលរួមយ៉ាងផុសផុល។
      ]
      #v(5mm)
      #text(font: font-display, size: 13pt, weight: 600, fill: c-teal)[វាគ្មិន និងភ្ញៀវកិត្តិយសពិសេស]
      #v(2.5mm)
      #set par(leading: 10.5pt, justify: false)
      #list(indent: 0pt, body-indent: 2mm,
        [#kh-em[លោក ឯក ហៀង] — នាយកវិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ],
        [#kh-em[លោក ឈរដិន (Mr. Chorden)] — តំណាងស្ថាប័ន 3CorsEco],
        [#kh-em[លោកស្រី ថេង សុខលាភ] — តំណាងស្ថាប័នដៃគូ],
      )
    ],
    focal-photo(
      "/assets/chapters/ch02/ph05_registration_qa.jpg",
      w: 100%,
      h: 72mm,
      y-min: 0.01,
      y-max: 0.98,
      x-center: 0.48,
      y-center: 0.44,
      cap: [ការចែករំលែកព័ត៌មាន និងសំណួរ-ចម្លើយជាមួយ#box[សហគ្រិន។]],
    ),
  )

  #v(8mm)

  #focal-photo(
    "/assets/chapters/ch02/ph06_top20_launch.jpg",
    w: 160mm,
    h: 86mm,
    y-min: 0.02,
    y-max: 0.79,
    x-center: 0.50,
    y-center: 0.45,
    cap: [ការជួបជុំសហគ្រិនឆ្នើមទាំង ២០ រូប ក្រោយការជ្រើសរើស និងផ្សព្វផ្សាយ មុនចាប់ផ្តើមវគ្គបណ្តុះបណ្តាលសមត្ថភាពស្នូល។],
  )
]

// PAGE 10 (RIGHT · FOLIO ៣៤) — ២.៣ CAPACITY BUILDING OVERVIEW
#page(
  paper: "a4",
  margin: margin-right-page,
  fill: c-paper,
  foreground: join-rule(right: true),
  header: ch2-header("២.៣ · ដំណាក់កាលទី ៣", "ការស្ថាបនាសមត្ថភាពស្នូលទាំង ៣ វគ្គ"),
  footer: ch2-footer("right", "វិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ · ១២០+ ម៉ោង"),
)[
  #section-head("២.៣", "ដំណាក់កាលទី ៣៖ វគ្គបណ្តុះបណ្តាលសមត្ថភាពស្នូល")
  #v(4mm)

  #set par(leading: 10.5pt, justify: false)
  #narrative[
    ដំណាក់កាលទី ៣ ផ្តោតលើការស្ថាបនាសមត្ថភាពស៊ីជម្រៅដល់សហគ្រាសទាំង ២០ រូប តាមរយៈវគ្គបណ្តុះបណ្តាលដោយផ្ទាល់ចំនួន ៣ លើកធំៗនៅវិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ ដែលគ្របដណ្តប់លើជំនាញស្នូលសម្រាប់អាជីវកម្មក្នុងយុគសម័យឌីជីថល។
  ]

  #v(5mm)

  #focal-photo(
    "/assets/chapters/ch02/ph07_kpit_classroom.jpg",
    w: 160mm,
    h: 106.7mm,
    cap: [បរិយាកាសសិក្សា និងពិភាក្សាយ៉ាងសកម្មក្នុងវគ្គបណ្តុះបណ្តាលសមត្ថភាពស្នូលនៅវិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ។],
  )

  #v(5.5mm)
  #text(font: font-display, size: 13.5pt, weight: 600, fill: c-teal)[
    កម្រងវគ្គបណ្តុះបណ្តាលស្នូលទាំង ៣ លើក
  ]
  #v(3.5mm)

  // 3 Rich 0.4pt Soft-Black Stroke-Only Module Cards (zero 45mm white gap!)
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 4.5mm,
    align: top,
    [
      #block(width: 100%, height: 64mm, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.4mm, y: 3.6mm))[
        #sub-title("ក", [ការរចនាគំនិត], size: 12.5pt)
        #v(2.2mm)
        #set par(leading: 9.2pt, justify: false)
        #text(size: 10.6pt, fill: c-muted)[១១ តុលា ២០២៥ · លោក ឈត ឆរ៉ាវុធ]
        #v(2.5mm)
        #text(size: 11pt, fill: c-charcoal)[
          • វិធីសាស្ត្រ Design Thinking\
          • ការវិភាគ SWOT អាជីវកម្ម\
          • ការកំណត់ឱកាសច្នៃប្រឌិតថ្មី
        ]
      ]
    ],
    [
      #block(width: 100%, height: 64mm, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.4mm, y: 3.6mm))[
        #sub-title("ខ", [តម្រូវការអតិថិជន], size: 12.5pt)
        #v(2.2mm)
        #set par(leading: 9.2pt, justify: false)
        #text(size: 10.6pt, fill: c-muted)[២៦ តុលា ២០២៥ · កញ្ញា គឹម កុសុម៉ា]
        #v(2.5mm)
        #text(size: 11pt, fill: c-charcoal)[
          • ផែនទីដំណើរអតិថិជន\
          • «បេសកកម្មសម្ងាត់» ផ្សារថ្មី\
          • កំណត់តម្លៃស្នូលផលិតផល
        ]
      ]
    ],
    [
      #block(width: 100%, height: 64mm, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.4mm, y: 3.6mm))[
        #sub-title("គ", [ការគ្រប់គ្រងគម្រោង], size: 12.5pt)
        #v(2.2mm)
        #set par(leading: 9.2pt, justify: false)
        #text(size: 10.6pt, fill: c-muted)[០៩ វិច្ឆិកា ២០២៥ · លោកស្រី ហួង ភានី]
        #v(2.5mm)
        #text(size: 11pt, fill: c-charcoal)[
          • រៀបចំផែនការសកម្មភាព\
          • កាលវិភាគ និងធនធានគម្រោង\
          • ការបង្វឹក ១-ទល់-១ ផ្ទាល់ខ្លួន
        ]
      ]
    ],
  )
]

// ==============================================================================
// SPREAD 06 — PAGES 11–12 (FOLIOS ៣៥–៣៦): MODULES 1 & 2
// Unified 19pt c-teal headers + 0.4pt stroke score boxes + closed bottom spaces
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: c-paper,
  foreground: join-rule(),
  header: ch2-header("២.៣ · ការស្ថាបនាសមត្ថភាពស្នូល", "វគ្គបណ្តុះបណ្តាលលើកទី ១"),
  footer: ch2-footer("left", "១១ តុលា ២០២៥ · គ្រូបង្គោល លោក ឈត ឆរ៉ាវុធ"),
)[
  #section-head("២.៣.១", "ការរចនាគំនិត (Design Thinking)")
  #v(4mm)

  // Balanced 2-tier full-width flow (eliminates blank lower-left column!)
  #grid(
    columns: (94mm, 1fr),
    gutter: 6mm,
    align: top,
    [
      #text(font: font-display, size: 10pt, weight: 600, fill: c-sand-dark)[១១ តុលា ២០២៥ · គ្រូបង្គោល៖ លោក ឈត ឆរ៉ាវុធ]
      #v(2.2mm)
      #set par(leading: 10.2pt, justify: false)
      #narrative[
        វិធីសាស្ត្រ #kh-em[Design Thinking] បង្រៀនសហគ្រាសឱ្យយកតម្រូវការអ្នកប្រើប្រាស់ជាមជ្ឈមណ្ឌល ដើម្បីបង្កើតដំណោះស្រាយទីផ្សារថ្មី។
      ]
      #v(3mm)
      #text(font: font-display, size: 12.5pt, weight: 600, fill: c-teal)[សកម្មភាពគន្លឹះក្នុងថ្នាក់]
      #v(1.8mm)
      #set par(leading: 10pt, justify: false)
      #list(indent: 0pt, body-indent: 2mm,
        [លំហាត់ពិភាក្សាជាក្រុម],
        [ការវិភាគ #kh-em[SWOT] កំណត់ចំណុចខ្លាំង],
        [កិច្ចការផ្ទាល់ខ្លួនកំណត់ឱកាសច្នៃប្រឌិត],
      )
    ],
    [
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 4mm, y: 3.8mm))[
        #text(font: font-display, size: 9.5pt, weight: 600, fill: c-sand-dark)[លទ្ធផលវាយតម្លៃ (មាត្រដ្ឋាន ៤ ពិន្ទុ)]
        #v(2.5mm)
        #text(font: font-display, size: 20pt, weight: 650, fill: c-teal)[២,៣៧ → ៣,៨៤]
        #v(2mm)
        #text(font: font-body, size: 9.2pt, fill: c-muted)[ការពេញចិត្តសរុប៖ ៣,៥៣ / ៤ ពិន្ទុ]
        #v(3mm)
        #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(55%))
        #v(2.5mm)
        #set par(leading: 9.2pt, justify: false)
        #text(font: font-body, size: 9.2pt, fill: c-charcoal)[សិក្ខាកាមផ្លាស់ប្តូរផ្នត់គំនិតយកអតិថិជនជាគោលមុនចាប់ផ្តើមកែច្នៃផលិតផល។]
      ]
    ],
  )

  #v(4.5mm)

  #focal-photo(
    "/assets/chapters/ch02/ph08_trainer_module1.jpg",
    w: 160mm,
    h: 72mm,
    y-min: 0.02,
    y-max: 0.96,
    x-center: 0.50,
    y-center: 0.36,
    cap: [គ្រូបង្គោលជំរុញឱ្យសហគ្រិនពិនិត្យឡើងវិញលើទម្លាប់ផលិតកម្មចាស់ និងកំណត់គំនិតច្នៃប្រឌិតថ្មី។],
  )

  #v(4.5mm)

  #focal-photo(
    "/assets/chapters/ch02/ph09_swot_exercise.jpg",
    w: 160mm,
    h: 74mm,
    y-min: 0.02,
    y-max: 0.96,
    x-center: 0.50,
    y-center: 0.37,
    cap: [សិក្ខាកាមគូសផែនទី SWOT និងរចនាគំនិតផលិតផលថ្មីលើក្រដាសផ្ទាល់នៅក្នុងថ្នាក់រៀន។],
  )
]

// PAGE 12 (RIGHT · FOLIO ៣៦) — ២.៣.២ MODULE 2 (FIELDWORK SEQUENCE)
#page(
  paper: "a4",
  margin: margin-right-page,
  fill: c-paper,
  foreground: join-rule(right: true),
  header: ch2-header("២.៣ · ការស្ថាបនាសមត្ថភាពស្នូល", "វគ្គបណ្តុះបណ្តាលលើកទី ២"),
  footer: ch2-footer("right", "២៦ តុលា ២០២៥ · គ្រូបង្គោល កញ្ញា គឹម កុសុម៉ា"),
)[
  #section-head("២.៣.២", "ការកំណត់តម្រូវការអតិថិជន និងបទពិសោធន៍ប្រើប្រាស់")
  #v(4mm)
  #grid(
    columns: (1.1fr, 0.9fr),
    gutter: 6mm,
    align: top,
    [
      #text(font: font-display, size: 10pt, weight: 600, fill: c-sand-dark)[២៦ តុលា ២០២៥ · ផ្សារថ្មីខេត្តកំពង់ធំ\ គ្រូបង្គោល៖ កញ្ញា គឹម កុសុម៉ា]
      #v(2.5mm)
      #set par(leading: 10.5pt, justify: false)
      #narrative[
        សិក្ខាកាមសិក្សាពីផែនទីដំណើរអតិថិជន និងអនុវត្តលំហាត់ «បេសកកម្មសម្ងាត់» ចុះសង្កេតឥរិយាបថអ្នកទិញនៅផ្សារថ្មីខេត្តកំពង់ធំ ដើម្បីបែងចែកឱ្យច្បាស់រវាងការស្មានទុក និងតម្រូវការពិតប្រាកដ។
      ]
    ],
    [
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.5mm, y: 3.2mm))[
        #text(font: font-display, size: 9.5pt, weight: 600, fill: c-sand-dark)[ការយល់ដឹង (មាត្រដ្ឋាន ៤ ពិន្ទុ)]
        #v(1.8mm)
        #text(font: font-display, size: 19pt, weight: 650, fill: c-teal)[២,២៥ → ៣,៧០]
        #v(1.2mm)
        #text(font: font-body, size: 9pt, fill: c-muted)[ពេញចិត្តសរុប៖ ៣,៥ / ៤ ពិន្ទុ]
      ]
    ],
  )

  #v(5mm)

  #focal-photo(
    "/assets/chapters/ch02/ph10_kosoma_module2.jpg",
    w: 100%,
    h: 92mm,
    y-min: 0.04,
    y-max: 0.795,
    x-center: 0.50,
    y-center: 0.42,
    cap: [ក្នុងថ្នាក់រៀន — កញ្ញា គឹម កុសុម៉ា បង្រៀនវិធីសាស្ត្រកំណត់តម្លៃស្នូលផលិតផល និងការសង្កេតអតិថិជន។],
  )

  #v(7mm)

  #grid(
    columns: (1fr, 1fr),
    gutter: 5mm,
    align: top,
    cropped-photo(
      "/assets/training/fieldVisit/image copy 2.png",
      w: 77.5mm,
      aspect: 1.5,
      y-start-frac: 0.11,
      y-end-frac: 0.87,
      cap: [នៅផ្សារថ្មី — ពិនិត្យតម្រូវការ និងសាកសួរអតិថិជនផ្ទាល់។],
    ),
    cropped-photo(
      "/assets/training/fieldVisit/image copy 3.png",
      w: 77.5mm,
      aspect: 1.5,
      y-start-frac: 0.11,
      y-end-frac: 0.87,
      cap: [ការសង្កេតផ្ទាល់ — សិក្សាឥរិយាបថទិញ-លក់ជាក់ស្តែងក្នុងទីផ្សារ។],
    ),
  )
]

// ==============================================================================
// SPREAD 07 — PAGES 13–14 (FOLIOS ៣៧–៣៨): MODULE 3 + PRE/POST SYNTHESIS CHART
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: c-paper,
  foreground: join-rule(),
  header: ch2-header("២.៣ · ការស្ថាបនាសមត្ថភាពស្នូល", "វគ្គបណ្តុះបណ្តាលលើកទី ៣"),
  footer: ch2-footer("left", "០៩ វិច្ឆិកា ២០២៥ · គ្រូបង្គោល លោកស្រី ហួង ភានី"),
)[
  #section-head("២.៣.៣", "ការគ្រប់គ្រងគម្រោងច្នៃប្រឌិត")
  #v(heading-gap)
  #text(font: font-display, size: 10pt, weight: 600, fill: c-sand-dark)[
    ០៩ វិច្ឆិកា ២០២៥ · គ្រូបង្គោល៖ លោកស្រី ហួង ភានី · ការបង្វឹកផែនការសកម្មភាព ១-ទល់-១
  ]
  #v(4.5mm)

  #grid(
    columns: (1.1fr, 0.9fr),
    gutter: 6mm,
    align: top,
    [
      #text(font: font-display, size: 13pt, weight: 600, fill: c-teal)[បំប្លែងគំនិតឱ្យក្លាយជាផែនការអនុវត្ត]
      #v(2mm)
      #set par(leading: 10.5pt, justify: false)
      #narrative[
        វគ្គទី ៣ បំពាក់បំប៉នដល់សហគ្រាសនូវក្របខ័ណ្ឌគ្រប់គ្រងគម្រោងស្នូល ដើម្បីប្រែក្លាយគំនិតច្នៃប្រឌិតអរូបីឱ្យទៅជាផែនការសកម្មភាពប្រកបដោយប្រសិទ្ធភាព។ សិក្ខាកាមម្នាក់ៗទទួលការប្រឹក្សា ១-ទល់-១ ដើម្បីកែសម្រួលកាលវិភាគ និងធនធាន។
      ]
    ],
    [
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.5mm, y: 3.2mm))[
        #text(font: font-display, size: 9.5pt, weight: 600, fill: c-sand-dark)[កំណើនការគ្រប់គ្រងគម្រោង]
        #v(1.8mm)
        #text(font: font-display, size: 19pt, weight: 650, fill: c-teal)[២,៥៣ → ៣,៨៨]
        #v(1.2mm)
        #text(font: font-body, size: 9pt, fill: c-muted)[មធ្យមភាគលើមាត្រដ្ឋាន ៤ ពិន្ទុ]
      ]
    ],
  )

  #v(5mm)

  #focal-photo(
    "/assets/chapters/ch02/ph11_team_pitch.jpg",
    w: 100%,
    h: 82mm,
    y-min: 0.03,
    y-max: 0.95,
    x-center: 0.50,
    y-center: 0.42,
    cap: [ក្រុមសិក្ខាកាមឡើងការពារផែនការគម្រោង និងការបែងចែកធនធាននៅចំពោះមុខថ្នាក់រៀន។],
  )

  #v(4.5mm)

  #grid(
    columns: (80mm, 1fr),
    gutter: 6mm,
    align: top,
    focal-photo(
      "/assets/chapters/ch02/ph12_timeline_review.jpg",
      w: 80mm,
      h: 58mm,
      y-min: 0.02,
      y-max: 0.98,
      x-center: 0.53,
      y-center: 0.45,
      cap: [ការបង្ហាញតារាងកាលវិភាគអនុវត្ត និងការទទួលមតិកែលម្អពីគ្រូបង្គោល។],
    ),
    [
      #text(font: font-display, size: 13pt, weight: 600, fill: c-teal)[ជំហានប្រតិបត្តិការគម្រោង]
      #v(2.5mm)
      #set par(leading: 10.5pt, justify: false)
      #list(indent: 0pt, body-indent: 2mm,
        [#kh-em[កំណត់គោលដៅ៖] បែងចែកសកម្មភាពសំខាន់ៗជាជំហានច្បាស់លាស់។],
        [#kh-em[កាលវិភាគ៖] កំណត់ពេលវេលាអនុវត្តជាក់លាក់នៃគម្រោង។],
        [#kh-em[ធនធាន៖] វិភាជន៍ថវិកា និងសម្ភារៈចាំបាច់សម្រាប់គំរូសាក\u{2060}ល្បង។],
      )
    ],
  )
]

// PAGE 14 (RIGHT · FOLIO ៣៨) — CALM EDITORIAL DATA-VISUALIZATION
#page(
  paper: "a4",
  margin: margin-right-page,
  fill: c-paper,
  foreground: join-rule(right: true),
  header: ch2-header("សំយោគលទ្ធផលវគ្គបណ្តុះបណ្តាល", "មាត្រដ្ឋានវាយតម្លៃ ៤ ពិន្ទុ"),
  footer: ch2-footer("right", "២.៣ ការរីកចម្រើនការយល់ដឹងមុន និងក្រោយ"),
)[
  #text(font: font-display, size: 9pt, weight: 600, fill: c-sand-dark)[២.៣ · សំយោគលទ្ធផលវគ្គបណ្តុះបណ្តាលទាំង ៣]
  #v(1.2mm)
  #text(font: font-display, size: 19pt, weight: 650, fill: c-teal)[
    ការប្រៀបធៀបសមត្ថភាពមុន និងក្រោយការបណ្តុះបណ្តាល
  ]
  #v(2.2mm)
  #set par(leading: 10.2pt, justify: true, linebreaks: "simple")
  #text(font: font-body, size: 11.2pt, fill: c-charcoal)[
    ទិន្នន័យវាយតម្លៃដោយផ្ទាល់របស់សិក្ខាកាមលើមាត្រដ្ឋានផ្លូវការពី #kh-em[០ ដល់ ៤ ពិន្ទុ] មុនពេលចូលរៀន និងបន្ទាប់ពីបញ្ចប់វគ្គសិក្សានីមួយៗ៖
  ]

  #v(4.5mm)

  #line(length: 100%, stroke: 0.45pt + c-sand-dark.transparentize(40%))
  #v(2.6mm)
  #grid(
    columns: (auto, auto, 1fr),
    gutter: 6mm,
    align: horizon,
    [
      #box(width: 3.2mm, height: 3.2mm, fill: rgb("#E4E0D5"), baseline: 1pt)
      #h(2mm)
      #text(font: font-body, size: 9.2pt, weight: 500, fill: c-muted)[ពិន្ទុមុនវគ្គបណ្តុះបណ្តាល]
    ],
    [
      #box(width: 3.2mm, height: 3.2mm, fill: c-teal, baseline: 1pt)
      #h(2mm)
      #text(font: font-body, size: 9.2pt, weight: 600, fill: c-teal)[ពិន្ទុក្រោយវគ្គបណ្តុះបណ្តាល]
    ],
    align(right)[
      #text(font: font-display, size: 8.8pt, weight: 600, fill: c-sand-dark)[កំណើនលើមាត្រដ្ឋាន ៤ ពិន្ទុ]
    ],
  )
  #v(2.6mm)
  #line(length: 100%, stroke: 0.45pt + c-sand-dark.transparentize(40%))

  #v(4mm)

  // Calm Architectural Vertical Grouped Bar Chart (Slimmer 11.5mm Bars, Muted Stone Pre vs Deep Teal Post)
  #let chart-h = 54mm
  #let top-pad = 11mm
  #let y-col = 14mm
  #let plot-w = 142mm

  #block(width: 100%, height: chart-h + top-pad + 19mm)[
    #place(top + left, dy: top-pad)[
      #for (val, lbl) in ((4, "៤ ពិន្ទុ"), (3, "៣"), (2, "២"), (1, "១"), (0, "០")) [
        #let y-pos = ((4 - val) / 4.0) * chart-h
        #place(top + left, dy: y-pos - 1.8mm)[
          #text(font: font-body, size: 8.4pt, weight: if val == 4 { 600 } else { 400 }, fill: if val == 4 { c-teal } else { c-muted })[#lbl]
        ]
        #place(top + left, dx: y-col, dy: y-pos)[
          #line(
            length: plot-w,
            stroke: if val == 0 { 1pt + c-teal } else { (paint: rgb("#E2E5E2"), thickness: 0.45pt, dash: if val < 4 { "dashed" } else { none }) },
          )
        ]
      ]
    ]

    #let bar-group(idx, mod-label, title, pre-val, post-val, pre-kh, post-kh, delta-kh) = {
      let col-w = 43mm
      let x0 = y-col + 3mm + idx * (col-w + 4.5mm)
      let bar-w = 11.5mm
      let gap-b = 3.2mm
      let pre-h = (pre-val / 4.0) * chart-h
      let post-h = (post-val / 4.0) * chart-h
      let bars-x = (col-w - (bar-w * 2 + gap-b)) / 2

      place(top + left, dx: x0, dy: 0mm)[
        #block(width: col-w)[
          #align(center)[
            #text(font: font-display, size: 10pt, weight: 650, fill: c-sand-dark)[#delta-kh]
          ]
        ]
      ]

      place(top + left, dx: x0 + bars-x, dy: top-pad)[
        #block(width: bar-w * 2 + gap-b, height: chart-h)[
          #place(bottom + left, dx: 0mm)[
            #rect(width: bar-w, height: pre-h, stroke: none, fill: rgb("#E4E0D5"))
          ]
          #place(bottom + left, dx: 0mm, dy: -pre-h - 1.5mm)[
            #block(width: bar-w)[
              #align(center)[#text(font: font-body, size: 9.2pt, weight: 500, fill: c-muted)[#pre-kh]]
            ]
          ]

          #place(bottom + left, dx: bar-w + gap-b)[
            #rect(width: bar-w, height: post-h, stroke: none, fill: c-teal)
          ]
          #place(bottom + left, dx: bar-w + gap-b, dy: -post-h - 1.5mm)[
            #block(width: bar-w)[
              #align(center)[#text(font: font-display, size: 9.8pt, weight: 650, fill: c-teal)[#post-kh]]
            ]
          ]
        ]
      ]

      place(top + left, dx: x0, dy: top-pad + chart-h + 2.8mm)[
        #block(width: col-w)[
          #align(center)[
            #set par(leading: 9.5pt, justify: false)
            #text(font: font-display, size: 8.5pt, weight: 600, fill: c-sand-dark)[#mod-label]
            #v(0.8mm)
            #text(font: font-display, size: 9.8pt, weight: 600, fill: c-teal)[#title]
          ]
        ]
      ]
    }

    #bar-group(0, "វគ្គទី ១", [ការរចនាគំនិត\ (Design Thinking)], 2.37, 3.84, "២,៣៧", "៣,៨៤", "+១,៤៧ ពិន្ទុ")
    #bar-group(1, "វគ្គទី ២", [ការកំណត់តម្រូវការ\ #box[អតិថិជន និងទីផ្សារ]], 2.25, 3.70, "២,២៥", "៣,៧០", "+១,៤៥ ពិន្ទុ")
    #bar-group(2, "វគ្គទី ៣", [ការគ្រប់គ្រងគម្រោង\ ច្នៃប្រឌិត], 2.53, 3.88, "២,៥៣", "៣,៨៨", "+១,៣៥ ពិន្ទុ")
  ]

  #v(3mm)
  #line(length: 100%, stroke: 1.1pt + c-teal)
  #v(2.5mm)
  #doc-photo(
    "/assets/chapters/ch02/HAK_-10.jpg",
    w: 100%,
    h: 77mm,
    align-pos: horizon + center,
    cap: [ការយកចិត្តទុកដាក់ និងវឌ្ឍនភាពពិតប្រាកដរបស់សហគ្រិនខេត្តកំពង់ធំឆ្លងកាត់វគ្គបណ្តុះបណ្តាលទាំង ៣។],
  )
]

// ==============================================================================
// SPREAD 08 — PAGES 15–16 (FOLIOS ៣៩–៤០): ២.៤ INNOTOUR SIEM REAP
// Closed ~45mm bottom voids + enlarged photos + unified 13pt subtitles
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: c-paper,
  foreground: join-rule(),
  header: ch2-header("២.៤ · ដំណាក់កាលទី ៤", "ដំណើរទស្សនកិច្ចសិក្សា InnoTour"),
  footer: ch2-footer("left", "១៣–១៤ ធ្នូ ២០២៥ · ខេត្តសៀមរាប"),
)[
  #section-head("២.៤", "ដំណើរទស្សនកិច្ចសិក្សា InnoTour នៅខេត្តសៀមរាប")
  #v(heading-gap)
  #text(font: font-display, size: 10.5pt, weight: 600, fill: c-sand-dark)[
    ថ្ងៃទី ១៣–១៤ ខែធ្នូ ឆ្នាំ ២០២៥ · ការផ្លាស់ប្តូរបទពិសោធន៍អន្តរខេត្ត
  ]
  #v(5mm)

  #focal-photo(
    "/assets/chapters/ch02/ph13_innotour_buses.jpg",
    w: 100%,
    h: 80mm,
    y-min: 0.04,
    y-max: 0.79,
    x-center: 0.50,
    y-center: 0.44,
  )
  #v(3.5mm)
  #focal-photo(
    "/assets/chapters/ch02/ph13b_innotour_crafts.jpg",
    w: 100%,
    h: 52.5mm,
    y-min: 0.14,
    y-max: 0.79,
    x-center: 0.50,
    y-center: 0.44,
    cap: [សហគ្រិន និងអ្នកសម្របសម្រួលចុះទស្សនកិច្ចសិក្សា និងសង្កេតប្រតិបត្តិការសហគមន៍ទេសចរណ៍ផ្ទាល់។],
  )

  #v(6mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 8mm,
    align: top,
    [
      #line(length: 100%, stroke: 1.2pt + c-sand-dark)
      #v(3.5mm)
      #text(font: font-display, size: 13.5pt, weight: 600, fill: c-teal)[គោលបំណង និងគោលនយោបាយ]
      #v(2.5mm)
      #set par(leading: 10.5pt, justify: false)
      #narrative[
        ដំណើរទស្សនកិច្ចសិក្សារយៈពេល ២ ថ្ងៃនៅខេត្តសៀមរាប ស្របតាមគោលនយោបាយអភិវឌ្ឍន៍ SMEs ដើម្បីផ្សារភ្ជាប់សហគ្រាសទាំង ២០ ជាមួយគំរូអាជីវកម្មជោគជ័យ និងជំរុញការសាកល្បងនវានុវត្តន៍។
      ]
    ],
    [
      #line(length: 100%, stroke: 1.2pt + c-sand-dark)
      #v(3.5mm)
      #text(font: font-display, size: 13.5pt, weight: 600, fill: c-teal)[ទម្រង់សិក្សាចម្រុះ]
      #v(2.5mm)
      #set par(leading: 10.5pt, justify: false)
      #narrative[
        កម្មវិធីរួមបញ្ចូលគ្នានូវការចុះទស្សនកិច្ចតាមទីតាំង កិច្ចពិភាក្សាដេញដោលជាមួយអតីតសិក្ខាកាម i-Stories ការធ្វើត្រាប់តាមអាជីវកម្ម និងការប្រកួតប្រជែងគំនិតច្នៃប្រឌិតនៅផ្សារអង្គរ។
      ]
    ],
  )
]

// PAGE 16 (RIGHT · FOLIO ៤០) — DAY 1 & DAY 2 DIARY
#page(
  paper: "a4",
  margin: margin-right-page,
  fill: c-paper,
  foreground: join-rule(right: true),
  header: ch2-header("កំណត់ត្រា ២ ថ្ងៃនៅសៀមរាប", "វប្បធម៌ · ម្ហូបអាហារ · ចីរភាព"),
  footer: ch2-footer("right", "២.៤ InnoTour · ថ្ងៃទី ១ និងថ្ងៃទី ២"),
)[
  #v(1mm)
  #sub-title("ថ្ងៃទី ១", [នវានុវត្តន៍វប្បធម៌ និងម្ហូបអាហារ (ប្រាសាទបាគង)], size: 13.5pt)
  #v(2.5mm)
  #set par(leading: 10.5pt, justify: false)
  #narrative[
    ទស្សនកិច្ចនៅប្រាសាទបាគង និងកិច្ចពិភាក្សាជាមួយអតីតសិក្ខាកាម i-Stories ពីរវេទិកា៖ វិស័យសិប្បកម្ម (#kh-em[លោក គួច សេងថៃ] — Anon Cambodia, #kh-em[លោកស្រី ប៉ាន់ សុផានី] — Cultu~Craft) និងវិស័យម្ហូបអាហារ (#kh-em[លោក ពិន ពណ្ណរាយ] — គ្រួសារលតឆា, #kh-em[លោកស្រី សោម ចំណាប់] — វីស៊ី សាច់ក្រកបាត់ដំបង, #kh-em[លោក ភត់ សុផាន់បូរី] — ពេជ្រចិន្តា ហ្វ្រ៊ូត ប្រូដាក់សិន) ព្រមទាំងបេសកកម្មទីផ្សារនៅផ្សារអង្គរ។
  ]

  #v(5mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(45%))
  #v(5mm)

  #sub-title("ថ្ងៃទី ២", [សហគ្រាសចីរភាព និងការធ្វើត្រាប់តាមអាជីវកម្ម], size: 13.5pt)
  #v(2.5mm)
  #set par(leading: 10.5pt, justify: false)
  #narrative[
    ទស្សនកិច្ចនៅមជ្ឈមណ្ឌល #kh-em[សេនទ័រ ដង្គរ (Senteur d'Angkor)] និង #kh-em[ភោជនីយដ្ឋាន ឡាហ្គូន (Lagoon Restaurant)] ផ្តោតលើទំនួលខុសត្រូវសង្គម និងចីរភាព។ ក្នុងលំហាត់ធ្វើត្រាប់តាមអាជីវកម្ម សិក្ខាកាម #kh-em[៦០–៦៥%] វាយតម្លៃកម្រិត ៣ និង #kh-em[៣០–៣៥%] វាយតម្លៃកម្រិត ៤ (មានត្រឹម ៥–១០% នៅកម្រិត ២)។
  ]

  #v(5.5mm)

  #focal-photo(
    "/assets/chapters/ch02/ph14_senteur_angkor.webp",
    w: 100%,
    h: 112mm,
    aspect: 1.499,
    y-min: 0.0,
    y-max: 1.0,
    x-center: 0.50,
    y-center: 0.50,
    cap: [ការសង្កេតខ្សែច្រវាក់ផលិតកម្មម្ហូបអាហារ អនាម័យ និងស្តង់ដារកែច្នៃ ដើម្បីយកបទពិសោធន៍មកអនុវត្តនៅកំពង់ធំ។],
  )
]

// ==============================================================================
// SPREAD 09 — PAGES 17–18 (FOLIOS ៤១–៤២): ២.៥ DOCUMENTARY PHOTO GALLERY (16 STILLS)
// Unified 19pt c-teal 2.5 heading + aligned horizon + bottom rows filling cleanly to 274mm rule
// ==============================================================================

#page(
  paper: "a4",
  margin: (top: 18mm, bottom: 24mm, left: 16mm, right: 10mm),
  fill: c-paper,
  foreground: place(top + left, dx: 16mm, dy: 274mm)[#line(length: 194mm, stroke: 0.55pt + c-sand-dark.transparentize(40%))],
  header: none,
  footer: pad(right: 10mm)[#ch2-footer("left", "២.៥ · ការផលិតវីដេអូឯកសារសហគ្រាសទាំង ២០")],
)[
  #block(height: 15mm, below: 0pt)[
    #section-head("២.៥", "កម្រងរូបភាពឯកសារសហគ្រាស (i-Stories)")
  ]

  #focal-photo(
    "/assets/chapters/ch02/ph15_istories_warehouse.jpg",
    w: 100%,
    h: 92mm,
    y-min: 0.02,
    y-max: 0.98,
    x-center: 0.50,
    y-center: 0.48,
    cap: "ក្រុមផលិតករចុះថត និងសម្ភាសន៍ម្ចាស់សហគ្រាសផ្ទាល់នៅក្នុងឃ្លាំងស្តុកកសិផលខ្នាតធំ។",
  )

  #v(3.5mm)

  #grid(
    columns: (1.28fr, 0.72fr),
    gutter: 3.5mm,
    focal-photo(
      "/assets/chapters/ch02/ph16_istories_shop1.jpg",
      h: 58mm,
      y-min: 0.13,
      y-max: 0.79,
      x-center: 0.50,
      y-center: 0.45,
    ),
    focal-photo(
      "/assets/chapters/ch02/ph17_istories_shop2.jpg",
      h: 58mm,
      y-min: 0.13,
      y-max: 0.79,
      x-center: 0.46,
      y-center: 0.45,
    ),
  )

  #v(3.5mm)

  #grid(
    columns: (0.85fr, 1.2fr, 0.95fr),
    gutter: 3.5mm,
    doc-photo("/assets/training/fieldVisit/image copy 4.png", w: 100%, h: 53mm, align-pos: top + center),
    focal-photo(
      "/assets/chapters/ch02/ph18_istories_mic.jpg",
      h: 53mm,
      y-min: 0.13,
      y-max: 0.79,
      x-center: 0.50,
      y-center: 0.44,
    ),
    focal-photo(
      "/assets/chapters/ch02/ph19_istories_vendor.jpg",
      h: 53mm,
      y-min: 0.13,
      y-max: 0.79,
      x-center: 0.50,
      y-center: 0.42,
    ),
  )
  #v(caption-gap)
  #text(font: font-body, size: 9pt, fill: c-muted)[
    សកម្មភាពចុះថតវីដេអូឯកសារចំនួន ២០ ភាគ ដើម្បីចងក្រងឬសគល់នៃការតស៊ូ និងភាពជោគជ័យរបស់សហគ្រាសនៅទីតាំងពិតប្រាកដ។
  ]
]

#page(
  paper: "a4",
  margin: (top: 18mm, bottom: 24mm, left: 10mm, right: 16mm),
  fill: c-paper,
  foreground: place(top + left, dx: 0mm, dy: 274mm)[#line(length: 194mm, stroke: 0.55pt + c-sand-dark.transparentize(40%))],
  header: none,
  footer: pad(left: 10mm)[#ch2-footer("right", "បណ្ណសាររស់នៃផលិតកម្មកសិ-ឧស្សាហកម្ម និងសិប្បកម្ម")],
)[
  #block(height: 15mm, below: 0pt)[
    #align(right)[
      #text(font: font-display, size: 13pt, weight: 600, fill: c-teal)[ទិដ្ឋភាពសហគ្រាសទាំង ១៦ រូបភាពឯកសារពិតប្រាកដ]
    ]
  ]

  #focal-photo(
    "/assets/chapters/ch02/ph20_istories_oil_founder.jpg",
    w: 100%,
    h: 92mm,
    y-min: 0.04,
    y-max: 0.795,
    x-center: 0.50,
    y-center: 0.42,
    cap: [ការផ្តិតយកសំឡេង និងស្នាដៃពិតរបស់ម្ចាស់សិប្បកម្មកំពង់ធំ ដើម្បីផ្សព្វផ្សាយលើបណ្តាញ ASIP និងសារព័ត៌មានដៃគូ។],
  )

  #v(3.5mm)

  #grid(
    columns: (0.8fr, 1.3fr, 0.9fr),
    gutter: 3.5mm,
    doc-photo("/assets/training/fieldVisit/image copy 5.png", w: 100%, h: 58mm, align-pos: top + center),
    focal-photo(
      "/assets/chapters/ch02/ph21_greenhouse.jpg",
      h: 58mm,
      y-min: 0.02,
      y-max: 0.98,
      x-center: 0.50,
      y-center: 0.50,
    ),
    focal-photo(
      "/assets/chapters/ch02/ph22_bottling_worker.jpg",
      h: 58mm,
      y-min: 0.02,
      y-max: 0.98,
      x-center: 0.56,
      y-center: 0.44,
    ),
  )

  #v(3.5mm)

  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 3.5mm,
    focal-photo(
      "/assets/chapters/ch02/ph23_sacha_seeds.jpg",
      h: 25.5mm,
      y-min: 0.14,
      y-max: 0.86,
      x-center: 0.50,
      y-center: 0.48,
    ),
    focal-photo(
      "/assets/chapters/ch02/ph24_bottling_line.jpg",
      h: 25.5mm,
      y-min: 0.24,
      y-max: 0.88,
      x-center: 0.50,
      y-center: 0.56,
    ),
    focal-photo(
      "/assets/chapters/ch02/ph25_field_filming.jpg",
      h: 25.5mm,
      y-min: 0.08,
      y-max: 0.74,
      x-center: 0.50,
      y-center: 0.41,
    ),
  )
  #v(3mm)
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 3.5mm,
    focal-photo(
      "/assets/chapters/ch02/ph26_floating_restaurant.jpg",
      h: 24.5mm,
      y-min: 0.20,
      y-max: 0.86,
      x-center: 0.50,
      y-center: 0.52,
    ),
    cropped-photo("/assets/photos/DSC_8462.jpg", w: 59mm, aspect: 1.5, y-start-frac: 0.14, y-end-frac: 0.76),
    cropped-photo("/assets/photos/DSC_8464.jpg", w: 59mm, aspect: 1.5, y-start-frac: 0.14, y-end-frac: 0.76),
  )
  #v(caption-gap)
  #text(font: font-body, size: 9pt, fill: c-muted)[
    ទិដ្ឋភាពផលិតកម្មជាក់ស្តែង (ឃ្លាំងវេចខ្ចប់ ខ្សែសង្វាក់ច្រកដប ផ្ទះសំណាញ់ ស្វាយចន្ទី និងសហគមន៍ទេសចរណ៍)។
  ]
]

// ==============================================================================
// SPREAD 10 — PAGES 19–20 (FOLIOS ៤៣–៤៤): ២.៦ MENTORSHIP & PROTOTYPING
// Unified 19pt title, 13pt sub-titles, + smooth i-ii style c-paper top blend on bottom panorama
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: c-paper,
  background: mentoring-crop(),
  foreground: join-rule(dark: true),
  header: ch2-header("២.៦ · ដំណាក់កាលទី ៦", "វគ្គពិសោធន៍នវានុវត្តន៍ និងការប្រឹក្សា"),
  footer: ch2-footer("left", "ការបង្វឹក ១ ទល់ ១ និងការអភិវឌ្ឍគំរូសាកល្បង", dark: true),
)[
  #section-head("២.៦", "វគ្គពិសោធន៍នវានុវត្តន៍ ការប្រឹក្សា និងការណែនាំ")
  #v(heading-gap)
  #set par(leading: 10.5pt, justify: false)
  #narrative[
    ការប្រឹក្សា និងការណែនាំត្រូវបានអនុវត្តជាប់ជាប្រចាំទាំងតាមអនឡាញ និងដោយផ្ទាល់ ដើម្បីគាំទ្រសហគ្រាសទាំង ២០ ឆ្លងកាត់ដំណាក់កាលអនុវត្តស្នូលទាំង ៣៖
  ]

  #v(5mm)

  #grid(columns: (48mm, 1fr), column-gutter: 6mm, row-gutter: 5mm,
    [#sub-title("ក", [ដំណាក់កាលសិក្សា], size: 13pt)],
    [
      #narrative[
        សហគ្រាសរចនា និងដំណើរការការពិសោធន៍ផ្ទាល់ខ្លួន ដោយមានការណែនាំកែសម្រួលជាបន្តបន្ទាប់។
      ]
    ],
    [#sub-title("ខ", [គំរូសាកល្បង], size: 13pt)],
    [
      #narrative[
        ប្រមូលទិន្នន័យអតិថិជន កសាងទម្រង់តំណាងអតិថិជន និងផ្ទៀងផ្ទាត់គំរូសាក\u{2060}ល្បងដំបូង។
      ]
    ],
    [#sub-title("គ", [ការហាត់សមបទបង្ហាញ], size: 13pt)],
    [
      #narrative[
        រៀបចំស្លាយ និងហាត់សម (Mock Pitching) ដើម្បីកសាងទំនុកចិត្តមុនថ្ងៃប្រកួតផ្តាច់ព្រ័ត្រ។
      ]
    ],
  )

  #place(top + left, dy: 243mm)[
    #set par(leading: 6.5pt, justify: false)
    #text(size: 9.5pt, fill: rgb("#F4F5F2"))[ការហាត់សម និងការផ្លាស់ប្តូរមតិកែលម្អជាក្រុមរវាងសហគ្រិន និងគ្រូណែនាំ មុនថ្ងៃឡើងបង្ហាញគម្រោងផ្លូវការ។]
  ]
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: c-paper,
  background: mentoring-crop(right: true),
  foreground: join-rule(right: true, dark: true),
  header: ch2-header("ការអនុវត្តគំរូសាកល្បង និងការហាត់សម", "បញ្ហាប្រឈម និងលទ្ធផលវិជ្ជមាន"),
  footer: ch2-footer("right", "២.៦ ការប្រឹក្សា និងបង្វឹកជំនាញបទបង្ហាញ", dark: true),
)[
  #v(1mm)
  #text(font: font-display, size: 19pt, weight: 650, fill: c-teal)[
    ការអនុវត្តគំរូសាកល្បង និងសមិទ្ធផលបង្វឹក
  ]
  #v(3.5mm)

  #grid(
    columns: (1fr, 1fr),
    gutter: 6mm,
    align: top,
    focal-photo(
      "/assets/chapters/ch02/ph27_mentorship_table.jpg",
      w: 100%,
      h: 58mm,
      y-min: 0.13,
      y-max: 0.79,
      x-center: 0.52,
      y-center: 0.46,
      cap: [ការកត់ត្រាទិន្នន័យ និងការវិភាគទីផ្សារអំឡុងវគ្គប្រឹក្សា។],
    ),
    focal-photo(
      "/assets/chapters/ch02/ph28_prototype_review.jpg",
      w: 100%,
      h: 58mm,
      y-min: 0.12,
      y-max: 0.79,
      x-center: 0.50,
      y-center: 0.45,
      cap: [ការពិភាក្សាដោះស្រាយបញ្ហា និងកែសម្រួលគំរូសាកល្បង។],
    ),
  )

  #v(4mm)
  #text(font: font-display, size: 13.5pt, weight: 600, fill: c-teal)[
    បញ្ហាប្រឈមក្នុងការអនុវត្ត និងលទ្ធផលផ្លាស់ប្តូរ
  ]
  #v(heading-gap)

  #grid(
    columns: (1fr, 1fr),
    gutter: 7mm,
    align: top,
    [
      #text(font: font-display, size: 12.5pt, weight: 600, fill: c-teal)[បញ្ហាប្រឈមជាក់ស្តែង]
      #v(2.5mm)
      #set par(leading: 10.5pt, justify: false)
      #narrative[
        សហគ្រាសមួយចំនួនជួបប្រទះការលំបាកក្នុងការប្រមូល និងវិភាគទិន្នន័យអតិថិជនឱ្យបានស៊ីជម្រៅ ភាពស្មុគស្មាញក្នុងការបំប្លែងគំនិតទៅជាគំរូសាកល្បងជាក់ស្តែង និងការបែងចែកពេលវេលា។
      ]
    ],
    [
      #text(font: font-display, size: 12.5pt, weight: 600, fill: c-teal)[សមិទ្ធផលនៃការបង្វឹក]
      #v(2.5mm)
      #set par(leading: 10.5pt, justify: false)
      #narrative[
        កម្មវិធីបានជួយពង្រឹងការយល់ដឹងយ៉ាងស៊ីជម្រៅពីដំណើរការនវានុវត្តន៍ កែលម្អសមត្ថភាពស្រាវជ្រាវទីផ្សារ ធ្វើឱ្យគំរូសាកល្បងរឹងមាំ និងបង្កើនទំនុកចិត្តពេលធ្វើបទបង្ហាញ។
      ]
    ],
  )
]

// ==============================================================================
// SPREAD 11 — PAGES 21–22 (FOLIOS ៤៥–៤៦): STAGE 7 FINAL PITCH ARENA & TOP 7
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: c-paper,
  foreground: join-rule(),
  header: ch2-header("២.៧ · ដំណាក់កាលទី ៧", "ទិវាប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ"),
  footer: ch2-footer("left", "២១ មីនា ២០២៦ · អ្នកចូលរួម ១៦៣ នាក់"),
)[
  #section-head("២.៧", "ថ្ងៃប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ")
  #v(2mm)
  #text(font: font-display, size: 10.5pt, weight: 600, fill: c-sand-dark)[
    ថ្ងៃទី ២១ ខែមីនា ឆ្នាំ ២០២៦ · ម៉ោង ៨:០០ ព្រឹក – ៥:០០ រសៀល · អ្នកចូលរួមសរុប ១៦៣ នាក់
  ]
  #v(5mm)

  #cropped-photo(
    "/assets/chapters/ch02/final_pitch.png",
    w: 160mm,
    aspect: 1.44,
    y-start-frac: 0.0,
    y-end-frac: 1.0,
    x-start-frac: 0.04,
    x-end-frac: 1.0,
    cap: [បេក្ខជនឡើងធ្វើបទបង្ហាញជាមួយគំរូសាកល្បងជាក់ស្តែងលើឆាកផ្តាច់ព្រ័ត្រ នៅវិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ។],
  )

  #v(5.5mm)
  #grid(
    columns: (1.05fr, 0.95fr),
    gutter: 6mm,
    align: top,
    [
      #text(font: font-display, size: 13pt, weight: 600, fill: c-teal)[គណៈអធិបតី និងគណៈកម្មការវាយតម្លៃ]
      #v(2.5mm)
      #set par(leading: 10.5pt, justify: false)
      #narrative[
        មានការចូលរួមពីតំណាងដ៏ខ្ពង់ខ្ពស់របស់ #kh-em[ឯកឧត្តម វង្សី វិស្សុត], #kh-em[ឯកឧត្ដម គី សុខគីម], #kh-em[ឯកឧត្តម ហាន កុសល] (អភិបាលរងខេត្ត) និង #kh-em[ឯកឧត្តមបណ្ឌិត ឈាង វណ្ណារិទ្ធ] (ប្រធានក្រុមប្រឹក្សាភិបាល ASIP)។
      ]
      #v(4mm)
      #text(font: font-display, size: 12pt, weight: 600, fill: c-teal)[គណៈកម្មការវាយតម្លៃ៖]
      #v(1.5mm)
      #set par(leading: 10.5pt, justify: false)
      #narrative[
        លោកស្រី ប៉ែន បុប្ផា · លោកស្រី ឆេង សុគន្ធ\
        លោក គង់ មាន · លោក តាន់ វិជ្ជា
      ]
    ],
    cropped-photo(
      "/assets/training/fieldVisit/image copy 11.png",
      w: 73mm,
      aspect: 1.38,
      y-start-frac: 0.14,
      y-end-frac: 0.85,
      cap: [ថ្នាក់ដឹកនាំ និងតំណាងស្ថាប័នរៀបចំវគ្គផ្តាច់ព្រ័ត្រ។],
    ),
  )

  #v(7mm)
]

// PAGE 22 (RIGHT · FOLIO ៤៦) — TWO-ROUND MECHANISM & TOP 7 SHORTLIST
#page(
  paper: "a4",
  margin: margin-right-page,
  fill: c-paper,
  foreground: join-rule(right: true),
  header: ch2-header("យន្តការប្រកួតប្រជែង ២ ជុំ", "បេក្ខជនឆ្នើមទាំង ៧ រូប"),
  footer: ch2-footer("right", "២.៧ ថ្ងៃប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ · វគ្គជម្រុះ"),
)[
  #text(font: font-display, size: 19pt, weight: 650, fill: c-teal)[
    យន្តការប្រកួតប្រជែង ២ ជុំ និងការជម្រុះចុងក្រោយ
  ]
  #v(4.5mm)

  #grid(
    columns: (1fr, 1fr),
    gutter: 7mm,
    align: top,
    [
      #line(length: 100%, stroke: 1.5pt + c-teal)
      #v(2.5mm)
      #text(font: font-display, size: 12.5pt, weight: 600, fill: c-teal)[ជុំទី ១ · បទបង្ហាញ ៥ នាទី]
      #v(2mm)
      #set par(leading: 10pt, justify: true, linebreaks: "simple")
      #text(font: font-body, size: 11pt, fill: c-charcoal)[
        សហគ្រាសទាំង ២០ ធ្វើបទបង្ហាញ ៥ នាទីក្នុងម្នាក់ ដោយបូក\u{200B}បញ្ចូលពិន្ទុគណៈកម្មការ ការបោះ\u{200B}ឆ្នោតពីទស្សនិកជន និងពិន្ទុវគ្គបណ្តុះបណ្តាល\u{2060}។
      ]
    ],
    [
      #line(length: 100%, stroke: 1.5pt + c-sand-dark)
      #v(2.5mm)
      #text(font: font-display, size: 12.5pt, weight: 600, fill: c-teal)[ជុំទី ២ · សំណួរ និងចម្លើយ]
      #v(2mm)
      #set par(leading: 10pt, justify: true, linebreaks: "simple")
      #text(font: font-body, size: 11pt, fill: c-charcoal)[
        បេក្ខជនឆ្នើមទាំង ៧ រូបដែលជាប់ឈ្មោះខ្លី ឡើងការពារគម្រោងក្នុងវគ្គសំណួរ-ចម្លើយដាច់ដោយឡែកជាមួយគណៈកម្មការ មុនជ្រើសជ័យលាភីទាំង ៣។
      ]
    ],
  )

  #v(6.5mm)
  #line(length: 100%, stroke: 0.45pt + c-sand-dark.transparentize(40%))
  #v(4mm)
  #text(font: font-display, size: 13.5pt, weight: 600, fill: c-teal)[
    បេក្ខជនឆ្នើមទាំង ៧ រូបនៃវគ្គជុំទី ២
  ]
  #v(5mm)

  #grid(
    columns: (35.5mm, 35.5mm, 35.5mm, 35.5mm),
    gutter: 6mm,
    align: top,
    sme-clean-portrait("10limSaphea.png", "០១", "លោក លឹម សភា", [សិប្បកម្ម ស្រេង ហ៊ុន]),
    sme-clean-portrait("9lokKienSry.png", "០២", "លោក ឡុក គៀនស្រ៊ី", [ក្រុមហ៊ុន #box[ខេ អេស ស៊ីដ] ឯ.ក]),
    sme-clean-portrait("17pinPhirom-Photoroom.png", "០៣", "លោកស្រី ពិន ភិរម្យ", [សិប្បកម្មសុវណ្ណភូមិ]),
    sme-clean-portrait("4anLihian.png", "០៤", "លោក អាន លីហ៊ាន់", [LCDC Eco Green]),
  )

  #v(7mm)

  #pad(x: 20.75mm)[
    #grid(
      columns: (35.5mm, 35.5mm, 35.5mm),
      gutter: 6mm,
      align: top,
      sme-clean-portrait("16inLaihout-Photoroom.png", "០៥", "លោកស្រី អ៉ិន ឡៃហួត", [កែច្នៃស្វាយចន្ទី #box[ជ័យសំបូរ]]),
      sme-clean-portrait("6oulChomNab.png", "០៦", "លោក អុល ចំណាប់", [បច្ចេកវិទ្យាគ្រឿងយន្ត #box[007 AI]]),
      sme-clean-portrait("15chemThida-Photoroom.png", "០៧", "លោកស្រី ចែម ធីតា", [Khmer Pantry]),
    )
  ]
]

// ==============================================================================
// SPREAD 12 — PAGES 27–28 (FOLIOS ៥១–៥២): GRAND FINALE AWARDS & TOP 3 CHAMPIONS
// Confirmed White Editorial Spread ("Core Services" Left + "Expert Team" 3-Col White Right)
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: white,
  background: [
    #place(top + left, dy: 64mm)[
      #block(width: 210mm, height: 84mm, clip: true)[
        #place(top + center, dy: -6mm)[
          #image("/assets/chapters/ch02/image_copy_8.png", width: 210mm, height: 106mm, fit: "cover")
        ]
      ]
    ]
  ],
  foreground: join-rule(),
  header: ch2-header("២.៧ · លទ្ធផលផ្តាច់ព្រ័ត្រ", "ជ័យលាភីកំពូល និងពានរង្វាន់ពិសេស"),
  footer: ch2-footer("left", "៤៨,០០០,០០០ រៀល · ជោគជ័យរដូវកាលទី ១"),
)[
  #v(2mm)
  #set par(leading: 11pt, justify: false)
  #text(font: font-display, size: 21pt, weight: 650, fill: c-teal)[
    ជ័យលាភីកំពូល និងពានរង្វាន់ពិសេស
  ]
  #v(2mm)
  #text(size: 11pt, fill: c-muted)[ពិធីបិទបញ្ចប់ និងប្រកាសជ័យលាភីរដូវកាលទី ១ · មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ]

  #v(104mm)
  #text(size: 9.2pt, fill: c-muted)[
    រូបភាពអនុស្សាវរីយ៍ដ៏រីករាយរបស់ថ្នាក់ដឹកនាំ គណៈកម្មការ និងបេក្ខជនទាំង ២០ រូបជាមួយពានរង្វាន់ និងវិញ្ញាបនបត្រជ័យលាភី។
  ]
  #v(5mm)

  #let fin-pillar(icon-name, big-val, title, desc) = [
    #lucide(icon-name, color: c-teal, size: 18pt)
    #v(2.5mm)
    #text(font: font-display, size: 16pt, weight: 650, fill: c-teal)[#big-val]
    #v(1mm)
    #text(size: 10.5pt, weight: 600, fill: c-sand-dark)[#title]
    #v(1.5mm)
    #set par(leading: 8.8pt, justify: false)
    #text(size: 9.5pt, fill: c-charcoal)[#desc]
  ]
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 6mm,
    align: top,
    fin-pillar("award", "៤៨ លាន រៀល", "ទឹកប្រាក់រង្វាន់សរុប", "១៦,០០០,០០០ រៀល ក្នុងមួយសហគ្រាសជ័យលាភីកំពូលទាំង ៣។"),
    fin-pillar("users", "២០ សហគ្រាស", "បេក្ខជនចុងក្រោយ", "ទទួលវិញ្ញាបនបត្របញ្ជាក់ការចូលរួម និងកាដូអនុស្សាវរីយ៍គ្រប់រូប។"),
    fin-pillar("sparkles", "៣ + ២ រូប", "ជ័យលាភី និងពានពិសេស", "កំពូលទាំង ៣ រូប រួមជាមួយពានរង្វាន់លើកទឹកចិត្តពិសេសចំនួន ២ ទៀត។"),
  )

  #v(6mm)
  #line(length: 100%, stroke: 0.45pt + c-sand-dark.transparentize(45%))
  #v(3.5mm)
  #set par(leading: 9.8pt, justify: true, linebreaks: "simple")
  #text(size: 11pt, fill: c-charcoal)[
    ជោគជ័យនៅថ្ងៃប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ គឺជាសមិទ្ធផលនៃការខិតខំប្រឹងប្រែង និងការផ្លាស់ប្តូរផ្នត់គំនិតរបស់សហគ្រិនខេត្តកំពង់ធំអស់រយៈពេលជាច្រើនខែ ដើម្បីកសាងដំណោះស្រាយអាជីវកម្មថ្មីៗប្រកបដោយ\u{200B}មោទនភាព។
  ]
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: white,
  foreground: join-rule(right: true),
  header: ch2-header("ជ័យលាភីឆ្នើមរដូវកាលទី ១", "កំពូលទាំង ៣ និងពានពិសេស"),
  footer: ch2-footer("right", "មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · រដូវកាលទី ១"),
)[
  #v(2mm)
  #set par(leading: 11pt, justify: false)
  #text(font: font-display, size: 21pt, weight: 650, fill: c-teal)[
    ម្ចាស់ជ័យលាភីឆ្នើមទាំង ៣ រូប
  ]
  #v(2mm)
  #text(size: 10.5pt, fill: c-muted)[សហគ្រាសឆ្នើមប្រចាំរដូវកាលទី ១ និងពានរង្វាន់លើកទឹកចិត្តពិសេស]
  #v(6mm)

  #let champ-col(fname, rank, person, org, accent) = block(width: 100%)[
    #line(length: 100%, stroke: 1.5pt + accent)
    #v(2.5mm)
    #normalized-studio-portrait(fname, 50mm, 57mm, accent: c-sand-dark)
    #v(3.5mm)
    #set par(leading: 9.5pt, justify: false)
    #text(size: 10pt, weight: 600, fill: c-sand-dark)[#rank]
    #v(1mm)
    #text(font: font-display, size: 12.2pt, weight: 650, fill: c-teal)[#person]
    #v(2mm)
    #line(length: 100%, stroke: 0.4pt + c-charcoal.transparentize(82%))
    #v(2mm)
    #text(size: 9.2pt, fill: c-muted)[#org]
    #v(1.8mm)
    #text(font: font-display, size: 11.5pt, weight: 650, fill: c-teal)[១៦,០០០,០០០ រៀល]
  ]

  #grid(
    columns: (50mm, 50mm, 50mm),
    gutter: 5mm,
    align: top,
    champ-col("9lokKienSry.png", "ជ័យលាភីលេខ ១", "លោក ឡុក គៀនស្រ៊ី", "ក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក", c-sand-dark),
    champ-col("17pinPhirom-Photoroom.png", "ជ័យលាភីលេខ ២", "លោកស្រី ពិន ភិរម្យ", "សិប្បកម្មសុវណ្ណភូមិ", c-teal),
    champ-col("6oulChomNab.png", "ជ័យលាភីលេខ ៣", "លោក អុល ចំណាប់", "បច្ចេកវិទ្យាគ្រឿងយន្ត 007 AI", c-teal),
  )

  #v(11mm)
  #line(length: 100%, stroke: 0.6pt + c-sand-dark.transparentize(35%))
  #v(4.5mm)
  #text(font: font-display, size: 13.5pt, weight: 650, fill: c-teal)[ពានរង្វាន់ពិសេសលើកទឹកចិត្ត]
  #v(5mm)

  #let special-col(fname, badge, person, org) = grid(
    columns: (34mm, 1fr),
    gutter: 4.5mm,
    align: horizon,
    normalized-studio-portrait(fname, 34mm, 38.5mm, accent: c-sand-dark),
    [
      #set par(leading: 9.5pt, justify: false)
      #text(size: 9pt, weight: 600, fill: c-sand-dark)[#badge]
      #v(1.2mm)
      #text(font: font-display, size: 12pt, weight: 650, fill: c-teal)[#person]
      #v(1mm)
      #text(size: 9.5pt, fill: c-muted)[#org]
    ],
  )

  #grid(
    columns: (1fr, 1fr),
    gutter: 6mm,
    special-col("4anLihian.png", "សហគ្រិនសកម្ម", "លោក អាន លីហ៊ាន់", "LCDC Eco Green"),
    special-col("2lonChaung.png", "សហគ្រិនមានប្រជាប្រិយភាព", "លោក ឡូន ឆួង", [សហគមន៍ទេសចរណ៍ #box[សំបូរព្រៃគុក]]),
  )
]
