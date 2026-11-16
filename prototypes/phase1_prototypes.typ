#import "../styles.typ": *
#import "../components/catalogue.typ": *
#import "../components/report-elements.typ": *

// ==============================================================================
// INNOLAB KAMPONG THOM — PHASE 1 EDITORIAL REDESIGN PROTOTYPES (REVISION 2)
// STRICT COMPLIANCE:
// 1. ORIGINAL COVER UNCHANGED: Prototype 1 now renders the production cover.typ.
// 2. KHMER NUMBERING & LANGUAGE STRICTNESS: Zero translation of Khmer titles/labels.
//    "ជំពូក ០២" is kept as "ជំពូក ០២" (never "CHAPTER TWO").
//    All section headings and labels remain in authoritative institutional Khmer.
// 3. FACE-FIRST PORTRAIT CROPPING: All portraits align to head/face; zero decapitation.
// 4. BALANCED VERTICAL COMPOSITION: Eliminated awkward empty bottom spaces on Pages 7 & 8.
// ==============================================================================

#set document(title: "InnoLab Kampong Thom — Phase 1 Prototypes Rev 2", author: "Antigravity Creative Team")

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

// Helper: Face-Preserving Portrait Box (Never crops the head/face!)
#let portrait-face-box(img-path, w, h, dy: 0mm) = {
  block(
    width: w,
    height: h,
    clip: true,
    radius: 3pt,
    stroke: 0.6pt + c-sand.lighten(20%),
  )[
    #place(top + center, dy: dy)[
      #image(img-path, width: w)
    ]
  ]
}


// ==============================================================================
// PROTOTYPE 1: PERMANENT PRODUCTION COVER (RESTORED & 100% UNCHANGED)
// Target: PDF Page 1 (Source: frontmatter/cover.typ)
// Permanent Lock: Original production cover from main.pdf is preserved exactly.
// ==============================================================================

#page(
  paper: "a4",
  margin: 0mm,
  header: none,
  footer: none,
)[
  #cover-front-content(show-bg: true)
]


// ==============================================================================
// PROTOTYPE 2: TABLE OF CONTENTS SPREAD (PAGES 3 & 4 / FOLIOS ii & iii)
// Layout Typology: Light Multi-Column Editorial on Clean Paper Cream (#F7F7F3)
// Language: 100% Authentic Khmer Headings & Numbering
// ==============================================================================

#page(
  paper: "a4",
  margin: (top: 20mm, bottom: 18mm, left: 22mm, right: 20mm),
  header: none,
  footer: none,
  fill: c-paper,
)[
  #folio-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · របាយការណ៍សមិទ្ធផលផ្លូវការ", "រចនាសម្ព័ន្ធមាតិកា · ii")

  #v(4mm)

  // Title Block
  #grid(
    columns: (auto, 1fr),
    gutter: 5mm,
    align: bottom,
    [
      #text(font: font-khmer-display, size: 26pt, weight: "bold", fill: c-teal)[មាតិកា]
    ],
    [
      #text(font: font-khmer-display, size: 10.5pt, weight: "bold", fill: c-sand-dark)[TABLE OF CONTENTS]
      #v(0.8mm)
      #text(font: font-khmer-body, size: 7.5pt, fill: c-muted)[រចនាសម្ព័ន្ធឯកសារ និងបញ្ជីជំពូកផ្លូវការ]
    ]
  )

  #v(2mm)
  #line(length: 100%, stroke: 1.2pt + c-sand)
  #v(4mm)

  #let toc-row(num-label, title-kh, page-kh, is-chapter: false) = {
    block(
      width: 100%,
      inset: (y: if is-chapter { 2.2mm } else { 1.2mm }),
      stroke: (bottom: if is-chapter { 0.6pt + c-sand.lighten(30%) } else { 0.3pt + c-line }),
    )[
      #grid(
        columns: (if num-label != "" { 16mm } else { 0mm }, 1fr, auto),
        gutter: 2.5mm,
        align: horizon,
        if num-label != "" [
          #text(
            font: font-khmer-display,
            size: if is-chapter { 8.8pt } else { 7.8pt },
            weight: "bold",
            fill: if is-chapter { c-teal } else { c-sand-dark },
          )[#num-label]
        ] else [ #none ],
        [
          #text(
            font: if is-chapter { font-khmer-display } else { font-khmer-body },
            size: if is-chapter { 9.2pt } else { 8pt },
            weight: if is-chapter { "bold" } else { "regular" },
            fill: if is-chapter { c-teal } else { c-charcoal },
          )[#title-kh]
        ],
        [
          #text(
            font: font-khmer-display,
            size: if is-chapter { 9pt } else { 8pt },
            weight: "bold",
            fill: if is-chapter { c-sand-dark } else { c-muted },
          )[#page-kh]
        ]
      )
    ]
  }

  // Preliminary Sections
  #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-sand-dark)[ផ្នែកដំបូងនៃរបាយការណ៍]
  #v(1mm)
  #toc-row("", "សេចក្តីថ្លែងអំណរគុណ", "i")
  #toc-row("", "រចនាសម្ព័ន្ធមាតិកាលម្អិត", "ii–iii")
  #toc-row("", "សេចក្តីសង្ខេបប្រតិបត្តិ", "iv")

  #v(5mm)

  // Chapter 1
  #toc-row("ជំពូក ០១", "ទិដ្ឋភាពទូទៅ និងក្របខ័ណ្ឌយុទ្ធសាស្ត្រគម្រោង", "០១", is-chapter: true)
  #toc-row("១.១", "បរិបទ និងសាវតានៃការកកើតគម្រោង InnoLab", "០៣")
  #toc-row("១.២", "ទស្សនវិស័យ និងគោលបំណងយុទ្ធសាស្ត្រ", "០៥")
  #toc-row("១.៣", "ភាពស៊ីសង្វាក់ជាមួយយុទ្ធសាស្ត្របញ្ចកោណ ដំណាក់កាលទី១", "០៧")
  #toc-row("១.៤", "វិមាត្រស្នូលទាំង ៤ នៃប្រព័ន្ធនវានុវត្តន៍មូលដ្ឋាន", "០៩")

  #v(5mm)

  // Chapter 2
  #toc-row("ជំពូក ០២", "កំណត់ត្រាសកម្មភាពប្រតិបត្តិទាំង ១០ នៃគម្រោង", "១៣", is-chapter: true)
  #toc-row("២.១", "ដំណាក់កាលទី ១៖ ពិធីប្រកាសដាក់ឱ្យអនុវត្តគម្រោងជាផ្លូវការ", "១៤")
  #toc-row("២.២", "ដំណាក់កាលទី ២៖ យុទ្ធនាការផ្សព្វផ្សាយ និងការទទួលពាក្យ", "១៦")
  #toc-row("២.៣", "ដំណាក់កាលទី ៣៖ ការចុះជួប និងវាយតម្លៃសហគ្រាសដល់មូលដ្ឋាន", "១៨")
  #toc-row("២.៤", "ដំណាក់កាលទី ៤៖ វគ្គបណ្តុះបណ្តាលសមត្ថភាពរួម និងការតម្រង់ទិស", "២០")
  #toc-row("២.៥", "ដំណាក់កាលទី ៥៖ សកម្មភាពផលិតវីដេអូឯកសារសហគ្រាស", "២៤")
  #toc-row("២.៦", "ដំណាក់កាលទី ៦៖ វគ្គពិសោធន៍នវានុវត្តន៍ និងការប្រឹក្សាយោបល់", "២៦")
  #toc-row("២.៧", "ដំណាក់កាលទី ៧៖ ថ្ងៃប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ (Final Pitch Day)", "២៧")

  #v(1fr)
  #folio-footer("ii", kicker: "រចនាសម្ព័ន្ធមាតិកា · ទំព័រខាងឆ្វេង")
]

// Right Page of TOC Spread
#page(
  paper: "a4",
  margin: (top: 20mm, bottom: 18mm, left: 20mm, right: 22mm),
  header: none,
  footer: none,
  fill: c-paper,
)[
  #folio-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · របាយការណ៍សមិទ្ធផលផ្លូវការ", "រចនាសម្ព័ន្ធមាតិកា · iii")

  #v(4mm)

  #let toc-row(num-label, title-kh, page-kh, is-chapter: false) = {
    block(
      width: 100%,
      inset: (y: if is-chapter { 2.2mm } else { 1.2mm }),
      stroke: (bottom: if is-chapter { 0.6pt + c-sand.lighten(30%) } else { 0.3pt + c-line }),
    )[
      #grid(
        columns: (if num-label != "" { 16mm } else { 0mm }, 1fr, auto),
        gutter: 2.5mm,
        align: horizon,
        if num-label != "" [
          #text(
            font: font-khmer-display,
            size: if is-chapter { 8.8pt } else { 7.8pt },
            weight: "bold",
            fill: if is-chapter { c-teal } else { c-sand-dark },
          )[#num-label]
        ] else [ #none ],
        [
          #text(
            font: if is-chapter { font-khmer-display } else { font-khmer-body },
            size: if is-chapter { 9.2pt } else { 8pt },
            weight: if is-chapter { "bold" } else { "regular" },
            fill: if is-chapter { c-teal } else { c-charcoal },
          )[#title-kh]
        ],
        [
          #text(
            font: font-khmer-display,
            size: if is-chapter { 9pt } else { 8pt },
            weight: "bold",
            fill: if is-chapter { c-sand-dark } else { c-muted },
          )[#page-kh]
        ]
      )
    ]
  }

  // Chapter 3
  #toc-row("ជំពូក ០៣", "កម្រងករណីសិក្សាសហគ្រាសឆ្នើមទាំង ២០", "៣៤", is-chapter: true)
  #v(1mm)
  #toc-row("៣.១", "វិស័យកសិកម្មទំនើប និងធាតុចូលកសិកម្ម (៤ សហគ្រាស)", "៣៦")
  #v(1mm)
  #toc-row("៣.២", "វិស័យការកែច្នៃចំណីអាហារ និងភេសជ្ជៈ (៨ សហគ្រាស)", "៤០")
  #v(1mm)
  #toc-row("៣.៣", "វិស័យទេសចរណ៍ និងបដិសណ្ឋារកិច្ចសហគមន៍ (២ សហគ្រាស)", "៤៨")
  #v(1mm)
  #toc-row("៣.៤", "វិស័យសិប្បកម្មកែច្នៃ និងសេដ្ឋកិច្ចចក្រា (៦ សហគ្រាស)", "៥០")

  #v(5mm)

  // Chapter 4
  #toc-row("ជំពូក ០៤", "ការរកឃើញសំខាន់ៗ និងការវាយតម្លៃផលប៉ះពាល់", "៥២", is-chapter: true)
  #v(1mm)
  #toc-row("៤.១", "ការវិភាគលក្ខណៈទូទៅនៃសហគ្រាសចូលរួម", "៥៤")
  #v(1mm)
  #toc-row("៤.២", "បរិវត្តកម្មគំរូអាជីវកម្ម និងដៃគូយុទ្ធសាស្ត្រ", "៥៦")
  #v(1mm)
  #toc-row("៤.៣", "ការអភិវឌ្ឍសមត្ថភាពគ្រប់គ្រង និងធនធានមនុស្ស", "៥៨")
  #v(1mm)
  #toc-row("៤.៤", "ការស្ទង់មតិលើកម្រិតនវានុវត្តន៍ និងសមត្ថភាពប្រកួតប្រជែង", "៦០")

  #v(5mm)

  // Chapter 5 & Appendix
  #toc-row("ជំពូក ០៥", "ផែនការ និងយុទ្ធសាស្ត្របន្ទាប់ (២០២៦–២០២៨)", "៦៤", is-chapter: true)
  #v(1mm)
  #toc-row("ឧបសម្ព័ន្ធ", "ឧបសម្ព័ន្ធ៖ សូចនាករគន្លឹះ និងកំណត់ត្រារដ្ឋបាល", "៧០", is-chapter: true)

  #v(1fr)

  // Anchored Documentary Vignette at Bottom of Right TOC Page (Expanded to balance lower whitespace)
  #block(
    width: 100%,
    height: 78mm,
    radius: 3pt,
    clip: true,
  )[
    #image("../assets/photos/11.jpg", width: 100%, height: 100%, fit: "cover")
    #place(bottom + left, block(
      width: 100%,
      fill: c-teal.transparentize(20%),
      inset: (x: 3.5mm, y: 2.2mm),
    )[
      #text(font: font-khmer-body, size: 7pt, fill: c-white)[
        រូបភាពឯកសារ៖ សកម្មភាពចុះជួបផ្ទាល់ជាមួយសហគ្រាសក្នុងដំណាក់កាលទី ៣ នៅមូលដ្ឋាន
      ]
    ])
  ]

  #v(4mm)
  #folio-footer("iii", kicker: "រចនាសម្ព័ន្ធមាតិកា · ទំព័រខាងស្តាំ")
]


// ==============================================================================
// PROTOTYPE 3: CHAPTER 2 OPENER SPREAD (PAGES 17 & 18 / FOLIOS 13 & 14)
// Layout Typology: Architectural Typographic Monograph Spread (Concept 1 Refined)
// Left Page: Oversized sculptural numeral ០២, authentic title & unified intro group
// Right Page: Single authentic project photograph (Launch cohort), calibrated crop, zero tinting
// ==============================================================================

#page(
  paper: "a4",
  margin: (top: 24mm, bottom: 20mm, left: 24mm, right: 22mm),
  header: none,
  footer: none,
  fill: c-paper,
)[
  #folio-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · របាយការណ៍សមិទ្ធផលផ្លូវការ", "ជំពូក ០២")

  #v(22mm)

  // Chapter Indicator & Oversized Sculptural Numeral (Tightened vertical rhythm)
  #block[
    #text(font: font-khmer-display, size: 12pt, weight: "bold", fill: c-sand-dark, tracking: 0.05em)[
      ជំពូក
    ]
    #v(1.5mm)
    #text(font: font-khmer-display, size: 80pt, weight: "bold", fill: c-teal)[
      ០២
    ]
  ]

  #v(3.5mm)
  #line(length: 42mm, stroke: 1.8pt + c-sand)
  #v(5mm)

  // Original Khmer Chapter Title (Strictly preserved from official source)
  #block(width: 100%)[
    #set par(leading: 9pt, justify: false)
    #text(font: font-khmer-display, size: 24pt, weight: "bold", fill: c-teal)[
      យុទ្ធសាស្ត្រ និង \
      ដំណាក់កាលនៃគម្រោង
    ]
  ]

  #v(8mm)

  // Short Original Khmer Introductory Text (Unified visual group with title)
  #block(width: 145mm)[
    #set par(leading: 8pt, justify: false)
    #text(font: font-khmer-body, size: 9.2pt, fill: c-charcoal)[
      ជំពូកទី ២ នេះ គឺជាការចងក្រង និងកត់ត្រាទុកនូវសកម្មភាពប្រតិបត្តិការស្នូល យ៉ាងលម្អិត ដែលបានប្រព្រឹត្តទៅក្នុងដំណាក់កាលទី ១ នៃគម្រោងមន្ទីពិសោធន៍នវានុវត្តន៍កំពង់ធំ ក្រោមការដឹកនាំ និងអនុវត្តដោយ ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP) ក្នុងគោលបំណងកសាង និងពង្រឹងប្រព័ន្ធអេកូឡូស៊ីសហគ្រិនភាពក្នុងខេត្តកំពង់ធំ។
    ]
  ]

  #v(1fr)

  #folio-footer("១៣", kicker: "ជំពូក ០២ · ទំព័របើក")
]

// Right Page: Large Authentic Project Photograph Spread (Calibrated Crop)
#page(
  paper: "a4",
  margin: (top: 24mm, bottom: 20mm, left: 20mm, right: 24mm),
  header: none,
  footer: none,
  fill: c-paper,
)[
  #folio-header("កំណត់ត្រាសកម្មភាពប្រតិបត្តិការគម្រោង", "ពិធីប្រកាសបើកដំណើរការ")

  #v(20mm)

  // Calibrated Authentic Project Photograph (Ceiling cropped, people prominent, 100% participants intact)
  #block(
    width: 100%,
    height: 96mm,
    radius: 3pt,
    clip: true,
    stroke: 0.5pt + c-line,
  )[
    #place(top + center, dy: -21mm)[
      #image("../assets/photos/18.jpg", width: 180mm)
    ]
  ]

  #v(4mm)

  // Small Original Khmer Caption (Natural, restrained)
  #block(width: 100%)[
    #text(font: font-khmer-body, size: 7.5pt, fill: c-muted)[
      រូបភាពឯកសារ៖ បរិយាកាសនៃពិធីប្រកាសបើកដំណើរការជាផ្លូវការនៃគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ នៅវិទ្យាស្ថានពហុបច្ចេកទេសភូមិភាគតេជោសែន កំពង់ធំ
    ]
  ]

  #v(1fr)

  #folio-footer("១៤", kicker: "សកម្មភាពប្រតិបត្តិការ · ដំណាក់កាលទី ១")
]


// ==============================================================================
// PROTOTYPE 4: FINAL PITCH DAY & WINNER PRESENTATION (PAGES 33, 36 & 37)
// Layout Typology: Photo Reportage & Winner Podium
// FACE-FIRST CORRECTION: Winner portraits cropped at top to show head and face clearly!
// ==============================================================================

#page(
  paper: "a4",
  margin: (top: 18mm, bottom: 16mm, left: 20mm, right: 18mm),
  header: none,
  footer: none,
  fill: c-paper,
)[
  #folio-header("ជំពូក ០២ · កំណត់ត្រាសកម្មភាពប្រតិបត្តិ", "ដំណាក់កាលទី ៧ · ថ្ងៃប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ")

  #v(2mm)

  // Stage Banner (Zero-Box, 100% Khmer)
  #grid(
    columns: (auto, 1fr),
    gutter: 3.5mm,
    align: horizon,
    [
      #block(
        fill: c-teal,
        inset: (x: 3mm, y: 1.5mm),
        radius: 2pt,
      )[
        #text(font: font-khmer-display, size: 7.8pt, weight: "bold", fill: c-sand)[ដំណាក់កាលទី ៧]
      ]
    ],
    [
      #text(font: font-khmer-display, size: 12.5pt, weight: "bold", fill: c-teal)[
        ថ្ងៃប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ (Final Pitch Day)
      ]
    ]
  )

  #v(2mm)
  #line(length: 100%, stroke: 0.8pt + c-sand)
  #v(3mm)

  // Reportage Context Grid
  #grid(
    columns: (1.2fr, 1fr),
    gutter: 6mm,
    [
      #set par(leading: 6.2pt, justify: false)
      #text(font: font-khmer-body, size: 8.2pt, fill: c-charcoal)[
        ថ្ងៃប្រកួតប្រជែងផ្តាច់ព្រ័ត្រត្រូវបានរៀបចំឡើងនៅថ្ងៃទី ២១ ខែមីនា ឆ្នាំ ២០២៦ នៅសណ្ឋាគារ ហ្គ្រេនឌុក ខេត្តកំពង់ធំ។ ព្រឹត្តិការណ៍នេះគឺជាការបូកសរុបនូវដំណើរការបណ្តុះបណ្តាល និងពិសោធន៍នវានុវត្តន៍រយៈពេល ៦ ខែកន្លងមក ដោយផ្តល់ឱកាសដល់សហគ្រាសឆ្នើមទាំង ២០ ធ្វើបទបង្ហាញពីគំនិតច្នៃប្រឌិត និងគំរូអាជីវកម្មថ្មីៗនៅចំពោះមុខគណៈកម្មការជំនាញមកពីក្រសួងសេដ្ឋកិច្ច SDF, Khmer Enterprise និងវិស័យឯកជន។
      ]
      #v(3mm)
      #block(
        stroke: (left: 2pt + c-sand),
        inset: (left: 3mm, y: 1mm),
      )[
        #text(font: font-khmer-display, size: 8pt, weight: "bold", fill: c-teal)[យន្តការជម្រុះ ២ ជុំ]\
        #v(0.5mm)
        #text(font: font-khmer-body, size: 7.2pt, fill: c-muted)[
          ជុំទី ១៖ បទបង្ហាញខ្លី ៣ នាទី ពីសហគ្រាសទាំង ២០\
          ជុំទី ២៖ ការជម្រុះជ្រើសរើស ៧ សហគ្រាស ដើម្បីស្វែងរកម្ចាស់ជ័យលាភីកំពូលទាំង ៣
        ]
      ]
    ],
    [
      #block(width: 100%, height: 50mm, radius: 3pt, clip: true)[
        #image("../assets/photos/finnal-pitching-2.jpg", width: 100%, height: 100%, fit: "cover")
      ]
      #v(1mm)
      #text(font: font-khmer-body, size: 6.2pt, fill: c-muted)[
        រូបភាព៖ ទិដ្ឋភាពគណៈកម្មការវាយតម្លៃ និងការធ្វើបទបង្ហាញរបស់សហគ្រិន
      ]
    ]
  )

  #v(3mm)
  #line(length: 100%, stroke: 0.4pt + c-line)
  #v(2.5mm)

  // Winner Presentation Section (100% Khmer Headings)
  #text(font: font-khmer-display, size: 10.5pt, weight: "bold", fill: c-teal)[
    ម្ចាស់ជ័យលាភីកំពូលទាំង ៣ និងការប្រគល់រង្វាន់
  ]
  #v(0.8mm)
  #text(font: font-khmer-body, size: 7.5pt, fill: c-muted)[
    ទទួលបានទឹកប្រាក់រង្វាន់លើកទឹកចិត្ត ១៦,០០០,០០០ រៀល ក្នុងមួយសហគ្រាស ដើម្បីគាំទ្រដល់ការអនុវត្តផែនការនវានុវត្តន៍
  ]

  #v(2.5mm)

  // 3-Column Champion Cards with FACE-FIRST PROFILES (Heads & faces completely preserved!)
  #let champion-card(rank-label, rank-color, founder, company, img-file, prize-str, is-vertical: true) = {
    block(
      width: 100%,
      stroke: (top: 2.2pt + rank-color, rest: 0.4pt + c-line),
      fill: c-white,
      radius: (bottom: 3pt),
      inset: (x: 2.5mm, top: 2.5mm, bottom: 2.5mm),
    )[
      #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: rank-color)[#rank-label]
      #v(1.5mm)
      // Face-First Portrait Box: Top-anchored head framing guarantees 100% face visibility
      #block(width: 100%, height: 44mm, clip: true, radius: 2pt)[
        #if is-vertical [
          #align(top)[
            #box(height: 70mm)[
              #image("../assets/20SME/" + img-file, width: 100%)
            ]
          ]
        ] else [
          #image("../assets/20SME/" + img-file, width: 100%, height: 100%, fit: "cover")
        ]
      ]
      #v(1.8mm)
      #text(font: font-khmer-display, size: 8.2pt, weight: "bold", fill: c-teal)[#founder]\
      #v(0.3mm)
      #text(font: font-khmer-body, size: 6.8pt, fill: c-charcoal)[#company]
      #v(1.5mm)
      #line(length: 100%, stroke: 0.3pt + c-line)
      #v(1mm)
      #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-sand-dark)[#prize-str]
    ]
  }

  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 3.5mm,
    champion-card("ជ័យលាភីលេខ ១", c-sand-dark, "លោក ឡុក គៀនស្រ៊ី", "ក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក", "9lokKienSry.webp", "១៦,០០០,០០០ ៛", is-vertical: true),
    champion-card("ជ័យលាភីលេខ ២", c-teal, "លោកស្រី ភិន ភិរម្យ", "សិប្បកម្មសុវណ្ណភូមិ", "17pinPhirom.webp", "១៦,០០០,០០០ ៛", is-vertical: true),
    champion-card("ជ័យលាភីលេខ ៣", c-teal.darken(25%), "លោក អុល ចំណាប់", "គ្រឿងយន្ត 007 AI", "6oulChomNab.webp", "១៦,០០០,០០០ ៛", is-vertical: false),
  )

  #v(1fr)
  #folio-footer("៣១", kicker: "ដំណាក់កាលទី ៧ · ថ្ងៃប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ")
]


// ==============================================================================
// PROTOTYPE 5: SME 1ST PLACE CHAMPION SPOTLIGHT (PAGE 42 REIMAGINED)
// Layout Typology: Full-Page Founder Monograph
// COMPOSITION CORRECTION: Balanced vertical layout, rich unboxed context, zero dead space.
// ==============================================================================

#page(
  paper: "a4",
  margin: (top: 20mm, bottom: 18mm, left: 22mm, right: 20mm),
  header: none,
  footer: none,
  fill: c-paper,
)[
  #folio-header("ជំពូក ០៣ · កម្រងករណីសិក្សាសហគ្រាសឆ្នើមទាំង ២០", "សហគ្រាស ៣.០១ · ជ័យលាភីលេខ ១")

  #v(3mm)

  // Top Champion Banner & Header
  #grid(
    columns: (1fr, auto),
    align: horizon,
    [
      #text(font: font-khmer-display, size: 8pt, weight: "bold", fill: c-sand-dark)[
        សហគ្រាស ៣.០១ · ជ័យលាភីលេខ ១ (1st Place Champion)
      ]\
      #v(1mm)
      #text(font: font-khmer-display, size: 16pt, weight: "bold", fill: c-teal)[
        លោក ឡុក គៀនស្រ៊ី
      ]
      #h(3mm)
      #text(font: font-khmer-display, size: 11pt, weight: "bold", fill: c-sand-dark)[
        ក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក
      ]
    ],
    [
      #block(
        fill: c-sand-dark,
        inset: (x: 3.5mm, y: 2mm),
        radius: 2pt,
      )[
        #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-white)[
          ពូជដំណាំកសិកម្ម
        ]
      ]
    ]
  )

  #v(2mm)
  #line(length: 100%, stroke: 1pt + c-sand)
  #v(4mm)

  // Environmental Photo Block + Pull-Quote Layout (Face 100% visible!)
  #grid(
    columns: (72mm, 1fr),
    gutter: 7mm,
    align: top,
    [
      #block(
        width: 100%,
        height: 98mm,
        radius: 3pt,
        clip: true,
        stroke: 0.8pt + c-sand,
      )[
        // Face is aligned to top so head and expression are pristine
        #place(top + center)[
          #image("../assets/20SME/9lokKienSry.webp", width: 100%)
        ]
      ]
      #v(1.5mm)
      #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[
        ស្ថាបនិក៖ លោក ឡុក គៀនស្រ៊ី · ក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក
      ]
    ],
    [
      // Verified Pull-Quote from existing official source text
      #block(
        stroke: (left: 2.5pt + c-sand),
        inset: (left: 4mm, y: 2.5mm),
        fill: c-white,
      )[
        #text(font: font-khmer-display, size: 9.2pt, weight: "bold", fill: c-teal)[
          «ដើម្បីលុបបំបាត់ការពឹងផ្អែកលើការនាំចូលគ្រាប់ពូជពីក្រៅប្រទេស យើងត្រូវកសាងឧស្សាហកម្មគ្រាប់ពូជក្នុងស្រុកដ៏រឹងមាំមួយ ដែលធន់នឹងអាកាសធាតុកម្ពុជា។»
        ]
      ]

      #v(3.5mm)

      // Verified Narrative Paragraph 1
      #set par(leading: 6.5pt, justify: false)
      #text(font: font-khmer-body, size: 8.5pt, fill: c-charcoal)[
        ដើម្បីលុបបំបាត់ការពឹងផ្អែកយ៉ាងខ្លាំងរបស់កម្ពុជាលើការនាំចូលគ្រាប់ពូជកសិកម្មពីប្រទេសជិតខាង លោក ឡុក គៀនស្រ៊ី ស្ថាបនិកក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក បានជំរុញចក្ខុវិស័យការកសាងឧស្សាហកម្មគ្រាប់ពូជក្នុងស្រុកដ៏រឹងមាំមួយ ដែលអាចនាំចេញទៅកាន់តំបន់ និងស្រុកនានា។\ \
        ក្រុមហ៊ុនគ្រាប់ពូជមួយនេះផ្តោតការយកចិត្តទុកដាក់លើការស្រាវជ្រាវវិទ្យាសាស្ត្រជាក់ស្តែងនៅក្នុងស្រុក ដើម្បីបង្កាត់ពូជដំណាំដែលមានភាពធន់ និងស្របទៅនឹងអាកាសធាតុរបស់ប្រទេសកម្ពុជា។
      ]
    ]
  )

  #v(4mm)

  // Full-Width Innovation Breakthrough Block (Balanced composition, fills the lower half elegantly)
  #block(
    width: 100%,
    stroke: (left: 3pt + c-teal),
    fill: c-white,
    inset: (left: 4.5mm, right: 3mm, top: 3mm, bottom: 3mm),
  )[
    #text(font: font-khmer-display, size: 9pt, weight: "bold", fill: c-teal)[
      នវានុវត្តន៍ជីវបច្ចេកវិទ្យាពូជពោតដំណើបស F1 ហាយប្រ៊ីដ (White Waxy Corn F1)៖
    ]
    #v(1.5mm)
    #set par(leading: 6.2pt, justify: false)
    #text(font: font-khmer-body, size: 8.1pt, fill: c-charcoal)[
      ដោយមានការគាំទ្រពីគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ នវានុវត្តន៍ដ៏លេចធ្លោបំផុតរបស់ក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក គឺការអភិវឌ្ឍហ្សែនរយៈពេលវែង និងការធ្វើឱ្យមានស្ថិរភាពដោយជោគជ័យនៅក្នុងឆ្នាំ២០២៥ នូវពូជគ្រាប់ពោតដំណើបស F1 ហាយប្រ៊ីដ ដែលជាកម្មសិទ្ធិបញ្ញាផ្ទាល់ខ្លួន។ របកគំហើញនៃនវានុវត្តន៍កសិ-ជីវសាស្ត្រនេះ គឺស្ថិតនៅលើការរៀបចំផ្នែកហ្សែនឱ្យស្របទៅតាមអាកាសធាតុ និងរចនាសម្ព័ន្ធដំណាំដែលអាចផ្តល់ផលប្រយោជន៍បានយ៉ាងច្រើន។\ \
      ពូជ F1 ហាយប្រ៊ីដនេះ ត្រូវបានបង្កាត់ឡើងជាពិសេសសម្រាប់តំបន់ត្រូពិច ដែលវាជួយពន្យារពេលប្រមូលផលបានពី ៥ ទៅ ៧ ថ្ងៃ ដោយផ្តល់នូវភាពបត់បែនយ៉ាងខ្លាំងដល់ការងារបង្កបង្កើនផល។ តាមរយៈការធានាថាដំណាំដែលនៅសល់ អាចយកទៅធ្វើជាចំណីសត្វដែលមានគុណភាពខ្ពស់បានថែមទៀតនោះ នវានុវត្តន៍នៃការបង្កាត់ពូជចំគោលដៅនេះ បានជួយបង្កើនចំណូលដល់កសិដ្ឋានយ៉ាងច្រើនកុះករ និងបង្កើតបានជាពូជដំណាំដ៏មានសក្តានុពល និងមានគុណភាពខ្ពស់មួយសម្រាប់វិស័យជីវបច្ចេកវិទ្យារបស់កម្ពុជា។
    ]
  ]

  #v(1fr)
  #folio-footer("៣៦", kicker: "សហគ្រាស ៣.០១ · ក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក")
]

// Subsequent Page: SME #3.02 (Mao Sai) Preserved with ZERO Compression & Balanced Layout
#page(
  paper: "a4",
  margin: (top: 20mm, bottom: 18mm, left: 20mm, right: 22mm),
  header: none,
  footer: none,
  fill: c-paper,
)[
  #folio-header("ជំពូក ០៣ · កម្រងករណីសិក្សាសហគ្រាសឆ្នើមទាំង ២០", "សហគ្រាស ៣.០២ · កសិកម្មឆ្លាតវៃ")

  #v(3mm)

  #grid(
    columns: (1fr, auto),
    align: horizon,
    [
      #text(font: font-khmer-display, size: 8pt, weight: "bold", fill: c-teal)[
        សហគ្រាស ៣.០២ · នវានុវត្តន៍កសិកម្មឆ្លាតវៃ
      ]\
      #v(1mm)
      #text(font: font-khmer-display, size: 16pt, weight: "bold", fill: c-teal)[
        លោក ម៉ៅ សៃ
      ]
      #h(3mm)
      #text(font: font-khmer-display, size: 11pt, weight: "bold", fill: c-sand-dark)[
        កសិដ្ឋាន​ ម៉ៅ សៃ
      ]
    ],
    [
      #block(
        fill: c-teal,
        inset: (x: 4mm, y: 2.2mm),
        radius: 2pt,
      )[
        #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-white)[
          កសិកម្មឆ្លាតវៃ Hydroponic
        ]
      ]
    ]
  )

  #v(2mm)
  #line(length: 100%, stroke: 0.8pt + c-sand)
  #v(4mm)

  #grid(
    columns: (1fr, 76mm),
    gutter: 7mm,
    align: top,
    [
      #set par(leading: 7pt, justify: false)
      #text(font: font-khmer-body, size: 8.6pt, fill: c-charcoal)[
        លោក ម៉ៅ សៃ និស្សិតបញ្ចប់ការសិក្សាថ្នាក់បរិញ្ញាបត្រផ្នែកវិទ្យាសាស្ត្រកសិកម្ម បានវិលត្រឡប់មកកាន់ស្រុកកំណើតរបស់លោកនៅខេត្តកំពង់ធំវិញ ដើម្បីបង្កើតអាជីវកម្មកសិកម្មបែបទំនើប និងឈានមុខគេមួយ។\ \
        ដោយមានការគាំទ្រពីក្រុមគ្រួសារ លោកបានរចនាប្រព័ន្ធកសិដ្ឋានទ្វេដង (Dual-method farm) ប្រកបដោយជោគជ័យ ដោយលោកបានដាំដុះបន្លែបែបអុីដ្រូប៉ូនិច (Hydroponic / វារីវប្បកម្មដាំក្នុងទឹក) និងការដាំដុះលើដីបែបប្រពៃណីទន្ទឹមគ្នា ដែលការណ៍នេះជំរុញឱ្យលោកបង្កើនកំណើនផលដំណាំ និងកាត់បន្ថយការពឹងផ្អែកលើសារធាតុគីមី។\ \
        ដោយប្តេជ្ញាចិត្តចំពោះការលើកកម្ពស់សហគមន៍ លោក ម៉ៅ សៃ បានប្រើប្រាស់កសិដ្ឋានរបស់លោកជាមជ្ឈមណ្ឌលអប់រំមួយ តាមរយៈការផ្ដល់វគ្គបណ្តុះបណ្តាលជូនដល់កសិករលើការគ្រប់គ្រងដំណាំ និងការដំឡើងប្រព័ន្ធដាំដុះ។ បន្ថែមពីនេះទៀត លោកក៏បានចិញ្ចឹមកង្កែបនៅពីក្រោមទីតាំងដាំដុះអុីដ្រូប៉ូនិចផងដែរ ដែលបង្កើតបានជាប្រភពចំណូលបន្ទាប់បន្សំប្រកបដោយចីរភាព។
      ]

      #v(4mm)
      #line(length: 100%, stroke: 0.4pt + c-line)
      #v(3mm)

      #text(font: font-khmer-display, size: 8.8pt, weight: "bold", fill: c-teal)[
        នវានុវត្តន៍ប្រព័ន្ធ Hydroponic និងដំណោះស្រាយវេចខ្ចប់ក្នុងស្រុក៖
      ]
      #v(1.5mm)
      #set par(leading: 6.8pt, justify: false)
      #text(font: font-khmer-body, size: 8.3pt, fill: c-charcoal)[
        តាមរយៈការចូលរួមនៅក្នុងគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ លោក ម៉ៅ សៃ បានជំរុញការរួមបញ្ចូលបច្ចេកវិទ្យាក្នុងការដាំដុះទៅកាន់កម្រិតខ្ពស់មួយទៀត តាមរយៈការកែលម្អវិស្វកម្មរចនាសម្ព័ន្ធ ដើម្បីបង្កើនប្រសិទ្ធភាពនៃការប្រើប្រាស់ទឹក និងទទួលបានទិន្នផលជាអតិបរមា ព្រមទាំងជំរុញការវេចខ្ចប់ដែលរចនាឡើងជាពិសេសដើម្បីពន្យារអាយុកាលរក្សាទុករបស់បន្លែដាំក្នុងទឹក។ គំនិតនវានុវត្តន៍ទាំងពីរនេះ បានផ្សារភ្ជាប់គម្លាតទីផ្សារ និងពង្រឹងខ្សែច្រវាក់តម្លៃកសិកម្មប្រកបដោយនិរន្តរភាព។
      ]
    ],
    [
      // Founder Portrait (Landscape fit cover)
      #block(
        width: 100%,
        height: 52mm,
        radius: 3pt,
        clip: true,
        stroke: 0.6pt + c-line,
      )[
        #image("../assets/20SME/3maoSai.webp", width: 100%, height: 100%, fit: "cover")
      ]
      #v(1.5mm)
      #text(font: font-khmer-body, size: 7pt, fill: c-muted)[ស្ថាបនិក៖ លោក ម៉ៅ សៃ · ស្រុកសន្ទុក ខេត្តកំពង់ធំ]

      #v(4mm)

      // Documentary Field Photography
      #block(
        width: 100%,
        height: 48mm,
        radius: 3pt,
        clip: true,
        stroke: 0.6pt + c-line,
      )[
        #image("../assets/photos/08.jpg", width: 100%, height: 100%, fit: "cover")
      ]
      #v(1.5mm)
      #text(font: font-khmer-body, size: 7pt, fill: c-muted)[រូបភាពឯកសារ៖ សកម្មភាពចុះពិនិត្យប្រព័ន្ធដាំដុះ Hydroponic]

      #v(4mm)
      #line(length: 100%, stroke: 0.4pt + c-line)
      #v(3mm)

      // Key Impact Metrics (Zero-Box Editorial Design)
      #grid(
        columns: 1,
        gutter: 2.8mm,
        [
          #text(font: font-khmer-display, size: 7.8pt, weight: "bold", fill: c-sand-dark)[
            ប្រព័ន្ធទ្វេដង (Dual-Method)
          ]\
          #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
            Hydroponic ក្នុងទឹក + ដីប្រពៃណី និងវារីវប្បកម្ម
          ]
        ],
        [
          #text(font: font-khmer-display, size: 7.8pt, weight: "bold", fill: c-sand-dark)[
            មជ្ឈមណ្ឌលអប់រំសហគមន៍
          ]\
          #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
            បណ្តុះបណ្តាលកសិករមូលដ្ឋានលើបច្ចេកវិទ្យាដាំដុះ
          ]
        ],
        [
          #text(font: font-khmer-display, size: 7.8pt, weight: "bold", fill: c-sand-dark)[
            នវានុវត្តន៍វេចខ្ចប់
          ]\
          #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
            ពន្យារអាយុកាលរក្សាទុកផលិតផលបន្លែលើទីផ្សារ
          ]
        ],
      )
    ]
  )

  #v(1fr)
  #folio-footer("៣៧", kicker: "សហគ្រាស ៣.០២ · កសិដ្ឋាន ម៉ៅ សៃ")
]


// ==============================================================================
// PROTOTYPE 6: CHAPTER 4 KEY IMPACT & SURVEY METRICS (PAGE 54 REIMAGINED)
// Layout Typology: Zero-Box Editorial Infographic
// Language: 100% Khmer Headings & Category Labels
// ==============================================================================

#page(
  paper: "a4",
  margin: (top: 20mm, bottom: 18mm, left: 22mm, right: 20mm),
  header: none,
  footer: none,
  fill: c-paper,
)[
  #folio-header("ជំពូក ០៤ · ការរកឃើញសំខាន់ៗ និងការវាយតម្លៃផលប៉ះពាល់", "លទ្ធផលគន្លឹះ និងវឌ្ឍនភាព")

  #v(3mm)

  // Title Block (100% Khmer)
  #text(font: font-khmer-display, size: 8pt, weight: "bold", fill: c-sand-dark)[
    លទ្ធផលស្ទង់មតិ និងសូចនាករផលប៉ះពាល់គម្រោង
  ]
  #v(1mm)
  #text(font: font-khmer-display, size: 17pt, weight: "bold", fill: c-teal)[
    លទ្ធផល និងវឌ្ឍនភាពចម្បងនៃសហគ្រាសទាំង ២០
  ]

  #v(2mm)
  #line(length: 100%, stroke: 1.2pt + c-sand)
  #v(5mm)

  // 3-Column Zero-Box Stat Cadence (Directly on Paper Cream, NO dark card containers!)
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 6mm,
    [
      #text(font: font-khmer-display, size: 28pt, weight: "bold", fill: c-teal)[១០០%]\
      #v(-2mm)
      #line(length: 32mm, stroke: 1.5pt + c-sand)
      #v(1.5mm)
      #text(font: font-khmer-display, size: 8.8pt, weight: "bold", fill: c-teal)[នវានុវត្តន៍ផលិតផល]\
      #v(0.8mm)
      #set par(leading: 5.2pt)
      #text(font: font-khmer-body, size: 7.2pt, fill: c-muted)[
        សហគ្រាសទាំងអស់បានបង្កើត និងកែលម្អផលិតផលគំរូថ្មីស្របតាមតម្រូវការទីផ្សារ
      ]
    ],
    [
      #text(font: font-khmer-display, size: 28pt, weight: "bold", fill: c-teal)[៦៦.៧%]\
      #v(-2mm)
      #line(length: 32mm, stroke: 1.5pt + c-sand)
      #v(1.5mm)
      #text(font: font-khmer-display, size: 8.8pt, weight: "bold", fill: c-teal)[ការកែលម្អការវេចខ្ចប់]\
      #v(0.8mm)
      #set par(leading: 5.2pt)
      #text(font: font-khmer-body, size: 7.2pt, fill: c-muted)[
        សហគ្រាសបានផ្លាស់ប្តូររូបរាងកញ្ចប់ និងស្លាកសញ្ញាឱ្យមានស្តង់ដារប្រកួតប្រជែង
      ]
    ],
    [
      #text(font: font-khmer-display, size: 28pt, weight: "bold", fill: c-sand-dark)[៥៣.៣%]\
      #v(-2mm)
      #line(length: 32mm, stroke: 1.5pt + c-teal)
      #v(1.5mm)
      #text(font: font-khmer-display, size: 8.8pt, weight: "bold", fill: c-teal)[ការទទួលបានបច្ចេកវិទ្យា]\
      #v(0.8mm)
      #set par(leading: 5.2pt)
      #text(font: font-khmer-body, size: 7.2pt, fill: c-muted)[
        សហគ្រាសបានទទួលការផ្ទេរបច្ចេកវិទ្យាកែច្នៃ និងប្រព័ន្ធគ្រប់គ្រងឌីជីថលថ្មី
      ]
    ],
  )

  #v(7mm)
  #line(length: 100%, stroke: 0.4pt + c-line)
  #v(6mm)

  // Integrated Narrative & Documentary Photo Grid
  #grid(
    columns: (1fr, 1.1fr),
    gutter: 7mm,
    align: top,
    [
      #block(width: 100%, height: 78mm, radius: 3pt, clip: true)[
        #image("../assets/photos/12.jpg", width: 100%, height: 100%, fit: "cover")
      ]
      #v(1mm)
      #text(font: font-khmer-body, size: 6.5pt, fill: c-muted)[
        រូបភាព៖ ការចុះវាយតម្លៃ និងពិនិត្យដំណើរការកែលម្អផលិតផលសហគ្រាសនៅមូលដ្ឋាន
      ]
    ],
    [
      #text(font: font-khmer-display, size: 11pt, weight: "bold", fill: c-teal)[
        ការកែលម្អផលិតផល និងដំណើរការផលិត
      ]
      #v(1.5mm)
      #line(length: 25mm, stroke: 1.2pt + c-sand)
      #v(2.5mm)
      #set par(leading: 6.8pt, justify: false)
      #text(font: font-khmer-body, size: 8.5pt, fill: c-charcoal)[
        ការកែលម្អផលិតផល និងដំណើរការផលិត គឺជាជំហានសំខាន់ក្នុងការបង្កើនគុណភាព ប្រសិទ្ធភាព និងសមត្ថភាពប្រកួតប្រជែងរបស់សហគ្រាសធុនតូច និងមធ្យមនៅក្នុងខេត្តកំពង់ធំ។\ \
        តាមរយៈការគាំទ្រពីគម្រោង InnoLab សហគ្រាសទាំងអស់បានឆ្លងកាត់ការពិនិត្យឡើងវិញនូវរូបមន្តផលិត ការគ្រប់គ្រងអនាម័យ ស្តង់ដារសុវត្ថិភាពម្ហូបអាហារ និងការជ្រើសរើសវត្ថុធាតុដើមក្នុងស្រុកប្រកបដោយចីរភាព។ លទ្ធផលនេះបានបង្ហាញយ៉ាងច្បាស់ពីការផ្លាស់ប្តូរផ្នត់គំនិតអាជីវកម្មពីលក្ខណៈគ្រួសារ ទៅជាសហគ្រាសពាក់កណ្តាលឧស្សាហកម្មដែលមានចក្ខុវិស័យវែងឆ្ងាយ។
      ]
    ]
  )

  #v(1fr)
  #folio-footer("៤៨", kicker: "ជំពូក ០៤ · ការរកឃើញសំខាន់ៗ និងការវាយតម្លៃផលប៉ះពាល់")
]
