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
  justify: if narrow { false } else { true },
  linebreaks: "simple",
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
#let spread-rule(right: false, on-photo: false) = place(top + left, dx: if right { 0mm } else { 22mm }, dy: 274mm)[
  #line(length: 188mm, stroke: 0.55pt + if on-photo { c-sand-light } else { c-sand-dark.transparentize(40%) })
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
  let inset = if right { 28mm } else { 22mm }
  place(top + left, dx: inset, dy: 245mm)[
    #grid(columns: (76mm, 76mm), gutter: 8mm, first, second)
  ]
  place(top + left, dx: if right { 0mm } else { inset }, dy: 270mm)[
    #line(length: 188mm, stroke: 0.6pt + c-sand-light)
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
  fill: c-teal-dark,
  background: [
    #image("/assets/chapter-openers/ch01-elephant-dimmed.jpg", width: 210mm, height: 297mm, fit: "cover")
    #place(top + left)[
      #rect(
        width: 210mm,
        height: 297mm,
        stroke: none,
        fill: gradient.linear(
          angle: 90deg,
          (c-teal-dark.transparentize(18%), 0%),
          (c-teal-dark.transparentize(65%), 38%),
          (c-teal-dark.transparentize(72%), 62%),
          (c-teal-dark.transparentize(8%), 100%),
        ),
      )
    ]
    #place(top + left, dx: 12mm, dy: 146mm)[
      #grid(
        columns: (auto, auto),
        gutter: 4mm,
        text(size: 370pt, weight: 650, fill: rgb("#9CB7B9").transparentize(86%), stroke: 1.1pt + c-sand-light.transparentize(45%))[០],
        text(size: 370pt, weight: 650, fill: rgb("#9CB7B9").transparentize(72%), stroke: 1.1pt + rgb("#9CB7B9").transparentize(55%))[១],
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
  #v(20mm)
  #text(size: 16pt, weight: 600, fill: c-sand-light)[ជំពូក ០១]
  #v(3.2mm)
  #line(length: 26mm, stroke: 1.4pt + c-sand-light)
  #v(5mm)
  #set par(leading: 13.5pt, justify: false)
  #text(size: 36pt, weight: 650, fill: white)[
    ទិដ្ឋភាពទូទៅ និង\
    ក្របខ័ណ្ឌយុទ្ធសាស្ត្រគម្រោង
  ]
]

#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm),
  fill: c-paper,
  background: place(top + left, dy: 174mm)[
    #image("/assets/frontmatter/contents-landscape-paper.jpg", width: 210mm)
  ],
  foreground: place(top + left, dy: 274mm)[
    #line(length: 188mm, stroke: 0.55pt + c-sand-dark.transparentize(40%))
  ],
  header: none,
  footer: ch-footer("right", "ខេត្តកំពង់ធំ · និមិត្តរូប និងទីតាំងយុទ្ធសាស្ត្រ", "០២"),
)[
  #v(6mm)

  #body-paragraph[
    ជំពូកទី ១ នេះ គឺជាការបង្ហាញអំពីបរិបទភូមិសាស្ត្រ និងសេដ្ឋកិច្ចខេត្តកំពង់ធំ ព្រមទាំងការដាក់ចេញនូវក្របខ័ណ្ឌយុទ្ធសាស្ត្រ និងសសរស្តម្ភគន្លឹះទាំង ៥ នៃគម្រោង #kh-em[មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ (InnoLab)] ក្នុងគោលបំណងដោះស្រាយបញ្ហាប្រឈមជាប្រព័ន្ធ និងពង្រឹងសមត្ថភាពសហគ្រាសធុនតូច និងមធ្យម ឆ្ពោះទៅរកការអភិវឌ្ឍប្រកបដោយចីរភាព។
  ]

  #v(10mm)

  #let pillar-cell(num, title, sub) = block(
    width: 100%,
    inset: (x: 4mm, y: 4.5mm),
  )[
    #align(center + horizon)[
      #text(size: 22pt, weight: 650, fill: c-teal)[#num]
      #v(1.6mm)
      #text(size: 11pt, weight: 600, fill: c-teal)[#title]
      #v(1.2mm)
      #set par(leading: 5.5pt, justify: false)
      #text(size: 9.5pt, fill: c-muted)[#sub]
    ]
  ]

  #block(width: 100%, fill: white, stroke: 0.45pt + c-charcoal.transparentize(72%))[
    #grid(
      columns: (1fr, 1fr, 1fr),
      stroke: (x, y) => if x > 0 { (left: 0.45pt + c-charcoal.transparentize(72%)) } else { none },
      pillar-cell("៥", "សសរស្តម្ភយុទ្ធសាស្ត្រ", "គុណតម្លៃ និងសារៈសំខាន់នៃនវានុវត្តន៍"),
      pillar-cell("៤", "វិមាត្រស្នូល", "គោលបំណង និងនវានុវត្តន៍សហគ្រាស"),
      pillar-cell("៧", "ដំណាក់កាលស្នូល", "ដំណើរការអនុវត្តគម្រោងពេញលេញ"),
    )
  ]

  #v(12mm)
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
  margin: (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm),
  fill: c-paper,
  foreground: spread-rule(),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "បរិបទភូមិសាស្ត្រ និងសេដ្ឋកិច្ច"),
  footer: ch-footer("left", "១.១ បរិបទភូមិសាស្ត្រ និងសេដ្ឋកិច្ចខេត្តកំពង់ធំ", "០៣"),
)[
  #ch-section-title("១.១", [បរិបទភូមិសាស្ត្រ និងសេដ្ឋកិច្ចខេត្តកំពង់ធំ])
  #v(heading-gap)

  #set par(leading: compact-leading, justify: false)
  #body-paragraph[
    ខេត្តកំពង់ធំ គឺជា #kh-em[បេះដូងភូមិសាស្ត្រ] ដ៏មានសក្តានុពលខ្លាំងនៃព្រះរាជាណាចក្រកម្ពុជា ដែលតភ្ជាប់រាជធានីភ្នំពេញទៅកាន់តំបន់បេតិកភណ្ឌប្រវត្តិសាស្ត្រសៀមរាប និងតំបន់ឦសាននៃប្រទេស។ តំបន់នេះមានផ្ទៃដីធំជាងគេទី២ នៅក្នុងប្រទេស ដោយមានផ្ទៃដីសរុបប្រមាណ #kh-em[១៣,៨១៤ គីឡូម៉ែត្រការ៉េ] ខេត្តនេះមានព្រំប្រទល់ជាប់ខេត្តព្រះវិហារ និងសៀមរាបនៅភាគខាងជើង ស្ទឹងត្រែងនៅភាគឦសាន ក្រចេះនៅភាគខាងកើត កំពង់ចាម និងកំពង់ឆ្នាំងនៅភាគខាងត្បូង និងបឹងទន្លេសាបនៅភាគខាងលិច។
  ]

  #v(3.5mm)

  // Open map composition: verified figures at left, uncluttered provincial locator at right.
  #block(width: 160mm, height: 88mm, inset: 0pt, below: 0pt)[
    #grid(
      columns: (42mm, 1fr),
      gutter: 4mm,
      align: center + horizon,
      [
        #text(size: 9pt, weight: 600, fill: c-muted)[ផ្ទៃដីសរុប]
        #v(1mm)
        #text(size: 18pt, weight: 650, fill: c-teal)[១៣,៨១៤]
        #linebreak()
        #text(size: 9.2pt, fill: c-charcoal)[គម² (ទី២ កម្ពុជា)]
        #v(4mm)
        #line(length: 35mm, stroke: 0.45pt + c-sand-dark.transparentize(25%))
        #v(3mm)
        #text(size: 9.5pt, weight: 600, fill: c-sand-dark)[ផ្លូវជាតិលេខ ៦]
        #v(0.8mm)
        #text(size: 8.5pt, fill: c-muted)[៧០% ជើង · ៣០% ត្បូង]
      ],
      [
        #block(width: 114mm, height: 88mm)[
          #place(center)[
            #image("/assets/aboutKampongThom/kt_map_editorial.png", width: 100mm, height: 87.85mm, fit: "contain")
          ]
          #place(top + left, dx: 51mm, dy: 35mm)[
            #text(size: 8.5pt, weight: 650, fill: white)[ខេត្តកំពង់ធំ]
          ]
          #place(top + left, dx: 43.5mm, dy: 47mm)[
            #line(start: (0mm, 0mm), end: (23.3mm, -4.4mm), stroke: (paint: c-sand-light, thickness: 0.9pt, dash: "dashed"))
          ]
        ]
      ],
    )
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
      #v(2mm)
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
      #v(2mm)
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
  #v(3mm)
]

// ==============================================================================
// SPREAD 2 RIGHT (PDF PAGE 13 · FOLIO ០៤ · RECTO): VALUE CHAIN & VISION 2029
// ==============================================================================
#page(
  paper: "a4",
  margin: (top: 0mm, bottom: 25mm, left: 28mm, right: 22mm),
  fill: c-paper,
  foreground: spread-rule(right: true),
  header: none,
  footer: ch-footer("right", "១.១ ឧត្តមភាពសេដ្ឋកិច្ច និងចក្ខុវិស័យ ២០២៩", "០៤"),
)[
  // Upper Edge-Bleed Documentary Field Visit Photo (Agro-innovation)
  #place(top + left, dx: -28mm, dy: 0mm)[
    #block(width: 210mm, height: 140mm, clip: true)[
      #image("/assets/photos/08.jpg", width: 100%, height: 100%, fit: "cover")
    ]
  ]

  #v(143.2mm)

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
#include "ch1-approved/section-12.typ"

#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm),
  fill: c-paper,
  foreground: spread-rule(right: true),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "យុទ្ធសាស្ត្របញ្ចកោណ"),
  footer: ch-footer("right", "១.៣ គម្រោង InnoLab និងយុទ្ធសាស្ត្របញ្ចកោណ", "០៨"),
)[
  #atlas-section-head("១.៣", [គម្រោង InnoLab និងការផ្សារភ្ជាប់យុទ្ធសាស្ត្របញ្ចកោណ])
  #v(heading-gap)

  #set par(leading: body-leading, justify: false)
  #body-paragraph[
    #kh-em[មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ (InnoLab Kampong Thom)] គឺជាមជ្ឈមណ្ឌលកណ្ដាលជំរុញសហគ្រាសធុនតូច និងមធ្យមឱ្យមានការបង្កើតថ្មីប្រកបដោយនវានុវត្តន៍ភាពទៅលើផលិតផល ឬសេវាកម្ម និងផ្សារភ្ជាប់ប្រព័ន្ធអេកូឡូស៊ីលើវិស័យធំៗ ៤ គឺ #kh-em[ទេសចរណ៍ កម្មន្តសាល កសិកម្ម និងសិប្បកម្ម] ក្រោមពាក្យស្លោក «ផ្សារភ្ជាប់សហគ្រាស និងនវានុវត្តន៍ភាព»។
  ]

  #v(6mm)

  #block(width: 100%, height: 90mm, clip: true)[
    #image("/assets/photos/innolabPoster.jpg", width: 100%, height: 100%, fit: "contain")
  ]
  #v(caption-gap)
  #set par(leading: caption-leading, justify: false)
  #text(size: caption-size, fill: c-muted)[
    ផ្ទាំងផ្សព្វផ្សាយផ្លូវការនៃគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ រដូវកាលទី១ សម្រាប់សហគ្រិនក្នុងខេត្តកំពង់ធំ។
  ]

  #v(9mm)

  #grid(
    columns: (52mm, 1fr),
    gutter: 6mm,
    align: top,
    [
      #block(width: 100%, height: 48mm, stroke: kpi-stroke, radius: 0pt, inset: (x: 4mm, y: 4mm))[
        #align(center + horizon)[
          #text(size: 28pt, weight: 650, fill: c-teal)[២០២៩]
          #v(2.5mm)
          #set par(leading: caption-leading, justify: false)
          #text(size: 11.5pt, weight: 600, fill: c-teal)[
            មជ្ឈមណ្ឌលកសិ-ឧស្សាហកម្មឈានមុខនៅកម្ពុជា
          ]
          #v(2.5mm)
          #align(center)[#line(length: 16mm, stroke: 0.9pt + c-sand-dark)]
        ]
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
#include "ch1-approved/page-09.typ"

#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm),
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
        h: 68mm,
        cap: "វគ្គបណ្តុះបណ្តាលពង្រឹងសមត្ថភាពគ្រប់គ្រងដល់ម្ចាស់សហគ្រាសមូលដ្ឋាន។",
      )
    ],
    [
      #sub-title("០១", [ការកសាងសមត្ថភាពស្ថាប័ន], size: 13pt)
      #v(heading-gap)
      #set par(leading: compact-leading, justify: false)
      #body-paragraph(narrow: true)[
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
        h: 72mm,
        cap: "ឃ្លាំងស្តុកកសិផលនិងការចុះសម្ភាសន៍ពីសង្វាក់ផ្គត់ផ្គង់សេដ្ឋកិច្ច។",
      )
      #v(4mm)
      #sub-title("០២", [ការធ្វើទំនើបកម្មសេដ្ឋកិច្ច])
      #v(heading-gap)
      #set par(leading: compact-leading, justify: false)
      #body-paragraph(narrow: true)[
        គម្រោងនេះមានគោលបំណងផ្សារភ្ជាប់គម្លាតរវាងគោលការណ៍ណែនាំថ្នាក់ជាតិ និងស្ថានភាពជាក់ស្តែងនៃសេដ្ឋកិច្ចខេត្ត ធានាថាសហគ្រាសមូលដ្ឋានចូលរួមក្នុងទីផ្សារជាតិបានពេញលេញ។
      ]
    ],
    [
      // #02 Local Processing & Circular Economy Enterprise (ch1_ph02.jpg: 1422x948 landscape)
      #doc-photo(
        "/assets/chapter1/ch1_ph02.jpg",
        w: 100%,
        h: 72mm,
        cap: "ការចុះផ្សារភ្ជាប់សហគ្រាសកែច្នៃតាមមូលដ្ឋាន។",
      )
      #v(4mm)
      #sub-title("០៣", [និរន្តរភាពតំបន់])
      #v(heading-gap)
      #set par(leading: compact-leading, justify: false)
      #body-paragraph(narrow: true)[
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
  margin: (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm),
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
        "/assets/chapter1/ការតភ្ជាប់ពីថ្នាក់ខេត្តទៅថ្នាក់ជាត page 11.jpg",
        w: 100%,
        h: 62mm,
        cap: "ការតភ្ជាប់ខ្សែច្រវាក់ផលិតកម្ម ទៅកាន់បណ្តាញទីផ្សារជាតិ។",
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
        h: 62mm,
        cap: "កិច្ចសហការរវាងស្ថាប័នថ្នាក់ជាតិ ដៃគូនិងរដ្ឋបាលខេត្តកំពង់ធំ។",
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
  margin: (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm),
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
      #body-paragraph(narrow: true)[
        ការតភ្ជាប់សហគ្រាសក្នុងតំបន់ទៅនឹងគម្រោង «ធនាគារស្បៀងកម្ពុជា» (Foodbank Cambodia) អនុញ្ញាតឱ្យសហគ្រាសដើរតួនាទីជាអ្នកគ្រប់គ្រងភស្តុភារ និងឃ្លាំង ជួយកាត់បន្ថយសំណល់ស្បៀងអាហារ ស្របតាមរបៀបវារៈសន្តិសុខស្បៀងថ្នាក់ជាតិ។
      ]
    ],
    [
      #doc-photo(
        "/assets/photos/03.jpg",
        w: 100%,
        h: 72mm,
        cap: "ការចុះផ្សារភ្ជាប់សហគមន៍ផលិតកម្មស្បៀងនៅតំបន់បឹងទន្លេសាប។",
      )
    ],
  )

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
    h: 75mm,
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
#include "ch1-approved/sections-14-15.typ"

#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm),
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
    #place(top + left, dx: -12mm, dy: -42mm)[
      #image("/assets/chapter1/វេទិកាផលិតផលកែច្នៃ.jpg", width: 184mm, height: 122.7mm, fit: "cover")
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
  margin: (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm),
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
  // #06 Data resilience and digital promotion field interview.
  #block(width: 160mm, height: 71mm, clip: true, below: 0pt)[
    #place(top + left, dy: -22mm)[
      #image("/assets/chapter1/ភាពធន់ផ្អែកលើទិន្នន័យ.jpg", width: 160mm, height: 106.7mm, fit: "cover")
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
  #block(width: 160mm, height: 73mm, clip: true, below: 0pt)[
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
  margin: (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm),
  fill: c-paper,
  foreground: spread-rule(),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "តួនាទីស្នូលរបស់ ASIP"),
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
        h: 66mm,
        cap: "ការបណ្តុះបណ្តាល និងប្រឹក្សាយោបល់ដល់សហគ្រាស។",
      )
      #v(3mm)
      #sub-title("០១", [ប្រតិបត្តិករគម្រោង និងអ្នកដឹកនាំកម្មវិធី], size: 12.5pt)
      #v(heading-gap)
      #set par(leading: compact-leading, justify: false)
      #body-paragraph(narrow: true)[
        រៀបចំ និងដំណើរការកម្មវិធីបណ្តុះបណ្តាល ព្រមទាំងផ្តល់ការប្រឹក្សាយោបល់ (Mentorship) ដល់ម្ចាស់ SMEs និងយុវជនជំនាន់ក្រោយ ដើម្បីពង្រឹងភាពធន់ក្នុងទីផ្សារ។
      ]
    ],
    [
      #doc-photo(
        "/assets/photos/02.jpg",
        w: 100%,
        h: 66mm,
        cap: "ភាពជាដៃគូយុទ្ធសាស្ត្ររវាងស្ថាប័នសាធារណៈ។",
      )
      #v(3mm)
      #sub-title("០២", [ការសហការជាមួយដៃគូអភិវឌ្ឍន៍ជាតិ], size: 12.5pt)
      #v(heading-gap)
      #set par(leading: compact-leading, justify: false)
      #body-paragraph(narrow: true)[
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
  margin: (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm),
  fill: c-paper,
  foreground: spread-rule(right: true),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "តួនាទីស្នូលរបស់ ASIP"),
  footer: ch-footer("right", "១.៦ តួនាទីរបស់ ASIP (០៣–០៤)", "២០"),
)[
  #v(1mm)

  // ROLE 03: Sweeping Panoramic Ecosystem Forum Photo Band (82mm full width)
  #block(width: 160mm, height: 90mm, clip: true, below: 0pt)[
    #place(top + left, dy: -10mm)[
      #image("/assets/chapter1/ការកសាងប្រព័ន្ធអេកូឡូស៊ី និងការតភ្ជាប់ទីផ្សារ.jpg", width: 160mm, height: 106.7mm, fit: "cover")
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
    columns: (66mm, 1fr),
    gutter: 6mm,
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
        "/assets/chapter1/ការគាំទ្រផ្នែកច្បាប់ និងទំនាក់ទំនងរដ្ឋាភិបាល.jpg",
        w: 100%,
        h: 64mm,
        cap: "សកម្មភាពសម្ភាសន៍ និងថតវីដេអូនៅទីតាំងអាជីវកម្ម។",
      )
    ],
  )
]

// ==============================================================================
// SPREAD 11 LEFT (PDF PAGE 30 · FOLIO ២១ · VERSO): 1.7 TIMELINE STAGES 01 & 02
// Continuous Gold Timeline Track placed strictly at dy=28mm inside 25mm top margin (y=53mm)
// EXACT same vertical y=53mm height on facing Folio 22 so track crosses gutter seamlessly!
// ==============================================================================
#include "ch1-approved/section-17.typ"

