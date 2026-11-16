#import "../styles.typ": *
#import "../components/catalogue.typ": *
#import "../components/report-elements.typ": *

// ==============================================================================
// ជំពូកទី ២៖ កំណត់ត្រាសកម្មភាពប្រតិបត្តិទាំង ១០ នៃគម្រោង
// ==============================================================================

// Helper: Documentary Top Folio Header
#let opener-folio-header(left-text, right-text, accent-color: c-sand-dark) = {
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
#let opener-folio-footer(page-num-kh, kicker: "មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · រដូវកាលទី ១") = {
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
// CHAPTER 2 OPENER SPREAD (CONCEPT 1 — ARCHITECTURAL TYPOGRAPHIC MONOGRAPH)
// Left Page: Oversized sculptural numeral ០២, authentic title & unified intro group
// Right Page: Large authentic documentary photograph (Launch cohort), calibrated framing
// ==============================================================================

#page(
  paper: "a4",
  margin: (top: 24mm, bottom: 20mm, left: 24mm, right: 22mm),
  header: none,
  footer: none,
  fill: c-paper,
)[
  #metadata([យុទ្ធសាស្ត្រ និងដំណាក់កាលនៃគម្រោង]) #label("ch-02")
  #opener-folio-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · របាយការណ៍សមិទ្ធផលផ្លូវការ", "ជំពូក ០២")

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

  #context opener-folio-footer(to-khmer-num(counter(page).get().first()), kicker: "ជំពូក ០២ · ទំព័របើក")
]

// Right Page: Large Authentic Project Photograph Spread (Calibrated Crop)
#page(
  paper: "a4",
  margin: (top: 24mm, bottom: 20mm, left: 20mm, right: 24mm),
  header: none,
  footer: none,
  fill: c-paper,
)[
  #opener-folio-header("កំណត់ត្រាសកម្មភាពប្រតិបត្តិការគម្រោង", "ពិធីប្រកាសបើកដំណើរការ")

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
      #image("/assets/photos/18.jpg", width: 180mm)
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

  #context opener-folio-footer(to-khmer-num(counter(page).get().first()), kicker: "សកម្មភាពប្រតិបត្តិការ · ដំណាក់កាលទី ១")
]

// ==============================================================================
// ==============================================================================
// PAGE 19: CHAPTER 2 INTRO & INCEPTION LAUNCH OVERVIEW (ZERO-BOX EDITORIAL)
// ==============================================================================
#v(1mm)

// Chapter & Section Title (Zero-Box)
#grid(
  columns: (auto, 1fr),
  gutter: 3.5mm,
  align: horizon,
  text(font: font-khmer-display, size: 13.5pt, weight: "bold", fill: c-teal)[
    ជំពូកទី ២៖ យុទ្ធសាស្ត្រ និងដំណាក់កាលនៃគម្រោង
  ],
  line(length: 100%, stroke: 0.6pt + c-sand),
)

#v(2.5mm)

// Lead Analytical Paragraph (Zero-Box)
#set par(leading: 5.8pt, justify: false)
#text(font: font-khmer-body, size: 8.3pt, fill: c-charcoal)[
  ជំពូកទី ២ នេះ គឺជាការចងក្រង និងកត់ត្រាទុកនូវសកម្មភាពប្រតិបត្តិការស្នូល យ៉ាងលម្អិត ដែលបានប្រព្រឹត្តទៅក្នុងដំណាក់កាលទី ១ នៃគម្រោងមន្ទីពិសោធន៍នវានុវត្តន៍កំពង់ធំ ក្រោមការដឹកនាំ និងអនុវត្តដោយ ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP) ក្នុងគោលបំណងកសាង និងពង្រឹងប្រព័ន្ធអេកូឡូស៊ីសហគ្រិនភាពក្នុងខេត្តកំពង់ធំ។
]

#v(3mm)

// Open Metric Strip (Zero-Box, replaces 4 rounded cards)
#block(
  width: 100%,
  stroke: (top: 0.5pt + c-sand.lighten(30%), bottom: 0.5pt + c-sand.lighten(30%)),
  inset: (y: 2mm),
)[
  #grid(
    columns: (1fr, 1fr, 1fr, 1fr),
    gutter: 3mm,
    [
      #text(font: font-khmer-display, size: 13pt, weight: "bold", fill: c-teal)[១០ សកម្មភាព]\
      #v(0.4mm)
      #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[វដ្តប្រតិបត្តិការគម្រោង]
    ],
    [
      #text(font: font-khmer-display, size: 13pt, weight: "bold", fill: c-teal)[១១១ រូប]\
      #v(0.4mm)
      #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[បេក្ខជនដាក់ពាក្យ]
    ],
    [
      #text(font: font-khmer-display, size: 13pt, weight: "bold", fill: c-teal)[២០ សហគ្រាស]\
      #v(0.4mm)
      #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[ជម្រុះចូលរួមពេញលេញ]
    ],
    [
      #text(font: font-khmer-display, size: 13pt, weight: "bold", fill: c-sand-dark)[២០០ នាក់]\
      #v(0.4mm)
      #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[អ្នកចូលរួមពិធីបើក]
    ],
  )
]

#v(3.5mm)

// Inception Launch Section Headline
#text(font: font-khmer-display, size: 10.5pt, weight: "bold", fill: c-teal)[
  ពិធីប្រកាសបើកដំណើរការជាផ្លូវការ (Official Inception Launch)
]
#v(1mm)
#text(font: font-khmer-body, size: 7.8pt, fill: c-charcoal)[
  ពិធីប្រកាសបើកដំណើរការជាផ្លូវការត្រូវបានរៀបចំឡើងនៅថ្ងៃទី ១១ ខែតុលា ឆ្នាំ ២០២៥ នៅវិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ ដោយមានអ្នកចូលរួមប្រមាណ ២០០ នាក់។
]

#v(2.5mm)

// Clean Framed Documentary Photograph
#block(
  width: 100%,
  height: 42mm,
  radius: 3pt,
  stroke: 0.5pt + c-line,
  clip: true,
)[
  #image("/assets/photos/04.jpg", width: 100%, height: 100%, fit: "cover")
]
#v(1mm)
#text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[
  រូបភាពឯកសារ៖ បរិយាកាសនៃពិធីប្រកាសបើកដំណើរការគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ នៅវិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ
]

#v(2.5mm)

// Two-Column Editorial Details: VIP Delegations Left | Core Objectives Right
#grid(
  columns: (1fr, 1fr),
  gutter: 5mm,
  align: top,
  [
    #block(
      stroke: (left: 2pt + c-teal),
      inset: (left: 3mm, y: 0.5mm),
    )[
      #text(font: font-khmer-display, size: 7.6pt, weight: "bold", fill: c-teal)[វត្តមានភ្ញៀវកិត្តិយសជាន់ខ្ពស់ និងដៃគូអភិវឌ្ឍន៍៖]\
      #v(0.8mm)
      #set par(leading: 4.6pt, justify: false)
      #text(font: font-khmer-body, size: 6.8pt, fill: c-charcoal)[
        ភ្ញៀវកិត្តិយសជាន់ខ្ពស់រួមមាន *ឯកឧត្តម វង្សី វិស្សុត* ឧបនាយករដ្ឋមន្ត្រីប្រចាំការ និងជារដ្ឋមន្ត្រីទទួលបន្ទុកទីស្តីការគណៈរដ្ឋមន្ត្រី, *ឯកឧត្តម នួន ផារ័ត្ន* អភិបាលនៃគណៈអភិបាលខេត្តកំពង់ធំ, *ឯកឧត្តមបណ្ឌិត ឈៀង វណ្ណមុនិណ្ឌ* ប្រតិភូរាជរដ្ឋាភិបាលទទួលបន្ទុកជានាយកប្រតិបត្តិ នៃសហគ្រិនខ្មែរ និង *ឯកឧត្ដម គី សុខគីម* នាយកប្រតិបត្ដិ នៃមូលនិធិអភិវឌ្ឍន៍ជំនាញ ព្រមទាំងថ្នាក់ដឹកនាំមន្ទីរ-អង្គភាពពាក់ព័ន្ធ និងសហគ្រាសទាំង ២០។
      ]
    ]
  ],
  [
    #block(
      stroke: (left: 2pt + c-sand-dark),
      inset: (left: 3mm, y: 0.5mm),
    )[
      #text(font: font-khmer-display, size: 7.6pt, weight: "bold", fill: c-sand-dark)[គោលបំណងចម្បងនៃព្រឹត្តិការណ៍៖]\
      #v(0.8mm)
      #set par(leading: 4.6pt, justify: false)
      #text(font: font-khmer-body, size: 6.8pt, fill: c-charcoal)[
        ដើម្បីប្រកាសបើកដំណើរការកម្មវិធី InnoLab កំពង់ធំ ជាផ្លូវការ និងណែនាំពីបេសកកម្មក្នុងការគាំទ្រពង្រឹងសមត្ថភាព SMEs តាមរយៈនវានុវត្តន៍ ការអភិវឌ្ឍជំនាញ និងការណែនាំ, ស្វាគមន៍សហគ្រាសទាំង ២០, ភ្ជាប់ទំនាក់ទំនងរវាង SMEs ជាមួយក្រសួង-ស្ថាប័នរដ្ឋាភិបាល វិនិយោគិន និងដៃគូសារព័ត៌មាន (Khmer Times, Kiripost, BTV, Fresh News) ព្រមទាំងបង្ហាញពីអគារបរិក្ខារថ្មីរបស់ InnoLab។
      ]
    ]
  ]
)

#v(2.5mm)
#line(length: 100%, stroke: 0.35pt + c-line)
#v(1.5mm)
#grid(
  columns: (auto, 1fr),
  gutter: 3mm,
  align: horizon,
  text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-teal)[ការតាំងពិព័រណ៍ផលិតផល និងការផ្សព្វផ្សាយសារព័ត៌មាន៖],
  text(font: font-khmer-body, size: 6.7pt, fill: c-charcoal)[
    ពិធីបើកដំណើរការទទួលបានការគាំទ្រយ៉ាងពេញទំហឹងពីថ្នាក់ដឹកនាំជាតិ-ក្រោមជាតិ និងមានការចុះផ្សាយដោយ Khmer Times, Kiripost, BTV, Fresh News, CNC Hot News, Cambonomist ព្រមទាំងការតាំងពិព័រណ៍ផលិតផលជាក់ស្តែងរបស់សហគ្រាសទាំង ២០។
  ]
)

#pagebreak()

// ==============================================================================
// ខ្លឹមសារនៃប្រសាសន៍គន្លឹះថ្នាក់ដឹកនាំ — 3 DEDICATED EXECUTIVE QUOTE POSTERS
// Modeled directly on the executive manifesto quote reference (Fast Company / Forbes style)
// ==============================================================================

#let executive-quote-poster(
  headline: [],
  sub-quote: [],
  leader-name: "",
  leader-role: "",
  leader-subrole: "",
  leader-en: "",
  photo-path: "",
  page-num: "២០",
) = {
  page(
    paper: "a4",
    margin: 0mm,
    header: none,
    footer: none,
    fill: rgb("#FAF9F5"),
  )[
    #block(width: 100%, height: 100%, clip: true)[
      // 1. Top-Right Brand Anchor Block (Hangs from top-right edge)
      #place(top + right)[
        #rect(
          width: 42mm,
          height: 48mm,
          fill: c-teal,
          radius: (bottom-left: 10pt),
          inset: (x: 4mm, y: 5mm),
        )[
          #align(center + horizon)[
            #text(font: font-sans, size: 8.5pt, weight: "bold", fill: c-sand-light, tracking: 1.5pt)[INNOLAB]\
            #v(1mm)
            #text(font: font-sans, size: 5.5pt, fill: c-white.transparentize(25%), tracking: 0.8pt)[
              KAMPONG THOM\
              ASIP • SDF • KE
            ]
          ]
        ]
      ]

      // 2. Ghosted Watermark Double Quotation Mark (Artistic Background)
      #place(top + left, dx: 18mm, dy: 45mm)[
        #text(
          font: "Georgia",
          size: 195pt,
          fill: rgb("#E6E4DC").transparentize(20%),
        )[“]
      ]

      // 3. Right Portrait with Soft Seamless Dissolve
      #place(bottom + right)[
        #block(
          width: 112mm,
          height: 245mm,
          clip: true,
        )[
          #place(top + center)[
            #image(photo-path, width: 100%, height: 100%, fit: "cover")
          ]
          // Left Feather Fade into Cream Page Background
          #place(top + left)[
            #rect(
              width: 32mm,
              height: 100%,
              fill: gradient.linear(
                rgb("#FAF9F5"),
                rgb("#FAF9F5").transparentize(100%),
                angle: 0deg,
              ),
            )
          ]
          // Bottom Feather Fade
          #place(bottom + left)[
            #rect(
              width: 100%,
              height: 28mm,
              fill: gradient.linear(
                rgb("#FAF9F5"),
                rgb("#FAF9F5").transparentize(100%),
                angle: 90deg,
              ),
            )
          ]
        ]
      ]

      // 4. Left Quote & Typography Hierarchy
      #place(top + left, dx: 22mm, dy: 58mm)[
        #block(width: 88mm)[
          // Eyebrow / Kicker
          #text(font: font-khmer-display, size: 8pt, weight: "bold", fill: c-sand-dark, tracking: 0.08em)[
            ប្រសាសន៍គន្លឹះថ្នាក់ដឹកនាំ · ពិធីបើកដំណើរការ
          ]
          #v(1.2mm)
          #line(length: 22mm, stroke: 1.5pt + c-sand-dark)
          #v(7mm)

          // Headline Display Quote (Hero Typography)
          #set par(leading: 11pt, justify: false)
          #text(
            font: font-khmer-display,
            size: 24pt,
            weight: "bold",
            fill: c-teal,
          )[
            #headline
          ]

          #v(7mm)

          // Sub-Quote / Core Wisdom
          #set par(leading: 7pt, justify: false)
          #text(
            font: font-khmer-body,
            size: 9.5pt,
            fill: rgb("#2D3748"),
          )[
            #sub-quote
          ]

          #v(7mm)

          // Vertical Accent Line with Leader Name & Title at the Bottom
          #block(
            height: 64mm,
            stroke: (left: 1.8pt + c-teal),
            inset: (left: 5mm),
          )[
            #align(bottom)[
              #text(
                font: font-khmer-display,
                size: 13.5pt,
                weight: "bold",
                fill: c-teal,
              )[
                #leader-name
              ]\
              #v(1mm)
              #text(
                font: font-khmer-body,
                size: 8.5pt,
                fill: c-sand-dark,
              )[
                (#leader-role)
              ]\
              #if leader-subrole != "" [
                #v(0.6mm)
                #text(
                  font: font-khmer-body,
                  size: 7.2pt,
                  fill: c-muted,
                )[
                  #leader-subrole
                ]\
              ]
              #if leader-en != "" [
                #v(0.4mm)
                #text(
                  font: font-sans,
                  size: 6.5pt,
                  fill: c-muted.lighten(15%),
                )[
                  #leader-en
                ]
              ]
            ]
          ]
        ]
      ]

      // 5. Minimal Editorial Page Folio at Bottom Left
      #place(bottom + left, dx: 22mm, dy: -14mm)[
        #grid(
          columns: (auto, auto),
          gutter: 3mm,
          align: horizon,
          text(font: font-khmer-display, size: 9pt, weight: "bold", fill: c-teal)[#page-num],
          text(font: font-sans, size: 6.5pt, fill: c-muted, tracking: 1.2pt)[INNOLAB KAMPONG THOM · LEADERSHIP QUOTE],
        )
      ]
    ]
  ]
}

// ------------------------------------------------------------------------------
// 1. HE VONGSEY VISSOTH
// ------------------------------------------------------------------------------
#executive-quote-poster(
  headline: [
    នវានុវត្តន៍ គឺជាកម្លាំង\
    ចលករដ៏មានឥទ្ធិពល
  ],
  sub-quote: [
    «ក្នុងការជំរុញកំណើនសេដ្ឋកិច្ច ការបង្កើតការងារ និងការកសាងអនាគតដ៏រឹងមាំសម្រាប់កម្ពុជា។ នវានុវត្តន៍គឺផ្អែកលើសសរស្តម្ភធំៗបី រួមមានបច្ចេកវិទ្យា គំរូអាជីវកម្ម និងផ្នត់គំនិតសហគ្រិន។»
  ],
  leader-name: "ឯកឧត្តម វង្សី វិស្សុត",
  leader-role: "ឧបនាយករដ្ឋមន្ត្រីប្រចាំការ",
  leader-subrole: "រដ្ឋមន្ត្រីទទួលបន្ទុកទីស្តីការគណៈរដ្ឋមន្ត្រី",
  leader-en: "Permanent Deputy Prime Minister",
  photo-path: "/assets/photos/ឯកឧត្តម វង្សី វិស្សុត.jpeg",
  page-num: "២០",
)

// ------------------------------------------------------------------------------
// 2. HE NUON PHARATH
// ------------------------------------------------------------------------------
#executive-quote-poster(
  headline: [
    ប្រព័ន្ធអេកូឡូស៊ីគាំទ្រ\
    គឺជាកត្តាចាំបាច់បំផុត
  ],
  sub-quote: [
    «សម្រាប់ភាពជោគជ័យរបស់សហគ្រាសធុនតូច និងមធ្យម និងការលូតលាស់សេដ្ឋកិច្ចមូលដ្ឋាន តាមរយៈការដោះស្រាយបញ្ហាប្រឈមធំៗនៃប្រព័ន្ធអេកូឡូស៊ី ជំនាញបច្ចេកវិទ្យា និងការគ្រប់គ្រង។»
  ],
  leader-name: "ឯកឧត្តម នួន ផារ័ត្ន",
  leader-role: "អភិបាល នៃគណៈអភិបាលខេត្តកំពង់ធំ",
  leader-subrole: "ប្រធានគណៈកម្មាធិការសម្របសម្រួលគម្រោង",
  leader-en: "Governor of Kampong Thom Province",
  photo-path: "/assets/photos/ឯកឧត្តម នួន ផារ័ត្ន.jpg",
  page-num: "២១",
)

// ------------------------------------------------------------------------------
// 3. HE KY SOKKIM
// ------------------------------------------------------------------------------
#executive-quote-poster(
  headline: [
    ការអភិវឌ្ឍជំនាញ គឺជា\
    កាតាលីករនៃនវានុវត្តន៍
  ],
  sub-quote: [
    «និងការស្ថាបនាសមត្ថភាពដែលខ្វះមិនបានសម្រាប់ SMEs ដើម្បីរក្សាភាពប្រកួតប្រជែង សម្របខ្លួនទៅនឹងការផ្លាស់ប្តូរនៃទីផ្សារ លើកកម្ពស់ផលិតភាព និងជំរុញកំណើនប្រកបដោយចីរភាព។»
  ],
  leader-name: "ឯកឧត្ដម គី សុខគីម",
  leader-role: "នាយកប្រតិបត្ដិ SDF",
  leader-subrole: "មូលនិធិអភិវឌ្ឍន៍ជំនាញ (Skills Development Fund)",
  leader-en: "Chief Executive Officer, SDF",
  photo-path: "/assets/photos/ឯកឧត្ដម គី សុខគីម.jpg",
  page-num: "២២",
)


#pagebreak()

#v(1mm)

#grid(
  columns: (auto, 1fr),
  gutter: 3.5mm,
  align: horizon,
  text(font: font-khmer-display, size: 12.5pt, weight: "bold", fill: c-teal)[
    ២.១ ដំណាក់កាលទី ១៖ ដំណើរការជ្រើសរើសសហគ្រាសធុនតូច និងមធ្យម (SMEs)
  ],
  line(length: 100%, stroke: 0.6pt + c-sand),
)

#v(2mm)

#set par(leading: 5.6pt, justify: false)
#text(font: font-khmer-body, size: 8pt, fill: c-charcoal)[
  ដំណើរការជ្រើសរើសសម្រាប់គម្រោង InnoLab ត្រូវបានរៀបចំឡើងយ៉ាងម៉ត់ចត់ជា ៤ ដំណាក់កាលបន្តបន្ទាប់គ្នា ដើម្បីធានាបាននូវការវាយតម្លៃបេក្ខជនដែលជាសហគ្រាសធុនតូច និងមធ្យម (SMEs) ម្នាក់ៗឱ្យបានច្បាស់លាស់ យុត្តិធម៌ និងគ្រប់ជ្រុងជ្រោយ ដោយផ្តោតលើចំណុចខ្លាំងនៃប្រតិបត្តិការ សមត្ថភាពច្នៃប្រឌិត និងកម្រិតនៃការត្រៀមខ្លួនជាក់ស្តែង។
]

#v(2.5mm)

// Enhanced Selection Funnel Strip (Zero-Box, Continuous Pipeline Flow)
#block(
  width: 100%,
  stroke: (top: 0.6pt + c-sand, bottom: 0.6pt + c-sand.lighten(30%)),
  inset: (top: 2.8mm, bottom: 2.8mm),
)[
  #grid(
    columns: (1fr, 1fr, 1fr, 1.1fr),
    gutter: 3.5mm,
    align: top,
    [
      #grid(columns: (auto, 1fr), gutter: 1.8mm, align: horizon,
        block(fill: c-sand-dark, radius: 2pt, inset: (x: 1.8mm, y: 0.6mm))[
          #text(font: font-khmer-display, size: 6.2pt, weight: "bold", fill: c-white)[ដំណាក់កាល ១]
        ],
        line(length: 100%, stroke: 0.5pt + c-sand.lighten(20%))
      )
      #v(1.8mm)
      #text(font: font-khmer-display, size: 15pt, weight: "bold", fill: c-teal)[១១១]
      #h(1.2mm)
      #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-sand-dark)[ពាក្យសុំ]\
      #v(0.6mm)
      #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-charcoal)[ការដាក់ពាក្យអនឡាញ]\
      #v(0.3mm)
      #text(font: font-khmer-body, size: 6.5pt, fill: c-charcoal.transparentize(25%))[យុទ្ធនាការផ្សព្វផ្សាយសាធារណៈ]
    ],
    [
      #grid(columns: (auto, 1fr), gutter: 1.8mm, align: horizon,
        block(fill: c-sand-dark, radius: 2pt, inset: (x: 1.8mm, y: 0.6mm))[
          #text(font: font-khmer-display, size: 6.2pt, weight: "bold", fill: c-white)[ដំណាក់កាល ២]
        ],
        line(length: 100%, stroke: 0.5pt + c-sand.lighten(20%))
      )
      #v(1.8mm)
      #text(font: font-khmer-display, size: 15pt, weight: "bold", fill: c-teal)[៥០]
      #h(1.2mm)
      #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-sand-dark)[សហគ្រាស]\
      #v(0.6mm)
      #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-charcoal)[ការពិនិត្យ & វាយតម្លៃបឋម]\
      #v(0.3mm)
      #text(font: font-khmer-body, size: 6.5pt, fill: c-charcoal.transparentize(25%))[ផ្ទៀងផ្ទាត់ឯកសារ និងលក្ខណៈ]
    ],
    [
      #grid(columns: (auto, 1fr), gutter: 1.8mm, align: horizon,
        block(fill: c-sand-dark, radius: 2pt, inset: (x: 1.8mm, y: 0.6mm))[
          #text(font: font-khmer-display, size: 6.2pt, weight: "bold", fill: c-white)[ដំណាក់កាល ៣]
        ],
        line(length: 100%, stroke: 0.5pt + c-sand.lighten(20%))
      )
      #v(1.8mm)
      #text(font: font-khmer-display, size: 15pt, weight: "bold", fill: c-teal)[២៥]
      #h(1.2mm)
      #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-sand-dark)[សហគ្រាស]\
      #v(0.6mm)
      #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-charcoal)[ការសម្ភាសន៍ផ្ទាល់]\
      #v(0.3mm)
      #text(font: font-khmer-body, size: 6.5pt, fill: c-charcoal.transparentize(25%))[វាយតម្លៃសមត្ថភាពប្រតិបត្តិ]
    ],
    [
      #grid(columns: (auto, 1fr), gutter: 1.8mm, align: horizon,
        block(fill: c-teal, radius: 2pt, inset: (x: 1.8mm, y: 0.6mm))[
          #text(font: font-khmer-display, size: 6.2pt, weight: "bold", fill: c-white)[ដំណាក់កាល ៤]
        ],
        line(length: 100%, stroke: 0.8pt + c-teal)
      )
      #v(1.8mm)
      #text(font: font-khmer-display, size: 15pt, weight: "bold", fill: c-teal)[២០]
      #h(1.2mm)
      #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-sand-dark)[សហគ្រាស]\
      #v(0.6mm)
      #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-teal)[សហគ្រាសជម្រុះចុងក្រោយ]\
      #v(0.3mm)
      #text(font: font-khmer-body, size: 6.5pt, fill: c-charcoal.transparentize(25%))[ចុះជួបផ្ទាល់ & ចូលរួមពេញលេញ]
    ],
  )
]

#v(3.5mm)

// Asymmetrical Photo Essay & Timeline Narrative (Zero-Box Editorial Layout)
#grid(
  columns: (88mm, 1fr),
  gutter: 5.5mm,
  align: top,
  [
    #block(
      width: 100%,
      height: 48mm,
      stroke: 0.5pt + c-line,
      radius: 2.5pt,
      clip: true,
    )[
      #image("/assets/photos/08.jpg", width: 100%, height: 100%, fit: "cover")
    ]
    #v(1mm)
    #text(font: font-khmer-body, size: 6.5pt, fill: c-muted)[
      រូបភាពឯកសារ៖ សកម្មភាពផ្សព្វផ្សាយ និងការរៀបចំយុទ្ធនាការទទួលពាក្យសុំទូទាំងខេត្ត
    ]

    #v(2.5mm)

    #block(
      stroke: (left: 1.8pt + c-teal),
      inset: (left: 2.5mm, y: 0.5mm),
    )[
      #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-teal)[
        ១. ការជ្រើសរើសតាមអនឡាញជាសាធារណៈ (១ កក្កដា – ១៥ សីហា ២០២៥)
      ]
      #v(0.8mm)
      #set par(leading: 4.4pt, justify: false)
      #text(font: font-khmer-body, size: 6.6pt, fill: c-charcoal)[
        ការផ្សព្វផ្សាយយ៉ាងទូលំទូលាយតាមបណ្តាញសង្គមរបស់ ASIP, SDF និង KE រួមមាន ហ្វេសប៊ុក និងតេឡេក្រាម ទទួលបានពាក្យសុំសរុប ១១១ ដែលត្រូវបានបញ្ជូនបន្តទៅវគ្គពិនិត្យបឋម។
      ]
    ]

    #v(2mm)

    #block(
      stroke: (left: 1.8pt + c-sand-dark),
      inset: (left: 2.5mm, y: 0.5mm),
    )[
      #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-sand-dark)[
        ២. ការពិនិត្យ និងវាយតម្លៃបឋម (១៥ – ១៧ សីហា ២០២៥)
      ]
      #v(0.8mm)
      #set par(leading: 4.4pt, justify: false)
      #text(font: font-khmer-body, size: 6.6pt, fill: c-charcoal)[
        ពិនិត្យឯកសារបេក្ខជន និងប្រកាសលទ្ធផលជ្រើសរើសបេក្ខជន ៥០ SMEs សម្រាប់ឈានទៅវគ្គសម្ភាសន៍បន្តបន្ទាប់។
      ]
    ]
  ],
  [
    #block(
      width: 100%,
      height: 48mm,
      stroke: 0.5pt + c-line,
      radius: 2.5pt,
      clip: true,
    )[
      #image("/assets/photos/07.jpg", width: 100%, height: 100%, fit: "cover")
    ]
    #v(1mm)
    #text(font: font-khmer-body, size: 6.5pt, fill: c-muted)[
      រូបភាពឯកសារ៖ ដំណើរការចុះជួបផ្ទាល់ និងការសម្ភាសន៍វាយតម្លៃសមត្ថភាពជាក់ស្តែង
    ]

    #v(2.5mm)

    #block(
      stroke: (left: 1.8pt + c-teal),
      inset: (left: 2.5mm, y: 0.5mm),
    )[
      #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-teal)[
        ៣. ការសម្ភាស (Interviews - ២៣ សីហា ២០២៥)
      ]
      #v(0.8mm)
      #set par(leading: 4.4pt, justify: false)
      #text(font: font-khmer-body, size: 6.6pt, fill: c-charcoal)[
        សម្ភាសន៍ផ្ទាល់ដើម្បីវាយតម្លៃ SMEs ទាំង ៥០ ស្វែងយល់ពីសមត្ថភាពប្រតិបត្តិការ និងការត្រៀមខ្លួន ដោយជ្រើសរើសបាន ២៥ SMEs សម្រាប់វគ្គចុះជួបផ្ទាល់។
      ]
    ]

    #v(2mm)

    #block(
      stroke: (left: 1.8pt + c-sand-dark),
      inset: (left: 2.5mm, y: 0.5mm),
    )[
      #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-sand-dark)[
        ៤. ការចុះជួបផ្ទាល់បឋម (Field Visits - ២ – ៦ កញ្ញា ២០២៥)
      ]
      #v(0.8mm)
      #set par(leading: 4.4pt, justify: false)
      #text(font: font-khmer-body, size: 6.6pt, fill: c-charcoal)[
        ផ្ទៀងផ្ទាត់ប្រតិបត្តិការជាក់ស្តែងនៅនឹងកន្លែងរបស់ SMEs ទាំង ២៥ លើកម្រងសំណួរ ៥ ផ្នែក និងសម្រេចជ្រើសរើសក្រុមសហគ្រាសចុងក្រោយទាំង ២០។
      ]
    ]
  ]
)

#pagebreak()

#activity-banner("២.២", "ដំណាក់កាលទី ២៖ សកម្មភាពចុះផ្សព្វផ្សាយផ្ទាល់")

// Lead text: Event Date & Context (Zero-Box Editorial Lead)
#set par(leading: 5.6pt, justify: false)
#text(font: font-khmer-body, size: 8.2pt, fill: c-charcoal)[
  សកម្មភាពចុះផ្សព្វផ្សាយផ្ទាល់ត្រូវបានរៀបចំឡើងនៅថ្ងៃទី ២៥ ខែកក្កដា ឆ្នាំ ២០២៥ នៅវិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ (TVET Kampong Thom) ក្នុងអំឡុងពេលនៃការបើកទទួលពាក្យសុំជ្រើសរើស។
]

#v(1mm)

// Bibliographic Folio Strip (Zero-Box, replaces 3 dashboard pill cards)
#metadata-strip((
  (label: "កាលបរិច្ឆេទយុទ្ធនាការ", value: "២៥ កក្កដា ២០២៥"),
  (label: "វិទ្យាស្ថានពហុបច្ចេកទេស", value: "TVET Kampong Thom"),
  (label: "ការផ្សព្វផ្សាយផ្ទាល់", value: "SMEs Outreach"),
))

#v(1.5mm)

// Documentary Photography
#block(
  width: 100%,
  height: 64mm,
  radius: 2pt,
  stroke: 0.4pt + c-line,
  clip: true,
)[
  #image("/assets/training/training1/kimhak_33.jpg", width: 100%, height: 100%, fit: "cover")
]
#v(1mm)
#align(center)[
  #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[
    រូបភាព៖ បរិយាកាសនៃសិក្ខាសាលាចុះផ្សព្វផ្សាយព័ត៌មានគម្រោង InnoLab Kampong Thom ដល់សហគ្រិននៅវិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ
  ]
]

#v(3mm)

// Strategic Objectives & Dignitaries — Clean 2-Column Editorial Grid (Zero-Box)
#grid(
  columns: (1.25fr, 1fr),
  gutter: 6mm,
  align: top,
  
  // Left: Objectives (Verbatim text, zero web icons, zero card borders)
  [
    #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-teal)[យុទ្ធសាស្ត្រ និងគោលបំណងនៃការចុះផ្សព្វផ្សាយផ្ទាល់]
    #v(0.8mm)
    #line(length: 100%, stroke: 0.5pt + c-sand.lighten(30%))
    #v(1.5mm)
    #set par(leading: 5.4pt, justify: false)
    #text(font: font-khmer-body, size: 7.5pt, fill: c-charcoal)[
      នេះជាសកម្មភាពផ្សព្វផ្សាយបន្ថែមដែលជាផ្នែកមួយនៃយុទ្ធសាស្ត្រចូលរួមរបស់ភាគីពាក់ព័ន្ធក្នុងគម្រោង ក្នុងគោលបំណងពង្រីកការយល់ដឹងអំពីគម្រោង InnoLab ឱ្យកាន់តែទូលំទូលាយ បង្ហាញពីអត្ថប្រយោជន៍ និងតម្លៃនៃគម្រោង ឱ្យអ្នកចូលរួមយល់ដឹងកាន់តែច្បាស់អំពីភាពពាក់ព័ន្ធរបស់គម្រោងទៅនឹងការអភិវឌ្ឍ SMEs, ដើម្បីជំរុញ និងលើកទឹកចិត្តឱ្យមានការចុះឈ្មោះកាន់តែច្រើនពី SMEs ។
    ]
  ],
  
  // Right: Dignitaries (Verbatim text, delicate architectural accent rule)
  [
    #block(
      stroke: (left: 2pt + c-sand-dark),
      inset: (left: 3.5mm, y: 0.5mm),
    )[
      #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand-dark)[វត្តមានភ្ញៀវកិត្តិយសពិសេសចូលរួមក្នុងកម្មវិធី]
      #v(1.2mm)
      #set par(leading: 5.2pt, justify: false)
      #text(font: font-khmer-body, size: 7.3pt, fill: c-charcoal)[
        ភ្ញៀវកិត្តិយសពិសេសរួមមាន៖\
        • *លោក ឯក ហៀង* — នាយកវិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ (TVET Kampong Thom)\
        • *Mr. Chorden* — មកពីស្ថាប័ន 3CorsEco\
        • *លោកស្រី ថេង សុខលាភ* — តំណាងស្ថាប័នដៃគូគម្រោង
      ]
    ]
  ]
)

#pagebreak()

#activity-banner("២.៣", "ដំណាក់កាលទី ៣៖ វគ្គបណ្តុះបណ្តាលសមត្ថភាពស្នូល (Core Capacity Building Workshops)")
#v(1.8mm)

#set par(leading: 6.2pt, justify: true)
#text(font: font-khmer-body, size: 8.5pt, fill: c-charcoal)[
  ដំណាក់កាលទី ៣ នៃគម្រោង InnoLab Kampong Thom ផ្តោតលើការស្ថាបនាសមត្ថភាពស៊ីជម្រៅដល់សហគ្រាសធុនតូច និងមធ្យម (SMEs) ទាំង ២០ តាមរយៈវគ្គបណ្តុះបណ្តាលដោយផ្ទាល់ចំនួនបីដង ដែលគ្របដណ្តប់លើជំនាញស្នូលសម្រាប់អាជីវកម្មក្នុងយុគសម័យឌីជីថល។ វគ្គទាំងនេះត្រូវបានរៀបចំឡើងនៅវិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ ដោយរួមបញ្ចូលគ្នារវាងទ្រឹស្តី និងការអនុវត្តជាក់ស្តែងលើគំរូអាជីវកម្មពិតៗ។
]
#v(3mm)

#block(
  width: 100%,
  height: 92mm,
  radius: 3pt,
  clip: true,
)[
  #image("../assets/training/training1/kimhak_81.jpg", width: 100%, height: 100%, fit: "cover")
]
#v(1.2mm)
#align(center)[
  #text(font: font-khmer-body, size: 7.2pt, fill: c-muted)[រូបភាព៖ សិក្ខាកាមសហគ្រាសទាំង ២០ ចូលរួមយ៉ាងសកម្មក្នុងវគ្គបណ្តុះបណ្តាលសមត្ថភាពស្នូល នៅវិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ]
]
#v(3.5mm)

// 3 Workshops Triptych Columns (Zero-Box Architectural Layout)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 6mm,
  
  // Workshop 1
  [
    #grid(
      columns: (auto, 1fr),
      gutter: 2mm,
      align: horizon,
      text(font: font-khmer-display, size: 10pt, weight: "bold", fill: c-sand-dark)[០១],
      line(length: 100%, stroke: 1.2pt + c-sand)
    )
    #v(1mm)
    #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand-dark)[ការរចនាគំនិត]
    #v(0.3mm)
    #text(font: font-sans, size: 6.2pt, fill: c-muted)[Design Thinking]
    #v(1.2mm)
    #set par(leading: 4.8pt, justify: false)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
      វិធីសាស្ត្រស្វែងយល់តម្រូវការអ្នកប្រើប្រាស់ និងការវិភាគ SWOT។\
      • *កាលបរិច្ឆេទ៖* ១១ តុលា ២០២៥\
      • *គ្រូបង្គោល៖* លោក ឈត ឆរ៉ាវុធ
    ]
  ],
  
  // Workshop 2
  [
    #grid(
      columns: (auto, 1fr),
      gutter: 2mm,
      align: horizon,
      text(font: font-khmer-display, size: 10pt, weight: "bold", fill: c-teal)[០២],
      line(length: 100%, stroke: 1.2pt + c-teal)
    )
    #v(1mm)
    #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-teal)[តម្រូវការអតិថិជន]
    #v(0.3mm)
    #text(font: font-sans, size: 6.2pt, fill: c-muted)[Customer Journeys]
    #v(1.2mm)
    #set par(leading: 4.8pt, justify: false)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
      ការធ្វើផែនទីដំណើរអតិថិជន និងលំហាត់បេសកកម្មសម្ងាត់នៅផ្សារថ្មី។\
      • *កាលបរិច្ឆេទ៖* ២៦ តុលា ២០២៥\
      • *គ្រូបង្គោល៖* កញ្ញា គឹម កុសុម៉ា
    ]
  ],
  
  // Workshop 3
  [
    #grid(
      columns: (auto, 1fr),
      gutter: 2mm,
      align: horizon,
      text(font: font-khmer-display, size: 10pt, weight: "bold", fill: c-sand-dark)[០៣],
      line(length: 100%, stroke: 1.2pt + c-sand)
    )
    #v(1mm)
    #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand-dark)[គ្រប់គ្រងគម្រោង]
    #v(0.3mm)
    #text(font: font-sans, size: 6.2pt, fill: c-muted)[Project Management]
    #v(1.2mm)
    #set par(leading: 4.8pt, justify: false)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
      ក្របខ័ណ្ឌគ្រប់គ្រងគម្រោង និងការប្រឹក្សាយោបល់ផ្ទាល់មួយទល់មួយ។\
      • *កាលបរិច្ឆេទ៖* ០៩ វិច្ឆិកា ២០២៥\
      • *គ្រូបង្គោល៖* លោកស្រី ហួង ភានី
    ]
  ],
)

#pagebreak()

#activity-banner("២.៣-១", "១. វគ្គបណ្តុះបណ្តាលលើកទី ១ — ការរចនាគំនិត (Design Thinking)")

#metadata-strip((
  (label: "កាលបរិច្ឆេទ", value: "១១ តុលា ២០២៥"),
  (label: "គ្រូបង្គោល", value: "លោក ឈត ឆរ៉ាវុធ"),
  (label: "អ្នកចូលរួម", value: "២០ សហគ្រាស (១៩ នាក់)"),
))

#v(1.5mm)

#block(
  width: 100%,
  height: 72mm,
  radius: 2pt,
  stroke: 0.4pt + c-line,
  clip: true,
)[
  #image("../assets/training/training1/kimhak_98.jpg", width: 100%, height: 100%, fit: "cover")
]
#v(1mm)
#align(center)[
  #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[រូបភាព៖ សិក្ខាកាមចូលរួមអនុវត្តជាក់ស្តែងជាក្រុមលើការវិភាគ SWOT និងការបង្កើតដំណោះស្រាយទីផ្សារតម្រង់ទិសអតិថិជន]
]

#v(3mm)

#editorial-metric-split(
  "ខ្លឹមសារ និងការអនុវត្តជាក់ស្តែង",
  [អំពីការរចនាគំនិត គឺជាវិធីសាស្ត្រមានរចនាសម្ព័ន្ធក្នុងការស្វែងយល់ពីតម្រូវការអ្នកប្រើប្រាស់ និងបង្កើតដំណោះស្រាយទីផ្សារដែលតម្រង់ទិសអតិថិជនជាមជ្ឈមណ្ឌល និងត្រូវបានរៀបចំដោយផ្ទាល់នៅថ្ងៃទី ១១ ខែតុលា ឆ្នាំ ២០២៥ ដោយមានគ្រូបង្គោល៖ លោក ឈត ឆរ៉ាវុធ។ សិក្ខាកាមបានចូលរួមក្នុងលំហាត់ជាក្រុម ការវិភាគ SWOT និងកិច្ចការផ្ទាល់ខ្លួនដើម្បីកំណត់ឱកាសច្នៃប្រឌិតនៅក្នុងអាជីវកម្មរបស់ពួកគេ។ នេះគឺជាវគ្គដែលបង្ហាញពីគម្លាតធំជាងគេរវាងការយល់ឃើញផ្ទាល់ខ្លួនទោះជាយ៉ាងណា ក្រោយវគ្គសិក្សា ការវាយតម្លៃការយល់ដឹងដោយខ្លួនឯងលើ Design Thinking បានកើនឡើងយ៉ាងខ្លាំងក្លា។],
  "ការវាយតម្លៃលទ្ធផល និងការពេញចិត្ត",
  "២,៣៧",
  "៣,៨៤",
  bullets: (
    [ការយល់ដឹងកើនឡើង៖ *+១,៤៧ ពិន្ទុ* (+៦២%)],
    [ការពេញចិត្តសរុប៖ *៣,៥៣ ក្នុងចំណោម ៤ ពិន្ទុ* (៨៨.២% ពេញចិត្តខ្លាំង)],
    [បង្ហាញពីការយល់ឃើញ និងការអនុវត្តប្រកបដោយប្រសិទ្ធភាព],
  ),
)

#pagebreak()

#activity-banner("២.៣-២", "២. វគ្គបណ្តុះបណ្តាលលើកទី ២ — ការកំណត់តម្រូវការអតិថិជន និងដំណើរការនៃការប្រើប្រាស់")

#metadata-strip((
  (label: "កាលបរិច្ឆេទ", value: "២៦ តុលា ២០២៥"),
  (label: "គ្រូបង្គោល", value: "កញ្ញា គឹម កុសុម៉ា"),
  (label: "សកម្មភាព", value: "បេសកកម្មសម្ងាត់នៅផ្សារថ្មី"),
))

#v(1.5mm)

#block(
  width: 100%,
  height: 72mm,
  radius: 2pt,
  stroke: 0.4pt + c-line,
  clip: true,
)[
  #image("../assets/training/training1/HAK_-8.jpg", width: 100%, height: 100%, fit: "cover")
]
#v(1mm)
#align(center)[
  #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[រូបភាព៖ សិក្ខាកាមចូលរួមលំហាត់ «បេសកកម្មសម្ងាត់» ចុះសង្កេតឥរិយាបថអតិថិជនជាក់ស្តែងនៅផ្សារថ្មីខេត្តកំពង់ធំ]
]

#v(3mm)

#editorial-metric-split(
  "ខ្លឹមសារ និងការចុះអនុវត្តផ្ទាល់",
  [វគ្គនេះផ្តោតលើការជួយ SMEs ឱ្យយល់ស៊ីជម្រៅអំពីអតិថិជនតាមរយៈការធ្វើផែនទីដំណើរអតិថិជន ការសម្គាល់ចំណុចត្រូវការ និងការកែសម្រួលតម្លៃស្នូលនៃផលិតផល និងត្រូវបានរៀបចំឡើងដោយផ្ទាល់នៅថ្ងៃទី ២៦ ខែតុលា ឆ្នាំ ២០២៥ ដោយកញ្ញា គឹម កុសុម៉ា។ សិក្ខាកាមបានធ្វើកិច្ចការក្រុមដែលតម្រូវឱ្យឆ្លុះបញ្ចាំងពីផ្នែកទីផ្សាររបស់ខ្លួន និងការធ្វើលំហាត់ «បេសកកម្មសម្ងាត់» ដោយចុះសង្កេតឥរិយាបថអតិថិជនជាក់ស្តែងនៅផ្សារថ្មីខេត្តកំពង់ធំ។ អ្នកចូលរួមមួយចំនួនមានការលំបាកក្នុងការបែងចែករវាង «អ្វីដែលពួកគេជឿថាអតិថិជនចង់បាន» និង «អ្វីដែលអតិថិជនត្រូវការពិតប្រាកដ» ដោយសារភាពមិនទាន់ស៊ាំនឹងការស្រាវជ្រាវឥរិយាបថដោយផ្ទាល់។],
  "ការវាយតម្លៃលទ្ធផល និងការពេញចិត្ត",
  "២,២៥",
  "៣,៧០",
  bullets: (
    [ការយល់ដឹងកើនឡើង៖ *+១,៤៥ ពិន្ទុ* (+៦៤%)],
    [ការពេញចិត្តសរុបមានមធ្យមភាគ៖ *៣,៥ ក្នុងចំណោម ៤ ពិន្ទុ*],
    [ជួយសហគ្រាសបែងចែកតម្រូវការជាក់ស្តែងរបស់អតិថិជន],
  ),
)

#pagebreak()

#activity-banner("២.៣-៣", "៣. វគ្គបណ្តុះបណ្តាលលើកទី ៣ — ការគ្រប់គ្រងគម្រោងច្នៃប្រឌិត")

#metadata-strip((
  (label: "កាលបរិច្ឆេទ", value: "០៩ វិច្ឆិកា ២០២៥"),
  (label: "គ្រូបង្គោល", value: "លោកស្រី ហួង ភានី"),
  (label: "វិធីសាស្ត្រ", value: "ការប្រឹក្សាយោបល់ ១ ទល់ ១"),
))

#v(1.5mm)

#block(
  width: 100%,
  height: 72mm,
  radius: 2pt,
  stroke: 0.4pt + c-line,
  clip: true,
)[
  #image("../assets/training/training1/HAK_-10.jpg", width: 100%, height: 100%, fit: "cover")
]
#v(1mm)
#align(center)[
  #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[រូបភាព៖ សិក្ខាកាមទទួលការណែនាំ និងប្រឹក្សាយោបល់ផ្ទាល់មួយទល់មួយជាមួយគ្រូបង្គោលលើផែនការគម្រោងនវានុវត្តន៍]
]

#v(3mm)

#editorial-metric-split(
  "ខ្លឹមសារ និងការអនុវត្តជាក់ស្តែង",
  [នេះជាវគ្គបំពាក់បំប៉នដល់ SMEs នូវក្របខ័ណ្ឌគ្រប់គ្រងគម្រោងស្នូល ដើម្បីបំប្លែងគំនិតនវានុវត្តន៍ឱ្យទៅជាសកម្មភាពជាក់ស្តែងប្រកបដោយប្រសិទ្ធភាព និងភាពប្រាកដនិយម។ វគ្គបណ្តុះបណ្តាលនេះធ្វើឡើងនៅថ្ងៃទី ៩ ខែវិច្ឆិកា ឆ្នាំ ២០២៥ ដោយ លោកស្រី ហួង ភានី។ សិក្ខាកាមទទួលបានការប្រឹក្សាយោបល់ផ្ទាល់មួយទល់មួយជាមួយគ្រូបង្គោល ដើម្បីកែសម្រួលផែនការ កាលវិភាគពេលវេលា និងការបែងចែកធនធានសម្រាប់គម្រោងនវានុវត្តន៍របស់ពួកគេ។ នៅចុងបញ្ចប់នៃវគ្គនេះ SMEs ជាច្រើនបានប្រែក្លាយគំនិតអរូបីឱ្យទៅជាផែនការគម្រោងដែលអាចអនុវត្តបាន ជាមួយនឹងជំហានដែលបានកំណត់ច្បាស់លាស់។],
  "ការវាយតម្លៃលទ្ធផល (Pre vs Post)",
  "២,៥៣",
  "៣,៨៨",
  bullets: (
    [ការយល់ដឹងកើនឡើង៖ *+១,៣៥ ពិន្ទុ* (+៥៣%)],
    [ការស្ទង់មតិបានបង្ហាញពីការកើនឡើងនៃកម្រិតការយល់ដឹងលើការគ្រប់គ្រងគម្រោងពីមធ្យមភាគ ២,៥៣ ទៅ ៣,៨៨ ក្នុងចំណោម ៤ ពិន្ទុ],
    [បំប្លែងគំនិតអរូបីទៅជាផែនការសកម្មភាពជាក់ស្តែង],
  ),
)

#pagebreak()

#activity-banner("២.៤", "ដំណាក់កាលទី ៤៖ ដំណើរទស្សនកិច្ច InnoTour (Siem Reap Study Tour)")
#v(1.8mm)

#set par(leading: 5.8pt, justify: true)
#text(font: font-khmer-body, size: 8.2pt, fill: c-charcoal)[
  InnoTour គឺជាដំណើរទស្សនកិច្ចសិក្សា និងដកពិសោធន៍ជាក់ស្តែងនៅនឹងកន្លែងរយៈពេលពីរថ្ងៃដែលត្រូវបានរៀបចំឡើងនៅក្នុងខេត្តសៀមរាប នៅថ្ងៃទី ១៣ និង ១៤ ខែធ្នូ ឆ្នាំ ២០២៥ ដែលបានចាត់ទុកថាជាសកម្មភាពស្របតាមយុទ្ធសាស្ត្រចតុកោណ ដំណាក់កាលទី ៤ របស់រាជរដ្ឋាភិបាលកម្ពុជា, គោលនយោបាយអភិវឌ្ឍន៍ SMEs និងផែនការយុទ្ធសាស្ត្រអភិវឌ្ឍន៍ជាតិ។ វាត្រូវបានរចនាឡើងជាទស្សនកិច្ចសិក្សាដែលមានរចនាសម្ព័ន្ធតម្រង់លើការរៀនសូត្រ ដោយភ្ជាប់ទំនាក់ទំនងរវាង SMEs ដែលបានចូលរួម ជាមួយសហគ្រាសជោគជ័យនានា ក្នុងវិស័យវប្បធម៌ សិប្បកម្ម ការផលិតអាហារ និងទេសចរណ៍ ដើម្បីឱ្យពួកគេអាចមើលឃើញពីការអនុវត្តល្អៗ និងគំរូអាជីវកម្មច្នៃប្រឌិតដោយផ្ទាល់ភ្នែក។
]
#v(2.5mm)

#block(
  width: 100%,
  height: 68mm,
  radius: 3pt,
  clip: true,
)[
  #image("../assets/training/training4/DSCF0230.jpg", width: 100%, height: 100%, fit: "cover")
]
#v(1.2mm)
#align(center)[
  #text(font: font-khmer-body, size: 7.2pt, fill: c-muted)[រូបភាព៖ សិក្ខាកាមចូលរួមដំណើរទស្សនកិច្ចសិក្សា InnoTour និងការផ្លាស់ប្តូរបទពិសោធន៍នៅខេត្តសៀមរាប]
]
#v(3mm)

#grid(
  columns: (1fr, 1fr),
  gutter: 6mm,
  align: top,
  [
    #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-teal)[គោលបំណង និងកម្មវិធី]
    #v(0.8mm)
    #line(length: 100%, stroke: 0.5pt + c-sand.lighten(30%))
    #v(1.5mm)
    #set par(leading: 5.4pt, justify: false)
    #text(font: font-khmer-body, size: 7.4pt, fill: c-charcoal)[
      គោលបំណងដែលបានចែងគឺដើម្បីកសាងយន្តការផ្ទៃក្នុងដែលគាំទ្រដល់លំហូរជាបន្តបន្ទាប់នៃគំនិតច្នៃប្រឌិត, ជំរុញការសិក្សាតាមរយៈការប្រឈមផ្ទាល់នឹងគំរូអាជីវកម្មដែលជោគជ័យ, ជួយអ្នកចូលរួមក្នុងការយកគំនិតទាំងនោះទៅអនុវត្តក្នុងការសាកល្បងនវានុវត្តន៍ដែលគាំទ្រដោយគំរូជំនួយឥតសំណង (In-kind Grant) និងដើម្បីលើកកម្ពស់កិច្ចសហការរវាង SMEs, អ្នកសម្របសម្រួលនវានុវត្តន៍ និងប្រព័ន្ធអេកូឡូស៊ីក្នុងតំបន់។ កម្មវិធីនេះបានរួមបញ្ចូលគ្នានូវការចុះទស្សនកិច្ចតាមទីតាំង ការពិភាក្សាដេញដោល ករណីធ្វើត្រាប់តាមអាជីវកម្ម (Business Simulations) និងការប្រកួតប្រជែងការច្នៃប្រឌិត។
    ]
  ],
  [
    #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand-dark)[សកម្មភាពថ្ងៃទី ១ & កិច្ចពិភាក្សាដេញដោល]
    #v(0.8mm)
    #line(length: 100%, stroke: 0.5pt + c-sand.lighten(30%))
    #v(1.5mm)
    #set par(leading: 5.4pt, justify: false)
    #text(font: font-khmer-body, size: 7.4pt, fill: c-charcoal)[
      សកម្មភាពថ្ងៃទី ១៖ ទស្សកិច្ច និងការយល់ដឹងពីនវានុត្តន៍បែបវប្បធម៌ នៅប្រាសាទបាគង ព្រមទាំងកិច្ចពិភាក្សាដេញដោលទីមួយមានការចូលរួមពី លោក គួច សេងថៃ (Anon Cambodia) និងលោកស្រី ប៉ាន់ សុផានី (Cultu Craft) លើនវានុវត្តន៍សិប្បកម្ម។ កិច្ចពិភាក្សាទីពីរមាន លោក ពិន ពណ្ណរាយ (គ្រួសារលតឆា), លោកស្រី សោម ចំណាប់ (វីស៊ី សាច់ក្រកបាត់ដំបង) និងលោក ភត់ សុផាន់បូរី (ពេជ្រចិន្តា ហ្វ្រ៊ូត ប្រូដាក់សិន) លើនវានុវត្តន៍ម្ហូបអាហារ។ បេក្ខជនទាំង ២០ នាក់បានចូលរួមយ៉ាងពេញលេញ និងធ្វើបេសកកម្មប្រកួតប្រជែងនៅផ្សារអង្គរ។ ការផ្តល់ពិន្ទុភាគច្រើនប្រមូលផ្តុំនៅកម្រិត ៣ និង ៤។
    ]
  ],
)

#pagebreak()

#activity-banner("២.៤-ខ", "សកម្មភាពថ្ងៃទី ២៖ គំរូសហគ្រាសសង្គម និងការធ្វើត្រាប់តាមអាជីវកម្ម")
#v(1.5mm)

#set par(leading: 5.6pt, justify: false)
#text(font: font-khmer-body, size: 8.2pt, fill: c-charcoal)[
  សកម្មភាពថ្ងៃទី ២៖ បានប្រព្រឹត្តនៅមជ្ឈមណ្ឌល សេនទ័រ ដង្គរ (Senteur d'Angkor) និងភោជនីយដ្ឋាន ឡាហ្គូន (Lagoon Restaurant) ដោយមានការពង្រឹងការទទួលខុសត្រូវសង្គម (Social Responsibility) និងចូលរួមសហគមន៍ក្នុងចំណោម SMEs, បង្ហាញអ្នកចូលរួមឱ្យឃើញពីប្រតិបត្តិការអាជីវកម្មប្រកបដោយចីរភាព និងការច្នៃប្រឌិត, ហើយក៏មានពេលវេលាមានកម្រិតក្នុងការស្វែងយល់ពីលទ្ធផលនៃករណីធ្វើត្រាប់តាមអាជីវកម្មឱ្យបានស៊ីជម្រៅ។ ទោះជាយ៉ាងណា លទ្ធផលទទួលបានរួមមាន ផ្នត់គំនិតនវានុវត្តន៍ និងការគិតជាយុទ្ធសាស្ត្រកាន់តែរឹងមាំក្នុងចំណោមអ្នកចូលរួម។
]
#v(2mm)

#block(
  width: 100%,
  height: 72mm,
  radius: 2pt,
  stroke: 0.4pt + c-line,
  clip: true,
)[
  #image("../assets/training/training4/DSCF0436.jpg", width: 100%, height: 100%, fit: "cover")
]
#v(1mm)
#align(center)[
  #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[រូបភាព៖ សិក្ខាកាមសិក្សាពីខ្សែច្រវាក់កែច្នៃប្រកបដោយនិរន្តរភាព និងទំនួលខុសត្រូវសង្គមនៅ Senteur d'Angkor និង Lagoon Restaurant]
]
#v(3mm)

#grid(
  columns: (1fr, 1.25fr),
  gutter: 6mm,
  align: top,
  [
    #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand-dark)[ករណីធ្វើត្រាប់តាមអាជីវកម្ម]
    #v(0.8mm)
    #line(length: 100%, stroke: 0.5pt + c-sand.lighten(30%))
    #v(2mm)
    #grid(
      columns: (1fr, 1fr),
      gutter: 3mm,
      align: center,
      [
        #text(font: font-sans, size: 14pt, weight: "bold", fill: c-teal)[៦០–៦៥%]\
        #v(0.3mm)
        #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[កម្រិត ៣ (ល្អ)]
      ],
      [
        #text(font: font-sans, size: 14pt, weight: "bold", fill: c-sand-dark)[៣០–៣៥%]\
        #v(0.3mm)
        #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[កម្រិត ៤ (ល្អឥតខ្ចោះ)]
      ],
    )
    #v(1.8mm)
    #line(length: 100%, stroke: 0.35pt + c-line)
    #v(1.5mm)
    #set par(leading: 5pt, justify: false)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
      • ចន្លោះពីប្រហែល ៥ ដល់ ១០ ភាគរយបានវាយតម្លៃនៅកម្រិត ២\
      • បង្ហាញថាអ្នកចូលរួមភាគច្រើនបានសង្កេត និងយល់ដឹងពីលំហាត់បានយ៉ាងល្អ ទោះបីជាបទពិសោធន៍លើកដំបូង
    ]
  ],
  [
    #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-teal)[ការពេញចិត្តជារួមថ្ងៃទី ២ & ការឆ្លុះបញ្ចាំង]
    #v(0.8mm)
    #line(length: 100%, stroke: 0.5pt + c-sand.lighten(30%))
    #v(1.8mm)
    #set par(leading: 5.4pt, justify: false)
    #text(font: font-khmer-body, size: 7.4pt, fill: c-charcoal)[
      ការពេញចិត្តជារួមចំពោះថ្ងៃទី ២ បានប្រមូលផ្តុំម្តងទៀតនៅកម្រិត ៣ និង ៤ ដែលគ្របដណ្តប់ចន្លោះពីប្រហែល ២៦ ដល់ ៦៨ ភាគរយនៃចម្លើយ (ផ្អែកទៅតាមសំណួរជាក់លាក់នីមួយៗ) ដោយមានត្រឹមតែប្រហែល ៥ ភាគរយប៉ុណ្ណោះដែលផ្តល់ពិន្ទុលើទិដ្ឋភាពណាមួយនៅកម្រិត ២។ សិក្ខាកាមបានបង្ហាញពីការយល់ដឹងកាន់តែច្បាស់អំពីប្រតិបត្តិការអាជីវកម្មជាក់ស្តែង និងការកសាងបណ្តាញទំនាក់ទំនង។
    ]
  ],
)

#pagebreak()

// ============================================================
// ២.៥ ដំណាក់កាលទី ៥៖ សកម្មភាពផលិតវីដេអូឯកសារ (DOCUMENTARY VIDEO PRODUCTION)
// ============================================================

#activity-banner("២.៥", "ដំណាក់កាលទី ៥៖ សកម្មភាពផលិតវីដេអូឯកសារ")
#v(1.5mm)

#metadata-strip((
  (label: "កាលបរិច្ឆេទ", value: "ធ្នូ ២០២៥ – មករា ២០២៦"),
  (label: "ទីតាំង", value: "ខេត្តកំពង់ធំ"),
  (label: "គោលដៅ", value: "សហគ្រាសទាំង ២០"),
))

#v(2mm)

#set par(leading: 5pt, justify: false)
#text(font: font-khmer-body, size: 7.5pt, fill: c-charcoal)[
  វីដេអូឯកសារស្តីពីសកម្មភាពបន្ថែមដើម្បីបង្កើតតម្លៃ ដែលឆ្លុះបញ្ចាំងពីរឿងរ៉ាវ ជោគជ័យ និងឬសគល់ ក៏ដូចជាដំណើរការនវានុវត្តន៍របស់ SMEs ដែលបានចូលរួម ដើម្បីកត់ត្រាទុក និងបោះពុម្ពផ្សាយមាតិកាទាំងនោះនៅលើបណ្តាញផ្សព្វផ្សាយសង្គមរបស់ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP) និងបណ្តាញដៃគូសារព័ត៌មាន ដើម្បីបំផុសគំនិត និងលើកទឹកចិត្តដល់ SMEs ដទៃទៀតឱ្យចាប់យកនវានុវត្តន៍។
]

#v(2.5mm)

// Hero Camera Viewfinder Photo (Wide)
#block(
  width: 100%,
  height: 64mm,
  radius: 3pt,
  clip: true,
  stroke: 0.5pt + c-line,
)[
  #image("../assets/training/training4/DSCF0230.jpg", width: 100%, height: 100%, fit: "cover")
]

#v(2.5mm)

// Lower Mosaic: 3 Supporting Field Documentary Photos
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 3mm,
  block(width: 100%, height: 50mm, radius: 3pt, clip: true, stroke: 0.5pt + c-line)[
    #image("../assets/photos/07.jpg", width: 100%, height: 100%, fit: "cover")
  ],
  block(width: 100%, height: 50mm, radius: 3pt, clip: true, stroke: 0.5pt + c-line)[
    #image("../assets/photos/10.jpg", width: 100%, height: 100%, fit: "cover")
  ],
  block(width: 100%, height: 50mm, radius: 3pt, clip: true, stroke: 0.5pt + c-line)[
    #image("../assets/training/training4/DSC_8562.jpg", width: 100%, height: 100%, fit: "cover")
  ],
)

#v(1.2mm)
#text(font: font-khmer-body, size: 6.6pt, fill: c-muted)[
  រូបភាពឯកសារ៖ សកម្មភាពផលិតវីដេអូឯកសារលើទីតាំងជាក់ស្តែង និងការសម្ភាសន៍ស្វែងយល់ពីរឿងរ៉ាវជោគជ័យរបស់សហគ្រាសទាំង ២០
]

#pagebreak()
#activity-banner("២.៦", "ដំណាក់កាលទី ៦៖ វគ្គពិសោធន៍នវានុវត្តន៍ ការផ្តល់ការប្រឹក្សា និងការណែនាំ")
#v(1.2mm)

#set par(leading: 5.2pt, justify: true)
#text(font: font-khmer-body, size: 7.8pt, fill: c-charcoal)[
  ការផ្តល់ការប្រឹក្សា និងការណែនាំបានប្រព្រឹត្តទៅជាបន្តបន្ទាប់នៅទូទាំងកម្មវិធី ទាំងតាមប្រព័ន្ធអនឡាញ និងនៅនឹងកន្លែងផ្ទាល់ ដើម្បីគាំទ្រដល់បេក្ខជនទាំង ២០ រូប ពេញមួយវដ្តនៃដំណើរការនវានុវត្តន៍។
]
#v(1.8mm)

#v(2.5mm)

// 3 Phases of Implementation (3 Columns — 100% BOX-FREE Minimalist Editorial)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 6mm,
  
  // Phase 1
  [
    #grid(
      columns: (auto, 1fr),
      gutter: 2mm,
      align: horizon,
      text(font: font-khmer-display, size: 10pt, weight: "bold", fill: c-sand-dark)[០១],
      line(length: 100%, stroke: 1.2pt + c-sand)
    )
    #v(1.2mm)
    #text(font: font-khmer-display, size: 8.2pt, weight: "bold", fill: c-sand-dark)[ដំណាក់កាលសិក្សា]
    #v(0.3mm)
    #text(font: font-sans, size: 6.2pt, fill: c-muted)[Learning Stage]
    #v(1.2mm)
    #set par(leading: 4.8pt, justify: false)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
      SMEs បានរចនា និងដំណើរការការពិសោធន៍ផ្ទាល់ខ្លួន ដោយមានការណែនាំ និងគាំទ្រជាបន្តបន្ទាប់ដើម្បីកែសម្រួលវិធីសាស្ត្រ និងដោះស្រាយបញ្ហា។
    ]
  ],

  // Phase 2
  [
    #grid(
      columns: (auto, 1fr),
      gutter: 2mm,
      align: horizon,
      text(font: font-khmer-display, size: 10pt, weight: "bold", fill: c-teal)[០២],
      line(length: 100%, stroke: 1.2pt + c-teal)
    )
    #v(1.2mm)
    #text(font: font-khmer-display, size: 8.2pt, weight: "bold", fill: c-teal)[ការស្រាវជ្រាវទីផ្សារ]
    #v(0.3mm)
    #text(font: font-sans, size: 6.2pt, fill: c-muted)[Market Research]
    #v(1.2mm)
    #set par(leading: 4.8pt, justify: false)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
      ប្រមូលទិន្នន័យអតិថិជនគោលដៅ អភិវឌ្ឍ Buyer Persona និងបង្កើតព្រមទាំងផ្ទៀងផ្ទាត់គំរូសាកល្បងដំបូង (Prototype) ជាមួយអ្នកប្រើប្រាស់ពិត។
    ]
  ],

  // Phase 3
  [
    #grid(
      columns: (auto, 1fr),
      gutter: 2mm,
      align: horizon,
      text(font: font-khmer-display, size: 10pt, weight: "bold", fill: c-sand-dark)[០៣],
      line(length: 100%, stroke: 1.2pt + c-sand)
    )
    #v(1.2mm)
    #text(font: font-khmer-display, size: 8.2pt, weight: "bold", fill: c-sand-dark)[ត្រៀមធ្វើបទបង្ហាញ]
    #v(0.3mm)
    #text(font: font-sans, size: 6.2pt, fill: c-muted)[Pitching Prep]
    #v(1.2mm)
    #set par(leading: 4.8pt, justify: false)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
      រៀបចំស្លាយបទបង្ហាញដែលមានរចនាសម្ព័ន្ធទាក់ទាញ ការហាត់សម (Mock Pitching) យកមតិ Mentors និងបង្កើនទំនុកចិត្តលើឆាក។
    ]
  ],
)

#v(3.5mm)

// Photo: Mentorship in action
#block(
  width: 100%,
  height: 64mm,
  radius: 2pt,
  clip: true,
  stroke: 0.4pt + c-line,
)[
  #image("../assets/photos/16.jpg", width: 100%, height: 100%, fit: "cover")
]
#v(1mm)
#align(center)[
  #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[
    រូបភាព៖ សកម្មភាពផ្តល់ការប្រឹក្សាផ្ទាល់ One-on-One Mentorship និងការអភិវឌ្ឍផលិតផលគំរូនវានុវត្តន៍ (Prototypes)
  ]
]

#v(3.5mm)

// Challenges & Outcomes — Architectural Vertical Accent Rules (Zero-Box)
#grid(
  columns: (1fr, 1.1fr),
  gutter: 7mm,
  align: top,
  
  // Left: Challenges
  [
    #block(
      stroke: (left: 2pt + c-sand-dark),
      inset: (left: 3.5mm, y: 0.5mm),
    )[
      #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand-dark)[បញ្ហាប្រឈមក្នុងដំណើរការអនុវត្ត]
      #v(1.2mm)
      #set par(leading: 4.8pt, justify: false)
      #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
        ក្នុងអំឡុងពេលអនុវត្តកម្មវិធីនេះ សហគ្រាសធុនតូច និងមធ្យម (SMEs) បានប្រឈមមុខនឹងការលំបាកមួយចំនួន ដូចជាការខ្វះខាតសមត្ថភាពក្នុងការប្រមូល និងវិភាគទិន្នន័យអតិថិជនឱ្យបានស៊ីជម្រៅ ព្រមទាំងភាពស្មុគស្មាញក្នុងការបំប្លែងគំនិតច្នៃប្រឌិតឱ្យទៅជាគំរូសាកល្បងជាក់ស្តែង (Prototype)។ លើសពីនេះ ពួកគាត់ក៏ជួបការលំបាកក្នុងការរក្សាតុល្យភាពរវាងការចូលរួមក្នុងកម្មវិធី និងការគ្រប់គ្រងប្រតិបត្តិការអាជីវកម្មប្រចាំថ្ងៃ ខណៈដែលល្បឿននៃការរៀនសូត្រមានភាពខុសៗគ្នា។ មិនតែប៉ុណ្ណោះ ការឡើងបង្ហាញគំនិតអាជីវកម្ម (Pitching) ក៏ជាឧបសគ្គមួយក្នុងដំណាក់កាលដំបូងផងដែរ ដោយសារកង្វះខាតទំនុកចិត្ត និងរចនាសម្ព័ន្ធ។
      ]
    ]
  ],

  // Right: Outcomes
  [
    #block(
      stroke: (left: 2pt + c-teal),
      inset: (left: 3.5mm, y: 0.5mm),
    )[
      #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-teal)[លទ្ធផលជាវិជ្ជមាន និងការផ្លាស់ប្តូរ]
      #v(1.2mm)
      #set par(leading: 4.8pt, justify: false)
      #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
        ទោះបីជាយ៉ាងណាក៏ដោយ ជារួមវគ្គបណ្តុះបណ្តាលនេះបានផ្តល់នូវលទ្ធផលជាវិជ្ជមានជាច្រើន ដោយបានជួយពង្រឹងការយល់ដឹងរបស់អ្នកចូលរួមយ៉ាងស៊ីជម្រៅអំពីដំណើរការនវានុវត្តន៍ និងកែលម្អសមត្ថភាពក្នុងការធ្វើការស្រាវជ្រាវទីផ្សារព្រមទាំងការអនុវត្តការយល់ដឹងពីអតិថិជន។ កម្មវិធីនេះក៏បានជួយពង្រឹងគំរូអាជីវកម្ម និងគំរូសាកល្បងរបស់ពួកគេឱ្យកាន់តែមានភាពច្បាស់លាស់ ព្រមទាំងបានបង្កើនទំនុកចិត្ត និងជំនាញក្នុងការធ្វើបទបង្ហាញគំនិតអាជីវកម្មប្រកបដោយភាពទាក់ទាញ និងផ្តល់បទពិសោធន៍ការងារដ៏មានតម្លៃតាមរយៈការដោះស្រាយបញ្ហាជាក់ស្តែង។
      ]
    ]
  ],
)

#pagebreak()

// ==============================================================================
// PAGE 32: SECTION 2.7 - FINAL PITCH DAY INCEPTION & DIGNITARIES
// ==============================================================================
#activity-banner("២.៧", "ដំណាក់កាលទី ៧៖ ថ្ងៃប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ (Final Pitch Day)")

// Event Meta Strip (Zero-Box, replaces 4 dashboard cards)
#metadata-strip((
  (label: "កាលបរិច្ឆេទ", value: "២១ មីនា ២០២៦"),
  (label: "ពេលវេលា", value: "៨:០០ ព្រឹក - ៥:០០ រសៀល"),
  (label: "អ្នកចូលរួមសរុប", value: "១៦៣ នាក់"),
  (label: "ទីតាំងប្រារព្ធពិធី", value: "TVET កំពង់ធំ"),
))

#v(2.5mm)

#set par(leading: 5.6pt, justify: true)
#text(font: font-khmer-body, size: 8pt, fill: c-charcoal)[
  ថ្ងៃប្រកួតត្រូវបានរៀបចំឡើងនៅថ្ងៃទី ២១ ខែមីនា ឆ្នាំ ២០២៦ ចាប់ពីម៉ោង ៨:០០ ព្រឹក ដល់ម៉ោង ៥:០០ រសៀល នៅវិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ ដោយមានអ្នកចូលរួមសរុបចំនួន ១៦៣ នាក់ និងជាការបិទបញ្ចប់គម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍រដូវកាលទី ១។
]

#v(2mm)

// Photo: Opening Ceremony Stage
#block(
  width: 100%,
  height: 70mm,
  radius: 3pt,
  clip: true,
)[
  #image("../assets/training/training4/DSM09506.jpg", width: 100%, height: 100%, fit: "cover")
]
#v(0.8mm)
#align(center)[
  #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[រូបភាព៖ ទិដ្ឋភាពរួមនៃទិវាប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ Final Pitch Day និងការបិទបញ្ចប់គម្រោងរដូវកាលទី ១]
]

#v(2.5mm)

// 2 Columns: High Dignitaries & Judges Panel
#grid(
  columns: (1.2fr, 1fr),
  gutter: 3.5mm,
  rect(
    width: 100%,
    fill: c-paper,
    stroke: 0.5pt + c-sand.transparentize(30%),
    radius: 3pt,
    inset: (x: 3.5mm, y: 3.2mm),
  )[
    #text(font: font-khmer-display, size: 7.8pt, weight: "bold", fill: c-teal)[វត្តមានភ្ញៀវកិត្តិយសជាន់ខ្ពស់]
    #v(1mm)
    #set par(leading: 5pt, justify: true)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
      ព្រឹត្តិការណ៍នេះត្រូវបានចូលរួមដោយតំណាងដ៏ខ្ពង់ខ្ពស់របស់ *ឯកឧត្តម វង្សី វិស្សុត* ឧបនាយករដ្ឋមន្ត្រីប្រចាំការ និងជារដ្ឋមន្ត្រីទទួលបន្ទុកទីស្តីការគណៈរដ្ឋមន្ត្រី រួមជាមួយ *ឯកឧត្ដម គី សុខគីម* នាយកប្រតិបត្ដិនៃមូលនិធិអភិវឌ្ឍន៍ជំនាញ (SDF), *ឯកឧត្តម ហាន កុសល* អភិបាលរងនៃគណៈអភិបាលខេត្តកំពង់ធំ និង *ឯកឧត្តមបណ្ឌិត ឈាង វណ្ណារិទ្ធ* ប្រធានក្រុមប្រឹក្សាភិបាលនៃឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP)។
    ]
  ],
  rect(
    width: 100%,
    fill: c-teal,
    radius: 3pt,
    inset: (x: 3.5mm, y: 3.2mm),
  )[
    #text(font: font-khmer-display, size: 7.8pt, weight: "bold", fill: c-sand)[គណៈកម្មការវាយតម្លៃ (Judges Panel)]
    #v(1mm)
    #set par(leading: 5.2pt)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-white.transparentize(10%))[
      • *លោកស្រី ប៉ែន បុប្ផា*      • *លោកស្រី ឆេង សុគន្ធ*      • *លោក គង់ មាន*      • *លោក តាន់ វិជ្ជា*      វាយតម្លៃប្រកបដោយតម្លាភាព វិជ្ជាជីវៈ និងយុត្តិធម៌ខ្ពស់បំផុត។
    ]
  ],
)

#pagebreak()

// ==============================================================================
// PAGE 33: TWO-ROUND COMPETITION MECHANISM & TOP 7 FINALISTS
// ==============================================================================
#activity-banner("២.៧-ក", "យន្តការប្រកួតប្រជែង ២ ជុំ និងសហគ្រាសជម្រុះឡើងជុំទី ២ ទាំង ៧ រូប")
#v(1.8mm)

#set par(leading: 5.4pt, justify: true)
#text(font: font-khmer-body, size: 7.8pt, fill: c-charcoal)[
  SMEs ទាំង ២០ បង្ហាញពីគំនិតច្នៃប្រឌិតរបស់ពួកគេនៅចំពោះមុខគណៈកម្មការវាយតម្លៃ និងជ្រើសរើសម្ចាស់ជ័យលាភីចំនួនបីរូបតាមរយៈការប្រកួតប្រជែងចំនួនពីរជុំ។
]
#v(1.5mm)

// 2 Rounds Comparison Cards
#grid(
  columns: (1fr, 1fr),
  gutter: 3mm,
  rect(
    width: 100%,
    fill: c-paper,
    stroke: (left: 2.5pt + c-sand-dark),
    radius: (right: 3pt),
    inset: (x: 3mm, y: 2.8mm),
  )[
    #text(font: font-khmer-display, size: 7.8pt, weight: "bold", fill: c-sand-dark)[ការប្រកួតជុំទី ១ (Round 1)]    #v(0.8mm)
    #set par(leading: 5pt, justify: true)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
      នៅក្នុងជុំទី ១ finalists ម្នាក់ៗមានពេលប្រាំនាទីដើម្បីធ្វើបទបង្ហាញ ដោយមានការវាយតម្លៃប្រើប្រាស់ទម្រង់ពិន្ទុរួមបញ្ចូល ជាមួយការបោះឆ្នោតផ្ទាល់ពីទស្សនិកជននៅនឹងកន្លែង និងរួមផ្សំជាមួយនឹងការដាក់ពិន្ទុពីវគ្គបណ្តុះបណ្តាលផ្សេងៗទៀត។
    ]
  ],
  rect(
    width: 100%,
    fill: c-paper,
    stroke: (left: 2.5pt + c-teal),
    radius: (right: 3pt),
    inset: (x: 3mm, y: 2.8mm),
  )[
    #text(font: font-khmer-display, size: 7.8pt, weight: "bold", fill: c-teal)[ការប្រកួតជុំទី ២ (Round 2)]    #v(0.8mm)
    #set par(leading: 5pt, justify: true)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
      នៅក្នុងជុំទី ២ បេក្ខជនដែលជាប់ឈ្មោះខ្លីបានចូលរួមក្នុងវគ្គសំណួរ និងចម្លើយ (Q&A) យ៉ាងស្វិតស្វាញជាមួយគណៈកម្មការ ដោយវាយតម្លៃលើលក្ខវិនិច្ឆ័យមួយឈុតដាច់ដោយឡែក មុនពេលម្ចាស់ជ័យលាភីកំពូលទាំងបីត្រូវបានជ្រើសរើសជាផ្លូវការ។
    ]
  ],
)

#v(2.5mm)

// Top 7 Finalists Header
#rect(
  width: 100%,
  fill: c-teal,
  radius: 3pt,
  inset: (x: 3.5mm, y: 1.8mm),
)[
  #grid(
    columns: (auto, 1fr),
    gutter: 2.5mm,
    align: horizon,
    lucide("award", color: c-sand, size: 10pt),
    text(font: font-khmer-display, size: 8pt, weight: "bold", fill: c-white)[
      សហគ្រាសចំនួន ៧ ដែលត្រូវបានជ្រើសរើសឡើងជុំទី ២ (Top 7 Finalists)
    ]
  )
]

#v(1.5mm)

// Top 7 Grid
#let finalist-pill(num, name, role) = {
  rect(
    width: 100%,
    fill: c-white,
    stroke: 0.5pt + c-line,
    radius: 3pt,
    inset: (x: 2.2mm, y: 2mm),
  )[
    #grid(
      columns: (auto, 1fr),
      gutter: 2mm,
      align: horizon,
      rect(fill: c-teal, radius: 2pt, inset: (x: 1.8mm, y: 0.8mm))[
        #text(font: font-sans, size: 6pt, weight: "bold", fill: c-white)[#num]
      ],
      [
        #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-teal)[#name]        #v(-0.5mm)
        #text(font: font-khmer-body, size: 5.8pt, fill: c-muted)[#role]
      ]
    )
  ]
}

#grid(
  columns: (1fr, 1fr),
  column-gutter: 3mm,
  row-gutter: 2mm,
  finalist-pill("01", "លោក លឹម សភា", "ផលិតកម្មជីធម្មជាតិ"),
  finalist-pill("02", "លោក ឡុក គៀនស្រ៊ី", "ក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក."),
  finalist-pill("03", "លោកស្រី ពិន ភិរម្យ", "សិប្បកម្មសុវណ្ណភូមិ"),
  finalist-pill("04", "លោក អាន លីហ៊ាន់", "សិប្បកម្មកែច្នៃស្វាយចន្ទី"),
  finalist-pill("05", "លោកស្រី អ៉ិន ឡៃហួត", "ផលិតផលតែរុក្ខជាតិ"),
  finalist-pill("06", "លោក អុល ចំណាប់", "សិប្បកម្មបច្ចេកវិទ្យាគ្រឿងយន្ត 007Ai"),
)
#v(1mm)
#align(center)[
  #block(width: 50%)[
    #finalist-pill("07", "លោកស្រី ចែម ធីតា", "សិប្បកម្មតម្បាញហូល")
  ]
]

#v(2.5mm)

// Photo: Finalists on Stage
#block(
  width: 100%,
  height: 52mm,
  radius: 3pt,
  clip: true,
)[
  #image("../assets/photos/18.jpg", width: 100%, height: 100%, fit: "cover")
]
#v(0.8mm)
#align(center)[
  #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[រូបភាព៖ សហគ្រាសជម្រុះឡើងជុំទី ២ ទាំង ៧ ធ្វើបទបង្ហាញ និងឆ្លើយសំណួរដេញដោលជាមួយគណៈកម្មការវាយតម្លៃ]
]

#pagebreak()

// ==============================================================================
// PAGES 34 & 35: THE GRAND ASYMMETRIC SPLIT SPREAD (2-PAGE SPREAD)
// ==============================================================================
#asymmetric-split-spread(
  left-photo: "/assets/photos/18.jpg",
  left-top-text: [
    ថ្ងៃប្រកួតប្រជែងផ្តាច់ព្រ័ត្រត្រូវបានរៀបចំឡើងនៅថ្ងៃទី ២១ ខែមីនា ឆ្នាំ ២០២៦ ចាប់ពីម៉ោង ៨:០០ ព្រឹក ដល់ម៉ោង ៥:០០ រសៀល នៅវិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ ដោយទាក់ទាញអ្នកចូលរួមសរុបចំនួន ១៦៣ នាក់ និងជាការបិទបញ្ចប់គម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍រដូវកាលទី ១។\     ព្រឹត្តិការណ៍នេះត្រូវបានចូលរួមដោយតំណាងដ៏ខ្ពង់ខ្ពស់របស់ ឯកឧត្តម វង្សី វិស្សុត ឧបនាយករដ្ឋមន្ត្រីប្រចាំការ និងជារដ្ឋមន្ត្រីទទួលបន្ទុកទីស្តីការគណៈរដ្ឋមន្ត្រី រួមជាមួយ ឯកឧត្ដម គី សុខគីម នាយកប្រតិបត្ដិ នៃមូលនិធិអភិវឌ្ឍន៍ជំនាញ, ឯកឧត្តម ហាន កុសល អភិបាលរងខេត្តកំពង់ធំ និងឯកឧត្តមបណ្ឌិត ឈាង វណ្ណារិទ្ធ ប្រធានក្រុមប្រឹក្សាភិបាល ASIP។ គណៈកម្មការវាយតម្លៃរួមមាន លោកស្រី ប៉ែន បុប្ផា, លោកស្រី ឆេង សុគន្ធ, លោក គង់ មាន និងលោក តាន់ វិជ្ជា។
  ],
  left-dark-bullets: [
    • *គោលបំណង៖* SMEs ទាំង ២០ បង្ហាញគំនិតច្នៃប្រឌិត និងជ្រើសរើសម្ចាស់ជ័យលាភី ៣ រូប តាមរយៈការប្រកួតប្រជែង ២ ជុំ។    • *៧ សហគ្រាសជុំទី ២៖* លោក លឹម សភា, លោក ឡុក គៀនស្រ៊ី, លោកស្រី ពិន ភិរម្យ, លោក អាន លីហ៊ាន់, លោកស្រី អ៉ិន ឡៃហួត, លោក អុល ចំណាប់ និងលោកស្រី ចែម ធីតា។    • *ជុំទី ២ (Q&A)៖* បេក្ខជនជាប់ឈ្មោះខ្លីចូលរួមវគ្គសំណួរ-ចម្លើយជាមួយគណៈកម្មការ វាយតម្លៃលើលក្ខវិនិច្ឆ័យដាច់ដោយឡែក។
  ],
  left-dark-title: [លទ្ធផលម្ចាស់ជ័យលាភីកំពូលទាំងបី],
  left-dark-text: [
    ម្ចាស់ជ័យលាភី ៣ រូប ដែលត្រូវបានជ្រើសរើសសម្រាប់ដំណោះស្រាយច្នៃប្រឌិតបំផុត និងមានសក្តានុពលខ្លាំងបំផុត៖    ១. *លោក ឡុក គៀនស្រ៊ី* — អគ្គនាយកក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក. (KS SEED Co., Ltd.)    ២. *លោកស្រី ភិន ភិរម្យ* — អគ្គនាយិកា នៃសិប្បកម្មសុវណ្ណភូមិ    ៣. *លោក អុល ចំណាប់* — ស្ថាបនិកសិប្បកម្មបច្ចេកវិទ្យាគ្រឿងយន្ត 007Ai\     *រង្វាន់ពិសេស៖* លោក អាន លីហ៊ាន់ (សហគ្រិនសកម្ម) និងលោក ឡូន ឆួង (សហគ្រិនមានប្រជាប្រិយភាព)។
  ],
  right-kicker: "ដំណាក់កាលទី ៧",
  right-headline: [
    #text(size: 19pt)[ថ្ងៃប្រកួតប្រជែង]    #v(2.5mm)
    #text(size: 19pt)[ផ្តាច់ព្រ័ត្រ]    #v(2.5mm)
    #text(size: 13.5pt, fill: c-sand)[FINAL PITCH DAY]
  ],
  right-body-text: [
    ជាលទ្ធផល៖ ព្រឹត្តិការណ៍បានបញ្ចប់ទៅដោយជោគជ័យ ជាមួយនឹងម្ចាស់ជ័យលាភីបីរូបដែលត្រូវបានជ្រើសរើសសម្រាប់បទបង្ហាញដែលមានដំណោះស្រាយច្នៃប្រឌិតបំផុត និងមានសក្តានុពលខ្លាំងបំផុត។\     ម្ចាស់ជ័យលាភីចម្បងទាំងបីទទួលបានពានរង្វាន់ និងរង្វាន់ជាទឹកប្រាក់ក្នុងម្នាក់ ១៦ លានរៀល ហើយបេក្ខជនចុងក្រោយទាំង ២០ រូបទទួលបានវិញ្ញាបនបត្របញ្ជាក់ការចូលរួម និងកាដូវត្ថុអនុស្សាវរីយ៍។ គម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍រដូវកាលទី ១ បានបិទបញ្ចប់ប្រកបដោយផ្លែផ្កា និងមោទនភាពខ្ពស់បំផុត។
  ],
  right-stat-num: "៤៨,០០០,០០០ ៛",
  right-stat-label: [រង្វាន់ជ័យលាភីសរុប],
  right-stat-desc: [ប្រគល់ជូនសហគ្រាសជ័យលាភីទាំង ៣ (១៦ លានរៀល/មួយសហគ្រាស) ដើម្បីគាំទ្រដល់ការអនុវត្តផែនការនវានុវត្តន៍ជាក់ស្តែង],
  right-photo: "/assets/photos/finnal-pitching-2.jpg",
)

// ==============================================================================
// PAGE 36: TOP 3 WINNERS SHOWCASE WITH PHOTOS & OFFICIAL CONCLUSION
// ==============================================================================
#text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand-dark)[សេចក្តីសង្ខេប និងការបិទបញ្ចប់គម្រោង]#v(0.6mm)
#text(font: font-khmer-display, size: 13.5pt, weight: "bold", fill: c-teal)[ម្ចាស់ជ័យលាភីកំពូលទាំង ៣ និងពានរង្វាន់ពិសេស]#v(1mm)

#set par(leading: 5.2pt, justify: true)
#text(font: font-khmer-body, size: 7.8pt, fill: c-charcoal)[
  ជាលទ្ធផលផ្លូវការនៃទិវាប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ គណៈកម្មការបានរកឃើញម្ចាស់ជ័យលាភីកំពូលទាំង ៣ ដែលទទួលបានពានរង្វាន់ និងទឹកប្រាក់ ១៦ លានរៀលក្នុងមួយសហគ្រាស ព្រមទាំងពានរង្វាន់ពិសេសចំនួន ២៖
]
#v(2mm)

// Top 3 Winners Cards with Photos (Horizontal 3 Columns)
#let winner-card(rank-label, rank-color, img-name, name, company, prize) = {
  block(
    width: 100%,
    fill: c-white,
    stroke: 0.6pt + rank-color.transparentize(50%),
    radius: 3.5pt,
    clip: true,
  )[
    #block(width: 100%, fill: rank-color, inset: (x: 2mm, y: 1.5mm))[
      #set align(center)
      #text(font: font-khmer-display, size: 6.8pt, weight: "bold", fill: c-white)[#rank-label]
    ]
    #block(width: 100%, height: 28mm, clip: true)[
      #image("../assets/20SME/" + img-name, width: 100%, height: 100%, fit: "cover")
    ]
    #pad(x: 2mm, y: 1.8mm)[
      #set align(center)
      #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-teal)[#name]\
      #v(0.3mm)
      #text(font: font-khmer-body, size: 5.8pt, fill: c-muted)[#company]\
      #v(0.8mm)
      #rect(fill: c-paper, radius: 2pt, inset: (x: 1.5mm, y: 0.8mm))[
        #text(font: font-khmer-display, size: 6pt, weight: "bold", fill: c-sand-dark)[#prize]
      ]
    ]
  ]
}

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 3mm,
  winner-card("ជ័យលាភីលេខ ១", c-sand-dark, "9lokKienSry.webp", "លោក ឡុក គៀនស្រ៊ី", "ក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក.", "១៦,០០០,០០០ ៛"),
  winner-card("ជ័យលាភីលេខ ២", c-teal, "17pinPhirom.webp", "លោកស្រី ភិន ភិរម្យ", "សិប្បកម្មសុវណ្ណភូមិ", "១៦,០០០,០០០ ៛"),
  winner-card("ជ័យលាភីលេខ ៣", c-teal.darken(20%), "6oulChomNab.webp", "លោក អុល ចំណាប់", "សិប្បកម្មគ្រឿងយន្ត 007Ai", "១៦,០០០,០០០ ៛"),
)

#v(2.5mm)

// Special Awards & Certificates (Clean Editorial Split — Zero-Box)
#grid(
  columns: (1fr, 1fr),
  gutter: 6mm,
  align: top,
  [
    #block(
      stroke: (left: 2pt + c-sand-dark),
      inset: (left: 3.5mm, y: 0.5mm),
    )[
      #text(font: font-khmer-display, size: 8.2pt, weight: "bold", fill: c-sand-dark)[ពានរង្វាន់ពិសេស (Special Awards)]
      #v(1mm)
      #set par(leading: 4.8pt, justify: false)
      #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
        • *លោក អាន លីហ៊ាន់* — ឈ្នះរង្វាន់ «សហគ្រិនសកម្ម»\
        • *លោក ឡូន ឆួង* — ឈ្នះរង្វាន់ «សហគ្រិនមានប្រជាប្រិយភាព»
      ]
    ]
  ],
  [
    #block(
      stroke: (left: 2pt + c-teal),
      inset: (left: 3.5mm, y: 0.5mm),
    )[
      #text(font: font-khmer-display, size: 8.2pt, weight: "bold", fill: c-teal)[ការទទួលស្គាល់ និងវិញ្ញាបនបត្រ]
      #v(1mm)
      #set par(leading: 4.8pt, justify: false)
      #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
        • បេក្ខជនចុងក្រោយទាំង ២០ រូប ទទួលបានវិញ្ញាបនបត្របញ្ជាក់ការចូលរួម និងកាដូវត្ថុអនុស្សាវរីយ៍ផ្លូវការ។
      ]
    ]
  ],
)

#v(2mm)

// Final Photo: Stage Celebration
#block(
  width: 100%,
  height: 48mm,
  radius: 3pt,
  clip: true,
)[
  #image("../assets/photos/finnal-pitching-2.jpg", width: 100%, height: 100%, fit: "cover")
]
#v(0.6mm)
#align(center)[
  #text(font: font-khmer-body, size: 6.5pt, fill: c-muted)[រូបភាព៖ ថ្នាក់ដឹកនាំជាន់ខ្ពស់ គណៈកម្មការ និងបេក្ខជនសហគ្រាសក្នុងពិធីបិទបញ្ចប់គម្រោងរដូវកាលទី ១]
]
