#import "/styles.typ": *
#import "frontmatter-design.typ": narrative, section-title, caption, margin-left, margin-right, paired-rule, field, campus, cohort, summary-photo

#set text(font: "Kantumruy Pro", weight: 400, lang: "km")
#set par(leading: 10.5pt, spacing: 11pt, justify: false)

// ==============================================================================
// INNOLAB KAMPONG THOM — FRONTMATTER: CREDITS & REPORT SCOPE
// Spread 1 (Pages i & ii · PDF Pages 2 & 3)
// Master Editorial Design System V2.2 · Zero Boxes, Zero Decorative Lines
// ==============================================================================

#let c-teal = rgb("#114554")
#let c-sand-dark = rgb("#B39246")
#let c-paper = rgb("#FBFBFA")
#let c-charcoal = rgb("#2B2D2F")
#let c-muted = rgb("#5A5E63")

#let font-display = "Kantumruy Pro"
#let font-body = "Kantumruy Pro"

#let kh-em(txt) = text(weight: 500)[#txt]

#let fm-footer(side, section-txt, folio-rom, dark: false) = {
  let accent = if dark { rgb("#D8B86C") } else { c-teal }
  let copy = if dark { white } else { c-muted }
  if side == "left" {
    grid(
      columns: (auto, 1fr),
      align: horizon,
      text(font: font-display, size: 9.5pt, fill: accent)[#folio-rom],
      align(right)[#text(font: font-body, size: 9pt, fill: copy)[#section-txt]],
    )
  } else {
    grid(
      columns: (1fr, auto),
      align: horizon,
      text(font: font-body, size: 9pt, fill: copy)[#section-txt],
      text(font: font-display, size: 9.5pt, fill: accent)[#folio-rom],
    )
  }
}

#metadata("credits") <fm-credits>

// ==============================================================================
// SPREAD 1 LEFT (PDF PAGE 2 · FOLIO i): STANDALONE REPORT SCOPE (STARTING AT TOP)
// ==============================================================================
#page(
  paper: "a4",
  margin: margin-left,
  fill: c-paper,
  background: campus(),
  foreground: paired-rule(dark: true),
  header: none,
  footer: fm-footer("left", "មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · វិសាលភាពរបាយការណ៍", "i", dark: true),
)[
  #section-title[សេចក្តីបញ្ជាក់អំពីវិសាលភាពរបាយការណ៍]
  #v(3mm)

  // Primary Scope Narrative starting cleanly at top half of Page i
  #block(width: 100%)[
    #narrative[
      របាយការណ៍នេះជាឯកសារផ្លូវការកម្រិតយុទ្ធសាស្ត្រ ដែលរៀបចំឡើងដោយ #kh-em[ក្រុមហ៊ុន ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ] ដើម្បីកត់ត្រា និងបូកសរុបសកម្មភាព សមិទ្ធផលជាក់ស្តែង បរិវត្តកម្មរបស់សហគ្រាសធុនតូច និងមធ្យម (SMEs) ព្រមទាំងការវាយតម្លៃផលប៉ះពាល់នៃគម្រោង #kh-em[មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ រដូវកាលទី១] ដែលបានអនុវត្តក្នុងចន្លោះឆ្នាំ ២០២៥–២០២៦ ក្នុងភូមិសាស្ត្រខេត្តកំពង់ធំ។
    ]
  ]

  #v(4.5mm)

  // Strategic Documentation Purpose (from original source text)
  #block(width: 100%)[
    #text(font: font-display, size: 12.5pt, weight: 600, fill: c-teal)[គោលបំណងនៃការចងក្រង និងការវាយតម្លៃ]
    #v(2.8mm)
    #narrative[
      ការចងក្រងរបាយការណ៍នេះ មានគោលដៅចម្បងក្នុងការកត់ត្រាសកម្មភាព សមិទ្ធផលជាក់ស្តែង និងមេរៀនដែលទទួលបានពីការអនុវត្តគម្រោង ដើម្បីក្លាយជាធាតុចូលយុទ្ធសាស្ត្រសម្រាប់ការបន្តអភិវឌ្ឍប្រព័ន្ធអេកូឡូស៊ីនវានុវត្តន៍ លើកកម្ពស់សមត្ថភាពប្រកួតប្រជែង និងគាំទ្រដល់ការរីកចម្រើនប្រកបដោយចីរភាពរបស់សហគ្រាសធុនតូច និងមធ្យមនៅក្នុងខេត្តកំពង់ធំ។
    ]
  ]

  #v(1fr)

  #text(font: font-display, size: 9.2pt, fill: c-sand-dark)[រដូវកាលទី១ · ២០២៥–២០២៦]
  #v(1mm)
  #text(font: font-body, size: 9.0pt, fill: c-muted)[បោះពុម្ពជាផ្លូវការដោយ ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP)]
  #v(10mm)
]

// ==============================================================================
// SPREAD 1 RIGHT (PDF PAGE 3 · FOLIO ii): CAMPUS HERO & INSTITUTIONAL GOVERNANCE
// ==============================================================================
#page(
  paper: "a4",
  margin: margin-right,
  fill: c-paper,
  background: campus(right: true),
  foreground: paired-rule(right: true, dark: true),
  header: none,
  footer: fm-footer("right", "អភិបាលកិច្ច និងភាពជាដៃគូស្ថាប័ន", "ii", dark: true),
)[
  #section-title[ការគាំទ្រ និងភាពជាដៃគូស្ថាប័ន]
  #v(3mm)

  // Institutional Governance rows normalized to 10.0pt body per V2.2
  #let gov-col(role, entity) = block(width: 100%, inset: (bottom: 2mm))[
    #grid(
      columns: (41mm, 1fr),
      gutter: 5mm,
      align: top,
      text(font: font-display, size: 10.5pt, weight: 600, fill: c-teal)[#role],
      [
        #set par(justify: false, linebreaks: "simple", leading: 10.5pt)
        #text(size: 12pt, fill: c-charcoal)[#entity]
      ],
    )
  ]

  #gov-col("គោរពជូន", [ឯកឧត្តម វង្សី វិស្សុត ឧបនាយករដ្ឋមន្ត្រីប្រចាំការ រដ្ឋមន្ត្រីទទួលបន្ទុកទីស្តីការគណៈរដ្ឋមន្ត្រី])
  #gov-col("គាំទ្រថវិកា និងសហការ", [មូលនិធិអភិវឌ្ឍន៍ជំនាញ (SDF) និង សហគ្រិនខ្មែរ (Khmer Enterprise - KE)])
  #gov-col("សហការរដ្ឋបាល", [រដ្ឋបាលខេត្តកំពង់ធំ])
  #gov-col("រៀបចំ និងអនុវត្ត", [ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (Angkor Social Innovation Park - ASIP)])

  #v(4mm)
  #line(length: 100%, stroke: 0.45pt + c-sand-dark.transparentize(45%))
  #v(3.5mm)
  #text(font: font-display, size: 9.2pt, weight: 600, fill: c-sand-dark)[ស្ថាប័នដៃគូអនុវត្ត និងគាំទ្រ]
  #v(3mm)
  #grid(
    columns: (1fr, 1fr, 1fr, 1fr),
    gutter: 6mm,
    align: left + horizon,
    image("/assets/logos/SDF-logo.png", height: 14mm, fit: "contain"),
    image("/assets/logos/ke-logo.webp", height: 12.5mm, fit: "contain"),
    image("/assets/logos/asip.webp", height: 14mm, fit: "contain"),
    image("/assets/logos/TVET-logo.png", height: 20mm, fit: "contain"),
  )

  #place(top + left, dy: 229mm)[#caption[បរិវេណវិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ មជ្ឈមណ្ឌលប្រមូលផ្តុំសហគ្រិន និងសកម្មភាពបណ្តុះបណ្តាលរដូវកាលទី១។]]
]
