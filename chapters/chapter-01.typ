#import "../styles.typ": *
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
    let vis = 148mm
    place(top + left, dy: vis)[
      #block(width: 210mm, height: 297mm - vis, clip: true, spacing: 0pt)[
        #place(top + left, dx: -30mm, dy: 142mm - vis)[
          #image("/assets/training/training4/final-pitch.png", width: 270mm, height: 155mm, fit: "cover")
        ]
      ]
    ]
    place(top + left, dy: vis)[
      #rect(
        width: 210mm,
        height: 28mm,
        stroke: none,
        fill: gradient.linear(
          angle: 90deg,
          (c-paper, 0%),
          (c-paper.transparentize(20%), 38%),
          (c-paper.transparentize(100%), 100%),
        ),
      )
    ]
    photo-fade(250mm, 47mm)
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
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm),
  fill: c-teal,
  background: [
    #image("/assets/chapter-openers/ch01-elephant-dimmed.jpg", width: 210mm, height: 297mm)
    #place(top + left, dx: 5mm, dy: 154mm)[
        #grid(
          columns: (auto, auto),
          gutter: 4mm,
          text(size: 400pt, weight: 400, fill: c-teal.transparentize(100%), stroke: 1.25pt + rgb("#9CB7B9"))[០],
          text(size: 400pt, weight: 400, fill: rgb("#9CB7B9"))[១],
        )
      ]
  ],
  foreground: place(top + left, dx: 22mm, dy: 274mm)[
    #line(length: 188mm, stroke: 0.55pt + c-sand-light)
  ],
  header: none,
  footer: ch-footer("left", "ជំពូក ០១ · ទិដ្ឋភាពទូទៅ និងក្របខ័ណ្ឌយុទ្ធសាស្ត្រគម្រោង", "០១", on-photo: true),
)[
  #metadata([ទិដ្ឋភាពទូទៅ និងក្របខ័ណ្ឌយុទ្ធសាស្ត្រគម្រោង]) <ch-01>
  #v(26mm)
  #let opener-size = 40pt
  #text(size: opener-size, weight: 650, fill: white)[ជំពូក ០១]
  #v(5mm)
  #set par(leading: 13.5pt, justify: false)
  #text(size: opener-size, weight: 650, fill: white)[
    ទិដ្ឋភាពទូទៅ និង\
    ក្របខ័ណ្ឌយុទ្ធសាស្ត្រគម្រោង
  ]
]

#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm),
  fill: white,
  foreground: place(top + left, dy: 274mm)[
    #line(length: 188mm, stroke: 0.55pt + c-sand-dark.transparentize(40%))
  ],
  header: none,
  footer: ch-footer("right", "ខេត្តកំពង់ធំ · និមិត្តរូប និងទីតាំងយុទ្ធសាស្ត្រ", "០២"),
)[
  #v(16mm)
  #body-paragraph[
    ជំពូកទី ១ នេះ គឺជាការបង្ហាញអំពីបរិបទភូមិសាស្ត្រ និងសេដ្ឋកិច្ចខេត្តកំពង់ធំ ព្រមទាំងការដាក់ចេញនូវក្របខ័ណ្ឌយុទ្ធសាស្ត្រ និងសសរស្តម្ភគន្លឹះទាំង ៥ នៃគម្រោង #kh-em[មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ (InnoLab)] ក្នុងគោលបំណងដោះស្រាយបញ្ហាប្រឈមជាប្រព័ន្ធ និងពង្រឹងសមត្ថភាពសហគ្រាសធុនតូច និងមធ្យម ឆ្ពោះទៅរកការអភិវឌ្ឍប្រកបដោយចីរភាព។
  ]

  #v(8mm)
  #text(size: 15pt, weight: 600, fill: c-teal)[មាតិកាសំខាន់ៗក្នុងជំពូក ០១]
  #v(2mm)

  #let ch1-idx-item(num, label, folio-ref) = block(width: 100%, inset: (bottom: 2.5mm))[
    #grid(
      columns: (13mm, 1fr, auto),
      gutter: 3mm,
      align: horizon,
      text(size: 12pt, fill: c-sand-dark)[#num],
      text(size: body-size, fill: c-charcoal)[#label],
      text(size: 10.5pt, fill: c-muted)[#folio-ref],
    )
  ]

  #ch1-idx-item("១.១", "បរិបទភូមិសាស្ត្រ និងសេដ្ឋកិច្ចខេត្តកំពង់ធំ", "០៣")
  #ch1-idx-item("១.២", "គុណតម្លៃ និងសារៈសំខាន់យុទ្ធសាស្ត្រទាំង ៥ នៃនវានុវត្តន៍", "០៥")
  #ch1-idx-item("១.៣", "គម្រោង InnoLab Kampong Thom និងយុទ្ធសាស្ត្របញ្ចកោណ", "០៨")
  #ch1-idx-item("១.៤", "បញ្ហាប្រឈមជាប្រព័ន្ធក្នុងមូលដ្ឋាន និងប្រព័ន្ធអេកូឡូស៊ី", "១៣")
  #ch1-idx-item("១.៥", "គោលបំណង និងនវានុវត្តន៍លើ ៤ វិមាត្រស្នូល", "១៦")
  #ch1-idx-item("១.៦", "តួនាទីរបស់ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP)", "១៩")
  #ch1-idx-item("១.៧", "ដំណាក់កាលស្នូលទាំង ៧ នៃការអនុវត្តគម្រោង", "២១")

  #v(9mm)
  #line(length: 100%, stroke: 0.55pt + c-sand-dark.transparentize(45%))
  #v(6mm)
  #text(size: 9.5pt, fill: c-muted)[ខេត្តកំពង់ធំ · ទឹកដីនៃកសិ-ឧស្សាហកម្ម និងវប្បធម៌]
  #v(2mm)
  #text(size: 19pt, weight: 650, fill: c-teal)[បេះដូងភូមិសាស្ត្រ និងនិមិត្តរូបខេត្តកំពង់ធំ]
  #v(heading-gap)
  #set par(leading: body-leading, justify: false)
  #body-paragraph[
    ទីប្រជុំជនតភ្ជាប់រាជធានីភ្នំពេញ តំបន់បេតិកភណ្ឌសៀមរាប និងច្រករបៀងសេដ្ឋកិច្ចភាគឦសាន ជាមួយផ្ទៃដីធំជាងគេទី ២ ក្នុងប្រទេសកម្ពុជា។
  ]

  #v(4mm)
  #set par(leading: caption-leading, justify: false)
  #text(size: caption-size, fill: c-muted)[រូបសំណាកដំរីជាន់ខ្លា — និមិត្តរូបនៃភាពរឹងមាំ និងជាចំណុចកណ្តាលនៃប្រព័ន្ធដឹកជញ្ជូន និងពាណិជ្ជកម្មកសិ-ឧស្សាហកម្មកម្ពុជា។]
]

// ==============================================================================
// SPREAD 2 LEFT (PDF PAGE 12 · FOLIO ០៣ · VERSO): SECTION 1.1 GEOGRAPHIC CONTEXT
// Option 1 Cream Editorial Atlas: Enlarged Cambodia Cutout + Verified Callouts + Zero-Box Metrics
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 23mm, bottom: 23mm, left: 28mm, right: 22mm),
  fill: c-paper,
  foreground: spread-rule(),
  header: none,
  footer: ch-footer("left", "១.១ បរិបទភូមិសាស្ត្រ និងសេដ្ឋកិច្ចខេត្តកំពង់ធំ", "០៣"),
)[
  #ch-section-title("១.១", [បរិបទភូមិសាស្ត្រ និងសេដ្ឋកិច្ចខេត្តកំពង់ធំ])
  #v(2.2mm)

  #set par(leading: compact-leading, justify: false)
  #body-paragraph[
    ខេត្តកំពង់ធំ គឺជា #kh-em[បេះដូងភូមិសាស្ត្រ] ដ៏មានសក្តានុពលខ្លាំងនៃព្រះរាជាណាចក្រកម្ពុជា ដែលតភ្ជាប់រាជធានីភ្នំពេញទៅកាន់តំបន់បេតិកភណ្ឌប្រវត្តិសាស្ត្រសៀមរាប និងតំបន់ឦសាននៃប្រទេស។ តំបន់នេះមានផ្ទៃដីធំជាងគេទី២ នៅក្នុងប្រទេស ដោយមានផ្ទៃដីសរុបប្រមាណ #kh-em[១៣,៨១៤ គីឡូម៉ែត្រការ៉េ] ខេត្តនេះមានព្រំប្រទល់ជាប់ខេត្តព្រះវិហារ និងសៀមរាបនៅភាគខាងជើង ស្ទឹងត្រែងនៅភាគឦសាន ក្រចេះនៅភាគខាងកើត កំពង់ចាម និងកំពង់ឆ្នាំងនៅភាគខាងត្បូង និងបឹងទន្លេសាបនៅភាគខាងលិច។
  ]

  #v(3.5mm)

  // Clean Decorated Editorial Cartography Stage (160mm x 106mm)
  #block(width: 160mm, height: 106mm, fill: rgb("#F3F5F4"), inset: 0pt, below: 0pt)[
    #place(top + left)[#line(length: 100%, stroke: 0.6pt + c-sand-dark.transparentize(40%))]
    #place(bottom + left)[#line(length: 100%, stroke: 0.6pt + c-sand-dark.transparentize(40%))]

    // Architectural corner crosshairs & whisper coordinate grid
    #for (px, py) in ((4mm, 4mm), (156mm, 4mm), (4mm, 102mm), (156mm, 102mm)) {
      place(top + left, dx: px - 1.5mm, dy: py)[#line(length: 3mm, stroke: 0.45pt + c-teal.transparentize(55%))]
      place(top + left, dx: px, dy: py - 1.5mm)[#line(start: (0mm, 0mm), end: (0mm, 3mm), stroke: 0.45pt + c-teal.transparentize(55%))]
    }
    #place(top + left, dy: 53mm)[#line(length: 160mm, stroke: (paint: c-teal.transparentize(86%), thickness: 0.4pt, dash: "dotted"))]
    #place(top + left, dx: 81mm)[#line(start: (0mm, 0mm), end: (0mm, 106mm), stroke: (paint: c-teal.transparentize(86%), thickness: 0.4pt, dash: "dotted"))]

    // North Compass Rose
    #place(top + right, dx: -5mm, dy: 4mm)[
      #compass-rose(size: 13.5mm, color: c-sand-dark, text-color: c-teal)
    ]

    // Enlarged Centered Cambodia Map (116mm x 101.9mm)
    #place(center + horizon)[
      #image("/assets/aboutKampongThom/kt_map_editorial.png", width: 116mm, height: 101.9mm, fit: "contain")
    ]

    // Kampong Thom Label inside Hero Polygon
    #place(top + left, dx: 73.5mm, dy: 43.8mm)[
      #text(size: 8.8pt, weight: 650, fill: white)[ខេត្តកំពង់ធំ]
    ]

    // Subtle NR6 Diagonal Vector passing across Kampong Thom separating 70% North / 30% South
    #place(top + left, dx: 64.5mm, dy: 56.5mm)[
      #line(start: (0mm, 0mm), end: (27mm, -5mm), stroke: (paint: c-sand-light, thickness: 1.0pt, dash: "dashed"))
    ]

    // Top-Left Verified Area Badge -> Kampong Thom center
    #place(top + left, dx: 5mm, dy: 8mm)[
      #ring-stat("១៣,៨១៤", [គម² (ទី២ កម្ពុជា)], fill-col: c-paper, ring-col: c-teal, num-col: c-teal, size: 22.5mm, num-size: 10pt)
    ]
    #pin-leader((27.5mm, 20mm), (71.5mm, 40.5mm), dot-col: c-sand-dark, line-col: c-teal)

    // Bottom-Left Verified NR6 Split Indicator -> NR6 dashed vector entry
    #place(top + left, dx: 5mm, dy: 78mm)[
      #set par(leading: 5.5pt, justify: false)
      #text(size: 8.5pt, weight: 600, fill: c-sand-dark)[ផ្លូវជាតិលេខ ៦]
      #linebreak()
      #text(size: 7.4pt, fill: c-muted)[៧០% ជើង · ៣០% ត្បូង]
    ]
    #pin-leader((32mm, 81mm), (69.5mm, 55.5mm), dot-col: c-sand-dark, line-col: c-sand-dark)
  ]
  #v(caption-gap)
  #grid(
    columns: (1fr, auto),
    align: horizon,
    text(size: caption-size, fill: c-muted)[ផែនទីបរិបទភូមិសាស្ត្រ និងការតភ្ជាប់យុទ្ធសាស្ត្រខេត្តកំពង់ធំ។],
    text(size: 8.2pt, fill: c-teal)[■ ខេត្តកំពង់ធំ · ១៣,៨១៤ គម²],
  )

  #v(3.5mm)

  #set par(leading: compact-leading, justify: false)
  #body-paragraph[
    ខេត្តកំពង់ធំតំណាងឱ្យចំណុចយុទ្ធសាស្ត្រដ៏សំខាន់សម្រាប់សន្តិសុខស្បៀង ផលិតកម្ម សិប្បកម្ម និងការអនុវត្តផ្ទាល់នៃ #kh-em[យុទ្ធសាស្ត្របញ្ចកោណ ដំណាក់កាលទី១]។ លក្ខណៈភូមិសាស្ត្រត្រូវបានបែងចែកដោយ #kh-em[ផ្លូវជាតិលេខ ៦] ជាបន្ទាត់កាត់កណ្តាល៖
  ]
  #v(3mm)

  #grid(
    columns: (1fr, 1fr),
    gutter: 7mm,
    align: top,
    [
      #line(length: 100%, stroke: 0.9pt + c-teal)
      #v(1.8mm)
      #set par(leading: 7pt, justify: false)
      #text(size: 11.8pt, weight: 600, fill: c-teal)[ភាគខាងជើងផ្លូវជាតិលេខ ៦ (ប្រមាណ ៧០%)]
      #v(1.2mm)
      #set par(leading: 9.2pt, justify: false)
      #text(size: 11.2pt, fill: c-charcoal)[
        តំបន់ខ្ពង់រាប និងព្រៃឈើដែលសម្បូរជីវជាតិសមស្របសម្រាប់ដំណាំចម្ការឧស្សាហកម្ម និងកសិកម្មខ្នាតធំ។
      ]
    ],
    [
      #line(length: 100%, stroke: 0.9pt + c-sand-dark)
      #v(1.8mm)
      #set par(leading: 7pt, justify: false)
      #text(size: 11.8pt, weight: 600, fill: c-sand-dark)[ភាគខាងត្បូងផ្លូវជាតិលេខ ៦ (ប្រមាណ ៣០%)]
      #v(1.2mm)
      #set par(leading: 9.2pt, justify: false)
      #text(size: 11.2pt, fill: c-charcoal)[
        តំបន់វាលរាបលាតសន្ធឹងដល់បឹងទន្លេសាប (រួមមានបឹងឆ្មា និងស្ទឹងសែន) បម្រើឱ្យការធ្វើស្រែចម្ការ និងវារីវប្បកម្ម។
      ]
    ],
  )

  #v(1fr)
  #line(length: 100%, stroke: 0.45pt + c-sand-dark.transparentize(40%))
  #v(3mm)

  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 6mm,
    align: top,
    [
      #text(size: 15.5pt, weight: 650, fill: c-teal)[>២២០,០០០]
      #v(0.8mm)
      #text(size: 10pt, weight: 600, fill: c-charcoal)[រតនាគារស្វាយចន្ទី (តោន/ឆ្នាំ)]
      #v(0.6mm)
      #set par(leading: 5.5pt, justify: false)
      #text(size: 8.6pt, fill: c-muted)[ប្រមាណ ២៥% នៃទិន្នផលជាតិសរុប]
    ],
    [
      #text(size: 15.5pt, weight: 650, fill: c-sand-dark)[៧០% / ៣០%]
      #v(0.8mm)
      #text(size: 10pt, weight: 600, fill: c-charcoal)[តំបន់ភូមិសាស្ត្រផ្លូវជាតិលេខ ៦]
      #v(0.6mm)
      #set par(leading: 5.5pt, justify: false)
      #text(size: 8.6pt, fill: c-muted)[៧០% ខ្ពង់រាបកសិកម្ម · ៣០% វាលរាបទន្លេសាប]
    ],
    [
      #text(size: 15.5pt, weight: 650, fill: c-teal)[២០២៩]
      #v(0.8mm)
      #text(size: 10pt, weight: 600, fill: c-charcoal)[ចក្ខុវិស័យកសិ-ឧស្សាហកម្ម]
      #v(0.6mm)
      #set par(leading: 5.5pt, justify: false)
      #text(size: 8.6pt, fill: c-muted)[មជ្ឈមណ្ឌលកសិឧស្សាហកម្មឈានមុខ]
    ],
  )
]

// ==============================================================================
// SPREAD 2 RIGHT (PDF PAGE 13 · FOLIO ០៤ · RECTO): VALUE CHAIN & VISION 2029
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 0mm, bottom: 20mm, left: 24mm, right: 20mm),
  fill: c-paper,
  foreground: spread-rule(right: true),
  header: none,
  footer: ch-footer("right", "១.១ ឧត្តមភាពសេដ្ឋកិច្ច និងចក្ខុវិស័យ ២០២៩", "០៤"),
)[
  // Upper Edge-Bleed Documentary Field Visit Photo (Agro-innovation)
  #place(top + left, dx: -24mm, dy: 0mm)[
    #block(width: 210mm, height: 118mm, clip: true)[
      #image("/assets/photos/08.jpg", width: 100%, height: 100%, fit: "cover")
    ]
  ]

  #v(121.2mm)

  #text(size: caption-size, fill: c-muted)[
    ការចុះសិក្សាសក្តានុពលផលិតកម្មកសិកម្មទំនើប និងប្រព័ន្ធដាំដុះបច្ចេកវិទ្យានៅក្នុងខេត្តកំពង់ធំ។
  ]

  #v(2mm)

  #text(size: 19pt, weight: 650, fill: c-teal)[ពីវត្ថុធាតុដើមឆៅ ឆ្ពោះទៅរកមជ្ឈមណ្ឌលកសិឧស្សាហកម្ម]
  #v(heading-gap)

  #set par(leading: body-leading, justify: false)
  #body-paragraph[
    ខេត្តនេះមានឧត្តមភាពប្រៀបធៀបខ្ពស់ផ្នែកធនធានធម្មជាតិ ដីកសិកម្មមានជីជាតិ ព្រៃឈើ បឹងបួរ និងតំបន់ប្រវត្តិសាស្ត្រពិភពលោក (ជាពិសេស #kh-em[ប្រាសាទសំបូរព្រៃគុក])។ អាស្រ័យលើភូមិសាស្ត្រនេះ សេដ្ឋកិច្ចមូលដ្ឋានពឹងផ្អែកលើវិស័យកសិកម្មដោយខេត្តកំពង់ធំត្រូវបានចាត់ទុកជា #kh-em[រតនាគារស្វាយចន្ទី] (ផលិតបានជាង ២២០,០០០ តោនក្នុងមួយឆ្នាំ ឬប្រហែល ២៥% នៃទិន្នផលសរុបទូទាំងប្រទេស) រួមជាមួយដំណាំយុទ្ធសាស្ត្រផ្សេងទៀតដូចជា ដំឡូងមី ស្រូវ និងកៅស៊ូ។ ទោះជាយ៉ាងណា ក្នុងរយៈពេលកន្លងមក តម្លៃសេដ្ឋកិច្ចភាគច្រើនត្រូវបានបាត់បង់ដោយសារការនាំចេញកសិផលស្រស់ ឬជាវត្ថុធាតុដើម (ជាពិសេសគ្រាប់ស្វាយចន្ទីឆៅ) ដោយខ្វះខាតរោងចក្រកែច្នៃស៊ីជម្រៅ និងខ្សែច្រវាក់តម្លៃបន្ថែម (Value Chain Gap)។
  ]

  #v(2mm)

  #body-paragraph[
    ដើម្បីដោះស្រាយបញ្ហាប្រឈមនេះ គម្រោង #kh-em[មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ] បានដើរតួជាកាតាលីករជាក់ស្តែងក្នុងការតម្រង់ទិសសេដ្ឋកិច្ចមូលដ្ឋាន ឱ្យស្របតាមចក្ខុវិស័យដ៏មុតស្រួចរបស់ #kh-em[ឯកឧត្តម វង្សី វិស្សុត] ក្នុងការប្រែក្លាយខេត្តកំពង់ធំឱ្យទៅជា #kh-em[«មជ្ឈមណ្ឌលកសិឧស្សាហកម្មឈានមុខនៅក្នុងប្រទេសកម្ពុជាមុនឆ្នាំ២០២៩»]។ តាមរយៈការជំរុញការបង្កើតឧទ្យានកសិឧស្សាហកម្ម ការទាក់ទាញទុនវិនិយោគលើរោងចក្រកែច្នៃខ្នាតធំ និងការបណ្តុះបណ្តាលសហគ្រិនខ្នាតតូចនិងមធ្យម (SMEs) ធនធានធម្មជាតិ និងកសិផលក្នុងស្រុក នឹងត្រូវបានកែច្នៃបង្កើតជាតម្លៃបន្ថែមខ្ពស់ និងជំរុញកំណើនសេដ្ឋកិច្ចខេត្តប្រកបដោយចីរភាព។
  ]
]

// ==============================================================================
// SPREAD 03 LEFT (PDF PAGE 14 · FOLIO ០៥ · VERSO): 1.2 ARCHITECTURE MANIFESTO
// Confirmed V1: Enlarged 136mm Campus Photo + Unboxed Warm Gold Pull-Statement
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm),
  fill: c-paper,
  foreground: spread-rule(),
  header: none,
  footer: ch-footer("left", "១.២ គុណតម្លៃ និងសារៈសំខាន់យុទ្ធសាស្ត្រទាំង ៥", "០៥"),
)[
  #atlas-section-head("១.២", [គុណតម្លៃ និងសារៈសំខាន់យុទ្ធសាស្ត្រទាំង ៥ នៃនវានុវត្តន៍])
  #v(5mm)

  #doc-photo(
    "/assets/photos/04.jpg",
    w: 100%,
    h: 136mm,
    cap: "អគារវិទ្យាស្ថានពហុបច្ចេកទេសភូមិភាគតេជោសែនកំពង់ធំ ដែលជាទីតាំងរៀបចំវគ្គបណ្តុះបណ្តាលមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ។",
  )

  #v(8mm)

  #set par(leading: body-leading, justify: false)
  #text(size: 14.5pt, weight: 600, fill: c-sand-dark)[
    ពីផលិតផលឆៅ → ទំនិញកែច្នៃមានម៉ាកយីហោ និងស្តង់ដារជាតិ
  ]

  #v(6mm)

  #grid(
    columns: (1fr, 1fr),
    gutter: 9mm,
    align: top,
    [
      #text(size: 13.5pt, weight: 600, fill: c-teal)[យន្តការផ្លាស់ប្តូរសេដ្ឋកិច្ច]
      #v(heading-gap)
      #set par(leading: body-leading, justify: false)
      #body-paragraph[
        នវានុវត្តន៍មិនមែនគ្រាន់តែជាការធ្វើឱ្យប្រសើរឡើងនូវបច្ចេកទេសប៉ុណ្ណោះទេ ប៉ុន្តែវាគឺជា #kh-em[យន្តការមូលដ្ឋានដែលចាំបាច់] ក្នុងការធ្វើឱ្យសេដ្ឋកិច្ចខេត្តកំពង់ធំផ្លាស់ប្តូរពីការចិញ្ចឹមជីវិត ទៅជាការចូលរួមក្នុងទីផ្សារដែលមានតម្លៃខ្ពស់។
      ]
    ],
    [
      #text(size: 13.5pt, weight: 600, fill: c-teal)[ទិសដៅគុណតម្លៃទាំង ៥]
      #v(heading-gap)
      #set par(leading: body-leading, justify: false)
      #body-paragraph[
        ការផ្លាស់ប្តូរនេះផ្តោតលើសសរស្តម្ភគុណតម្លៃស្នូលចំនួន ៥ ដែលជួយឱ្យសហគ្រាសធុនតូច និងមធ្យមក្នុងមូលដ្ឋានអាចពង្រឹងផលិតភាព លើកកម្ពស់គុណភាពវេចខ្ចប់ កាត់បន្ថយសំណល់ផលិតកម្ម និងឈានទៅប្រកួតប្រជែងលើទីផ្សារជាតិ។
      ]
    ],
  )

  #v(7mm)
]

// ==============================================================================
// SPREAD 03 RIGHT (PDF PAGE 15 · FOLIO ០៦ · RECTO): 1.2 VALUES 01 & 02
// Unified 13.5pt c-teal single-line subtitles + Full-width 160mm plates + 0.4pt hairline
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm),
  fill: c-paper,
  foreground: spread-rule(right: true),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "សសរស្តម្ភគុណតម្លៃទាំង ៥"),
  footer: ch-footer("right", "១.២ សសរស្តម្ភគុណតម្លៃ (០១–០២)", "០៦"),
)[
  #v(1mm)
  #text(size: 19pt, weight: 650, fill: c-teal)[សសរស្តម្ភគុណតម្លៃទាំង ៥ នៃនវានុវត្តន៍]
  #v(4.5mm)

  #sub-title("០១", [ការបន្ថែមតម្លៃសេដ្ឋកិច្ច])
  #v(2.0mm)
  #set par(leading: compact-leading, justify: false)
  #body-paragraph[
    តាមរយៈការផ្លាស់ប្តូរពីការនាំចេញផលិតផលឆៅ (ដូចជាគ្រាប់ស្វាយចន្ទី ឬត្នោតឆៅ) ទៅជាទំនិញដែលបានកែច្នៃ និងមានម៉ាកយីហោ អាជីវកម្មអាចរក្សាទុកប្រាក់ចំណេញបាននៅក្នុងមូលដ្ឋាន និងបង្កើតឱកាសការងារដែលមានគុណភាពខ្ពស់។
  ]
  #v(3mm)
  #block(width: 160mm, height: 68mm, clip: true, below: 0pt)[
    #place(top + left, dy: -4mm)[
      #image("/assets/photos/13.jpg", width: 160mm, height: 106.7mm, fit: "cover")
    ]
  ]
  #v(caption-gap)
  #set par(leading: caption-leading, justify: false)
  #text(size: caption-size, fill: c-muted)[
    ការកែច្នៃ និងវេចខ្ចប់ផលិតផលចំណីអាហារតាមស្តង់ដារ ជំនួសការលក់វត្ថុធាតុដើមឆៅ។
  ]

  #v(4.5mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(45%))
  #v(4.5mm)

  #sub-title("០២", [និរន្តរភាពទីផ្សារ])
  #v(2.0mm)
  #set par(leading: compact-leading, justify: false)
  #body-paragraph[
    នវានុវត្តន៍អនុញ្ញាតឱ្យសហគ្រាសធុនតូចនិងមធ្យមបំពេញតាមស្តង់ដារអនាម័យ និងការវេចខ្ចប់ដ៏តឹងរ៉ឹង ដែលតម្រូវដោយទីផ្សារទីក្រុងទំនើបៗ ដែលជាការតភ្ជាប់គម្លាតរវាងការផលិតនៅជនបទ និងតម្រូវការរបស់អ្នកប្រើប្រាស់។
  ]
  #v(3mm)
  #block(width: 160mm, height: 68mm, clip: true, below: 0pt)[
    #place(top + left, dy: -8mm)[
      #image("/assets/training/fieldVisit/image copy 7.png", width: 160mm, height: 106.7mm, fit: "cover")
    ]
  ]
  #v(caption-gap)
  #set par(leading: caption-leading, justify: false)
  #text(size: caption-size, fill: c-muted)[
    វេទិកាដាក់តាំងបង្ហាញផលិតផលកែច្នៃប្រកបដោយស្តង់ដារអនាម័យ និងការវេចខ្ចប់ទាក់ទាញ។
  ]

  #v(2mm)
]

// ==============================================================================
// SPREAD 04 LEFT (PDF PAGE 16 · FOLIO ០៧ · VERSO): 1.2 VALUES 03, 04, 05
// Unified 13.5pt c-teal single-line subtitles + closed bottom whitespace
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm),
  fill: c-paper,
  foreground: spread-rule(),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "សសរស្តម្ភគុណតម្លៃទាំង ៥"),
  footer: ch-footer("left", "១.២ សសរស្តម្ភគុណតម្លៃ (០៣–០៥)", "០៧"),
)[
  #v(1mm)

  #grid(
    columns: (1fr, 1fr),
    gutter: 8mm,
    align: top,
    [
      #doc-photo(
        "/assets/photos/07.jpg",
        w: 100%,
        h: 64mm,
        cap: "សិប្បកម្មកែច្នៃកសិផល និងធនធានឡើងវិញ សមាគមសួស្តីកម្ពុជា។",
      )
      #v(3.5mm)
      #sub-title("០៣", [ប្រសិទ្ធភាពធនធានចក្រា])
      #v(heading-gap)
      #set par(leading: compact-leading, justify: false)
      #body-paragraph[
        តាមរយៈនវានុវត្តន៍ក្នុងការកែច្នៃសំណល់ឡើងវិញ (Upcycling) — ដូចជាការបំប្លែងសំណល់កសិកម្មទៅជាផលិតផលបន្ទាប់បន្សំ — សហគ្រាសកាត់បន្ថយការចំណាយប្រតិបត្តិការ កាត់បន្ថយផលប៉ះពាល់បរិស្ថាន និងបង្កើតប្រភពចំណូលថ្មី។
      ]
    ],
    [
      #doc-photo(
        "/assets/training/training1/kimhak_81.jpg",
        w: 100%,
        h: 64mm,
        cap: "ក្រុមសហគ្រិនវិភាគទិន្នន័យទីផ្សារ និងផែនការយុទ្ធសាស្ត្រអាជីវកម្ម។",
      )
      #v(3.5mm)
      #sub-title("០៤", [ភាពធន់ផ្អែកលើទិន្នន័យ])
      #v(heading-gap)
      #set par(leading: compact-leading, justify: false)
      #body-paragraph[
        ការប្រើប្រាស់ឧបករណ៍ឌីជីថល និងការគ្រប់គ្រងគម្រោងដែលមានរចនាសម្ព័ន្ធច្បាស់លាស់ អនុញ្ញាតឱ្យម្ចាស់អាជីវកម្មធ្វើការសម្រេចចិត្តផ្លាស់ប្តូរយុទ្ធសាស្ត្រ ដោយផ្អែកលើចិត្តសាស្ត្រអ្នកប្រើប្រាស់ និងមតិត្រឡប់ពីទីផ្សារជាក់ស្តែង។
      ]
    ],
  )

  #v(6mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(45%))
  #v(5mm)

  #grid(
    columns: (72mm, 1fr),
    gutter: 6.5mm,
    align: top,
    [
      #sub-title("០៥", [និរន្តរភាពស្ថាប័នរយៈពេលវែង], size: 13pt)
      #v(heading-gap)
      #set par(leading: body-leading, justify: false)
      #body-paragraph[
        នវានុវត្តន៍ដើរតួជាស្ពានតភ្ជាប់ទៅនឹងការតម្រង់ទិសគោលនយោបាយជាតិ។ តាមរយៈការធ្វើទំនើបកម្មរចនាសម្ព័ន្ធ សហគ្រាសក្លាយជាអង្គភាពដែលមានការរៀបចំត្រឹមត្រូវ និងគោរពច្បាប់ គាំទ្រដល់សន្តិសុខស្បៀងជាតិ។
      ]
    ],
    [
      #doc-photo(
        "/assets/photos/15.jpg",
        w: 100%,
        h: 70mm,
        cap: "ភាពជាដៃគូរវាងស្ថាប័នថ្នាក់ជាតិ អាជ្ញាធរខេត្ត និងសហគ្រិនក្នុងមូលដ្ឋាន\u{2060}។",
      )
    ],
  )

  #v(7mm)
]

// ==============================================================================
// SPREAD 04 RIGHT (PDF PAGE 17 · FOLIO ០៨ · RECTO): 1.3 POSTER MONUMENT & 2029 VISION
// Per user annotation on Folio 08: minimal 0.4pt stroke-only border on 2029 callout box
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm),
  fill: c-paper,
  foreground: spread-rule(right: true),
  header: none,
  footer: ch-footer("right", "១.៣ គម្រោង InnoLab និងយុទ្ធសាស្ត្របញ្ចកោណ", "០៨"),
)[
  #atlas-section-head("១.៣", [គម្រោង InnoLab Kampong Thom និងការផ្សារភ្ជាប់យុទ្ធសាស្ត្របញ្ចកោណ])
  #v(heading-gap)

  #set par(leading: body-leading, justify: false)
  #body-paragraph[
    #kh-em[មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ (InnoLab Kampong Thom)] គឺជាមជ្ឈមណ្ឌលកណ្ដាលជំរុញសហគ្រាសធុនតូច និងមធ្យមឱ្យមានការបង្កើតថ្មីប្រកបដោយនវានុវត្តន៍ភាពទៅលើផលិតផល ឬសេវាកម្ម និងផ្សារភ្ជាប់ប្រព័ន្ធអេកូឡូស៊ីលើវិស័យធំៗ ៤ គឺ #kh-em[ទេសចរណ៍ កម្មន្តសាល កសិកម្ម និងសិប្បកម្ម] ក្រោមពាក្យស្លោក «ផ្សារភ្ជាប់សហគ្រាស និងនវានុវត្តន៍ភាព»។
  ]

  #v(2.5mm)

  #block(width: 100%, height: 97mm, clip: true)[
    #image("/assets/photos/innolabPoster.jpg", width: 100%, height: 100%, fit: "contain")
  ]
  #v(caption-gap)
  #set par(leading: caption-leading, justify: false)
  #text(size: caption-size, fill: c-muted)[
    ផ្ទាំងផ្សព្វផ្សាយផ្លូវការនៃគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ រដូវកាលទី១ សម្រាប់សហគ្រិនក្នុងខេត្តកំពង់ធំ។
  ]

  #v(group-gap)

  #grid(
    columns: (52mm, 1fr),
    gutter: 6mm,
    align: top,
    [
      #block(width: 100%, height: 48mm, stroke: kpi-stroke, radius: 0pt, inset: (x: 4mm, y: 4mm))[
        #text(size: 28pt, weight: 650, fill: c-teal)[២០២៩]
        #v(2.5mm)
        #set par(leading: caption-leading, justify: false)
        #text(size: 11.5pt, weight: 600, fill: c-teal)[
          មជ្ឈមណ្ឌលកសិ-ឧស្សាហកម្មឈានមុខនៅកម្ពុជា
        ]
        #v(2.5mm)
        #line(length: 16mm, stroke: 0.9pt + c-sand-dark)
      ]
    ],
    [
      #set par(leading: body-leading, justify: false)
      #body-paragraph[
        គម្រោងនេះស្របតាមចក្ខុវិស័យប្រទាក់ក្រឡាគ្នារបស់ខេត្តកំពង់ធំ ក្រោមការដឹកនាំរបស់ #kh-em[ឯកឧត្តម វង្សី វិស្សុត] ឧបនាយករដ្ឋមន្ត្រីប្រចាំការ រដ្ឋមន្ត្រីទទួលបន្ទុកទីស្តីការគណៈរដ្ឋមន្ត្រី ដោយមានគោលបំណង «ប្រែក្លាយខេត្តកំពង់ធំឱ្យទៅជាមជ្ឈមណ្ឌលកសិឧស្សាហកម្មឈានមុខនៅក្នុងប្រទេសកម្ពុជាមុនឆ្នាំ២០២៩» និងលើកកម្ពស់សមត្ថភាពប្រកួតប្រជែងលើទីផ្សារជាតិ និងអន្តរជាតិ។
      ]
    ],
  )

  #v(7mm)
]

// ==============================================================================
// SPREAD 05 LEFT (PDF PAGE 18 · FOLIO ០៩ · VERSO): 1.3 PENTAGON STRATEGY (OPTION A)
// Unified 12.5pt c-teal 01..05 subtitles + compact gap into 160x74mm photo
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm),
  fill: c-paper,
  foreground: spread-rule(),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "យុទ្ធសាស្ត្របញ្ចកោណ"),
  footer: ch-footer("left", "១.៣ សសរស្តម្ភទាំង ៥ នៃយុទ្ធសាស្ត្របញ្ចកោណ", "០៩"),
)[
  #v(1mm)
  #text(size: 19pt, weight: 650, fill: c-teal)[ការបម្រើដល់សសរស្តម្ភទាំង ៥ នៃយុទ្ធសាស្ត្របញ្ចកោណ]
  #v(4mm)

  // TOP HERO: Architectural Pentagon Emblem (soft #F4F2EC studio panel) + Pillar 01 Feature Column
  #grid(
    columns: (48mm, 1fr),
    gutter: 6mm,
    align: horizon,
    block(width: 48mm, height: 48mm, fill: rgb("#F4F2EC"), stroke: (bottom: 1.2pt + c-sand-dark), radius: 0pt)[
      #place(top + left)[#polygon(
        stroke: 1.0pt + c-teal,
        fill: none,
        (24.0mm, 7.5mm), (39.5mm, 18.8mm), (33.6mm, 37.0mm), (14.4mm, 37.0mm), (8.5mm, 18.8mm),
      )]
      #place(top + left)[#line(start: (24.0mm, 24.0mm), end: (24.0mm, 7.5mm), stroke: 0.6pt + c-sand-dark)]
      #place(top + left)[#line(start: (24.0mm, 24.0mm), end: (39.5mm, 18.8mm), stroke: 0.6pt + c-sand-dark)]
      #place(top + left)[#line(start: (24.0mm, 24.0mm), end: (33.6mm, 37.0mm), stroke: 0.6pt + c-sand-dark)]
      #place(top + left)[#line(start: (24.0mm, 24.0mm), end: (14.4mm, 37.0mm), stroke: 0.6pt + c-sand-dark)]
      #place(top + left)[#line(start: (24.0mm, 24.0mm), end: (8.5mm, 18.8mm), stroke: 0.6pt + c-sand-dark)]
      #place(top + left, dx: 21.8mm, dy: 21.8mm)[#circle(radius: 2.2mm, fill: c-teal)]
      #place(top + left, dx: 20.6mm, dy: 4.1mm)[#circle(radius: 3.4mm, fill: c-sand-dark)[#align(center + horizon)[#text(size: 7.5pt, weight: 650, fill: white)[០១]]]]
      #place(top + left, dx: 36.1mm, dy: 15.4mm)[#circle(radius: 3.4mm, fill: c-teal)[#align(center + horizon)[#text(size: 7.5pt, weight: 650, fill: white)[០២]]]]
      #place(top + left, dx: 30.2mm, dy: 33.6mm)[#circle(radius: 3.4mm, fill: c-teal)[#align(center + horizon)[#text(size: 7.5pt, weight: 650, fill: white)[០៣]]]]
      #place(top + left, dx: 11.0mm, dy: 33.6mm)[#circle(radius: 3.4mm, fill: c-teal)[#align(center + horizon)[#text(size: 7.5pt, weight: 650, fill: white)[០៤]]]]
      #place(top + left, dx: 5.1mm, dy: 15.4mm)[#circle(radius: 3.4mm, fill: c-sand-dark)[#align(center + horizon)[#text(size: 7.5pt, weight: 650, fill: white)[០៥]]]]
      #place(bottom + center, dy: -2.2mm)[#text(size: 8.5pt, weight: 650, fill: c-teal)[ស្នូលផ្សារភ្ជាប់យុទ្ធសាស្ត្របញ្ចកោណ]]
    ],
    [
      #block(width: 100%, stroke: (left: 2pt + c-sand-dark), inset: (left: 4.5mm, top: 1mm, bottom: 1mm))[
        #grid(
          columns: (auto, 1fr),
          gutter: 3mm,
          align: horizon,
          lucide("users", color: c-sand-dark, size: 17pt),
          text(size: 13.5pt, weight: 650, fill: c-teal)[០១ · ការអភិវឌ្ឍធនធានមនុស្ស],
        )
        #v(2.2mm)
        #set par(leading: 9.5pt, justify: false)
        #text(size: 11.5pt, fill: c-charcoal)[បំពាក់បំប៉នជំនាញសតវត្សរ៍ទី២១ ដល់ម្ចាស់អាជីវកម្ម និងបុគ្គលិកមូលដ្ឋាន ដើម្បីបង្កើនផលិតភាព និងភាពច្នៃប្រឌិត។]
      ]
    ],
  )

  #v(5.5mm)

  // 2x2 ARCHITECTURAL PILLAR MATRIX (Pillars 02-05 with Lucide Icons & Gold/Teal Rules!)
  #let p-card(icon-name, num, title, desc, accent) = [
    #line(length: 100%, stroke: 1.3pt + accent)
    #v(2.6mm)
    #grid(
      columns: (10.5mm, 1fr),
      gutter: 3mm,
      align: top,
      lucide(icon-name, color: accent, size: 18pt),
      [
        #text(size: 9pt, weight: 600, fill: c-sand-dark)[សសរស្តម្ភទី #num]
        #v(1mm)
        #text(size: 12pt, weight: 650, fill: c-teal)[#title]
        #v(1.2mm)
        #set par(leading: 8.8pt, justify: false)
        #text(size: 10.2pt, fill: c-charcoal)[#desc]
      ],
    )
  ]

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 8mm,
    row-gutter: 5.5mm,
    align: top,
    p-card("trending-up", "០២", "ពិពិធកម្មសេដ្ឋកិច្ច និងភាពប្រកួតប្រជែង", "លើកកម្ពស់ផលិតផលក្នុងស្រុកឱ្យប្រកួតប្រជែងជាមួយទំនិញនាំចូល។", c-teal),
    p-card("briefcase", "០៣", "វិស័យឯកជន និងការងារ", "ពង្រឹងភាពរឹងមាំរបស់សហគ្រាសធុនតូច និងមធ្យម ដើម្បីបង្កើតការងារប្រកបដោយគុណភាព។", c-sand-dark),
    p-card("sprout", "០៤", "ការអភិវឌ្ឍប្រកបដោយចីរភាព", "លើកទឹកចិត្តដល់ការប្រើប្រាស់បច្ចេកវិទ្យាបៃតង និងការការពារបរិស្ថាន។", c-sand-dark),
    p-card("cpu", "០៥", "សេដ្ឋកិច្ច និងសង្គមឌីជីថល", "ជំរុញការប្រើប្រាស់ឧបករណ៍ឌីជីថលក្នុងការគ្រប់គ្រង និងទីផ្សារ។", c-teal),
  )

  #v(6mm)

  // #01 Capacity Building & Entrepreneurship Training (ch1_ph01.jpg: 1422x948 landscape)
  #doc-photo(
    "/assets/chapter1/ch1_ph01.jpg",
    w: 160mm,
    h: 84mm,
    cap: "ការបណ្តុះបណ្តាលពង្រឹងសមត្ថភាពធនធានមនុស្ស និងសហគ្រិនភាពមូលដ្ឋាន ស្របតាមសសរស្តម្ភទី១ នៃយុទ្ធសាស្ត្របញ្ចកោណ។",
  )

  #v(7mm)
]

// ==============================================================================
// SPREAD 05 RIGHT (PDF PAGE 19 · FOLIO ១០ · RECTO): 1.3 THREE RATIONALES (01-03)
// Unified 13.5pt c-teal single-line subtitles + balanced photo heights
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm),
  fill: c-paper,
  foreground: spread-rule(right: true),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "មូលហេតុបង្កើតគម្រោង"),
  footer: ch-footer("right", "១.៣ មូលហេតុស្នូលទាំង ៣ នៃការបង្កើតគម្រោង", "១០"),
)[
  #v(1mm)
  #text(size: 19pt, weight: 650, fill: c-teal)[មូលហេតុនៃការបង្កើតគម្រោងមន្ទីរពិសោធន៍កំពង់ធំ]
  #v(heading-gap)
  #set par(leading: body-leading, justify: false)
  #body-paragraph[
    គម្រោងនេះដើរតួជាការអនុវត្តផ្ទាល់នៃយុទ្ធសាស្ត្របញ្ចកោណ ដំណាក់កាលទី១ របស់រាជរដ្ឋាភិបាលកម្ពុជា តាមរយៈមូលដ្ឋានគ្រឹះទាំង ៣៖
  ]

  #v(group-gap)

  #grid(
    columns: (90mm, 1fr),
    gutter: 6mm,
    align: top,
    [
      #doc-photo(
        "/assets/training/fieldVisit/image copy 9.png",
        w: 90mm,
        h: 62mm,
        cap: "វគ្គបណ្តុះបណ្តាលពង្រឹងសមត្ថភាពគ្រប់គ្រងស្ថាប័នដល់ម្ចាស់សហគ្រាសមូលដ្ឋាន។",
      )
    ],
    [
      #sub-title("០១", [ការកសាងសមត្ថភាពស្ថាប័ន], size: 13pt)
      #v(heading-gap)
      #set par(leading: compact-leading, justify: false)
      #body-paragraph[
        ធ្វើទំនើបកម្មធនធានមនុស្ស និងការធ្វើសមាហរណកម្មបច្ចេកវិទ្យាទៅក្នុង SMEs នៅតាមជនបទ ដើម្បីផ្លាស់ប្តូរពួកវាពីគំរូសេដ្ឋកិច្ចក្រៅប្រព័ន្ធ ទៅជាអាជីវកម្មមានរចនាសម្ព័ន្ធត្រឹមត្រូវ និងគោរពស្តង់ដារ។
      ]
    ],
  )

  #v(6mm)

  #grid(
    columns: (1fr, 1fr),
    gutter: 8mm,
    align: top,
    [
      #doc-photo(
        "/assets/photos/10.jpg",
        w: 100%,
        h: 65mm,
        cap: "ឃ្លាំងស្តុកកសិផលខ្នាតធំ និងការចុះសម្ភាសន៍ស្វែងយល់ពីសង្វាក់ផ្គត់ផ្គង់សេដ្ឋកិច្ចខេត្ត។",
      )
      #v(4mm)
      #sub-title("០២", [ការធ្វើទំនើបកម្មសេដ្ឋកិច្ច])
      #v(heading-gap)
      #set par(leading: compact-leading, justify: false)
      #body-paragraph[
        គម្រោងនេះមានគោលបំណងផ្សារភ្ជាប់គម្លាតរវាងគោលការណ៍ណែនាំថ្នាក់ជាតិ និងស្ថានភាពជាក់ស្តែងនៃសេដ្ឋកិច្ចខេត្ត ធានាថាសហគ្រាសមូលដ្ឋានចូលរួមក្នុងទីផ្សារជាតិបានពេញលេញ។
      ]
    ],
    [
      // #02 Local Processing & Circular Economy Enterprise (ch1_ph02.jpg: 1422x948 landscape)
      #doc-photo(
        "/assets/chapter1/ch1_ph02.jpg",
        w: 100%,
        h: 65mm,
        cap: "ការចុះផ្សារភ្ជាប់សហគ្រាសកែច្នៃតាមមូលដ្ឋានដើម្បីជំរុញសេដ្ឋកិច្ចចក្រា។",
      )
      #v(4mm)
      #sub-title("០៣", [និរន្តរភាពតំបន់])
      #v(heading-gap)
      #set par(leading: compact-leading, justify: false)
      #body-paragraph[
        គោលដៅស្នូលគឺការជំរុញការអនុវត្តសេដ្ឋកិច្ចចក្រា (Circular Economy) ដូចជាការកែច្នៃសំណល់កសិកម្ម (សំបកស្វាយចន្ទី #box[និងសំណល់សរីរាង្គ)] ដើម្បីកាត់បន្ថយការនាំចូលវត្ថុធាតុដើម និងថែរក្សាបរិស្ថាន។
      ]
    ],
  )

  #v(7mm)
]

// ==============================================================================
// SPREAD 06 LEFT (PDF PAGE 20 · FOLIO ១១ · VERSO): 1.3 ECOSYSTEM (01–02)
// Unified 13.5pt c-teal subtitles & matched bottom band labels
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm),
  fill: c-paper,
  background: ecosystem-background,
  foreground: ecosystem-band(
    ecosystem-label([០១ · ខេត្ត → ជាតិ], [តភ្ជាប់ទីផ្សារភ្នំពេញ], []),
    ecosystem-label([០២ · អន្តរស្ថាប័ន], [ស្តង់ដារគុណភាពជាតិ], []),
  ),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "ប្រព័ន្ធអេកូឡូស៊ីសេដ្ឋកិច្ច"),
  footer: ch-footer("left", "១.៣ រចនាសម្ព័ន្ធអេកូឡូស៊ី (០១–០២)", "១១", on-photo: true),
)[
  #v(1mm)
  #text(size: 19pt, weight: 650, fill: c-teal)[រចនាសម្ព័ន្ធប្រព័ន្ធអេកូឡូស៊ីសេដ្ឋកិច្ចខេត្ត-ជាតិ (៤ វិមាត្រ)]
  #v(heading-gap)
  #set par(leading: compact-leading, justify: false)
  #body-paragraph[
    ប្រព័ន្ធអេកូឡូស៊ីមិនមែនគ្រាន់តែជាការតភ្ជាប់ធម្មតាទេ ប៉ុន្តែជាការកសាងរចនាសម្ព័ន្ធសេដ្ឋកិច្ចដែលទ្រទ្រង់គ្នាទៅវិញទៅមករវាងថ្នាក់ខេត្ត និងថ្នាក់ជាតិ៖
  ]

  #v(group-gap)

  #grid(
    columns: (1fr, 1fr),
    gutter: 8mm,
    align: top,
    [
      #doc-photo(
        "/assets/photos/14.jpg",
        w: 100%,
        h: 80mm,
        cap: "ការតភ្ជាប់ខ្សែច្រវាក់ផលិតកម្ម និងឃ្លាំងស្តុកទំនិញទៅកាន់បណ្តាញទីផ្សារជាតិ។",
      )
      #v(4.5mm)
      #sub-title("០១", [ការតភ្ជាប់ពីថ្នាក់ខេត្តទៅថ្នាក់ជាតិ], size: 13pt)
      #v(heading-gap)
      #set par(leading: body-leading, justify: false)
      #body-paragraph(narrow: true)[
        ធ្វើសមាហរណកម្មសហគ្រាសធុនតូចនិងមធ្យម (SMEs) មូលដ្ឋាន ឱ្យចូលទៅក្នុងបណ្តាញពាណិជ្ជកម្ម និងស្តង់ដារប្រតិបត្តិការថ្នាក់ជាតិ ដោយតម្រង់ទិសខេត្តកំពង់ធំ → រាជធានីភ្នំពេញ និងលុបបំបាត់ភាពឯកោផ្នែកសេដ្ឋកិច្ច។
      ]
    ],
    [
      #doc-photo(
        "/assets/photos/09.jpg",
        w: 100%,
        h: 80mm,
        cap: "កិច្ចសហប្រតិបត្តិការរវាងស្ថាប័នថ្នាក់ជាតិ ដៃគូអភិវឌ្ឍន៍ និងរដ្ឋបាលខេត្តកំពង់ធំ។",
      )
      #v(4.5mm)
      #sub-title("០២", [អភិបាលកិច្ច និងសហប្រតិបត្តិការអន្តរស្ថាប័ន], size: 13pt)
      #v(heading-gap)
      #set par(leading: body-leading, justify: false)
      #body-paragraph(narrow: true)[
        គាំទ្រដោយយន្តការអភិបាលកិច្ចរួម ដែលសម្របសម្រួលជិតស្និទ្ធរវាងមន្ទីរជំនាញខេត្ត (ពាណិជ្ជកម្ម ឧស្សាហកម្ម និងកសិកម្ម) និងស្ថាប័នថ្នាក់ជាតិ ធានាការចុះបញ្ជីផ្លូវការ និងការអនុលោមតាមស្តង់ដារគុណភាពជាតិ។
      ]
    ],
  )
]

// ==============================================================================
// SPREAD 06 RIGHT (PDF PAGE 21 · FOLIO ១២ · RECTO): 1.3 ECOSYSTEM (03 & 04)
// Unified 13.5pt c-teal single-line subtitles & clean bottom clearance above band
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm),
  fill: c-paper,
  background: ecosystem-background,
  foreground: ecosystem-band(
    right: true,
    ecosystem-label([០៣ · Foodbank], [ភស្តុភារ និងសន្តិសុខស្បៀង], []),
    ecosystem-label([០៤ · ភាពធន់ទីផ្សារ], [Design Thinking & Agile], []),
  ),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "ប្រព័ន្ធអេកូឡូស៊ីសេដ្ឋកិច្ច"),
  footer: ch-footer("right", "១.៣ រចនាសម្ព័ន្ធអេកូឡូស៊ី (០៣–០៤)", "១២", on-photo: true),
)[
  #v(group-gap)

  #grid(
    columns: (64mm, 1fr),
    gutter: 6mm,
    align: top,
    [
      #sub-title("០៣", [ការរួមបញ្ចូលគ្នាដើម្បីនិរន្តរភាព], size: 13pt)
      #v(heading-gap)
      #set par(leading: body-leading, justify: false)
      #body-paragraph[
        ការតភ្ជាប់សហគ្រាសក្នុងតំបន់ទៅនឹងគម្រោង «ធនាគារស្បៀងកម្ពុជា» (Foodbank Cambodia) អនុញ្ញាតឱ្យសហគ្រាសដើរតួនាទីជាអ្នកគ្រប់គ្រងភស្តុភារ និងឃ្លាំង ជួយកាត់បន្ថយសំណល់ស្បៀងអាហារ ស្របតាមរបៀបវារៈសន្តិសុខស្បៀងថ្នាក់ជាតិ។
      ]
    ],
    [
      #doc-photo(
        "/assets/photos/03.jpg",
        w: 100%,
        h: 64mm,
        cap: "ការចុះផ្សារភ្ជាប់សហគមន៍ផលិតកម្មស្បៀងនៅតំបន់បឹងទន្លេសាប ដើម្បីពង្រឹងភស្តុភារ និងសន្តិសុខស្បៀង។",
      )
    ],
  )

  #v(5.5mm)

  #sub-title("០៤", [ភាពធន់នៃប្រព័ន្ធអេកូឡូស៊ី])
  #v(2.0mm)
  #set par(leading: compact-leading, justify: false)
  #body-paragraph[
    តាមរយៈការអនុវត្តវិធីសាស្ត្រទំនើបៗដូចជា Design Thinking និង Agile Management សហគ្រិនត្រូវបានបណ្តុះបណ្តាលឱ្យមានភាពបត់បែន សម្របខ្លួនទៅនឹងការផ្លាស់ប្តូររបស់ទីផ្សារជាតិទូទាំងប្រទេស។
  ]
  #v(2.5mm)
  #doc-photo(
    "/assets/training/fieldVisit/image copy 6.png",
    w: 100%,
    h: 76mm,
    cap: "សហគ្រិនបង្ហាញដំណោះស្រាយអាជីវកម្មប្រកបដោយភាពបត់បែន និងកិច្ចសហការជាក្រុម។",
  )

  #v(3mm)
  #set par(leading: body-leading, justify: false)
  #body-paragraph(fill: c-charcoal)[
    #kh-em[គោលដៅស្នូលនៃប្រព័ន្ធ៖ ]
    លុបបំបាត់ភាពឯកោសេដ្ឋកិច្ចខេត្ត និងកសាងខ្សែច្រវាក់តម្លៃជាតិប្រកបដោយចីរភាព និងបរិយាបន្ន។
  ]
]

// ==============================================================================
// SPREAD 07 LEFT (PDF PAGE 22 · FOLIO ១៣ · VERSO): 1.4 CHALLENGES (01-03)
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm),
  fill: c-paper,
  foreground: spread-rule(),
  header: none,
  footer: ch-footer("left", "១.៤ បញ្ហាប្រឈមជាប្រព័ន្ធក្នុងមូលដ្ឋាន", "១៣"),
)[
  #atlas-section-head("១.៤", [បញ្ហាប្រឈមជាប្រព័ន្ធក្នុងមូលដ្ឋាន])
  #v(heading-gap)

  #set par(leading: body-leading, justify: false)
  #body-paragraph[
    សហគ្រាសក្នុងខេត្តកំពង់ធំបានកំពុងជួបប្រទះបញ្ហាកកស្ទះជាច្រើន ដែលរារាំងដល់ភាពប្រកួតប្រជែងរបស់ពួកគេទាំងនៅលើទីផ្សារក្នុងស្រុក និងអន្តរជាតិ៖
  ]

  #v(group-gap)

  #bleed-photo(
    "/assets/training/fieldVisit/DSC_8583.jpg",
    width: 182mm,
    height: 97mm,
    cap: "ការចុះត្រួតពិនិត្យស្ថានភាពហេដ្ឋារចនាសម្ព័ន្ធផលិតកម្ម និងតម្រូវការសម្ភារៈកែច្នៃរបស់សហគ្រាសក្នុងមូលដ្ឋាន។",
  )

  #v(5mm)

  #grid(
    columns: (56mm, 1fr),
    column-gutter: 6mm,
    row-gutter: 5mm,
    align: top,
    [#sub-title("០១", [តម្លៃផលិតផលកសិកម្មទាប], size: 12.5pt)],
    [
      #set par(leading: compact-leading, justify: false)
      #body-paragraph[
        គ្រាប់ស្វាយចន្ទី ស្រូវ និងផលិតផលត្នោត ត្រូវបាននាំចេញក្នុងស្ថានភាពមិនទាន់កែច្នៃ ធ្វើឱ្យខេត្តបាត់បង់ឱកាសការងារ និងប្រាក់ចំណេញ។
      ]
    ],
    [#sub-title("០២", [ភស្តុភារ និងហេដ្ឋារចនាសម្ព័ន្ធ], size: 12.5pt)],
    [
      #set par(leading: compact-leading, justify: false)
      #body-paragraph[
        ចំណាយខ្ពស់លើភស្តុភារ វត្ថុធាតុដើមមិនទៀងទាត់ និងកង្វះឃ្លាំងស្វ័យប្រវត្តិ ឬខ្សែច្រវាក់ត្រជាក់ (Cold-chain) តភ្ជាប់#box[ទៅភ្នំពេញ។]
      ]
    ],
    [#sub-title("០៣", [គម្លាតឌីជីថល], size: 12.5pt)],
    [
      #set par(leading: compact-leading, justify: false)
      #body-paragraph[
        ម្ចាស់សហគ្រាសនៅមានកម្រិតចំណេះដឹងឌីជីថល ដែលដាក់កំហិតដល់ពាណិជ្ជកម្មអេឡិចត្រូនិក និងការគ្រប់គ្រងផ្អែកលើទិន្នន័យ។
      ]
    ],
  )

  #v(7mm)
]

// ==============================================================================
// SPREAD 07 RIGHT (PDF PAGE 23 · FOLIO ១៤ · RECTO): 1.4 CHALLENGES (01 & 02)
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm),
  fill: c-paper,
  foreground: spread-rule(right: true),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "បញ្ហាប្រឈមនៃនវានុវត្តន៍"),
  footer: ch-footer("right", "១.៤ បញ្ហាប្រឈមនៃនវានុវត្តន៍ (០១–០២)", "១៤"),
)[
  #v(1mm)
  #text(size: 19pt, weight: 650, fill: c-teal)[បញ្ហាប្រឈមនៃនវានុវត្តន៍ក្នុងប្រព័ន្ធអេកូឡូស៊ីសហគ្រាស]
  #v(group-gap)

  #grid(
    columns: (90mm, 1fr),
    gutter: 6mm,
    align: top,
    [
      #doc-photo(
        "/assets/training/training1/HAK_-8.jpg",
        w: 90mm,
        h: 60mm,
        cap: "ម្ចាស់សហគ្រាសវ័យចំណាស់កំពុងរៀនសូត្រផ្នត់គំនិតគ្រប់គ្រង និងការដោះស្រាយបញ្ហាបែបទំនើប។",
      )
    ],
    [
      #sub-title("០១", [ផ្នត់គំនិតប្រពៃណីដែលចាក់គ្រឹះយ៉ាងជ្រៅ], size: 13pt)
      #v(heading-gap)
      #set par(leading: compact-leading, justify: false)
      #body-paragraph[
        ម្ចាស់អាជីវកម្មជាច្រើនដំណើរការអាជីវកម្មដោយផ្អែកលើទម្លាប់តាមបែបវិចារណញាណដែលបានបន្តពីមួយជំនាន់ទៅមួយជំនាន់ ដែលបង្កើតឱ្យមានការប្រឆាំងនឹងការទទួលយកវិធីសាស្ត្រដោះស្រាយបញ្ហាដែលមានរចនាសម្ព័ន្ធដូចជា Design~Thinking។
      ]
    ],
  )

  #v(6mm)

  #sub-title("០២", [កង្វះខាតធនធានសម្រាប់បង្កើតគំរូសាកល្បង])
  #v(heading-gap)
  #set par(leading: body-leading, justify: false)
  #body-paragraph[
    សហគ្រាសតូចៗខ្វះកញ្ចប់ថវិកាបម្រុងដែលចាំបាច់ដើម្បីធ្វើតេស្តសាកល្បងលើការផ្លាស់ប្តូរផលិតផលថ្មីៗ ដែលនាំឱ្យពួកគេមានការភ័យខ្លាចក្នុងការពិសោធន៍ និងការបរាជ័យ។
  ]
  #v(3mm)
  #v(2mm)
  // #03 Small Co-op & Production Prototyping Support (ch1_ph03.jpg: 1422x948 landscape)
  #doc-photo(
    "/assets/chapter1/ch1_ph03.jpg",
    w: 100%,
    h: 94mm,
    cap: "ខ្សែច្រវាក់ផលិតកម្មខ្នាតតូចដែលត្រូវការធនធានគាំទ្រសម្រាប់ការពិសោធន៍ផលិតផលថ្មីៗ។",
  )

  #v(7mm)
]

// ==============================================================================
// SPREAD 08 LEFT (PDF PAGE 24 · FOLIO ១៥): CHALLENGES (03–04)
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm),
  fill: c-paper,
  background: challenge-spread-art(),
  foreground: spread-rule(),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "បញ្ហាប្រឈមនៃនវានុវត្តន៍"),
  footer: ch-footer("left", "១.៤ បញ្ហាប្រឈមនៃនវានុវត្តន៍ (០៣–០៤)", "១៥"),
)[
  #block(height: 123mm, spacing: 0pt)[
    #v(1mm)
    #atlas-section-head("១.៤", [បញ្ហាប្រឈមនៃនវានុវត្តន៍])
  ]
  #v(caption-gap)
  #block(height: 9.5mm, spacing: 0pt)[
    #set par(leading: caption-leading, justify: false)
    #text(size: caption-size, fill: c-muted)[ការចុះសម្ភាសន៍ និងពិនិត្យតម្រូវការបំពាក់ឧបករណ៍កែច្នៃទំនើបនៅទីតាំងរោងចក្រក្នុងស្រុក។]
  ]
  #v(5mm)
  // Widened left photo column to 76mm x 54mm landscape (1.41 aspect matching 1.50 ch1_ph04.jpg) so warehouse & people aren't clipped
  #grid(
    columns: (76mm, 1fr),
    gutter: 6mm,
    align: top,
    doc-photo(
      "/assets/chapter1/ch1_ph04.jpg",
      w: 100%,
      h: 54mm,
      cap: "ឃ្លាំងស្តុកទុក និងភស្តុភារកសិផលដែលទាមទារការតភ្ជាប់ទីផ្សារឱ្យកាន់តែរឹងមាំ។",
    ),
    [
      #sub-title("០៣", [កង្វះខាតហេដ្ឋារចនាសម្ព័ន្ធកែច្នៃ])
      #v(2.2mm)
      #body-paragraph(narrow: true)[ការខ្វះខាតកន្លែងកែច្នៃដែលមានស្វ័យប្រវត្តិកម្ម និងការខ្វះប្រព័ន្ធរក្សាទុកត្រជាក់ (Cold-chain) ដែលមានស្ថិរភាព បានធ្វើឱ្យពិបាកខាងបច្ចេកទេសក្នុងការធ្វើឱ្យនវានុវត្តន៍ផ្នែកសុវត្ថិភាពចំណីអាហារមានភាពទូលំទូលាយ។]
      #v(4.5mm)
      #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(40%))
      #v(3.5mm)
      #sub-title("០៤", [ភាពឯកោនៃខ្សែច្រវាក់ផ្គត់ផ្គង់])
      #v(2.2mm)
      #body-paragraph(narrow: true)[ដោយសារខ្សែច្រវាក់ផ្គត់ផ្គង់មានភាពបែកខ្ញែក និងប្រព័ន្ធភស្តុភារផ្តោតទៅលើការធ្វើពាណិជ្ជកម្មតាមព្រំដែនជាងទីក្រុងធំៗ ធ្វើឱ្យអាជីវកម្មពិបាកក្នុងការស្វែងរកវត្ថុធាតុដើមដែលចាំបាច់ ដើម្បីធ្វើការសាកល្បងការអនុវត្តសេដ្ឋកិច្ចចក្រា (Circular Economy)។]
    ],
  )
]

// ==============================================================================
// SPREAD 08 RIGHT (PDF PAGE 25 · FOLIO ១៦): SOLUTIONS AND OBJECTIVES (01–03)
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm),
  fill: c-paper,
  background: challenge-spread-art(right: true),
  foreground: spread-rule(right: true),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "ដំណោះស្រាយ និងគោលបំណង"),
  footer: ch-footer("right", "១.៥ ដំណោះស្រាយ គោលបំណង និងសារៈសំខាន់", "១៦"),
)[
  #block(height: 123mm, spacing: 0pt)[
    #v(1mm)
    #atlas-section-head("១.៥", [ដំណោះស្រាយ គោលបំណង និងសារៈសំខាន់])
  ]
  #v(caption-gap)
  #block(height: 9.5mm, spacing: 0pt)[
    #pad(left: 33mm)[
      #set par(leading: caption-leading, justify: false)
      #text(size: caption-size, fill: c-muted)[សិក្ខាកាមសហគ្រិនកំពុងពិភាក្សា និងគូសវាសគំរូអាជីវកម្មប្រកបដោយនវានុវត្តន៍ជាក្រុមក្នុងវគ្គ#box[បណ្តុះបណ្តាល។]]
    ]
  ]
  #v(5mm)
  #body-paragraph[#kh-em[មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ] មានចក្ខុវិស័យក្លាយជាគំរូនៃប្រព័ន្ធអេកូឡូស៊ីនវានុវត្តន៍មួយ ដែលជាទីតាំងសម្រាប់សហគ្រិន អ្នកច្នៃប្រឌិត អ្នកស្រាវជ្រាវ និងមន្ត្រីចាប់ពីថ្នាក់មូលដ្ឋាន ក្នុងការបញ្ចូលនវានុវត្តន៍ភាពទៅក្នុងប្រព័ន្ធទីផ្សារ និងប្រព័ន្ធអភិបាលកិច្ចសម្រាប់អនាគតកម្ពុជា។]
  #v(4.5mm)
  #line(length: 100%, stroke: 0.45pt + c-sand-dark.transparentize(35%))
  #v(3.5mm)
  #text(size: 13.5pt, weight: 600, fill: c-teal)[គម្រោងនេះមានគោលបំណងចម្បងទាំង ៣]
  #v(3.5mm)
  #grid(
    columns: (58mm, 1fr),
    column-gutter: 5mm,
    row-gutter: 5mm,
    align: top,
    [#sub-title("០១", [បង្ហាញសក្តានុពលក្នុងស្រុក], size: 12.5pt)],
    [
      #set par(leading: body-leading)
      #body-paragraph[អនុញ្ញាតឱ្យសហគមន៍ចូលរួមចំណែកក្នុងការសម្រេចបាននូវវឌ្ឍនភាពប្រកបដោយនវានុវត្តន៍ ចីរភាព និងនិរន្តរភាព ក្រោមយុទ្ធសាស្ត្របញ្ចកោណ។]
    ],
    [#sub-title("០២", [ផ្តល់ឱកាសដល់ ២០ សហគ្រាស], size: 12.5pt)],
    [
      #set par(leading: body-leading)
      #body-paragraph[ផ្តល់ឱកាសឱ្យសិក្ខាកាមទាំង ២០ រូបបញ្ចូលគំនិតនវានុវត្តន៍ក្នុងអាជីវកម្ម ដើម្បីទាក់ទាញវិនិយោគ និងពង្រឹងសហគ្រិនភាពខេត្ត។]
    ],
    [#sub-title("០៣", [ស្វែងរកម្ចាស់ជ័យលាភី ៣ រូប], size: 12.5pt)],
    [
      #set par(leading: body-leading)
      #body-paragraph[ស្វែងរកម្ចាស់ជ័យលាភីកំពូលទាំង ៣ រូប ដែលមានភាពនវានុវត្តន៍ខ្ពស់ជាងគេ ព្រមទាំងទទួលរង្វាន់ទឹកប្រាក់សរុប ៤៨,០០០,០០០ រៀល។]
    ],
  )
]

// ==============================================================================
// SPREAD 09 LEFT (PDF PAGE 26 · FOLIO ១៧ · VERSO): 1.5 DIMENSIONS 01 & 02
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm),
  fill: c-paper,
  foreground: spread-rule(),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "វិមាត្រនវានុវត្តន៍ទាំង ៤"),
  footer: ch-footer("left", "១.៥ វិមាត្រនវានុវត្តន៍ស្នូល (០១–០២)", "១៧"),
)[
  #v(1mm)
  #text(size: 19pt, weight: 650, fill: c-teal)[ការជំរុញការផ្លាស់ប្តូរសហគ្រាសតាមរយៈ ៤ វិមាត្រស្នូល]
  #v(group-gap)

  #sub-title("០១", [នវានុវត្តន៍នៃខ្សែច្រវាក់ផលិតកម្ម])
  #v(2.0mm)
  #set par(leading: body-leading, justify: false)
  #body-paragraph[
    ផ្លាស់ប្តូរការផលិតពីការប្រើដៃសុទ្ធសាធ ទៅជាបច្ចេកទេសទំនើប ស្វ័យប្រវត្តិកម្មកម្រិតមធ្យម និងម៉ាស៊ីនវេចខ្ចប់ ដើម្បីកាត់បន្ថយការខាតបង់ផលិតផល បង្កើនល្បឿន និងត្រួតពិនិត្យអនាម័យតាមស្តង់ដារទីផ្សារទំនើប។
  ]
  #v(3mm)
  #block(width: 160mm, height: 67mm, clip: true, below: 0pt)[
    #place(top + left, dy: -8mm)[
      #image("/assets/training/training4/DSCF0436.jpg", width: 160mm, height: 106.7mm, fit: "cover")
    ]
  ]
  #v(caption-gap)
  #set par(leading: caption-leading, justify: false)
  #text(size: caption-size, fill: c-muted)[
    ការប្រឹក្សាកែលម្អផលិតផលភេសជ្ជៈដប និងស្តង់ដារវេចខ្ចប់ប្រកបដោយអនាម័យជាមួយសហគ្រិនក្នុងស្រុក។
  ]

  #v(4.5mm)
  #line(length: 100%, stroke: 0.45pt + c-sand-dark.transparentize(40%))
  #v(4mm)

  #sub-title("០២", [នវានុវត្តន៍លើសេដ្ឋកិច្ចចក្រា])
  #v(2.0mm)
  #set par(leading: body-leading, justify: false)
  #body-paragraph[
    បង្រៀនឱ្យម្ចាស់អាជីវកម្មមើលឃើញ «សំណល់» ថាជា «ធនធាន» ឧទាហរណ៍៖ ការប្រមូលសំបកស្វាយចន្ទី ឬសំណល់កសិកម្មផ្សេងទៀត ដើម្បីកែច្នៃទៅជាជីសរីរាង្គ ឬវត្ថុធាតុដើមសម្រាប់ផលិតផលផ្សេងៗទៀត ដើម្បីកាត់បន្ថយការខាតបង់។
  ]
  #v(3mm)
  // #05 Harvest & Cashew Upcycling (ch1_ph05.jpg: 1280x960 -> dy: -22mm frames both harvester face & full cashew pile!)
  #block(width: 160mm, height: 73mm, clip: true, below: 0pt)[
    #place(top + left, dy: -22mm)[
      #image("/assets/chapter1/ch1_ph05.jpg", width: 160mm, height: 120mm, fit: "cover")
    ]
  ]
  #v(caption-gap)
  #set par(leading: caption-leading, justify: false)
  #text(size: caption-size, fill: c-muted)[
    ការប្រើប្រាស់កាកសំណល់កសិកម្មឡើងវិញដោយសមាគមសួស្តីកម្ពុជា។
  ]

  #v(7mm)
]

// ==============================================================================
// SPREAD 09 RIGHT (PDF PAGE 27 · FOLIO ១៨ · RECTO): 1.5 DIMENSIONS 03 & 04
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm),
  fill: c-paper,
  foreground: spread-rule(right: true),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "វិមាត្រនវានុវត្តន៍ទាំង ៤"),
  footer: ch-footer("right", "១.៥ វិមាត្រនវានុវត្តន៍ស្នូល (០៣–០៤)", "១៨"),
)[
  #v(group-gap)

  #sub-title("០៣", [នវានុវត្តន៍លើផ្នែកឌីជីថល និងទីផ្សារ])
  #v(2.0mm)
  #set par(leading: body-leading, justify: false)
  #body-paragraph[
    ប្រើប្រាស់ទិន្នន័យដើម្បីធ្វើការសម្រេចចិត្ត (លែងផលិតតាមអារម្មណ៍) និងការបង្កើតម៉ាកយីហោ (Branding) ដែលជួយឱ្យផលិតផលជនបទមានការរចនាបែបទំនើប អាចប្រកួតប្រជែងជាមួយផលិតផលនាំចូលបាន។
  ]
  #v(3mm)
  // #06 ASIP Collaboration & Digital Promotion (ch1_ph06.jpg: 1422x948 -> dy: -22mm keeps both faces & full ASIP tote visible!)
  #block(width: 160mm, height: 71mm, clip: true, below: 0pt)[
    #place(top + left, dy: -22mm)[
      #image("/assets/chapter1/ch1_ph06.jpg", width: 160mm, height: 106.7mm, fit: "cover")
    ]
  ]
  #v(caption-gap)
  #set par(leading: caption-leading, justify: false)
  #text(size: caption-size, fill: c-muted)[
    ក្រុមការងារផលិតវីដេអូឯកសារ និងរៀបចំយុទ្ធសាស្ត្រផ្សព្វផ្សាយឌីជីថលជូនសហគ្រិនកសិកម្ម។
  ]

  #v(4.5mm)
  #line(length: 100%, stroke: 0.45pt + c-sand-dark.transparentize(40%))
  #v(4.5mm)

  #sub-title("០៤", [នវានុវត្តន៍លើវិធីសាស្ត្រគិត])
  #v(2.0mm)
  #set par(leading: body-leading, justify: false)
  #body-paragraph[
    ដោះស្រាយបញ្ហាប្រកបដោយរចនាសម្ព័ន្ធ (Structured Problem Solving) តាមរយៈវិធីសាស្ត្រ Design Thinking បំបែកបញ្ហាធំៗឱ្យទៅជាកិច្ចការតូចៗ និងមានផែនការច្បាស់លាស់ (Gantt Chart) ព្រមទាំងមានកញ្ចប់ថវិកាបម្រុងសម្រាប់ហានិភ័យ។
  ]
  #v(3mm)
  #block(width: 160mm, height: 76mm, clip: true, below: 0pt)[
    #place(top + left, dy: -10mm)[
      #image("/assets/training/training4/DSM09112.jpg", width: 160mm, height: 106.7mm, fit: "cover")
    ]
  ]
  #v(caption-gap)
  #set par(leading: caption-leading, justify: false)
  #text(size: caption-size, fill: c-muted)[
    ក្រុមសហគ្រិនបង្ហាញលទ្ធផលនៃការវិភាគបញ្ហា និងគំនិតដោះស្រាយប្រកបដោយរចនាសម្ព័ន្ធនៅក្នុងវគ្គសិក្សា។
  ]
]

// ==============================================================================
// SPREAD 10 LEFT (PDF PAGE 28 · FOLIO ១៩ · VERSO): 1.6 ASIP INSTITUTIONAL SHOWCASE
// Restored Approved V3 Editorial Architecture + Confirmed Title/Subtitle Hanging-Indent Rules
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm),
  fill: c-paper,
  foreground: spread-rule(),
  header: none,
  footer: ch-footer("left", "១.៦ តួនាទីរបស់ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP)", "១៩"),
)[
  #atlas-section-head("១.៦", [តួនាទីរបស់ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP)])
  #v(group-gap)

  // Prominent ASIP Institutional Masthead (60mm x 26mm Logo + Official Identity)
  #grid(
    columns: (60mm, 1fr),
    gutter: 6mm,
    align: horizon,
    image("/assets/logos/asip.webp", width: 58mm, height: 26mm, fit: "contain"),
    [
      #text(size: 13.5pt, weight: 600, fill: c-teal)[ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP)]
      #v(1.5mm)
      #set par(leading: caption-leading, justify: false)
      #text(size: 10.5pt, fill: c-sand-dark)[
        ប្រតិបត្តិករអនុវត្ត និងសម្របសម្រួលប្រព័ន្ធអេកូឡូស៊ីនវានុវត្តន៍ខេត្តកំពង់ធំ
      ]
    ],
  )

  #v(heading-gap)
  #set par(leading: body-leading, justify: false)
  #body-paragraph[
    ក្នុងនាមជាអ្នកអនុវត្ត #kh-em[ASIP] ដើរតួជាមជ្ឈមណ្ឌលគំនិត និងជាប្រតិបត្តិករដ៏ជំនាញ ដែលជាស្ពានតភ្ជាប់រវាងអាណត្តិគោលនយោបាយថ្នាក់ជាតិ និងល្បឿននៃការអនុវត្តប្រកបដោយប្រសិទ្ធភាពនៅថ្នាក់ខេត្ត តាមរយៈការធ្វើឌីជីថលូបនីយកម្មលើសហគ្រាស ២០ និងតភ្ជាប់ជំនាញវិជ្ជាជីវៈរវាងរាជរដ្ឋាភិបាល មូលនិធិអភិវឌ្ឍន៍ជំនាញ (SDF) និងសហគ្រិនខ្មែរ (KE)។
  ]

  #v(group-gap)

  // Bespoke ASIP Institutional Bridge Diagram (Zero-Box Hairline Policy <-> SMEs Architecture)
  #block(width: 160mm, height: 21mm)[
    #place(top + left)[
      #line(start: (45mm, 10mm), end: (115mm, 10mm), stroke: 1.0pt + c-sand-dark)
    ]
    #grid(
      columns: (1fr, 1.1fr, 1fr),
      gutter: 3.5mm,
      [
        #block(fill: c-paper, inset: 1.5mm)[
          #text(size: 9.5pt, weight: 600, fill: c-teal)[គោលនយោបាយថ្នាក់ជាតិ]
          #v(1mm)
          #text(size: 10pt, fill: c-muted)[រាជរដ្ឋាភិបាល · SDF · KE]
        ]
      ],
      [
        #block(fill: c-paper, inset: 1.5mm)[
          #align(center)[
            #text(size: 12.5pt, weight: 600, fill: c-sand-dark)[ស្ពានតភ្ជាប់ ASIP]
            #v(1mm)
            #text(size: 10pt, fill: c-charcoal)[ស្ថាបត្យករឌីជីថល និងប្រតិបត្តិការ]
          ]
        ]
      ],
      [
        #block(fill: c-paper, inset: 1.5mm)[
          #align(right)[
            #text(size: 9.5pt, weight: 600, fill: c-teal)[សេដ្ឋកិច្ចមូលដ្ឋាន]
            #v(1mm)
            #text(size: 10pt, fill: c-muted)[២០ សហគ្រាសខេត្តកំពង់ធំ]
          ]
        ]
      ],
    )
  ]

  #v(2.5mm)
  #text(size: 13.5pt, weight: 600, fill: c-teal)[សកម្មភាព និងតួនាទីស្នូលទាំង ៤ របស់ ASIP]
  #v(3.5mm)

  // Two Balanced Documentary Columns for Roles 01 & 02 (sequential order!)
  #grid(
    columns: (1fr, 1fr),
    gutter: 8mm,
    align: top,
    [
      #doc-photo(
        "/assets/photos/16.jpg",
        w: 100%,
        h: 52mm,
        cap: "ការបណ្តុះបណ្តាល និងប្រឹក្សាយោបល់ដល់សហគ្រាស។",
      )
      #v(3mm)
      #sub-title("០១", [ប្រតិបត្តិករគម្រោង និងអ្នកដឹកនាំកម្មវិធី], size: 12.5pt)
      #v(heading-gap)
      #set par(leading: compact-leading, justify: false)
      #body-paragraph[
        រៀបចំ និងដំណើរការកម្មវិធីបណ្តុះបណ្តាល ព្រមទាំងផ្តល់ការប្រឹក្សាយោបល់ (Mentorship) ដល់ម្ចាស់ SMEs និងយុវជនជំនាន់ក្រោយ ដើម្បីពង្រឹងភាពធន់ក្នុងទីផ្សារ។
      ]
    ],
    [
      #doc-photo(
        "/assets/photos/02.jpg",
        w: 100%,
        h: 52mm,
        cap: "ភាពជាដៃគូយុទ្ធសាស្ត្ររវាងស្ថាប័នសាធារណៈ។",
      )
      #v(3mm)
      #sub-title("០២", [ការសហការជាមួយដៃគូអភិវឌ្ឍន៍ជាតិ], size: 12.5pt)
      #v(heading-gap)
      #set par(leading: compact-leading, justify: false)
      #body-paragraph[
        សហការជិតស្និទ្ធជាមួយមូលនិធិអភិវឌ្ឍជំនាញ (SDF), សហគ្រិនខ្មែរ (KE) និងរដ្ឋបាលខេត្តកំពង់ធំ ដើម្បីធានាតម្លាភាព និងគុណភាពបច្ចេកទេសខ្ពស់បំផុត។
      ]
    ],
  )

  #v(7mm)
]

// ==============================================================================
// SPREAD 10 RIGHT (PDF PAGE 29 · FOLIO ២០ · RECTO): 1.6 ASIP FIELD IMPACT (03 & 04)
// Sweeping full-width forum plate (03) + asymmetric consultation split (04) + Mission Close
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm),
  fill: c-paper,
  foreground: spread-rule(right: true),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "តួនាទីស្នូលរបស់ ASIP"),
  footer: ch-footer("right", "១.៦ តួនាទីរបស់ ASIP (០៣–០៤)", "២០"),
)[
  #v(1mm)

  // ROLE 03: Sweeping Panoramic Ecosystem Forum Photo Band (82mm full width)
  #block(width: 160mm, height: 82mm, clip: true, below: 0pt)[
    #place(top + left, dy: -10mm)[
      #image("/assets/photos/18.jpg", width: 160mm, height: 106.7mm, fit: "cover")
    ]
  ]
  #v(caption-gap)
  #set par(leading: caption-leading, justify: false)
  #text(size: caption-size, fill: c-muted)[
    ការបង្កើតវេទិកាតភ្ជាប់ផ្ទាល់រវាងសហគ្រិនខេត្តកំពង់ធំ ដៃគូអភិវឌ្ឍន៍ និងវិនិយោគិនជាតិ។
  ]

  #v(4mm)

  // Role 03 full-width clean editorial flow (eliminates empty pocket under Role 03 title!)
  #sub-title("០៣", [ការកសាងប្រព័ន្ធអេកូឡូស៊ី និងការតភ្ជាប់ទីផ្សារ], size: 13pt)
  #v(heading-gap)
  #set par(leading: body-leading, justify: false)
  #body-paragraph[
    តាមរយៈការតភ្ជាប់មនុស្ស ចំណេះដឹង និងនវានុវត្តន៍ ASIP ជួយសម្របសម្រួលឱ្យសហគ្រិនក្នុងខេត្តកំពង់ធំអាចទទួលបាននូវបណ្តាញទីផ្សារទូលំទូលាយ បច្ចេកវិទ្យាកែច្នៃកសិផលទំនើប និងឱកាសទាក់ទាញទុនវិនិយោគ\u{2060}។
  ]

  #v(5.5mm)
  #line(length: 100%, stroke: 0.45pt + c-sand-dark.transparentize(40%))
  #v(5mm)

  // ROLE 04 + Core Mission stacked cleanly alongside right consultation plate -> EXACT matched height (0 dead pockets!)
  #grid(
    columns: (76mm, 1fr),
    gutter: 6.5mm,
    align: top,
    [
      #sub-title("០៤", [ការគាំទ្រផ្នែកច្បាប់ និងទំនាក់ទំនងរដ្ឋាភិបាល], size: 13pt)
      #v(heading-gap)
      #set par(leading: body-leading, justify: false)
      #body-paragraph(narrow: true)[
        ASIP ក៏ជួយសម្របសម្រួលដល់អាជីវកម្ម និងសហគ្រាសក្នុងមូលដ្ឋានឱ្យយល់ដឹងពីបទប្បញ្ញត្តិ និងការអនុលោមតាមច្បាប់ ក្នុងបរិបទនៃការផ្លាស់ប្តូរទិដ្ឋភាពសេដ្ឋកិច្ច និងពាណិជ្ជកម្មនៅកម្ពុជា។
      ]
      #v(4.5mm)
      #block(width: 100%, fill: rgb("#F4F2EC"), stroke: (left: 2pt + c-sand-dark), inset: (left: 3.5mm, right: 3mm, top: 2.5mm, bottom: 2.5mm))[
        #set par(leading: 9.2pt, justify: false)
        #text(size: 10.5pt, fill: c-teal)[
          #kh-em[បេសកកម្មស្នូលរបស់ ASIP៖ ]
          ស្ពានតភ្ជាប់រវាងគោលនយោបាយថ្នាក់ជាតិ និងការអនុវត្តជាក់ស្តែងនៅមូលដ្ឋាន ដើម្បីផលប្រយោជន៍របស់ SMEs។
        ]
      ]
    ],
    [
      #doc-photo(
        "/assets/training/training4/DSM09364.jpg",
        w: 100%,
        h: 76mm,
        cap: "ក្រុមការងារសម្របសម្រួល និងផ្តល់ប្រឹក្សាច្បាប់ជូនសហគមន៍សហគ្រិនក្នុងខេត្តកំពង់ធំ។",
      )
    ],
  )
]

// ==============================================================================
// SPREAD 11 LEFT (PDF PAGE 30 · FOLIO ២១ · VERSO): 1.7 TIMELINE STAGES 01 & 02
// Continuous Gold Timeline Track placed strictly at dy=28mm inside 25mm top margin (y=53mm)
// EXACT same vertical y=53mm height on facing Folio 22 so track crosses gutter seamlessly!
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm),
  fill: c-paper,
  foreground: spread-rule(),
  header: none,
  footer: ch-footer("left", "១.៧ ដំណាក់កាលស្នូលទាំង ៧ (០១–០២)", "២១"),
)[
  // Gold timeline track anchored at dy=28mm -> exits cleanly off right bleed edge at dx=182mm
  #place(top + left, dx: 0mm, dy: 28mm)[
    #line(start: (0mm, 0mm), end: (182mm, 0mm), stroke: 1.2pt + c-sand-dark)
  ]
  #place(top + left, dx: 4mm, dy: 25.5mm)[
    #circle(radius: 2.5mm, fill: c-teal)
  ]
  #place(top + left, dx: 88mm, dy: 25.5mm)[
    #circle(radius: 2.5mm, fill: c-sand-dark)
  ]

  #atlas-section-head("១.៧", [ដំណាក់កាលស្នូលទាំង ៧ នៃការអនុវត្តគម្រោង])
  #v(heading-gap)
  #set par(leading: compact-leading, justify: false)
  #body-paragraph[
    ដំណើរការអនុវត្តប្រទាក់ក្រឡាគ្នាចំនួន ៧ ដំណាក់កាល ចាប់ពីការប្រកាសទទួលពាក្យ រហូតដល់ទិវាប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ។
  ]

  #v(8mm)

  // Landscape-proportioned 2-column Stage Flow (76x70mm = 1.09 ratio preserves faces while balancing facing p.31!)
  #grid(
    columns: (1fr, 1fr),
    gutter: 7mm,
    align: top,
    [
      #text(size: 12pt, weight: 600, fill: c-teal)[ដំណាក់កាលទី ១ · កក្កដា–សីហា ២០២៥]
      #v(3.5mm)
      #doc-photo(
        "/assets/training/training1/kimhak_33.jpg",
        w: 100%,
        h: 70mm,
        cap: "បេក្ខជនសហគ្រិនក្នុងខេត្តកំពង់ធំចូលរួមសិក្ខាសាលា និងបំពេញពាក្យចូលរួមគម្រោង។",
      )
      #v(7mm)
      #sub-title("០១", [ការប្រកាសទទួលពាក្យចុះឈ្មោះ], size: 13pt)
      #v(heading-gap)
      #set par(leading: body-leading, justify: false)
      #body-paragraph(narrow: true)[
        យុទ្ធនាការផ្សព្វផ្សាយទូលំទូលាយទូទាំង ៨ ស្រុក-ក្រុង និងបើកទទួលពាក្យចុះឈ្មោះ ដោយទទួលបានសហគ្រិនដាក់ពាក្យសរុប #kh-em[១១១ នាក់] មកពីគ្រប់វិស័យស្នូលក្នុងខេត្តកំពង់ធំ។
      ]
    ],
    [
      #text(size: 12pt, weight: 600, fill: c-sand-dark)[ដំណាក់កាលទី ២ · កញ្ញា–តុលា ២០២៥]
      #v(3.5mm)
      // #07 Field Site Assessment Interview (ch1_ph07.jpg: 1422x948 -> 76x70mm preserves all 4 people around table!)
      #doc-photo(
        "/assets/chapter1/ch1_ph07.jpg",
        w: 100%,
        h: 70mm,
        cap: "ក្រុមការងារចុះសម្ភាសន៍ និងវាយតម្លៃសក្តានុពលផ្ទាល់ដល់មូលដ្ឋានអាជីវកម្មរបស់បេក្ខជន។",
      )
      #v(7mm)
      #sub-title("០២", [ការចុះវាយតម្លៃ និងសម្ពោធគម្រោង#box[ផ្លូវការ]], size: 13pt)
      #v(heading-gap)
      #set par(leading: body-leading, justify: false)
      #body-paragraph(narrow: true)[
        ក្រុមការងារចុះវាយតម្លៃផ្ទាល់ដល់ទីតាំងអាជីវកម្មនៅតាមស្រុក-ក្រុង និងរៀបចំពិធីសម្ពោធគម្រោងជាផ្លូវការ ដោយបានជ្រើសរើសសហគ្រាសឆ្នើមចំនួន #kh-em[២០ សហគ្រាស] ចូលរួមកម្មវិធី។
      ]
    ],
  )
]

// ==============================================================================
// SPREAD 11 RIGHT (PDF PAGE 31 · FOLIO ២២ · RECTO): 1.7 TIMELINE STAGES 03 & 04
// Matching dy=28mm horizontal gold track (y=53mm) meets Folio 21 seamlessly at gutter!
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm),
  fill: c-paper,
  foreground: spread-rule(right: true),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "ដំណាក់កាលស្នូលទាំង ៧"),
  footer: ch-footer("right", "១.៧ ដំណាក់កាលស្នូលទាំង ៧ (០៣–០៤)", "២២"),
)[
  // Continuous Horizontal Track anchored at EXACT same dy=28mm (y=53mm from page top!)
  #place(top + left, dx: -22mm, dy: 28mm)[
    #line(start: (0mm, 0mm), end: (210mm, 0mm), stroke: 1.2pt + c-sand-dark)
  ]
  #place(top + left, dx: 2mm, dy: 25.5mm)[
    #circle(radius: 2.5mm, fill: c-teal)
  ]
  #place(top + left, dx: 92mm, dy: 25.5mm)[
    #circle(radius: 2.5mm, fill: c-sand-dark)
  ]

  // Matching Masthead & bridge text cleanly above the dy=28mm timeline track
  #text(size: 19pt, weight: 650, fill: c-teal)[វគ្គបណ្តុះបណ្តាលសមត្ថភាព និងពិសោធន៍នវានុវត្តន៍]
  #v(heading-gap)
  #set par(leading: compact-leading, justify: false)
  #body-paragraph(narrow: true)[
    ដំណាក់កាលប្រតិបត្តិការស៊ីជម្រៅក្នុងមន្ទីរពិសោធន៍ ដើម្បីផ្លាស់ប្តូរផ្នត់គំនិត និងបង្កើតគំរូផលិតផលសាកល្បងថ្មី។
  ]

  #v(8mm)

  // Symmetric 2-Column Vertical Flow matching Folio 21 (Stage 03 | Stage 04 directly below gold dots -> ZERO dead gaps!)
  #grid(
    columns: (1fr, 1fr),
    gutter: 7mm,
    align: top,
    [
      #text(size: 12pt, weight: 600, fill: c-teal)[ដំណាក់កាលទី ៣ · តុលា–វិច្ឆិកា ២០២៥]
      #v(3.5mm)
      #doc-photo(
        "/assets/training/training1/kimhak_98.jpg",
        w: 100%,
        h: 90mm,
        cap: "ម្ចាស់សហគ្រាសចូលរួមសិក្សា និងពិភាក្សាក្នុងវគ្គបណ្តុះបណ្តាលសមត្ថភាពស្នូលទាំង ៣។",
      )
      #v(4.5mm)
      #sub-title("០៣", [វគ្គបណ្តុះបណ្តាលសមត្ថភាពស្នូល], size: 13pt)
      #v(heading-gap)
      #set par(leading: body-leading, justify: false)
      #body-paragraph(narrow: true)[
        វគ្គបណ្តុះបណ្តាលធំៗទាំង ៣ ផ្តោតលើការផ្លាស់ប្តូរផ្នត់គំនិត Design Thinking គំរូអាជីវកម្ម ការគ្រប់គ្រងធនធានមនុស្ស ហិរញ្ញវត្ថុ និងយុទ្ធសាស្ត្រទីផ្សារទំនើបសម្រាប់ម្ចាស់សហគ្រាសទាំង ២០។
      ]
    ],
    [
      #text(size: 12pt, weight: 600, fill: c-sand-dark)[ដំណាក់កាលទី ៤ · វិច្ឆិកា–ធ្នូ ២០២៥]
      #v(3.5mm)
      #doc-photo(
        "/assets/training/training4/DSCF0230.jpg",
        w: 100%,
        h: 90mm,
        cap: "ការបង្ហាញគំរូអាជីវកម្ម និងគំនិតកែច្នៃផលិតផលថ្មីៗនៅក្នុងវគ្គពិសោធន៍នវានុវត្តន៍។",
      )
      #v(4.5mm)
      #sub-title("០៤", [វគ្គពិសោធន៍នវានុវត្តន៍ និងបង្កើតគំរូ], size: 13pt)
      #v(heading-gap)
      #set par(leading: body-leading, justify: false)
      #body-paragraph(narrow: true)[
        ដំណើរការពិសោធន៍នវានុវត្តន៍ និងការកែច្នៃបង្កើតផលិតផលគំរូសាកល្បងថ្មី (Prototyping) ដោយមានការគាំទ្របច្ចេកទេស និងការបង្វឹក ១-ទល់-១ ដើម្បីត្រៀមដាក់លក់លើទីផ្សារ។
      ]
    ],
  )
]

// ==============================================================================
// SPREAD 12 LEFT (PDF PAGE 32 · FOLIO ២៣ · VERSO): 1.7 TIMELINE STAGES 05 & 06
// Smooth i-ii fade below caption + Aligned dy=13mm cross-gutter track
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm),
  fill: c-paper,
  foreground: spread-rule(),
  background: finale-background(),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "ដំណាក់កាលស្នូលទាំង ៧"),
  footer: ch-footer("left", "១.៧ ដំណាក់កាលស្នូលទាំង ៧ (០៥–០៦)", "២៣"),
)[
  // Continuous Horizontal Track anchored at dy=13mm (y=38mm from page top)
  #place(top + left, dx: 0mm, dy: 13mm)[
    #line(start: (0mm, 0mm), end: (182mm, 0mm), stroke: 1.2pt + c-sand-dark)
  ]
  #place(top + left, dx: 4mm, dy: 10.5mm)[
    #circle(radius: 2.5mm, fill: c-teal)
  ]
  #place(top + left, dx: 73mm, dy: 10.5mm)[
    #circle(radius: 2.5mm, fill: c-sand-dark)
  ]

  #block(height: 6.5mm)[
    #grid(
      columns: (69mm, 1fr),
      gutter: 6mm,
      text(size: 12pt, weight: 600, fill: c-teal)[ដំណាក់កាលទី ៥ · ធ្នូ ២០២៥],
      text(size: 12pt, weight: 600, fill: c-sand-dark)[ដំណាក់កាលទី ៦ · ធ្នូ ២០២៥ – មករា ២០២៦],
    )
  ]

  #v(11mm)

  #grid(
    columns: (84mm, 1fr),
    gutter: 6.5mm,
    align: top,
    [
      #doc-photo(
        "/assets/training/training4/DSM09506.jpg",
        w: 84mm,
        h: 48mm,
        cap: "សិក្ខាកាមទាំង ២០ រូប និងក្រុមការងារចូលរួមកម្មវិធីដកពិសោធន៍ និងសិក្សារៀនសូត្រជាមួយគ្នា។",
      )
    ],
    [
      #sub-title("០៥", [ដំណើរទស្សនកិច្ចសិក្សា InnoTour], size: 13pt)
      #v(heading-gap)
      #set par(leading: body-leading, justify: false)
      #body-paragraph(narrow: true)[
        ដំណើរទស្សនកិច្ចសិក្សាដកពិសោធន៍ InnoTour រយៈពេល ២ ថ្ងៃនៅខេត្តសៀមរាប ដើម្បីឱ្យសហគ្រិនបានទស្សនារោងចក្រកែច្នៃគំរូ ការវេចខ្ចប់ស្តង់ដារ និងផ្លាស់ប្តូរបទពិសោធន៍ដោយផ្ទាល់។
      ]
    ],
  )

  #v(6mm)

  #sub-title("០៦", [ការផលិតវីដេអូឯកសារ និងផ្សព្វផ្សាយឌីជីថល])
  #v(2mm)
  #set par(leading: body-leading, justify: false)
  #body-paragraph[
    ការចុះផលិតខ្សែវីដេអូឯកសារអាជីវកម្មនៅតាមមូលដ្ឋានផ្ទាល់ និងការបើកយុទ្ធនាការផ្សព្វផ្សាយលើបណ្តាញសង្គម ដើម្បីលើកកម្ពស់កិត្តិនាមម៉ាកយីហោរបស់សហគ្រាសក្នុងស្រុក។
  ]
  #v(4mm)
  #doc-photo(
    "/assets/training/training4/DSC_8562.jpg",
    w: 100%,
    h: 92mm,
    cap: "ក្រុមការងារចុះថតវីដេអូឯកសារ និងសម្ភាសន៍ម្ចាស់កសិដ្ឋានផលិតកម្មនៅទីតាំងមូលដ្ឋានផ្ទាល់។",
  )
]

// ==============================================================================
// SPREAD 12 RIGHT (PDF PAGE 33 · FOLIO ២៤ · RECTO): 1.7 TIMELINE FINALE (STAGE 07)
// Matched 19pt c-teal 07 Title + 3 Boxed KPI Indicators + Smooth i-ii Panorama Fade
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm),
  fill: c-paper,
  foreground: spread-rule(right: true, on-photo: true),
  background: finale-background(right: true),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "ព្រឹត្តិការណ៍ផ្តាច់ព្រ័ត្រ"),
  footer: ch-footer("right", "១.៧ ដំណាក់កាលទី ៧ · ទិវាប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ", "២៤", on-photo: true),
)[
  // Continuous Horizontal Track anchored at EXACT same dy=13mm arriving from Left Gutter
  #place(top + left, dx: -22mm, dy: 13mm)[
    #line(start: (0mm, 0mm), end: (24mm, 0mm), stroke: 1.4pt + c-sand-dark)
  ]
  #place(top + left, dx: 2mm, dy: 9.5mm)[
    #circle(radius: 3.5mm, fill: c-teal, stroke: 1.2pt + c-sand-dark)
  ]

  #block(height: 6.5mm)[
    #pad(left: 12mm)[
      #text(size: 12pt, weight: 600, fill: c-sand-dark)[ដំណាក់កាលទី ៧ · មីនា ២០២៦ · វគ្គផ្តាច់ព្រ័ត្រ]
    ]
  ]

  #v(10mm)

  // Primary Finale Title (07 and Title wording EXACT same 19pt c-teal 650!)
  #ch-section-title("០៧", [ទិវាប្រកួតប្រជែងឡើងពេជ្រចុងក្រោយ និងពិធីប្រគល់រង្វាន់ជ័យលាភី])

  #v(group-gap)

  #set par(leading: body-leading, justify: false)
  #body-paragraph[
    ទិវាប្រកួតប្រជែងគំនិតនវានុវត្តន៍ចុងក្រោយបានប្រព្រឹត្តទៅដោយមានអ្នកចូលរួមចំនួន #kh-em[១៦៣ នាក់] ដើម្បីវាយតម្លៃសមិទ្ធផលជាក់ស្តែងរបស់សហគ្រាសទាំង #kh-em[២០] និងស្វែងរកឃើញម្ចាស់ជ័យលាភីកំពូលទាំង #kh-em[៣ រូប] ទទួលបានប្រាក់រង្វាន់ពូជសរុប #kh-em[៤៨,០០០,០០០ រៀល] (១៦ លានរៀលក្នុងមួយសហគ្រាស) ព្រមទាំងពានរង្វាន់ពិសេសចំនួន #kh-em[២] ទៀត សម្រាប់គាំទ្រការអភិវឌ្ឍផលិតផល និងពង្រីកទីផ្សារប្រកបដោយនិរន្តរភាព។
  ]

  #v(7mm)

  // 3 Equal-Height Delicate 0.4pt Soft-Black Stroke-Only Finale Metric Boxes (matches Folio 03)
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 4.5mm,
    [
      #block(width: 100%, height: 23mm, fill: c-paper.transparentize(4%), stroke: kpi-stroke, radius: 0pt, inset: (x: 3.5mm, y: 2.8mm))[
        #text(size: 18pt, weight: 600, fill: c-teal)[៤៨ លាន រៀល]
        #v(1.2mm)
        #text(size: caption-size, fill: c-muted)[ប្រាក់រង្វាន់ពូជសរុប]
      ]
    ],
    [
      #block(width: 100%, height: 23mm, fill: c-paper.transparentize(4%), stroke: kpi-stroke, radius: 0pt, inset: (x: 3.5mm, y: 2.8mm))[
        #text(size: 18pt, weight: 600, fill: c-sand-dark)[៣ + ២]
        #v(1.2mm)
        #text(size: caption-size, fill: c-muted)[ជ័យលាភីកំពូល និងពានពិសេស]
      ]
    ],
    [
      #block(width: 100%, height: 23mm, fill: c-paper.transparentize(4%), stroke: kpi-stroke, radius: 0pt, inset: (x: 3.5mm, y: 2.8mm))[
        #text(size: 18pt, weight: 600, fill: c-teal)[១៦៣ នាក់]
        #v(1.2mm)
        #text(size: caption-size, fill: c-muted)[អ្នកចូលរួមទិវាផ្តាច់ព្រ័ត្រ]
      ]
    ],
  )

  #place(top + left, dy: 239mm)[
    #block(width: 148mm)[
      #set par(leading: caption-leading, justify: false)
      #text(size: caption-size, fill: white)[ម្ចាស់សហគ្រាសបង្ហាញផលិតផលនវានុវត្តន៍ និងគំរូអាជីវកម្មជាក់ស្តែងនៅលើវេទិកាប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ ថ្ងៃទី ២១ ខែមីនា ឆ្នាំ២០២៦។]
    ]
  ]
]
