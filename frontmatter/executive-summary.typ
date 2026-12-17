#import "/styles.typ": *
#import "frontmatter-design.typ": narrative, section-title, caption, margin-left, margin-right, paired-rule, field, campus, cohort, summary-photo

#set text(font: "Kantumruy Pro", weight: 400, lang: "km")
#set par(leading: 10.5pt, spacing: 11pt, justify: false)

// ==============================================================================
// INNOLAB KAMPONG THOM — FRONTMATTER: EXECUTIVE SUMMARY (សេចក្តីសង្ខេបប្រតិបត្តិ)
// Spread 4 (Pages vii & viii · PDF Pages 8 & 9)
// Master Editorial Design System V2.2 · Zero Boxes, Zero Decorative Lines
// Clean Pacing: Executive Summary starts authoritatively at TOP of Page vii
// Single Official Footer on Page viii (Zero Double-Footer clutter)
// ==============================================================================

#let c-teal = rgb("#114554")
#let c-sand-dark = rgb("#B39246")
#let c-paper = rgb("#FBFBFA")
#let c-charcoal = rgb("#2B2D2F")
#let c-muted = rgb("#5A5E63")
#let kpi-stroke = 0.45pt + c-charcoal.transparentize(72%)

#let font-display = "Kantumruy Pro"
#let font-body = "Kantumruy Pro"

#let kh-em(txt) = text(weight: 500)[#txt]

#let fm-header(left-txt, right-txt) = {
  grid(
    columns: (1fr, auto),
    align: horizon,
    text(font: font-display, size: 9pt, fill: c-sand-dark)[#left-txt],
    text(font: font-body, size: 9pt, fill: c-muted)[#right-txt],
  )
}

#let fm-footer(side, section-txt, folio-rom) = {
  if side == "left" {
    grid(
      columns: (auto, 1fr),
      align: horizon,
      text(font: font-display, size: 9.5pt, fill: c-teal)[#folio-rom],
      align(right)[#text(font: font-body, size: 9pt, fill: c-muted)[#section-txt]],
    )
  } else {
    grid(
      columns: (1fr, auto),
      align: horizon,
      text(font: font-body, size: 9pt, fill: c-muted)[#section-txt],
      text(font: font-display, size: 9.5pt, fill: c-teal)[#folio-rom],
    )
  }
}

#metadata("executive-summary") <fm-exec>

// ==============================================================================
// SPREAD 4 LEFT (PDF PAGE 8 · FOLIO vii): EXECUTIVE SUMMARY (STARTING AT TOP)
// ==============================================================================
#page(
  paper: "a4",
  margin: margin-left,
  fill: c-paper,
  background: summary-photo(),
  foreground: paired-rule(),
  header: none,
  footer: fm-footer("left", "សេចក្តីសង្ខេបប្រតិបត្តិ · ទិដ្ឋភាពរួម", "vii"),
)[
  // Section Title starts cleanly at the TOP of the page (not squeezed to bottom)
  #section-title[សេចក្តីសង្ខេបប្រតិបត្តិ]
  #v(2.5mm)
  #text(font: font-display, size: 10.0pt, fill: c-sand-dark)[ទិដ្ឋភាពសង្ខេប · លទ្ធផល · ផលប៉ះពាល់]
  #v(2.8mm)

  // Lead Narrative in wide comfortable measure
  #block(width: 100%)[
    #narrative[
      គម្រោង #kh-em[មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ រដូវកាលទី១ (InnoLab Kampong Thom)] គឺជាគំនិតផ្តួចផ្តើមគំរូថ្នាក់ក្រោមជាតិដំបូងបង្អស់ ដែលអនុវត្តដោយ #kh-em[ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP)] ក្នុងគោលដៅប្រែក្លាយសក្តានុពលសេដ្ឋកិច្ចក្នុងស្រុកទៅជាកម្លាំងប្រកួតប្រជែងជាក់ស្តែង ស្របតាមយុទ្ធសាស្ត្របញ្ចកោណ ដំណាក់កាលទី១ របស់រាជរដ្ឋាភិបាលកម្ពុជា។ គម្រោងត្រូវបានរៀបចំឡើងជាដំណើរការប្រទាក់ក្រឡាគ្នាចំនួន ៧ ដំណាក់កាល ដោយបានទាក់ទាញសហគ្រិនដាក់ពាក្យសរុប #kh-em[១១១ នាក់] និងជ្រើសរើសសហគ្រាសឆ្នើមចំនួន #kh-em[២០ សហគ្រាស មកពីគ្រប់ ៨ ស្រុក-ក្រុង] តំណាងឱ្យ ៤ វិស័យស្នូល៖ កសិកម្ម និងកសិ-ឧស្សាហកម្ម (៤០%), ផលិតកម្មចំណីអាហារ (២៦.៧%), សិប្បកម្ម (២០%), និងទេសចរណ៍-បដិសណ្ឋារកិច្ច (១៣.៣%)។
    ]
  ]

  #place(top + left, dy: 231mm)[
  #caption[
    ការចុះសិក្សា និងប្រមូលព័ត៌មានដោយផ្ទាល់នៅសហគមន៍អាជីវកម្មតំបន់ទឹកដីបឹងទន្លេសាប ខេត្តកំពង់ធំ។
  ]
  ]
]

// ==============================================================================
// SPREAD 4 RIGHT (PDF PAGE 9 · FOLIO viii): 4-ACROSS KPIS & 5 ACHIEVEMENT PILLARS
// ==============================================================================

// Bordered equal-height 4-across KPI card matching Ch 1–4 hairline standard
#let exec-kpi-v2(num, unit, label, accent) = block(
  width: 100%,
  height: 33mm,
  fill: white,
  stroke: kpi-stroke,
  inset: (x: 3.2mm, y: 3.2mm),
)[
  #align(center + horizon)[
    #set align(center)
    #set par(leading: 6.5pt, justify: false, spacing: 0pt)
    #text(font: font-display, size: 18pt, weight: 650, fill: accent)[#num]
    #v(2.4mm)
    #text(font: font-display, size: 9.8pt, weight: 600, fill: c-teal)[#unit]
    #v(1.6mm)
    #text(font: font-body, size: 9.2pt, fill: c-muted)[#label]
  ]
]

// Achievement Pillar: unified 13.5pt weight 600 #114554 + soft horizontal divider
#let achievement-v2(num, title, body, _unused, is-last: false) = block(
  width: 100%,
  stroke: if is-last { none } else { (bottom: 0.35pt + c-charcoal.transparentize(84%)) },
  inset: (top: 3.2mm, bottom: if is-last { 0mm } else { 4.8mm }),
)[
  #grid(
    columns: (auto, 1fr),
    gutter: 3mm,
    align: top,
    text(font: font-display, size: 13.5pt, weight: 600, fill: c-teal)[#num],
    [
      #text(font: font-display, size: 13.5pt, weight: 600, fill: c-teal)[#title]
      #v(2.2mm)
      #narrative[#body]
    ],
  )
]

#page(
  paper: "a4",
  margin: margin-right,
  fill: c-paper,
  background: summary-photo(right: true),
  foreground: paired-rule(right: true),
  header: fm-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · រដូវកាលទី ១", "សមិទ្ធផលគន្លឹះ"),
  footer: fm-footer("right", "សេចក្តីសង្ខេបប្រតិបត្តិ · សមិទ្ធផលសំខាន់ៗ", "viii"),
)[
  #v(1.5mm)

  // 4-Across Bordered KPI Strip
  #grid(
    columns: (1fr, 1fr, 1fr, 1fr),
    column-gutter: 3.5mm,
    exec-kpi-v2("១១១", "ពាក្យសុំ", "ពី ៨ ស្រុក-ក្រុង", c-teal),
    exec-kpi-v2("២០", "សហគ្រាស", "ក្នុង ៤ វិស័យស្នូល", c-sand-dark),
    exec-kpi-v2("១០០%", "នវានុវត្តន៍", "កែលម្អផលិតផល", c-sand-dark),
    exec-kpi-v2("៤៨ លាន", "រៀល", "រង្វាន់ជ័យលាភី", c-teal),
  )

  #v(7mm)

  #text(font: font-display, size: 14.5pt, weight: 600, fill: c-teal)[សមិទ្ធផលគន្លឹះរួមមាន៖]
  #v(4mm)

  #achievement-v2(
    "០១",
    "ការស្ថាបនាសមត្ថភាពស៊ីជម្រៅ",
    [សហគ្រិនទាំង ២០ ទទួលបានការបណ្តុះបណ្តាល ៣ វគ្គធំៗ, ទស្សនកិច្ចដកពិសោធន៍ InnoTour រយៈពេល ២ ថ្ងៃនៅសៀមរាប, និងការប្រឹក្សាបង្វឹក ១-ទល់-១ យ៉ាងហ្មត់ចត់។],
    c-sand-dark,
  )

  #achievement-v2(
    "០២",
    "ការផ្លាស់ប្តូរផ្នត់គំនិត និងជំនាញ",
    [ការយល់ដឹងលើនវានុវត្តន៍ បានកើនពីពិន្ទុមធ្យម ២.៣៧ ដល់ ៣.៧៣ (លើមាត្រដ្ឋាន ៥ ពិន្ទុ), ជំនាញធនធានមនុស្សកើនពី ២.២៧ ដល់ ៣.៥៣, ការគ្រប់គ្រងអាជីវកម្មកើនពី ២.១៣ ដល់ ៣.២៧ និងសមត្ថភាពប្រកួតប្រជែងទីផ្សារកើនពី ២.២០ ដល់ ៣.២៧។],
    c-teal,
  )

  #achievement-v2(
    "០៣",
    "នវានុវត្តន៍ជាក់ស្តែង ១០០%",
    [សហគ្រាសទាំងអស់ (១០០%) បានបង្កើតផលិតផលថ្មី ឬកែលម្អផលិតផលចាស់, ៦៦.៧% កែលម្អដំណើរការផលិត, និង ៥៣.៣% ទទួលយកបច្ចេកវិទ្យាថ្មី។],
    c-sand-dark,
  )

  #achievement-v2(
    "០៤",
    "ការពង្រីកទីផ្សារ និងទំហំអាជីវកម្ម",
    [សហគ្រាសរីកចម្រើនពីកម្រិតមីក្រូឡើងដល់ខ្នាតតូចកើនពី ៦០% ទៅ ៧៣.៣%, សហគ្រាសមានដៃគូសហការ ៤–៦ ស្ថាប័នកើនដល់ ៣៣.៣% (គ្មានដៃគូធ្លាក់ចុះមក ០%), និងការផ្សព្វផ្សាយលើបណ្តាញសង្គមកើនឡើង ៧៣.៣%។],
    c-teal,
  )

  #achievement-v2(
    "០៥",
    "ទិវាប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ",
    [បានប្រព្រឹត្តទៅនាថ្ងៃទី ២១ ខែមីនា ឆ្នាំ២០២៦ ដោយមានអ្នកចូលរួម ១៦៣ នាក់ និងបានស្វែងរកឃើញជ័យលាភីកំពូលទាំង ៣ ទទួលបានប្រាក់រង្វាន់ពូជសរុប ៤៨,០០០,០០០ រៀល (១៦ លានរៀលក្នុងមួយសហគ្រាស) ព្រមទាំងពានរង្វាន់ពិសេស ២ ទៀត។],
    c-sand-dark,
    is-last: true,
  )

  // Single clean official footer below (No double footer / no artificial "continue to chapter 1" line!)
]
