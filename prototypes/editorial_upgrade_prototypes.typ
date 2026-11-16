#import "../styles.typ": *
#import "../components/catalogue.typ": *
#import "../components/report-elements.typ": *

// ==============================================================================
// INNOLAB KAMPONG THOM — EDITORIAL QUALITY UPGRADE PROTOTYPES
// Redesign Scope:
// 1. Page Type A: Information & Text Pages (Zero-Box Editorial)
// 2. Page Type B: SME Entrepreneur Profiles (Human Documentary Monograph)
// 3. Page Type C: Programme Activity & Stage Pages (Asymmetrical Photo Essay)
// 4. Page Type D: Workshop & Event Pages (Documentary Reportage)
//
// MANDATORY CONSTRAINTS:
// - 100% Authentic Khmer script, typography, and verbatim source text.
// - Zero translation of Khmer into English.
// - Zero rounded card containers, zero saturated dashboard pills.
// - Permanent cover lock strictly honored (main.pdf / cover.typ untouched).
// ==============================================================================

#set document(title: "InnoLab Editorial Quality Upgrade Prototypes", author: "Antigravity Creative Team")

// Helper: Documentary Top Folio Header
#let folio-header(left-text, right-text, accent-color: c-sand-dark) = {
  block(width: 100%, inset: (bottom: 2mm))[
    #grid(
      columns: (1fr, auto),
      text(font: font-khmer-body, size: 7.5pt, fill: c-muted)[#left-text],
      text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: accent-color)[#right-text],
    )
    #v(0.6mm)
    #line(length: 100%, stroke: 0.35pt + c-line)
  ]
}

// Helper: Documentary Bottom Folio Footer
#let folio-footer(page-num-kh, kicker: "មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · រដូវកាលទី ១") = {
  block(width: 100%, inset: (top: 2mm))[
    #line(length: 100%, stroke: 0.35pt + c-line)
    #v(1mm)
    #grid(
      columns: (1fr, auto),
      text(font: font-khmer-body, size: 7pt, fill: c-muted)[#kicker],
      text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-teal)[#page-num-kh],
    )
  ]
}


// ==============================================================================
// PROTOTYPE A: PAGE TYPE A — INFORMATION & TEXT EDITORIAL
// Representative: Chapter 1, Section 1.1 (Geographic & Economic Context)
// Concept: Pure Zero-Box Typography, Asymmetrical Grid, Open Metric Strip
// ==============================================================================

#page(
  paper: "a4",
  margin: (top: 22mm, bottom: 20mm, left: 22mm, right: 20mm),
  header: none,
  footer: none,
  fill: c-paper,
)[
  #folio-header("ជំពូក ០១ · ទិដ្ឋភាពទូទៅ និងក្របខ័ណ្ឌយុទ្ធសាស្ត្រ", "១.១ បរិបទភូមិសាស្ត្រ")

  #v(4mm)

  // Editorial Section Title with subtle sand accent rule
  #grid(
    columns: (auto, 1fr),
    gutter: 3.5mm,
    align: horizon,
    [
      #text(font: font-khmer-display, size: 14pt, weight: "bold", fill: c-teal)[
        ១.១ បរិបទភូមិសាស្ត្រ និងសេដ្ឋកិច្ចខេត្តកំពង់ធំ
      ]
    ],
    [
      #line(length: 100%, stroke: 0.6pt + c-sand)
    ]
  )

  #v(4mm)

  // Asymmetrical Narrative Grid: Lead Prose Left | Unboxed Clean Map Right
  #grid(
    columns: (1fr, 76mm),
    gutter: 6mm,
    align: top,
    [
      #set par(leading: 6.2pt, justify: false)
      #text(font: font-khmer-body, size: 8.4pt, fill: c-charcoal)[
        ខេត្តកំពង់ធំ គឺជា «បេះដូងភូមិសាស្ត្រ» ដ៏មានសក្តានុពលខ្លាំងនៃព្រះរាជាណាចក្រកម្ពុជា ដែលតភ្ជាប់រាជធានីភ្នំពេញទៅកាន់តំបន់បេតិកភណ្ឌប្រវត្តិសាស្ត្រសៀមរាប និងតំបន់ភាគឦសាន ដែលមានផ្ទៃដីធំជាងគេទី២ នៅក្នុងប្រទេស ដោយមានផ្ទៃដីសរុបប្រមាណ ១៣,៨១៤ គីឡូម៉ែត្រការ៉េ។ លក្ខណៈភូមិសាស្ត្ររបស់ខេត្តត្រូវបានបែងចែកដាច់ដោយឡែកពីគ្នាដោយ ផ្លូវជាតិលេខ ៦ ជាបន្ទាត់កាត់កណ្តាល៖
      ]

      #v(2.5mm)

      #block(
        stroke: (left: 1.5pt + c-sand-dark),
        inset: (left: 3.5mm, y: 1mm),
      )[
        #set par(leading: 5.6pt, justify: false)
        #text(font: font-khmer-body, size: 7.8pt, fill: c-charcoal)[
          *• តំបន់ភាគខាងជើងផ្លូវជាតិលេខ ៦ (ប្រមាណ ៧០% នៃផ្ទៃដីខេត្ត)៖* តំបន់ខ្ពង់រាប និងព្រៃឈើ សម្បូរធនធានធម្មជាតិ និងដីមានជីជាតិ សមស្របសម្រាប់ការដាំដុះដំណាំឧស្សាហកម្ម និងកសិកម្មខ្នាតធំ។
        ]
        #v(2mm)
        #text(font: font-khmer-body, size: 7.8pt, fill: c-charcoal)[
          *• តំបន់ភាគខាងលិចផ្លូវជាតិលេខ ៦ (ប្រមាណ ៣០% នៃផ្ទៃដីខេត្ត)៖* តំបន់វាលរាបជាប់បឹងទន្លេសាប ជាតំបន់ជីវមណ្ឌលធម្មជាតិដ៏មានតម្លៃ បម្រើឱ្យការធ្វើស្រែចម្ការ និងជាឃ្លាំងវារីសាស្ត្រដ៏សន្ធឹកសន្ធាប់។
        ]
      ]
    ],
    [
      // Unboxed Map (Clean, hairline border, natural aspect ratio)
      #block(
        width: 100%,
        stroke: 0.5pt + c-line,
        radius: 2pt,
        clip: true,
      )[
        #image("../assets/aboutKampongThom/kampongThomMap.png", width: 100%, fit: "contain")
      ]
      #v(1.5mm)
      #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[
        ផែនទីឯកសារ៖ ការតភ្ជាប់ផ្លូវជាតិលេខ ៦ និងការបែងចែកភូមិសាស្ត្រសេដ្ឋកិច្ចខេត្តកំពង់ធំ
      ]
    ]
  )

  #v(4.5mm)

  // Full-width Analytical Narrative (Zero-Box, authentic reading flow)
  #block(width: 100%)[
    #set par(leading: 6.2pt, justify: false)
    #text(font: font-khmer-body, size: 8.4pt, fill: c-charcoal)[
      ខេត្តនេះមានឧត្តមភាពប្រៀបធៀបខ្ពស់ផ្នែកធនធានធម្មជាតិ ដីកសិកម្មមានជីជាតិ ព្រៃឈើ បឹងបួរ និងតំបន់ប្រវត្តិសាស្ត្រពិភពលោក (ជាពិសេស ប្រាសាទសំបូរព្រៃគុក)។ អាស្រ័យលើភូមិសាស្ត្រនេះ សេដ្ឋកិច្ចមូលដ្ឋានពឹងផ្អែកលើវិស័យកសិកម្មដោយខេត្តកំពង់ធំត្រូវបានចាត់ទុកជា «រតនាគារស្វាយចន្ទី» (ផលិតបានជាង ២២០,០០០តោនក្នុងមួយឆ្នាំ ឬប្រហែល ២៥% នៃទិន្នផលសរុបទូទាំងប្រទេស) រួមជាមួយដំណាំយុទ្ធសាស្ត្រផ្សេងទៀតដូចជា ដំឡូងមី ស្រូវ និងកៅស៊ូ។
    ]
    #v(2.5mm)
    #text(font: font-khmer-body, size: 8.4pt, fill: c-charcoal)[
      ទោះជាយ៉ាងណា ក្នុងរយៈពេលកន្លងមក តម្លៃសេដ្ឋកិច្ចភាគច្រើនត្រូវបានបាត់បង់ដោយសារការនាំចេញកសិផលស្រស់ ឬជាវត្ថុធាតុដើម (ជាពិសេសគ្រាប់ស្វាយចន្ទីឆៅ) ដោយខ្វះខាតរោងចក្រកែច្នៃស៊ីជម្រៅ និងខ្សែច្រវាក់តម្លៃបន្ថែម (Value Chain Gap)។ ដើម្បីដោះស្រាយបញ្ហាប្រឈមនេះ គម្រោង InnoLab Kampong Thom បានដើរតួជាកាតាលីករជាក់ស្តែងក្នុងការតម្រង់ទិសសេដ្ឋកិច្ចមូលដ្ឋាន ឱ្យស្របតាមចក្ខុវិស័យដ៏មុតស្រួចរបស់ ឯកឧត្តម វង្សី វិស្សុត ក្នុងការប្រែក្លាយខេត្តកំពង់ធំឱ្យទៅជា «មជ្ឈមណ្ឌលកសិឧស្សាហកម្មឈានមុខនៅក្នុងប្រទេសកម្ពុជាមុនឆ្នាំ២០២៩»។
    ]
  ]

  #v(5mm)

  // Open Editorial Data Strip (Replaces the rounded summary container)
  #line(length: 100%, stroke: 0.5pt + c-sand.lighten(30%))
  #v(2.5mm)

  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 5mm,
    [
      #text(font: font-khmer-display, size: 14pt, weight: "bold", fill: c-teal)[>២២០,០០០]\
      #v(0.6mm)
      #text(font: font-khmer-display, size: 7.8pt, weight: "bold", fill: c-sand-dark)[តោនស្វាយចន្ទី / ឆ្នាំ]\
      #v(0.4mm)
      #text(font: font-khmer-body, size: 7pt, fill: c-muted)[ស្មើ ២៥% នៃទិន្នផលជាតិសរុប]
    ],
    [
      #text(font: font-khmer-display, size: 14pt, weight: "bold", fill: c-teal)[៧០% / ៣០%]\
      #v(0.6mm)
      #text(font: font-khmer-display, size: 7.8pt, weight: "bold", fill: c-sand-dark)[របៀងផ្លូវជាតិលេខ ៦]\
      #v(0.4mm)
      #text(font: font-khmer-body, size: 7pt, fill: c-muted)[ខ្ពង់រាបឧស្សាហកម្ម និងវាលរាបទន្លេសាប]
    ],
    [
      #text(font: font-khmer-display, size: 14pt, weight: "bold", fill: c-teal)[ឆ្នាំ ២០២៩]\
      #v(0.6mm)
      #text(font: font-khmer-display, size: 7.8pt, weight: "bold", fill: c-sand-dark)[ចក្ខុវិស័យកសិ-ឧស្សាហកម្ម]\
      #v(0.4mm)
      #text(font: font-khmer-body, size: 7pt, fill: c-muted)[ប្រែក្លាយជាមជ្ឈមណ្ឌលកែច្នៃឈានមុខ]
    ],
  )

  #v(2.5mm)
  #line(length: 100%, stroke: 0.5pt + c-sand.lighten(30%))

  #v(1fr)
  #folio-footer("០១", kicker: "បរិបទភូមិសាស្ត្រ និងសេដ្ឋកិច្ចខេត្តកំពង់ធំ")
]


// ==============================================================================
// PROTOTYPE B: PAGE TYPE B — SME ENTREPRENEUR PROFILE EDITORIAL
// Representative: Chapter 3 SME Champion (Lok Kien Sry / KS Seed) & SME 02
// Concept: Human Documentary Monograph, Face Prominence, Asymmetrical Spread
// ==============================================================================

#page(
  paper: "a4",
  margin: (top: 22mm, bottom: 20mm, left: 22mm, right: 20mm),
  header: none,
  footer: none,
  fill: c-paper,
)[
  #folio-header("ជំពូក ០៣ · កម្រងករណីសិក្សាសហគ្រាសឆ្នើមទាំង ២០", "សហគ្រាសជ័យលាភីលេខ ១")

  #v(4mm)

  // Editorial Champion Headline Block
  #grid(
    columns: (auto, 1fr),
    gutter: 4mm,
    align: horizon,
    [
      #text(font: font-khmer-display, size: 16pt, weight: "bold", fill: c-teal)[
        លោក ឡុក គៀនស្រ៊ី
      ]
      #h(3mm)
      #text(font: font-khmer-display, size: 10.5pt, weight: "bold", fill: c-sand-dark)[
        · ក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក (KS Seed)
      ]
    ],
    [
      #align(right)[
        #text(font: font-khmer-display, size: 7.8pt, weight: "bold", fill: c-sand-dark)[
          ជ័យលាភីលេខ ១ (1st Place Champion)
        ]
      ]
    ]
  )

  #v(1mm)
  #line(length: 100%, stroke: 0.8pt + c-sand)
  #v(4mm)

  // Asymmetric Documentary Layout: Prominent Portrait Left | Narrative & Innovation Right
  #grid(
    columns: (64mm, 1fr),
    gutter: 6.5mm,
    align: top,
    [
      // Human-First Portrait (Face aligned at top, zero clipping of head)
      #block(
        width: 100%,
        height: 82mm,
        stroke: 0.6pt + c-sand.lighten(20%),
        radius: 3pt,
        clip: true,
      )[
        #place(top + center, dy: 0mm)[
          #image("../assets/20SME/9lokKienSry.webp", width: 100%)
        ]
      ]
      #v(1.5mm)
      #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[
        ស្ថាបនិកក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក ក្នុងពិធីប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ Final Pitch Day
      ]

      #v(3.5mm)

      // Metadata details as clean typographic list (Zero pills, zero dashboard cards)
      #block(
        width: 100%,
        stroke: (top: 0.4pt + c-line, bottom: 0.4pt + c-line),
        inset: (y: 2mm),
      )[
        #grid(
          columns: (auto, 1fr),
          gutter: 2.5mm,
          row-gutter: 1.5mm,
          text(font: font-khmer-display, size: 7pt, weight: "bold", fill: c-teal)[វិស័យស្នូល៖],
          text(font: font-khmer-body, size: 7pt, fill: c-charcoal)[ពូជដំណាំកសិកម្មទំនើប],
          text(font: font-khmer-display, size: 7pt, weight: "bold", fill: c-teal)[ទីតាំងប្រតិបត្តិការ៖],
          text(font: font-khmer-body, size: 7pt, fill: c-charcoal)[ខេត្តកំពង់ធំ],
          text(font: font-khmer-display, size: 7pt, weight: "bold", fill: c-teal)[របកគំហើញស្នូល៖],
          text(font: font-khmer-body, size: 7pt, fill: c-charcoal)[ពូជពោតដំណើបស F1 ហាយប្រ៊ីដ],
        )
      ]
    ],
    [
      // Narrative Story
      #set par(leading: 6.2pt, justify: false)
      #text(font: font-khmer-body, size: 8.2pt, fill: c-charcoal)[
        ដើម្បីលុបបំបាត់ការពឹងផ្អែកយ៉ាងខ្លាំងរបស់កម្ពុជាលើការនាំចូលគ្រាប់ពូជកសិកម្មពីប្រទេសជិតខាង លោក ឡុក គៀនស្រ៊ី ស្ថាបនិកក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក បានជំរុញចក្ខុវិស័យការកសាងឧស្សាហកម្មគ្រាប់ពូជក្នុងស្រុកដ៏រឹងមាំមួយ ដែលអាចនាំចេញទៅកាន់តំបន់ និងស្រុកនានា។ ក្រុមហ៊ុនគ្រាប់ពូជមួយនេះផ្តោតការយកចិត្តទុកដាក់លើការស្រាវជ្រាវវិទ្យាសាស្ត្រជាក់ស្តែងនៅក្នុងស្រុក ដើម្បីបង្កាត់ពូជដំណាំដែលមានភាពធន់ និងស្របទៅនឹងអាកាសធាតុរបស់ប្រទេសកម្ពុជា។
      ]

      #v(3mm)

      // Innovation Focus Block (Elegant left accent bar, no box fill)
      #block(
        stroke: (left: 2pt + c-teal),
        inset: (left: 3.5mm, y: 1mm),
      )[
        #text(font: font-khmer-display, size: 8.8pt, weight: "bold", fill: c-teal)[
          នវានុវត្តន៍ជីវបច្ចេកវិទ្យាពូជពោតដំណើបស F1 ហាយប្រ៊ីដ
        ]
        #v(1.5mm)
        #set par(leading: 5.8pt, justify: false)
        #text(font: font-khmer-body, size: 7.8pt, fill: c-charcoal)[
          ដោយមានការគាំទ្រពីគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ នវានុវត្តន៍ដ៏លេចធ្លោបំផុតរបស់ក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក គឺការអភិវឌ្ឍហ្សែនរយៈពេលវែង និងការធ្វើឱ្យមានស្ថិរភាពដោយជោគជ័យនៅក្នុងឆ្នាំ២០២៥ នូវពូជគ្រាប់ពោតដំណើបស F1 ហាយប្រ៊ីដ (White Waxy Corn F1 hybrid seed) ដែលជាកម្មសិទ្ធិបញ្ញាផ្ទាល់ខ្លួន។
        ]
        #v(1.5mm)
        #text(font: font-khmer-body, size: 7.8pt, fill: c-charcoal)[
          ពូជ F1 ហាយប្រ៊ីដនេះ ត្រូវបានបង្កាត់ឡើងជាពិសេសសម្រាប់តំបន់ត្រូពិច ដែលវាជួយពន្យារពេលប្រមូលផលបានពី ៥ ទៅ ៧ ថ្ងៃ ដោយផ្តល់នូវភាពបត់បែនយ៉ាងខ្លាំងដល់ការងារបង្កបង្កើនផល ព្រមទាំងធានាថាដំណាំដែលនៅសល់ អាចយកទៅធ្វើជាចំណីសត្វដែលមានគុណភាពខ្ពស់បានថែមទៀត។
        ]
      ]
    ]
  )

  #v(4.5mm)
  #line(length: 100%, stroke: 0.35pt + c-line)
  #v(4mm)

  // Secondary SME Profile (Alternating Layout: Photo Right | Compact Editorial Left)
  #grid(
    columns: (1fr, 52mm),
    gutter: 5.5mm,
    align: top,
    [
      #grid(
        columns: (auto, 1fr),
        gutter: 2.5mm,
        align: horizon,
        text(font: font-khmer-display, size: 11.5pt, weight: "bold", fill: c-teal)[
          លោក ម៉ៅ សៃ
        ],
        text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand-dark)[
          · កសិដ្ឋាន ម៉ៅ សៃ (កសិកម្មឆ្លាតវៃ Hydroponic)
        ],
      )
      #v(2mm)
      #set par(leading: 5.6pt, justify: false)
      #text(font: font-khmer-body, size: 7.6pt, fill: c-charcoal)[
        កសិដ្ឋាន ម៉ៅ សៃ បានអនុវត្តបច្ចេកវិទ្យាកសិកម្មឆ្លាតវៃក្នុងការដាំដុះបន្លែសុវត្ថិភាពតាមប្រព័ន្ធ Hydroponic និងផ្ទះសំណាញ់ការពារសត្វល្អិត។ តាមរយៈការចូលរួមក្នុងគម្រោង InnoLab សហគ្រាសបានធ្វើទំនើបកម្មប្រព័ន្ធគ្រប់គ្រងទឹក និងជីស្វ័យប្រវត្តិ ដែលជួយសន្សំសំចៃទឹកបានរហូតដល់ ៤០% និងបង្កើនទិន្នផលគុណភាពខ្ពស់ ផ្គត់ផ្គង់ទីផ្សារទំនើបក្នុងខេត្ត និងរាជធានីភ្នំពេញ។
      ]
    ],
    [
      #block(
        width: 100%,
        height: 38mm,
        stroke: 0.5pt + c-line,
        radius: 2.5pt,
        clip: true,
      )[
        #place(top + center, dy: 0mm)[
          #image("../assets/20SME/3maoSai.webp", width: 100%)
        ]
      ]
      #v(1mm)
      #text(font: font-khmer-body, size: 6.5pt, fill: c-muted)[
        លោក ម៉ៅ សៃ ស្ថាបនិកកសិដ្ឋាន ម៉ៅ សៃ
      ]
    ]
  )

  #v(1fr)
  #folio-footer("៣៦", kicker: "កម្រងករណីសិក្សាសហគ្រាសឆ្នើមទាំង ២០")
]


// ==============================================================================
// PROTOTYPE C: PAGE TYPE C — PROGRAMME ACTIVITY & STAGE EDITORIAL
// Representative: Chapter 2 Stage 1 (Selection Process & Inception Timeline)
// Concept: Editorial Selection Funnel, Asymmetrical Photo Essay, Zero Dashboard Boxes
// ==============================================================================

#page(
  paper: "a4",
  margin: (top: 22mm, bottom: 20mm, left: 22mm, right: 20mm),
  header: none,
  footer: none,
  fill: c-paper,
)[
  #folio-header("ជំពូក ០២ · កំណត់ត្រាសកម្មភាពប្រតិបត្តិ", "ដំណាក់កាលទី ១ · ដំណើរការជ្រើសរើស")

  #v(4mm)

  // Stage Indicator & Title Block (Zero-Box)
  #grid(
    columns: (auto, 1fr),
    gutter: 3.5mm,
    align: horizon,
    [
      #text(font: font-khmer-display, size: 14pt, weight: "bold", fill: c-teal)[
        ដំណាក់កាលទី ១៖ ដំណើរការជ្រើសរើសសហគ្រាសធុនតូច និងមធ្យម (SMEs)
      ]
    ],
    [
      #line(length: 100%, stroke: 0.6pt + c-sand)
    ]
  )

  #v(3mm)

  // Lead Analytical Paragraph
  #block(width: 100%)[
    #set par(leading: 6pt, justify: false)
    #text(font: font-khmer-body, size: 8.2pt, fill: c-charcoal)[
      ដំណើរការជ្រើសរើសសម្រាប់គម្រោង InnoLab ត្រូវបានរៀបចំឡើងយ៉ាងម៉ត់ចត់ជា ៤ ដំណាក់កាលបន្តបន្ទាប់គ្នា ដើម្បីធានាបាននូវការវាយតម្លៃបេក្ខជនដែលជាសហគ្រាសធុនតូច និងមធ្យម (SMEs) ម្នាក់ៗឱ្យបានច្បាស់លាស់ យុត្តិធម៌ និងគ្រប់ជ្រុងជ្រោយ ដោយផ្តោតលើចំណុចខ្លាំងនៃប្រតិបត្តិការ សមត្ថភាពច្នៃប្រឌិត និងកម្រិតនៃការត្រៀមខ្លួនជាក់ស្តែង។
    ]
  ]

  #v(4mm)

  // Open Editorial Funnel Strip (Zero cards, pure typography and delicate arrows)
  #block(
    width: 100%,
    stroke: (top: 0.6pt + c-sand.lighten(30%), bottom: 0.6pt + c-sand.lighten(30%)),
    inset: (y: 2.8mm),
  )[
    #grid(
      columns: (1fr, auto, 1fr, auto, 1fr, auto, 1fr),
      gutter: 2mm,
      align: horizon + center,
      [
        #text(font: font-khmer-display, size: 15pt, weight: "bold", fill: c-teal)[១១១]\
        #v(0.6mm)
        #text(font: font-khmer-display, size: 7pt, weight: "bold", fill: c-sand-dark)[ដំណាក់កាល ១]\
        #text(font: font-khmer-body, size: 6.5pt, fill: c-muted)[ពាក្យអនឡាញ]
      ],
      [ #text(font: font-khmer-body, size: 10pt, fill: c-sand)[→] ],
      [
        #text(font: font-khmer-display, size: 15pt, weight: "bold", fill: c-teal)[៥០]\
        #v(0.6mm)
        #text(font: font-khmer-display, size: 7pt, weight: "bold", fill: c-sand-dark)[ដំណាក់កាល ២]\
        #text(font: font-khmer-body, size: 6.5pt, fill: c-muted)[វាយតម្លៃបឋម]
      ],
      [ #text(font: font-khmer-body, size: 10pt, fill: c-sand)[→] ],
      [
        #text(font: font-khmer-display, size: 15pt, weight: "bold", fill: c-teal)[២៥]\
        #v(0.6mm)
        #text(font: font-khmer-display, size: 7pt, weight: "bold", fill: c-sand-dark)[ដំណាក់កាល ៣]\
        #text(font: font-khmer-body, size: 6.5pt, fill: c-muted)[ការសម្ភាសន៍]
      ],
      [ #text(font: font-khmer-body, size: 10pt, fill: c-sand)[→] ],
      [
        #text(font: font-khmer-display, size: 15pt, weight: "bold", fill: c-sand-dark)[២០]\
        #v(0.6mm)
        #text(font: font-khmer-display, size: 7pt, weight: "bold", fill: c-teal)[សហគ្រាសជម្រុះ]\
        #text(font: font-khmer-body, size: 6.5pt, fill: c-muted)[ចូលរួមពេញលេញ]
      ],
    )
  ]

  #v(4.5mm)

  // Asymmetrical Photo Essay & Timeline Narrative (Replaces rigid 2x2 action cards)
  #grid(
    columns: (98mm, 1fr),
    gutter: 6mm,
    align: top,
    [
      // Dominant Hero Photograph of Selection/Evaluation in Action
      #block(
        width: 100%,
        height: 62mm,
        stroke: 0.5pt + c-line,
        radius: 3pt,
        clip: true,
      )[
        #image("../assets/photos/08.jpg", width: 100%, height: 100%, fit: "cover")
      ]
      #v(1.5mm)
      #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[
        រូបភាពឯកសារ៖ សកម្មភាពផ្សព្វផ្សាយ និងការរៀបចំយុទ្ធនាការទទួលពាក្យសុំរបស់បេក្ខជនទូទាំងខេត្ត
      ]

      #v(3mm)

      // Timeline Steps 1 & 2
      #block(
        stroke: (left: 1.8pt + c-teal),
        inset: (left: 3mm, y: 0.5mm),
      )[
        #text(font: font-khmer-display, size: 7.8pt, weight: "bold", fill: c-teal)[
          ១. ការជ្រើសរើសតាមអនឡាញជាសាធារណៈ (១ កក្កដា – ១៥ សីហា ២០២៥)
        ]
        #v(1mm)
        #set par(leading: 5.2pt, justify: false)
        #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
          ការផ្សព្វផ្សាយយ៉ាងទូលំទូលាយតាមបណ្តាញសង្គមរបស់ ASIP, SDF និង Khmer Enterprise ទទួលបានពាក្យសុំសរុប ១១១ ពីគ្រប់បណ្តាស្រុក-ក្រុង។
        ]
      ]
    ],
    [
      // Secondary Photo of Interview / Committee
      #block(
        width: 100%,
        height: 44mm,
        stroke: 0.5pt + c-line,
        radius: 3pt,
        clip: true,
      )[
        #image("../assets/photos/09.jpg", width: 100%, height: 100%, fit: "cover")
      ]
      #v(1.5mm)
      #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[
        រូបភាពឯកសារ៖ គណៈកម្មការវាយតម្លៃពិនិត្យឯកសារបេក្ខជនក្នុងវគ្គជម្រុះបឋម
      ]

      #v(3mm)

      // Timeline Steps 3 & 4
      #block(
        stroke: (left: 1.8pt + c-sand-dark),
        inset: (left: 3mm, y: 0.5mm),
      )[
        #text(font: font-khmer-display, size: 7.8pt, weight: "bold", fill: c-sand-dark)[
          ២. ការពិនិត្យបឋម និងសម្ភាសន៍ស៊ីជម្រៅ (១៥ សីហា – ៥ កញ្ញា ២០២៥)
        ]
        #v(1mm)
        #set par(leading: 5.2pt, justify: false)
        #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
          ការវាយតម្លៃជ្រើសរើសបេក្ខជន ៥០ SMEs សម្រាប់វគ្គសម្ភាសន៍ផ្ទាល់ ដើម្បីស្វែងយល់ពីឆន្ទៈ និងសក្តានុពលនៃការបង្កើតតម្លៃបន្ថែម ឈានទៅសម្រេចជ្រើសរើសសហគ្រាសឆ្នើមចុងក្រោយទាំង ២០។
        ]
      ]
    ]
  )

  #v(1fr)
  #folio-footer("១៦", kicker: "កំណត់ត្រាសកម្មភាពប្រតិបត្តិការគម្រោង")
]


// ==============================================================================
// PROTOTYPE D: PAGE TYPE D — WORKSHOP & EVENT EDITORIAL REPORTAGE
// Representative: Chapter 2 Stage 4 (Common Capacity Training & Orientation)
// Concept: Dominant Documentary Photography, Authoritative Speech Quote, Magazine Cadence
// ==============================================================================

#page(
  paper: "a4",
  margin: (top: 22mm, bottom: 20mm, left: 22mm, right: 20mm),
  header: none,
  footer: none,
  fill: c-paper,
)[
  #folio-header("ជំពូក ០២ · កំណត់ត្រាសកម្មភាពប្រតិបត្តិ", "ដំណាក់កាលទី ៤ · វគ្គបណ្តុះបណ្តាលសមត្ថភាព")

  #v(4mm)

  // Editorial Event Headline
  #text(font: font-khmer-display, size: 14pt, weight: "bold", fill: c-teal)[
    វគ្គបណ្តុះបណ្តាលសមត្ថភាពរួម និងការតម្រង់ទិសសហគ្រាស
  ]
  #v(1mm)
  #text(font: font-khmer-body, size: 8.5pt, fill: c-sand-dark)[
    ការពង្រឹងសមត្ថភាពគ្រប់គ្រង នវានុវត្តន៍គំរូអាជីវកម្ម និងការត្រៀមខ្លួនសម្រាប់ទីផ្សារ
  ]

  #v(2.5mm)
  #line(length: 100%, stroke: 0.6pt + c-sand)
  #v(4mm)

  // Dominant Documentary Photograph (Wide, atmospheric, authentic)
  #block(
    width: 100%,
    height: 72mm,
    stroke: 0.5pt + c-line,
    radius: 3pt,
    clip: true,
  )[
    #image("../assets/photos/11.jpg", width: 100%, height: 100%, fit: "cover")
  ]
  #v(1.8mm)
  #text(font: font-khmer-body, size: 7.2pt, fill: c-muted)[
    រូបភាពឯកសារ៖ បរិយាកាសនៃវគ្គបណ្តុះបណ្តាលសមត្ថភាពរួមដល់សហគ្រាសធុនតូច និងមធ្យមទាំង ២០ ដោយមានការចូលរួមពីគ្រូបង្គោល និងវាគ្មិនជំនាញជាតិ
  ]

  #v(4.5mm)

  // Two-Column Editorial Spread: Narrative Left | Prominent Leadership Quote Right
  #grid(
    columns: (1fr, 70mm),
    gutter: 6mm,
    align: top,
    [
      #set par(leading: 6.2pt, justify: false)
      #text(font: font-khmer-body, size: 8.2pt, fill: c-charcoal)[
        វគ្គបណ្តុះបណ្តាលសមត្ថភាពរួមត្រូវបានរៀបចំឡើងយ៉ាងយកចិត្តទុកដាក់ ដើម្បីផ្តល់នូវចំណេះដឹងគ្រឹះ និងជំនាញយុទ្ធសាស្ត្រចាំបាច់ដល់សហគ្រិនទាំង ២០ រូប។ ខ្លឹមសារនៃការបណ្តុះបណ្តាលផ្តោតសំខាន់លើ ការវិភាគខ្សែច្រវាក់តម្លៃ ការគ្រប់គ្រងហិរញ្ញវត្ថុអាជីវកម្ម ការកសាងម៉ាកយីហោ និងការប្រើប្រាស់បច្ចេកវិទ្យាឌីជីថលក្នុងការផ្សព្វផ្សាយ។
      ]
      #v(2.5mm)
      #text(font: font-khmer-body, size: 8.2pt, fill: c-charcoal)[
        តាមរយៈការផ្លាស់ប្តូរបទពិសោធន៍រវាងសហគ្រិន និងការណែនាំពីអ្នកជំនាញ សហគ្រាសនីមួយៗអាចកំណត់បាននូវចំណុចខ្វះខាតជាក់ស្តែងក្នុងប្រតិបត្តិការ និងបង្កើតនូវផែនការកែលម្អប្រកបដោយចីរភាពមុនឈានដល់ការពិសោធន៍ជាក់ស្តែង។
      ]
    ],
    [
      // Integrated Leadership Quote (Pure Editorial Blockquote, No Card Box)
      #block(
        stroke: (left: 2.2pt + c-sand-dark),
        inset: (left: 3.5mm, y: 1.5mm),
      )[
        #text(font: font-khmer-display, size: 8.2pt, weight: "bold", fill: c-teal)[
          ប្រសាសន៍គន្លឹះស្តីពីការអភិវឌ្ឍជំនាញ
        ]
        #v(1.5mm)
        #set par(leading: 5.6pt, justify: false)
        #text(font: font-khmer-body, size: 7.5pt, style: "italic", fill: c-charcoal)[
          «ការអភិវឌ្ឍជំនាញ និងការស្ថាបនាសមត្ថភាព គឺជាកាតាលីករដ៏សំខាន់ដែលមិនអាចខ្វះបានសម្រាប់ SMEs ដើម្បីរក្សាភាពប្រកួតប្រជែង និងក្លាយជាកម្លាំងចលករពិតប្រាកដនៃនវានុវត្តន៍ក្នុងសេដ្ឋកិច្ចមូលដ្ឋាន។»
        ]
        #v(1.5mm)
        #text(font: font-khmer-display, size: 7pt, weight: "bold", fill: c-sand-dark)[
          — ឯកឧត្ដម គី សុខគីម
        ]\
        #text(font: font-khmer-body, size: 6.2pt, fill: c-muted)[
          នាយកប្រតិបត្ដិ មូលនិធិអភិវឌ្ឍន៍ជំនាញ (SDF)
        ]
      ]
    ]
  )

  #v(1fr)
  #folio-footer("២០", kicker: "វគ្គបណ្តុះបណ្តាលសមត្ថភាពរួម និងការតម្រង់ទិស")
]
