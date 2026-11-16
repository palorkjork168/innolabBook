#import "../styles.typ": *
#import "../components/catalogue.typ": *
#import "../components/report-elements.typ": *

// Dynamic Lucide Vector Icon Helper (offline, razor-sharp vector SVGs)
#let lucide(name, color: c-teal, size: 10pt) = {
  let raw-svg = read("/assets/icons/lucide/" + name + ".svg")
  let hex-str = color.to-hex()
  let colored-svg = raw-svg.replace("stroke=\"currentColor\"", "stroke=\"" + hex-str + "\"")
  box(width: size, height: size, baseline: 15%)[
    #image(bytes(colored-svg), width: size, height: size)
  ]
}

// ==============================================================================
// PAGE 8: CHAPTER 1 OPENER (SPREAD 1 LEFT)
// ==============================================================================
#chapter-opener(
  num: "០១",
  title: [ទិដ្ឋភាពទូទៅ និង \ #v(2.5mm) ក្របខ័ណ្ឌយុទ្ធសាស្ត្រគម្រោង],
  hero-image: "/assets/chapter-openers/ch01_right_elephant.jpg",
  apply-gradient: false,
  label-id: "ch-01",
)

#v(3mm)

// ==============================================================================
// PAGE 9: SECTION 1.1 (SPREAD 1 RIGHT)
// ==============================================================================
#text(font: font-khmer-display, size: 12.5pt, weight: "bold", fill: c-teal)[១.១ បរិបទភូមិសាស្ត្រ និងសេដ្ឋកិច្ចខេត្តកំពង់ធំ]
#v(1.5mm)

#grid(
  columns: (1fr, 74mm),
  gutter: 4.5mm,
  align: horizon,
  [
    #set par(leading: 5.6pt, justify: true)
    #text(font: font-khmer-body, size: 8.3pt, fill: c-charcoal)[
      ខេត្តកំពង់ធំ គឺជា «បេះដូងភូមិសាស្ត្រ» ដ៏មានសក្តានុពលខ្លាំងនៃព្រះរាជាណាចក្រកម្ពុជា ដែលតភ្ជាប់រាជធានីភ្នំពេញទៅកាន់តំបន់បេតិកភណ្ឌប្រវត្តិសាស្ត្រសៀមរាប និងតំបន់ភាគឦសាន ដែលមានផ្ទៃដីធំជាងគេទី២ នៅក្នុងប្រទេស ដោយមានផ្ទៃដីសរុបប្រមាណ ១៣,៨១៤ គីឡូម៉ែត្រការ៉េ។ លក្ខណៈភូមិសាស្ត្ររបស់ខេត្តត្រូវបានបែងចែកដាច់ដោយឡែកពីគ្នាដោយ ផ្លូវជាតិលេខ ៦ ជាបន្ទាត់កាត់កណ្តាល៖
    ]
    #v(1.5mm)
    #text(font: font-khmer-body, size: 8.1pt, fill: c-charcoal)[
      • *តំបន់ភាគខាងជើងផ្លូវជាតិលេខ ៦ (ប្រមាណ ៧០% នៃផ្ទៃដីខេត្ត)៖* គឺជាតំបន់ខ្ពង់រាប និងតំបន់ព្រៃឈើ ដែលសម្បូរទៅដោយធនធានធម្មជាតិ និងដីមានជីជាតិសមស្របខ្លាំងណាស់សម្រាប់ការដាំដុះដំណាំឧស្សាហកម្ម និងសកម្មភាពកសិកម្មខ្នាតធំ។
    ]
    #v(1mm)
    #text(font: font-khmer-body, size: 8.1pt, fill: c-charcoal)[
      • *តំបន់ភាគខាងលិចផ្លូវជាតិលេខ ៦ (ប្រមាណ ៣០% នៃផ្ទៃដីខេត្ត)៖* គឺជាតំបន់វាលរាបអូសបន្លាយដល់បឹងទន្លេសាប ដែលជាតំបន់ជីវមណ្ឌលធម្មជាតិដ៏មានតម្លៃ បម្រើឱ្យការធ្វើស្រែចម្ការ និងជាឃ្លាំងវារីសាស្ត្រដ៏សន្ធឹកសន្ធាប់សម្រាប់ការនេសាទ។
    ]
  ],
  [
    #box(
      width: 74mm,
      height: 44mm,
      stroke: 0.5pt + c-line,
      radius: 3pt,
      clip: true,
      fill: c-white,
    )[
      #image("../assets/aboutKampongThom/kampongThomMap.png", width: 74mm, height: 44mm, fit: "contain")
    ]
    #v(0.6mm)
    #align(center)[
      #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[រូបភាព៖ ផែនទីបរិបទភូមិសាស្ត្រ និងការតភ្ជាប់ខេត្តកំពង់ធំ]
    ]
  ],
)

#v(2.5mm)

#set par(leading: 5.6pt, justify: true)
#text(font: font-khmer-body, size: 8.3pt, fill: c-charcoal)[
  ខេត្តនេះមានឧត្តមភាពប្រៀបធៀបខ្ពស់ផ្នែកធនធានធម្មជាតិ ដីកសិកម្មមានជីជាតិ ព្រៃឈើ បឹងបួរ និងតំបន់ប្រវត្តិសាស្ត្រពិភពលោក (ជាពិសេស ប្រាសាទសំបូរព្រៃគុក)។ អាស្រ័យលើភូមិសាស្ត្រនេះ សេដ្ឋកិច្ចមូលដ្ឋានពឹងផ្អែកលើវិស័យកសិកម្មដោយខេត្តកំពង់ធំត្រូវបានចាត់ទុកជា «រតនាគារស្វាយចន្ទី» (ផលិតបានជាង ២២០,០០០តោនក្នុងមួយឆ្នាំ ឬប្រហែល ២៥% នៃទិន្នផលសរុបទូទាំងប្រទេស) រួមជាមួយដំណាំយុទ្ធសាស្ត្រផ្សេងទៀតដូចជា ដំឡូងមី ស្រូវ និងកៅស៊ូ។
]

#v(2mm)

#text(font: font-khmer-body, size: 8.3pt, fill: c-charcoal)[
  ទោះជាយ៉ាងណា ក្នុងរយៈពេលកន្លងមក តម្លៃសេដ្ឋកិច្ចភាគច្រើនត្រូវបានបាត់បង់ដោយសារការនាំចេញកសិផលស្រស់ ឬជាវត្ថុធាតុដើម (ជាពិសេសគ្រាប់ស្វាយចន្ទីឆៅ) ដោយខ្វះខាតរោងចក្រកែច្នៃស៊ីជម្រៅ និងខ្សែច្រវាក់តម្លៃបន្ថែម (Value Chain Gap)។ ដើម្បីដោះស្រាយបញ្ហាប្រឈមនេះ គម្រោង InnoLab Kampong Thom បានដើរតួជាកាតាលីករជាក់ស្តែងក្នុងការតម្រង់ទិសសេដ្ឋកិច្ចមូលដ្ឋាន ឱ្យស្របតាមចក្ខុវិស័យដ៏មុតស្រួចរបស់ ឯកឧត្តម វង្សី វិស្សុត ក្នុងការប្រែក្លាយខេត្តកំពង់ធំឱ្យទៅជា «មជ្ឈមណ្ឌលកសិឧស្សាហកម្មឈានមុខនៅក្នុងប្រទេសកម្ពុជាមុនឆ្នាំ២០២៩»។ តាមរយៈការជំរុញការបង្កើតឧទ្យានកសិឧស្សាហកម្ម ការទាក់ទាញទុនវិនិយោគលើរោងចក្រកែច្នៃខ្នាតធំ និងការបណ្តុះបណ្តាលសហគ្រិនខ្នាតតូចនិងមធ្យម (SMEs) តាមរយៈ មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ នឹងធានាថាធនធានធម្មជាតិ និងកសិផលក្នុងស្រុក ត្រូវបានកែច្នៃបង្កើតជាតម្លៃបន្ថែមខ្ពស់ និងជំរុញកំណើនសេដ្ឋកិច្ចខេត្តប្រកបដោយចីរភាព។

]

#v(3mm)

// Visual Indicator Summary Bar
#block(
  width: 100%,
  stroke: 0.6pt + c-teal.transparentize(60%),
  radius: 4pt,
  fill: c-paper,
  inset: (x: 4mm, y: 3mm),
)[
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 3mm,
    [
      #text(font: font-khmer-display, size: 8.2pt, weight: "bold", fill: c-teal)[រតនាគារស្វាយចន្ទី]\
      #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[>២២០,០០០ តោន/ឆ្នាំ (ស្មើ ២៥% នៃទិន្នផលជាតិ)]
    ],
    [
      #text(font: font-khmer-display, size: 8.2pt, weight: "bold", fill: c-sand-dark)[ផ្លូវជាតិលេខ ៦ បែងចែក ២ តំបន់]\
      #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[៧០% ខ្ពង់រាបឧស្សាហកម្ម · ៣០% វាលរាបទន្លេសាប]
    ],
    [
      #text(font: font-khmer-display, size: 8.2pt, weight: "bold", fill: c-teal)[ចក្ខុវិស័យ ២០២៩]\
      #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[មជ្ឈមណ្ឌលកសិ-ឧស្សាហកម្មឈានមុខនៅកម្ពុជា]
    ],
  )
]

// ==============================================================================
// PAGE 10: SECTION 1.2 (SPREAD 2 LEFT) - FULL BLEED CINEMATIC BACKGROUND
// ART-DIRECTED SYMMETRICAL BILATERAL ORBITAL SYSTEM (1-TOP + 2-LEFT + 2-RIGHT)
// ==============================================================================
#page(
  margin: (top: 18mm, bottom: 16mm, inside: 18mm, outside: 18mm),
  header: none,
  footer: none,
  background: place(top + left)[
    #image("/assets/photos/03.jpg", width: 100%, height: 100%, fit: "cover")
    #place(top + left)[
      #rect(
        width: 100%,
        height: 100%,
        fill: gradient.linear(
          c-teal.darken(82%).transparentize(8%),
          c-teal.darken(72%).transparentize(14%),
          angle: 140deg,
        ),
      )
    ]
  ],
)[
  // Top Header (White & Sand)
  #block(width: 100%, inset: (bottom: 2mm))[
    #grid(
      columns: (1fr, auto),
      text(font: font-khmer-body, size: 7.5pt, fill: c-white.transparentize(30%))[INNOLAB KAMPONG THOM របាយការណ៍គម្រោង],
      text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-sand)[ជំពូក ០១],
    )
    #v(0.6mm)
    #line(length: 100%, stroke: 0.35pt + c-white.transparentize(70%))
  ]
  
  #v(2mm)

  // TITLE BLOCK - 100% CENTERED
  #align(center)[
    #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand)[គុណតម្លៃយុទ្ធសាស្ត្រនៃនវានុវត្តន៍]\
    #v(0.8mm)
    #text(font: font-khmer-display, size: 14pt, weight: "bold", fill: c-white)[១.២ គុណតម្លៃ និងសារៈសំខាន់យុទ្ធសាស្ត្រទាំង ៥ នៃនវានុវត្តន៍]\
    #v(1.2mm)
    #block(width: 145mm)[
      #set par(leading: 5.2pt, justify: false)
      #text(font: font-khmer-body, size: 8.2pt, fill: c-white.transparentize(15%))[
        នវានុវត្តន៍ មិនមែនគ្រាន់តែជាការធ្វើឱ្យប្រសើរឡើងនូវបច្ចេកទេសប៉ុណ្ណោះទេ ប៉ុន្តែវាគឺជាយន្តការមូលដ្ឋាន ដែលចាំបាច់ក្នុងការធ្វើឱ្យសេដ្ឋកិច្ចខេត្តកំពង់ធំ ផ្លាស់ប្តូរពីការចិញ្ចឹមជីវិត ទៅជាការចូលរួមក្នុងទីផ្សារ ដែលមានតម្លៃខ្ពស់៖
      ]
    ]
  ]

  #v(2mm)

  // ==============================================================================
  // SYMMETRICAL BILATERAL ORBITAL SYSTEM (100% OPTICAL & GEOMETRIC EQUILIBRIUM)
  // Page Usable Width = 174mm | Center Axis = 87mm | Hub Center = (87mm, 102mm)
  // Left Column: 0mm - 58mm | Right Column: 116mm - 174mm
  // ==============================================================================
  #let cw = 174mm
  #let ch = 192mm
  #let cx = 87mm
  #let cy = 102mm

  #block(width: cw, height: ch)[
    // 1. Orbital Ring Guides centered at (cx, cy)
    #place(top + left, dx: cx - 52mm, dy: cy - 52mm)[
      #circle(radius: 52mm, stroke: 0.45pt + c-sand.transparentize(65%), fill: none)
    ]
    #place(top + left, dx: cx - 36mm, dy: cy - 36mm)[
      #circle(radius: 36mm, stroke: 0.35pt + c-sand.transparentize(80%), fill: none)
    ]

    // 2. Horizontal & Vertical Axis Accent Markers (Hairline Geometry)
    #place(top + left)[
      // Upper Connector to Node 01
      #line(start: (cx, cy - 26mm), end: (cx, 36mm), stroke: 0.6pt + c-sand)
      #place(circle(radius: 1mm, fill: c-sand), dx: cx - 1mm, dy: 36mm - 1mm)

      // Left Horizontal Connectors
      #line(start: (cx - 26mm, cy - 14mm), end: (58mm, 58mm), stroke: 0.5pt + c-sand)
      #place(circle(radius: 1mm, fill: c-sand), dx: 58mm - 1mm, dy: 58mm - 1mm)
      #line(start: (cx - 26mm, cy + 18mm), end: (58mm, 126mm), stroke: 0.5pt + c-sand)
      #place(circle(radius: 1mm, fill: c-sand), dx: 58mm - 1mm, dy: 126mm - 1mm)

      // Right Horizontal Connectors
      #line(start: (cx + 26mm, cy - 14mm), end: (116mm, 58mm), stroke: 0.5pt + c-sand)
      #place(circle(radius: 1mm, fill: c-sand), dx: 116mm - 1mm, dy: 58mm - 1mm)
      #line(start: (cx + 26mm, cy + 18mm), end: (116mm, 126mm), stroke: 0.5pt + c-sand)
      #place(circle(radius: 1mm, fill: c-sand), dx: 116mm - 1mm, dy: 126mm - 1mm)
    ]

    // 3. CENTRAL CORE CATALYST (Frosted Deep Teal & Gold Dial)
    #place(top + left, dx: cx - 26mm, dy: cy - 26mm)[
      #circle(
        radius: 26mm,
        fill: c-teal.darken(50%).transparentize(15%),
        stroke: 1.2pt + c-sand,
      )[
        #align(center + horizon)[
          #block(
            fill: c-sand,
            radius: 2pt,
            inset: (x: 2.2mm, y: 0.8mm),
            text(font: font-khmer-display, size: 6.8pt, weight: "bold", fill: c-teal-dark)[យន្តការស្នូល]
          )
          #v(1mm)
          #text(font: font-khmer-display, size: 13.5pt, weight: "bold", fill: c-white)[នវានុវត្តន៍]
          #v(0.4mm)
          #text(font: font-khmer-body, size: 7pt, fill: c-sand-light)[សេដ្ឋកិច្ចខេត្តកំពង់ធំ]
          #v(0.6mm)
          #line(length: 22mm, stroke: 0.45pt + c-sand.transparentize(40%))
          #v(0.6mm)
          #text(font: font-khmer-body, size: 6.2pt, weight: "bold", fill: c-white.transparentize(10%))[«ពីការចិញ្ចឹមជីវិត\ ទៅទីផ្សារតម្លៃខ្ពស់»]
        ]
      ]
    ]

    // Card Builder Functions (Left-Aligned Clean Editorial Styling)
    #let node-card(num, title, b1, b2, badge-color: c-sand) = block(
      width: 58mm,
      inset: (bottom: 1.5mm),
    )[
      #grid(
        columns: (auto, 1fr),
        gutter: 2.2mm,
        align: top,
        block(
          width: 6.2mm,
          height: 6.2mm,
          radius: 3.1mm,
          fill: badge-color,
          align(center + horizon)[
            #text(font: font-khmer-display, size: 6.8pt, weight: "bold", fill: c-teal-dark)[#num]
          ]
        ),
        [
          #text(font: font-khmer-display, size: 8.2pt, weight: "bold", fill: c-white)[#title]
          #v(0.4mm)
          #set par(leading: 4.2pt, justify: false)
          #text(font: font-khmer-body, size: 6.6pt, fill: c-white.transparentize(15%))[
            • #b1\
            #v(0.3mm)
            • #b2
          ]
          #v(0.8mm)
          #line(length: 100%, stroke: 0.35pt + c-white.transparentize(80%))
        ]
      )
    ]

    // 4. TOP CENTER MASTER NODE (Node 01: Economic Value Addition)
    #place(top + left, dx: cx - 46mm, dy: 0mm)[
      #block(
        width: 92mm,
        fill: c-teal.darken(55%).transparentize(25%),
        stroke: (left: 2pt + c-sand),
        radius: (right: 3pt),
        inset: (x: 3.5mm, y: 2.2mm),
      )[
        #grid(
          columns: (auto, 1fr),
          gutter: 2.5mm,
          align: top,
          block(
            width: 6.5mm,
            height: 6.5mm,
            radius: 3.25mm,
            fill: c-sand,
            align(center + horizon)[
              #text(font: font-khmer-display, size: 7pt, weight: "bold", fill: c-teal-dark)[០១]
            ]
          ),
          [
            #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-white)[ការបន្ថែមតម្លៃសេដ្ឋកិច្ច (Economic Value Addition)]
            #v(0.4mm)
            #set par(leading: 4.2pt, justify: false)
            #text(font: font-khmer-body, size: 6.6pt, fill: c-white.transparentize(15%))[
              • ផ្លាស់ប្តូរពីការនាំចេញផលិតផលឆៅ ទៅជាទំនិញកែច្នៃមានម៉ាកយីហោត្រឹមត្រូវ\
              • រក្សាទុកប្រាក់ចំណេញក្នុងមូលដ្ឋាន និងបង្កើតការងារប្រកបដោយគុណភាព
            ]
          ]
        )
      ]
    ]

    // 5. LEFT COLUMN NODES (Symmetrically balanced with Right Column)
    // Node 02 (Left Upper)
    #place(top + left, dx: 0mm, dy: 44mm)[
      #node-card("០២", "និរន្តរភាពទីផ្សារ\n(Market Sustainability)", [បំពេញស្តង់ដារអនាម័យ និងការវេចខ្ចប់តម្រូវដោយទីផ្សារទំនើប], [តភ្ជាប់គម្លាតរវាងការផលិតជនបទ និងតម្រូវការទីផ្សារជាតិ], badge-color: c-white)
    ]
    // Node 04 (Left Lower)
    #place(top + left, dx: 0mm, dy: 112mm)[
      #node-card("០៤", "ភាពធន់ផ្អែកលើទិន្នន័យ\n(Data-Driven Resilience)", [ប្រើប្រាស់ឧបករណ៍ឌីជីថល និងការគ្រប់គ្រងគម្រោងរចនាសម្ព័ន្ធ], [ធ្វើការសម្រេចចិត្តផ្លាស់ប្តូរយុទ្ធសាស្ត្រ ផ្អែកលើទិន្នន័យជាក់ស្តែង])
    ]

    // 6. RIGHT COLUMN NODES (Symmetrically balanced with Left Column)
    // Node 03 (Right Upper)
    #place(top + left, dx: 116mm, dy: 44mm)[
      #node-card("០៣", "ប្រសិទ្ធភាពធនធានចក្រា\n(Circular Efficiency)", [ការកែច្នៃសំណល់ឡើងវិញ (Upcycling) កសិកម្ម], [កាត់បន្ថយការចំណាយប្រតិបត្តិការ និងបង្កើតចំណូលថ្មី])
    ]
    // Node 05 (Right Lower)
    #place(top + left, dx: 116mm, dy: 112mm)[
      #node-card("០៥", "និរន្តរភាពស្ថាប័ន\n(Institutional Long-Term)", [ជាស្ពានតភ្ជាប់ការតម្រង់ទិសគោលនយោបាយជាតិ ដូចជាសន្តិសុខស្បៀង], [ធ្វើទំនើបកម្មរចនាសម្ព័ន្ធ ក្លាយជាសហគ្រាសមានការរៀបចំត្រឹមត្រូវ], badge-color: c-white)
    ]

    // 7. BOTTOM ANCHOR (Strategic Horizon Pill)
    #place(top + left, dx: cx - 45mm, dy: cy + 36mm)[
      #block(
        width: 90mm,
        stroke: 0.4pt + c-sand.transparentize(50%),
        radius: 2pt,
        inset: (x: 3mm, y: 1.8mm),
      )[
        #align(center)[
          #text(font: font-khmer-display, size: 6.8pt, weight: "bold", fill: c-sand)[គោលដៅចក្ខុវិស័យខេត្តកំពង់ធំ ឆ្នាំ២០២៩]\
          #text(font: font-khmer-body, size: 6.2pt, fill: c-white.transparentize(20%))[មជ្ឈមណ្ឌលកសិឧស្សាហកម្មឈានមុខ និងសេដ្ឋកិច្ចតម្លៃបន្ថែម]
        ]
      ]
    ]
  ]

  #v(1fr)

  // Bottom Footer (White & Sand)
  #block(width: 100%, inset: (top: 2mm))[
    #line(length: 100%, stroke: 0.35pt + c-white.transparentize(70%))
    #v(1mm)
    #grid(
      columns: (1fr, auto),
      text(font: font-khmer-body, size: 7pt, fill: c-white.transparentize(35%))[បរិបទភូមិសាស្ត្រ និងសេដ្ឋកិច្ចខេត្តកំពង់ធំ],
      text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand)[០៤],
    )
  ]
]

// ==============================================================================
// PAGE 11: SECTION 1.3 PART 1 (SPREAD 2 RIGHT)
// ==============================================================================
#text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand-dark)[ការតម្រង់ទិសគោលនយោបាយ]#v(0.6mm)
#text(font: font-khmer-display, size: 13.5pt, weight: "bold", fill: c-teal)[១.៣ គម្រោង InnoLab Kampong Thom និងការផ្សារភ្ជាប់យុទ្ធសាស្ត្របញ្ចកោណ]#v(1mm)

// Upper Split Block: Photo + Context Narrative
#grid(
  columns: (42mm, 1fr),
  gutter: 4.5mm,
  align: top,
  [
    #block(
      width: 100%,
      height: 33mm,
      radius: 3pt,
      clip: true,
      stroke: 0.5pt + c-line,
    )[
      #image("/assets/photos/innolabPoster.jpg", width: 100%, height: 100%, fit: "cover")
    ]
  ],
  [
    #set par(leading: 4.6pt, justify: false)
    #text(font: font-khmer-body, size: 7.6pt, fill: c-charcoal)[
      មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ (InnoLab Kampong Thom) គឺជាមជ្ឈមណ្ឌលកណ្ដាល ដែលបង្កើតឡើងដើម្បីជំរុញសហគ្រាសធុនតូច និងមធ្យមឱ្យមានការបង្កើតថ្មីប្រកបដោយនវានុវត្តន៍ភាពទៅលើផលិតផល ឬសេវាកម្ម និងផ្សារភ្ជាប់សហគ្រិនជាប្រព័ន្ធអេកូឡូស៊ីមួយនៅខេត្តកំពង់ធំ ដោយផ្តោតលើវិស័យធំៗចំនួន ៤ រួមមាន៖ ទេសចរណ៍ កម្មន្តសាល កសិកម្ម និងសិប្បកម្ម ក្រោមពាក្យស្លោក «ផ្សារភ្ជាប់សហគ្រាស និងនវានុវត្តន៍ភាព»។
    ]
    #v(0.6mm)
    #text(font: font-khmer-body, size: 7.4pt, fill: c-charcoal)[
      គម្រោងនេះស្របតាមចក្ខុវិស័យប្រទាក់ក្រឡាគ្នារបស់ខេត្តកំពង់ធំ ក្រោមការដឹកនាំរបស់ ឯកឧត្តម វង្សី វិស្សុត ឧបនាយករដ្ឋមន្ត្រីប្រចាំការ រដ្ឋមន្ត្រីទទួលបន្ទុកទីស្តីការគណៈរដ្ឋមន្ត្រី «ប្រែក្លាយខេត្តកំពង់ធំឱ្យទៅជាមជ្ឈមណ្ឌលកសិឧស្សាហកម្មឈានមុខមុនឆ្នាំ២០២៩»។
    ]
  ]
)

#v(1.8mm)
#line(length: 100%, stroke: 0.35pt + c-line)
#v(1.4mm)

// Subtitle / Narrative Kicker
#align(center)[
  #text(font: font-khmer-display, size: 9.5pt, weight: "bold", fill: c-teal)[សសរស្តម្ភសំខាន់ៗទាំង ៥ នៃយុទ្ធសាស្ត្របញ្ចកោណ ដែលគម្រោងបម្រើឱ្យ]\
  #v(0.3mm)
  #text(font: font-khmer-body, size: 7pt, fill: c-muted)[ការតម្រង់ទិសគោលនយោបាយជាតិ ឆ្ពោះទៅការលើកកម្ពស់ផលិតភាព និងភាពប្រកួតប្រជែង]
]

#v(2.5mm)

// ==============================================================================
// MATHEMATICALLY BALANCED 5-CORE STRATEGY ORBIT (GENEROUS BREATHING DISTANCE)
// Canvas: Width = 170mm, Height = 112mm | Center = (85mm, 57mm)
// Clearance between Center Hub and Nodes: 16mm lateral, 27mm top!
// ==============================================================================
#let pentagon-strategy-orbit() = block(
  width: 100%,
  height: 112mm,
  inset: 0pt,
)[
  #let cw = 170mm
  #let ch = 112mm
  #let cx = 85mm
  #let cy = 57mm

  // 1. Concentric Orbit Guide Rings (Sleek & Unobtrusive)
  #place(top + left, dx: cx - 22mm, dy: cy - 22mm)[
    #circle(radius: 22mm, stroke: (paint: c-sand.transparentize(45%), dash: "dotted", thickness: 0.8pt), fill: none)
  ]
  #place(top + left, dx: cx - 29mm, dy: cy - 29mm)[
    #circle(radius: 29mm, stroke: (paint: c-teal.transparentize(70%), dash: "dashed", thickness: 0.5pt), fill: none)
  ]

  // 2. Connecting Spokes with Generous Distance (Clear Spacing of 16mm+)
  // Spoke 1: Top (to Node 01)
  #place(top + left, line(start: (cx, cy - 15mm), end: (cx, 16mm), stroke: (paint: c-sand-dark, dash: "dotted", thickness: 1pt)))
  #place(top + left, circle(radius: 1.2mm, fill: c-sand-dark), dx: cx - 1.2mm, dy: 16mm - 1.2mm)

  // Spoke 2: Top-Right (to Node 02)
  #place(top + left, line(start: (99.3mm, 52.4mm), end: (116mm, 32mm), stroke: (paint: c-teal, dash: "dotted", thickness: 1pt)))
  #place(top + left, circle(radius: 1.2mm, fill: c-teal), dx: 116mm - 1.2mm, dy: 32mm - 1.2mm)

  // Spoke 3: Bottom-Right (to Node 03)
  #place(top + left, line(start: (93.8mm, 69.1mm), end: (116mm, 76mm), stroke: (paint: c-sand-dark, dash: "dotted", thickness: 1pt)))
  #place(top + left, circle(radius: 1.2mm, fill: c-sand-dark), dx: 116mm - 1.2mm, dy: 76mm - 1.2mm)

  // Spoke 4: Bottom-Left (to Node 04)
  #place(top + left, line(start: (76.2mm, 69.1mm), end: (54mm, 76mm), stroke: (paint: c-teal, dash: "dotted", thickness: 1pt)))
  #place(top + left, circle(radius: 1.2mm, fill: c-teal), dx: 54mm - 1.2mm, dy: 76mm - 1.2mm)

  // Spoke 5: Top-Left (to Node 05)
  #place(top + left, line(start: (70.7mm, 52.4mm), end: (54mm, 32mm), stroke: (paint: c-sand-dark, dash: "dotted", thickness: 1pt)))
  #place(top + left, circle(radius: 1.2mm, fill: c-sand-dark), dx: 54mm - 1.2mm, dy: 32mm - 1.2mm)

  // 3. Central Core Hub (Refined Radius = 15mm: Gives 16mm+ Clearance to Nodes)
  #place(top + left, dx: cx - 15mm, dy: cy - 15mm)[
    #circle(
      radius: 15mm,
      fill: gradient.radial(c-teal.darken(35%), c-teal.darken(75%), center: (50%, 50%), radius: 100%),
      stroke: 1.5pt + c-sand,
    )[
      #align(center + horizon)[
        #block(
          fill: c-sand,
          radius: 2pt,
          inset: (x: 2.2mm, y: 0.6mm),
          text(font: font-khmer-display, size: 5.5pt, weight: "bold", fill: c-teal-dark)[ស្នូលយុទ្ធសាស្ត្រ]
        )
        #v(0.6mm)
        #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-white)[យុទ្ធសាស្ត្រ\ បញ្ចកោណ]
        #v(0.4mm)
        #line(length: 14mm, stroke: 0.4pt + c-sand.transparentize(35%))
        #v(0.3mm)
        #text(font: font-khmer-body, size: 5.5pt, fill: c-sand-light)[ដំណាក់កាលទី ១]
      ]
    ]
  ]

  // Node Card Helper: Compact & Breathable
  #let orbit-node(num, title, body, accent-color: c-teal, width: 54mm, is-center: false) = block(
    width: width,
    fill: c-white,
    stroke: 0.6pt + accent-color.transparentize(45%),
    radius: 4pt,
    inset: (x: 3mm, y: 2.2mm),
  )[
    #if is-center [
      #align(center)[
        #grid(
          columns: (auto, auto),
          gutter: 2mm,
          align: horizon,
          block(
            width: 5.5mm,
            height: 5.5mm,
            radius: 2.75mm,
            fill: accent-color,
            align(center + horizon)[
              #text(font: font-khmer-display, size: 6.8pt, weight: "bold", fill: c-white)[#num]
            ]
          ),
          text(font: font-khmer-display, size: 8.2pt, weight: "bold", fill: accent-color)[#title]
        )
        #v(0.4mm)
        #line(length: 70%, stroke: 0.35pt + c-line)
        #v(0.4mm)
        #set par(leading: 4.2pt, justify: false)
        #text(font: font-khmer-body, size: 6.8pt, fill: c-charcoal)[#body]
      ]
    ] else [
      #grid(
        columns: (auto, 1fr),
        gutter: 2.2mm,
        align: top,
        block(
          width: 5.5mm,
          height: 5.5mm,
          radius: 2.75mm,
          fill: accent-color,
          align(center + horizon)[
            #text(font: font-khmer-display, size: 6.8pt, weight: "bold", fill: c-white)[#num]
          ]
        ),
        [
          #text(font: font-khmer-display, size: 7.8pt, weight: "bold", fill: accent-color)[#title]
          #v(0.3mm)
          #set par(leading: 4.2pt, justify: false)
          #text(font: font-khmer-body, size: 6.6pt, fill: c-charcoal)[#body]
        ]
      )
    ]
  ]

  // 4. THE 5 STRATEGY ORBIT NODES (Generous Breathing Room: 16mm to 27mm!)
  // Node 1: Top Center (Pillar 1: Human Resources)
  #place(top + left, dx: cx - 39mm, dy: 0mm)[
    #orbit-node("០១", "ការអភិវឌ្ឍធនធានមនុស្ស", [បំពាក់បំប៉នជំនាញសតវត្សរ៍ទី២១ ដល់ម្ចាស់អាជីវកម្ម និងបុគ្គលិកមូលដ្ឋាន], accent-color: c-sand-dark, width: 78mm, is-center: true)
  ]

  // Node 2: Top Right (Pillar 2: Economic Diversification)
  #place(top + left, dx: 116mm, dy: 22mm)[
    #orbit-node("០២", "ពិពិធកម្មសេដ្ឋកិច្ច", [លើកកម្ពស់ផលិតផលក្នុងស្រុក និងបង្កើនភាពប្រកួតប្រជែងលើទីផ្សារ], accent-color: c-teal, width: 54mm)
  ]

  // Node 3: Bottom Right (Pillar 3: Private Sector & Jobs)
  #place(top + left, dx: 116mm, dy: 66mm)[
    #orbit-node("០៣", "វិស័យឯកជន និងការងារ", [ពង្រឹងភាពរឹងមាំសហគ្រាសធុនតូច-មធ្យម ដើម្បីបង្កើតការងារប្រកបដោយគុណភាព], accent-color: c-sand-dark, width: 54mm)
  ]

  // Node 4: Bottom Left (Pillar 4: Sustainability & Inclusion)
  #place(top + left, dx: 0mm, dy: 66mm)[
    #orbit-node("០៤", "ចីរភាព និងបរិយាបន្ន", [លើកទឹកចិត្តបច្ចេកវិទ្យាបៃតង និងការការពារបរិស្ថានប្រកបដោយចីរភាព], accent-color: c-teal, width: 54mm)
  ]

  // Node 5: Top Left (Pillar 5: Digital Economy & Society)
  #place(top + left, dx: 0mm, dy: 22mm)[
    #orbit-node("០៥", "សេដ្ឋកិច្ច និងសង្គមឌីជីថល", [ជំរុញការប្រើប្រាស់ឧបករណ៍ឌីជីថលក្នុងការគ្រប់គ្រង និងទីផ្សារ], accent-color: c-sand-dark, width: 54mm)
  ]
]

#pentagon-strategy-orbit()

#v(2.5mm)

// Cohort 1 Highlights (Refined Zero-Box Metric Strip)
#block(
  width: 100%,
  stroke: (top: 0.6pt + c-teal.transparentize(60%), bottom: 0.6pt + c-sand.transparentize(60%)),
  fill: c-paper,
  inset: (x: 4mm, y: 2mm),
)[
  #grid(
    columns: (1fr, 1fr, 1fr, 1fr),
    gutter: 2.5mm,
    align: center,
    [
      #text(font: font-khmer-display, size: 10.5pt, weight: "bold", fill: c-teal)[១១១]\
      #text(font: font-khmer-body, size: 6.5pt, fill: c-muted)[បេក្ខជនដាក់ពាក្យ]
    ],
    [
      #text(font: font-khmer-display, size: 10.5pt, weight: "bold", fill: c-sand-dark)[២០]\
      #text(font: font-khmer-body, size: 6.5pt, fill: c-muted)[សហគ្រាសជម្រុះ]
    ],
    [
      #text(font: font-khmer-display, size: 10.5pt, weight: "bold", fill: c-teal)[៣ វគ្គ]\
      #text(font: font-khmer-body, size: 6.5pt, fill: c-muted)[បណ្តុះបណ្តាលស្នូល]
    ],
    [
      #text(font: font-khmer-display, size: 10.5pt, weight: "bold", fill: c-sand-dark)[១០០%]\
      #text(font: font-khmer-body, size: 6.5pt, fill: c-muted)[នវានុវត្តន៍ផលិតផល]
    ],
  )
]

#pagebreak()

// ==============================================================================
// PAGE 12: SECTION 1.3 PART 2 - REASONS & PROVINCIAL-NATIONAL ECOSYSTEM
// ==============================================================================

#text(font: font-khmer-display, size: 13.5pt, weight: "bold", fill: c-teal)[៣. មូលហេតុនៃការបង្កើតគម្រោងមន្ទីរពិសោធន៍កំពង់ធំ]#v(1mm)
#set par(leading: 5.6pt, justify: false)
#text(font: font-khmer-body, size: 8.2pt, fill: c-charcoal)[
  គម្រោងនេះដើរតួជាការអនុវត្តផ្ទាល់នៃយុទ្ធសាស្ត្របញ្ចកោណ ដំណាក់កាលទី១ របស់រាជរដ្ឋាភិបាលកម្ពុជា តាមរយៈ៖
]
#v(1mm)

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 2.5mm,
  block(fill: c-paper, inset: 2mm, radius: 3pt, stroke: (left: 2pt + c-teal))[
    #text(font: font-khmer-display, size: 8.2pt, weight: "bold", fill: c-teal)[ការកសាងសមត្ថភាពស្ថាប័ន៖]
    #v(0.4mm)
    #set par(leading: 4.8pt, justify: false)
    #text(font: font-khmer-body, size: 7.4pt, fill: c-charcoal)[មានតម្រូវការច្បាស់លាស់ក្នុងការធ្វើទំនើបកម្មធនធានមនុស្ស និងការធ្វើសមាហរណកម្មបច្ចេកវិទ្យាទៅក្នុងសហគ្រាសធុនតូចនិងមធ្យម (SMEs) នៅតាមជនបទ ដើម្បីផ្លាស់ប្តូរពួកវាពីគំរូសេដ្ឋកិច្ចក្រៅប្រព័ន្ធដែលគ្រាន់តែចិញ្ចឹមជីវិត ទៅជាអាជីវកម្មដែលមានរចនាសម្ព័ន្ធត្រឹមត្រូវ មានតម្លៃបន្ថែម និងគោរពតាមស្តង់ដារផលិតផល ឬសេវាកម្ម។]
  ],
  block(fill: c-paper, inset: 2mm, radius: 3pt, stroke: (left: 2pt + c-sand-dark))[
    #text(font: font-khmer-display, size: 8.2pt, weight: "bold", fill: c-sand-dark)[ការធ្វើទំនើបកម្មសេដ្ឋកិច្ច៖]
    #v(0.4mm)
    #set par(leading: 4.8pt, justify: false)
    #text(font: font-khmer-body, size: 7.4pt, fill: c-charcoal)[គម្រោងនេះមានគោលបំណងផ្សារភ្ជាប់គម្លាតរវាងគោលការណ៍ណែនាំថ្នាក់ជាតិ និងស្ថានភាពជាក់ស្តែងនៃសេដ្ឋកិច្ចខេត្ត។]
  ],
  block(fill: c-paper, inset: 2mm, radius: 3pt, stroke: (left: 2pt + c-teal-dark))[
    #text(font: font-khmer-display, size: 8.2pt, weight: "bold", fill: c-teal-dark)[និរន្តរភាពតំបន់៖]
    #v(0.4mm)
    #set par(leading: 4.8pt, justify: false)
    #text(font: font-khmer-body, size: 7.4pt, fill: c-charcoal)[គោលដៅស្នូលគឺការជំរុញការអនុវត្តសេដ្ឋកិច្ចចក្រា (Circular Economy) ដូចជាការកែច្នៃសំណល់កសិកម្ម (សំបកស្វាយចន្ទី និងសំណល់សរីរាង្គផ្សេងទៀត) ដើម្បីកាត់បន្ថយការអាស្រ័យលើការនាំចូលវត្ថុធាតុដើម និងធ្វើឱ្យប្រសើរឡើងនូវលទ្ធផលបរិស្ថាន។]
  ],
)

#v(1.5mm)
#align(left)[#text(font: font-khmer-body, size: 8.2pt, fill: c-charcoal)[
  ក្នុងបរិបទនៃគម្រោងនេះ ប្រព័ន្ធអេកូឡូស៊ីមិនមែនគ្រាន់តែជាការតភ្ជាប់ធម្មតាទេ ប៉ុន្តែជាការកសាងរចនាសម្ព័ន្ធសេដ្ឋកិច្ចដែលទ្រទ្រង់គ្នាទៅវិញទៅមករវាងថ្នាក់ខេត្ត និងថ្នាក់ជាតិ៖
]]

#v(1.5mm)

// Macro for 4-Quadrant Ecosystem Node (Slimmed to 62mm with generous breathing space)
#let eco-quadrant-node(num, title, body, color: c-teal, icon-name: "globe", width: 62mm) = block(
  width: width,
  stroke: 0.6pt + color.transparentize(60%),
  radius: 4.5pt,
  fill: c-white,
  inset: (x: 3mm, top: 2.5mm, bottom: 2.5mm),
)[
  #set align(left)
  #grid(
    columns: (auto, 1fr, auto),
    gutter: 2mm,
    align: (left + horizon, left + horizon, right + horizon),
    rect(fill: color, radius: 2pt, inset: (x: 2mm, y: 1mm))[
      #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-white)[#num]
    ],
    text(font: font-khmer-display, size: 8pt, weight: "bold", fill: color)[#title],
    lucide(icon-name, color: color, size: 9.5pt),
  )
  #v(0.4mm)
  #line(length: 100%, stroke: 0.35pt + c-line)
  #v(0.4mm)
  #set par(leading: 4.4pt, justify: false)
  #text(font: font-khmer-body, size: 7pt, fill: c-charcoal)[#body]
]

// 100% NATIVE 4-QUADRANT PROVINCIAL-NATIONAL ECOSYSTEM INFOGRAPHIC (GENEROUS SPACING)
#let ecosystem-quadrant-chart() = block(
  width: 100%,
  height: 134mm,
  inset: 0pt,
)[
  // Chart Title
  #place(top + center, dy: 0mm)[
    #text(font: font-khmer-display, size: 9.5pt, weight: "bold", fill: c-teal)[រចនាសម្ព័ន្ធប្រព័ន្ធអេកូឡូស៊ីសេដ្ឋកិច្ចខេត្ត-ជាតិ សម្រាប់គម្រោងអភិវឌ្ឍន៍ប្រកបដោយចីរភាព]
    #v(0.4mm)
    #rect(width: 25mm, height: 1.2pt, fill: c-sand)
  ]

  #let cx = 85mm
  #let cy = 68mm

  // Layer 1: Center Circle Hub (Radius 14mm: Left=71mm, Right=99mm. Clear space of 9mm to cards!)
  #place(top + left, dx: cx - 14mm, dy: cy - 14mm)[
    #circle(
      radius: 14mm,
      fill: c-paper,
      stroke: 1.8pt + c-teal,
    )[
      #align(center + horizon)[
        #box(fill: c-teal.lighten(85%), radius: 8pt, inset: (x: 2.2mm, y: 1mm))[
          #lucide("layers", color: c-teal, size: 9.5pt)
        ]
        #v(0.4mm)
        #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-teal)[ប្រព័ន្ធអេកូឡូស៊ី]
        #v(0.2mm)
        #text(font: font-khmer-display, size: 6.2pt, weight: "bold", fill: c-sand-dark)[សេដ្ឋកិច្ច]
        #v(0.4mm)
        #rect(fill: c-teal-dark, radius: 2pt, inset: (x: 2mm, y: 0.8mm))[
          #text(font: font-khmer-body, size: 5.2pt, fill: c-white)[កំពង់ធំ ⇄ ភ្នំពេញ]
        ]
      ]
    ]
  ]

  // Layer 2: All 4 Quadrant Cards with generous clearance
  // QUADRANT 1: TOP-LEFT (dx: 0mm to 62mm -> 9mm gap to circle)
  #place(top + left, dx: 0mm, dy: 10mm)[
    #eco-quadrant-node(
      "១",
      "ការតភ្ជាប់ពីថ្នាក់ខេត្តទៅថ្នាក់ជាតិ",
      [ធ្វើសមាហរណកម្ម SMEs ក្នុងស្រុកទៅក្នុងបណ្តាញពាណិជ្ជកម្មជាតិ លុបបំបាត់ភាពឯកោនៃទីផ្សារសេដ្ឋកិច្ច និងធានានូវលំហូរនៃកសិផលទៅកាន់តំបន់មានតម្រូវការខ្ពស់។],
      color: c-teal,
      width: 62mm,
    )
  ]

  // QUADRANT 2: TOP-RIGHT (dx: 108mm to 170mm -> 9mm gap to circle)
  #place(top + left, dx: 108mm, dy: 10mm)[
    #eco-quadrant-node(
      "២",
      "អភិបាលកិច្ច និងសហប្រតិបត្តិការ",
      icon-name: "landmark",
      [យន្តការអភិបាលកិច្ចមួយដែលបង្រួបបង្រួមរវាងមន្ទីរជំនាញខេត្ត និងថ្នាក់ជាតិ បានកាត់បន្ថយឧបសគ្គបច្ចេកទេស និងគាំទ្រយ៉ាងពេញលេញដល់សហគ្រាសក្នុងតំបន់។],
      color: c-sand-dark,
      width: 62mm,
    )
  ]

  // QUADRANT 3: BOTTOM-RIGHT (dy: 90mm -> 8mm gap below circle)
  #place(top + left, dx: 108mm, dy: 90mm)[
    #eco-quadrant-node(
      "៣",
      "ការរួមបញ្ចូលគ្នាដើម្បីនិរន្តរភាព",
      icon-name: "recycle",
      [ការរួមបញ្ចូលគ្នានៃធនធាន និងការតភ្ជាប់ជាមួយ "ធនាគារស្បៀងកម្ពុជា" ដើម្បីធានានូវសន្តិសុខស្បៀង ជំរុញសេដ្ឋកិច្ចចក្រា និងកាត់បន្ថយការខ្ជះខ្ជាយ។],
      color: c-sand,
      width: 62mm,
    )
  ]

  // QUADRANT 4: BOTTOM-LEFT (dy: 90mm -> 8mm gap below circle)
  #place(top + left, dx: 0mm, dy: 90mm)[
    #eco-quadrant-node(
      "៤",
      "ភាពធន់នៃប្រព័ន្ធអេកូឡូស៊ី",
      icon-name: "trending-up",
      [ការបណ្តុះបណ្តាលសហគ្រិនឱ្យមានភាពធន់ អនុវត្តវិធីសាស្ត្ររួមមាន Design Thinking និង Agile Management ដើម្បីឆ្លើយតបទៅនឹងទីផ្សារជាតិ។],
      color: c-teal-dark,
      width: 62mm,
    )
  ]

  // Layer 3: Flow Direction Arrow Badges in the Open Channels (Completely Clear of Any Overlap!)
  // Arrow 1 -> 2 (Top horizontal: pointing right)
  #place(top + left, dx: cx - 3.5mm, dy: 24mm)[
    #circle(radius: 3.5mm, fill: c-teal, stroke: 1.2pt + c-white)[
      #align(center + horizon)[#lucide("arrow-right", color: c-white, size: 6pt)]
    ]
  ]

  // Arrow 2 -> 3 (Right vertical: pointing down)
  #place(top + left, dx: 139mm - 3.5mm, dy: 66mm)[
    #circle(radius: 3.5mm, fill: c-sand-dark, stroke: 1.2pt + c-white)[
      #align(center + horizon)[#lucide("arrow-down", color: c-white, size: 6pt)]
    ]
  ]

  // Arrow 3 -> 4 (Bottom horizontal: pointing left)
  #place(top + left, dx: cx - 3.5mm, dy: 104mm)[
    #circle(radius: 3.5mm, fill: c-sand, stroke: 1.2pt + c-white)[
      #align(center + horizon)[#lucide("arrow-left", color: c-white, size: 6pt)]
    ]
  ]

  // Arrow 4 -> 1 (Left vertical: pointing up)
  #place(top + left, dx: 31mm - 3.5mm, dy: 66mm)[
    #circle(radius: 3.5mm, fill: c-teal-dark, stroke: 1.2pt + c-white)[
      #align(center + horizon)[#lucide("arrow-up", color: c-white, size: 6pt)]
    ]
  ]

  // Bottom Central Goal Banner
  #place(bottom + center, dy: 0mm)[
    #rect(
      fill: c-paper,
      stroke: 0.6pt + c-teal.transparentize(60%),
      radius: 4pt,
      inset: (x: 5mm, y: 2mm),
    )[
      #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-teal)[គោលដៅ៖]
      #text(font: font-khmer-body, size: 7pt, fill: c-charcoal)[ បង្កើតសេដ្ឋកិច្ចខេត្តរឹងមាំ តភ្ជាប់ទៅថ្នាក់ជាតិ និងមាននិរន្តរភាពយូរអង្វែង]
    ]
  ]
]

#ecosystem-quadrant-chart()

#pagebreak()

// ==============================================================================
// PAGE 13: SECTION 1.4 COMPLETE RESTORATION
// ==============================================================================
#text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand-dark)[បញ្ហាប្រឈមក្នុងមូលដ្ឋាន]\
#v(0.6mm)
#text(font: font-khmer-display, size: 13.5pt, weight: "bold", fill: c-teal)[១.៤ បញ្ហាប្រឈមជាប្រព័ន្ធក្នុងមូលដ្ឋាន]\
#v(0.6mm)
#set par(leading: 4.8pt, justify: true)
#text(font: font-khmer-body, size: 7.8pt, fill: c-charcoal)[
  សហគ្រាសក្នុងខេត្តកំពង់ធំបានកំពុងជួបប្រទះបញ្ហាកកស្ទះជាច្រើន ដែលរារាំងដល់ភាពប្រកួតប្រជែងរបស់ពួកគេទាំងនៅលើទីផ្សារក្នុងស្រុក និងអន្តរជាតិ៖
]
#v(2mm)

// Part A: 3 Systemic Local Challenges (3-column cards)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 3mm,
  // Card 1
  block(
    fill: c-white,
    stroke: 0.6pt + c-line,
    radius: 5pt,
    inset: (x: 3mm, y: 2.5mm),
    height: 44mm,
  )[
    #grid(
      columns: (auto, 1fr),
      gutter: 2mm,
      align: horizon,
      rect(fill: c-teal, radius: 2.5pt, inset: (x: 2mm, y: 1mm))[
        #text(font: font-khmer-display, size: 6.8pt, weight: "bold", fill: c-sand)[០១]
      ],
      text(font: font-khmer-display, size: 7.6pt, weight: "bold", fill: c-teal)[តម្លៃកសិផលទាប]
    )
    #v(1mm)
    #line(length: 100%, stroke: 0.4pt + c-line)
    #v(1mm)
    #set par(leading: 4.2pt, justify: true)
    #text(font: font-khmer-body, size: 6.8pt, fill: c-charcoal)[
      ផលិតផលដូចជាគ្រាប់ស្វាយចន្ទី ស្រូវ និងផលិតផលត្នោត ត្រូវបាននាំចេញយ៉ាងច្រើនសន្ធឹកសន្ធាប់ក្នុងស្ថានភាពមិនទាន់កែច្នៃ ដែលធ្វើឱ្យខេត្តបាត់បង់ឱកាសការងារផ្នែកផលិតកម្ម និងការរក្សាប្រាក់ចំណេញ។
    ]
  ],
  // Card 2
  block(
    fill: c-white,
    stroke: 0.6pt + c-line,
    radius: 5pt,
    inset: (x: 3mm, y: 2.5mm),
    height: 44mm,
  )[
    #grid(
      columns: (auto, 1fr),
      gutter: 2mm,
      align: horizon,
      rect(fill: c-sand-dark, radius: 2.5pt, inset: (x: 2mm, y: 1mm))[
        #text(font: font-khmer-display, size: 6.8pt, weight: "bold", fill: c-white)[០២]
      ],
      text(font: font-khmer-display, size: 7.6pt, weight: "bold", fill: c-sand-dark)[ភស្តុភារ និងឃ្លាំងត្រជាក់]
    )
    #v(1mm)
    #line(length: 100%, stroke: 0.4pt + c-line)
    #v(1mm)
    #set par(leading: 4.2pt, justify: true)
    #text(font: font-khmer-body, size: 6.8pt, fill: c-charcoal)[
      សហគ្រាសធុនតូច និងមធ្យមប្រឈមមុខនឹងការចំណាយខ្ពស់លើភស្តុភារ ការផ្គត់ផ្គង់វត្ថុធាតុដើមមិនទៀងទាត់ និងកង្វះខាតហេដ្ឋារចនាសម្ព័ន្ធឃ្លាំងស្វ័យប្រវត្តិ ឬខ្សែច្រវាក់ត្រជាក់ (Cold-chain)។
    ]
  ],
  // Card 3
  block(
    fill: c-white,
    stroke: 0.6pt + c-line,
    radius: 5pt,
    inset: (x: 3mm, y: 2.5mm),
    height: 44mm,
  )[
    #grid(
      columns: (auto, 1fr),
      gutter: 2mm,
      align: horizon,
      rect(fill: c-teal, radius: 2.5pt, inset: (x: 2mm, y: 1mm))[
        #text(font: font-khmer-display, size: 6.8pt, weight: "bold", fill: c-sand)[០៣]
      ],
      text(font: font-khmer-display, size: 7.6pt, weight: "bold", fill: c-teal)[គម្លាតឌីជីថល]
    )
    #v(1mm)
    #line(length: 100%, stroke: 0.4pt + c-line)
    #v(1mm)
    #set par(leading: 4.2pt, justify: true)
    #text(font: font-khmer-body, size: 6.8pt, fill: c-charcoal)[
      ម្ចាស់សហគ្រាសនៅតែមានកង្វះខាតយ៉ាងខ្លាំងនូវចំណេះដឹងផ្នែកឌីជីថល ដែលបានដាក់កំហិតដល់ការចូលរួមក្នុងពាណិជ្ជកម្មអេឡិចត្រូនិក ការកត់ត្រាបញ្ជីស្នាម និងការគ្រប់គ្រងផ្អែកលើទិន្នន័យ។
    ]
  ],
)

#v(2.5mm)

// Part B Subheader: Innovation Bottlenecks in the Enterprise Ecosystem
#rect(
  width: 100%,
  fill: c-sand.lighten(88%),
  stroke: (left: 3pt + c-sand-dark, rest: 0.4pt + c-sand.lighten(40%)),
  radius: (right: 4pt),
  inset: (x: 3.5mm, y: 2mm),
)[
  #grid(
    columns: (auto, 1fr),
    gutter: 2.5mm,
    align: horizon,
    lucide("lightbulb", color: c-sand-dark, size: 10pt),
    text(font: font-khmer-display, size: 8.2pt, weight: "bold", fill: c-sand-dark)[
      បញ្ហាប្រឈមនៃនវានុវត្តន៍ក្នុងប្រព័ន្ធអេកូឡូស៊ីសហគ្រាស
    ]
  )
]

#v(2.5mm)

// Part B: 4 Innovation Challenges with 4 Dedicated Images (2x2 Grid)
#let innov-challenge-card(num, title, body, img-path, badge-color: c-teal) = block(
  width: 100%,
  height: 48mm,
  stroke: 0.6pt + c-line,
  radius: 5pt,
  fill: c-white,
  clip: true,
)[
  #grid(
    columns: (34mm, 1fr),
    rows: (100%),
    [
      #image("../assets/photos/" + img-path, width: 100%, height: 100%, fit: "cover")
    ],
    [
      #pad(top: 2.2mm, bottom: 2mm, left: 3mm, right: 3mm)[
        #grid(
          columns: (auto, 1fr),
          gutter: 2mm,
          align: horizon,
          rect(fill: badge-color, radius: 2.5pt, inset: (x: 2mm, y: 1mm))[
            #text(font: font-khmer-display, size: 6.8pt, weight: "bold", fill: c-white)[#num]
          ],
          text(font: font-khmer-display, size: 7.6pt, weight: "bold", fill: badge-color)[#title]
        )
        #v(1mm)
        #line(length: 100%, stroke: 0.4pt + c-line)
        #v(0.8mm)
        #set par(leading: 4.2pt, justify: true)
        #text(font: font-khmer-body, size: 6.8pt, fill: c-charcoal)[#body]
      ]
    ]
  )
]

#grid(
  columns: (1fr, 1fr),
  gutter: 3.5mm,
  innov-challenge-card(
    "០១",
    "ផ្នត់គំនិតប្រពៃណីចាក់គ្រឹះ",
    "ម្ចាស់អាជីវកម្មជាច្រើនដំណើរការអាជីវកម្មដោយផ្អែកលើទម្លាប់តាមបែបវិចារណញាណដែលបានបន្តពីមួយជំនាន់ទៅមួយជំនាន់ ដែលបង្កើតឱ្យមានការប្រឆាំងនឹងការទទួលយកវិធីសាស្ត្រដោះស្រាយបញ្ហាដែលមានរចនាសម្ព័ន្ធដូចជា Design Thinking។",
    "04.jpg",
    badge-color: c-teal,
  ),
  innov-challenge-card(
    "០២",
    "កង្វះខាតធនធាន Prototyping",
    "សហគ្រាសតូចៗខ្វះកញ្ចប់ថវិកាបម្រុងដែលចាំបាច់ដើម្បីធ្វើតេស្តសាកល្បងលើការផ្លាស់ប្តូរផលិតផលថ្មីៗ ដែលនាំឱ្យពួកគេមានការភ័យខ្លាចក្នុងការពិសោធន៍ និងការបរាជ័យ។",
    "02.jpg",
    badge-color: c-sand-dark,
  ),
  innov-challenge-card(
    "០៣",
    "កង្វះហេដ្ឋារចនាសម្ព័ន្ធកែច្នៃ",
    "ការខ្វះខាតកន្លែងកែច្នៃដែលមានស្វ័យប្រវត្តិកម្ម និងការខ្វះប្រព័ន្ធរក្សាទុកត្រជាក់ (Cold-chain) ដែលមានស្ថិរភាព បានធ្វើឱ្យពិបាកខាងបច្ចេកទេសក្នុងការធ្វើឱ្យនវានុវត្តន៍ផ្នែកសុវត្ថិភាពចំណីអាហារ និងអនាម័យមានភាពទូលំទូលាយ។",
    "DSC_8462.jpg",
    badge-color: c-teal,
  ),
  innov-challenge-card(
    "០៤",
    "ភាពឯកោនៃខ្សែច្រវាក់ផ្គត់ផ្គង់",
    "ដោយសារខ្សែច្រវាក់ផ្គត់ផ្គង់មានភាពបែកខ្ញែក និងប្រព័ន្ធភស្តុភារផ្តោតទៅលើការធ្វើពាណិជ្ជកម្មតាមព្រំដែនជាងទីក្រុងធំៗ ធ្វើឱ្យអាជីវកម្មពិបាកក្នុងការស្វែងរកវត្ថុធាតុដើមដែលចាំបាច់ ដើម្បីធ្វើការសាកល្បងការអនុវត្តសេដ្ឋកិច្ចចក្រា (Circular Economy)។",
    "03.jpg",
    badge-color: c-sand-dark,
  ),
)

#pagebreak()

// ==============================================================================
// PAGE 14: SECTION 1.5 (SPREAD 3 RIGHT) - 4-QUADRANT INNOVATION INFOGRAPHIC
// ==============================================================================
#text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand-dark)[សសរស្តម្ភនវានុវត្តន៍ទាំង ៤]\
#v(0.8mm)
#text(font: font-khmer-display, size: 13pt, weight: "bold", fill: c-teal)[១.៥ គោលបំណង និងនវានុវត្តន៍លើ ៤ វិមាត្រស្នូល]\
#v(1mm)

#set par(leading: 5.2pt, justify: true)
#text(font: font-khmer-body, size: 7.8pt, fill: c-charcoal)[
  មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ មានចក្ខុវិស័យក្លាយជាគំរូនៃប្រព័ន្ធអេកូឡូស៊ីនវានុវត្តន៍មួយ ដែលជាទីតាំងសម្រាប់សហគ្រិន អ្នកច្នៃប្រឌិត អ្នកស្រាវជ្រាវ និងមន្ត្រីចាប់ពីថ្នាក់មូលដ្ឋាន ក្នុងការបញ្ចូលនវានុវត្តន៍ភាពទៅក្នុងប្រព័ន្ធទីផ្សារ និងប្រព័ន្ធអភិបាលកិច្ចសម្រាប់អនាគតកម្ពុជា។ គម្រោងនេះមានគោលបំណង៖   
]

#v(1.2mm)

// 3 Objectives in 3 compact cards (Verbatim from docx)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 2.5mm,
  block(fill: c-paper, inset: (x: 2.5mm, y: 1.8mm), radius: 3pt, stroke: (left: 2.2pt + c-teal))[
    #text(font: font-khmer-display, size: 8pt, weight: "bold", fill: c-teal)[បង្ហាញពីសក្តានុពលក្នុងស្រុក]
    #v(0.3mm)
    #set par(leading: 4.6pt, justify: true)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[បង្ហាញពីសក្តានុពលដែលមានក្នុងស្រុក ដើម្បីអនុញ្ញាតឱ្យសហគមន៍បានចូលរួមចំណែកក្នុងការសម្រេចបាននូវវឌ្ឍនភាពប្រកបដោយនវានុវត្តន៍ ចីរភាព និងនិរន្តរភាព ក្រោមយុទ្ធសាស្ត្របញ្ចកោណ។]
  ],
  block(fill: c-paper, inset: (x: 2.5mm, y: 1.8mm), radius: 3pt, stroke: (left: 2.2pt + c-sand-dark))[
    #text(font: font-khmer-display, size: 8pt, weight: "bold", fill: c-sand-dark)[ផ្តល់ឱកាសដល់ ២០ សហគ្រាស]
    #v(0.3mm)
    #set par(leading: 4.6pt, justify: true)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[ផ្តល់ឱកាសឱ្យសិក្ខាកាមទាំង ២០រូប ដែលជាបេក្ខជនប្រកួតប្រជែង អាចបញ្ចូលគំនិតនវានុវត្តន៍ក្នុងអាជីវកម្មរបស់ពួកគេ ដើម្បីទាក់ទាញវិនិយោគិន ពង្រឹងភាពនវានុវត្តន៍ និងសហគ្រិនភាពក្នុងខេត្តកំពង់ធំ។]
  ],
  block(fill: c-paper, inset: (x: 2.5mm, y: 1.8mm), radius: 3pt, stroke: (left: 2.2pt + c-teal-dark))[
    #text(font: font-khmer-display, size: 8pt, weight: "bold", fill: c-teal-dark)[ស្វែងរកម្ចាស់ជ័យលាភី ៣ រូប]
    #v(0.3mm)
    #set par(leading: 4.6pt, justify: true)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[ស្វែងរកម្ចាស់ជ័យលាភីទាំង ៣រូប ដែលជាបេក្ខជនឆ្នើម និងមានភាពនវានុវត្តន៍ខ្ពស់ជាងគេ ព្រមទាំងទទួលបានរង្វាន់ជាទឹកប្រាក់សរុបរហូតដល់ ៤៨,០០០,០០០ រៀល។]
  ],
)

#v(1.2mm)
#text(font: font-khmer-body, size: 7.8pt, fill: c-charcoal)[
  ដើម្បីដោះស្រាយបញ្ហាដែលសហគ្រិនបានជួបប្រទះ គម្រោងមន្ទីរពិសោធន៍កំពង់ធំបានជំរុញការផ្លាស់ប្តូរសហគ្រាសតាមរយៈ ៤ វិមាត្រស្នូល៖
]

#v(1.5mm)

// Macro for Horizontal Alternating Dimension Card
#let dimension-card-row(
  num: "១",
  title: "",
  en-title: "",
  body: "",
  photo: "",
  color: c-teal,
  icon-name: "cog",
  image-left: true,
  height: 39mm,
) = block(
  width: 100%,
  height: height,
  stroke: 0.6pt + color.transparentize(60%),
  radius: 5pt,
  fill: c-white,
  clip: true,
)[
  #let image-block = box(
    width: 56mm,
    height: 100%,
    clip: true,
  )[
    #image(photo, width: 100%, height: 100%, fit: "cover")
  ]

  #let text-block = pad(x: 3.8mm, y: 2.2mm)[
    // Header row
    #grid(
      columns: (auto, 1fr, auto),
      gutter: 2.2mm,
      align: horizon,
      circle(radius: 2.8mm, fill: color)[
        #align(center + horizon)[#text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-white)[#num]]
      ],
      [
        #text(font: font-khmer-display, size: 8.2pt, weight: "bold", fill: color)[#title]
        #h(2mm)
        #text(font: font-sans, size: 6.2pt, weight: "bold", fill: color.lighten(25%))[#en-title]
      ],
      box(fill: color.lighten(90%), radius: 3pt, inset: (x: 1.8mm, y: 1.2mm))[
        #lucide(icon-name, color: color, size: 8.5pt)
      ],
    )
    #v(0.6mm)
    #line(length: 100%, stroke: 0.4pt + c-line)
    #v(0.6mm)
    #set par(leading: 4.5pt, justify: true)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[#body]
  ]

  #if image-left [
    #grid(
      columns: (56mm, 1fr),
      image-block,
      text-block,
    )
  ] else [
    #grid(
      columns: (1fr, 56mm),
      text-block,
      image-block,
    )
  ]
]

// 4 ALTERNATING HORIZONTAL DIMENSION CARDS
#stack(
  spacing: 2.4mm,

  // Row 1: Image Left, Content Right
  dimension-card-row(
    num: "១",
    title: "នវានុវត្តន៍នៃខ្សែច្រវាក់ផលិតកម្ម",
    en-title: "Processing Innovation",
    photo: "../assets/photos/03.jpg",
    color: c-teal,
    icon-name: "cog",
    image-left: true,
    height: 39mm,
    body: [ផ្លាស់ប្តូរការផលិតពីការប្រើដៃសុទ្ធសាធ ទៅជាការប្រើប្រាស់បច្ចេកទេសទំនើប ស្វ័យប្រវត្តិកម្មកម្រិតមធ្យម និងការប្រើប្រាស់ម៉ាស៊ីនវេចខ្ចប់ ដើម្បីកាត់បន្ថយការខាតបង់ផលិតផល និងបង្កើនល្បឿនផលិតកម្ម ព្រមទាំងការត្រួតពិនិត្យអនាម័យតាមស្តង់ដារដើម្បីចូលទីផ្សារទំនើប។],
  ),

  // Row 2: Content Left, Image Right
  dimension-card-row(
    num: "២",
    title: "នវានុវត្តន៍លើសេដ្ឋកិច្ចចក្រា",
    en-title: "Circular Economy Innovation",
    photo: "../assets/photos/07.jpg",
    color: c-sand-dark,
    icon-name: "recycle",
    image-left: false,
    height: 39mm,
    body: [បង្រៀនឱ្យម្ចាស់អាជីវកម្មមើលឃើញ «សំណល់» ថាជា «ធនធាន» ឧទាហរណ៍៖ ការប្រមូលសំបកស្វាយចន្ទី ឬសំណល់កសិកម្មផ្សេងទៀត ដើម្បីកែច្នៃទៅជាជីសរីរាង្គ ឬវត្ថុធាតុដើមសម្រាប់ផលិតផលផ្សេងៗទៀត ដើម្បីកាត់បន្ថយការខាតបង់។],
  ),

  // Row 3: Image Left, Content Right
  dimension-card-row(
    num: "៣",
    title: "នវានុវត្តន៍លើវិធីសាស្ត្រគិត",
    en-title: "Mindset Innovation",
    photo: "../assets/photos/18.jpg",
    color: c-sand-dark,
    icon-name: "lightbulb",
    image-left: true,
    height: 39mm,
    body: [ដោះស្រាយបញ្ហាប្រកបដោយរចនាសម្ព័ន្ធ (Structured Problem Solving) តាមរយៈវិធីសាស្ត្រ Design Thinking បំបែកបញ្ហាធំៗឱ្យទៅជាកិច្ចការតូចៗ និងមានផែនការច្បាស់លាស់ (Gantt Chart) ព្រមទាំងមានកញ្ចប់ថវិកាបម្រុងសម្រាប់ហានិភ័យ។],
  ),

  // Row 4: Content Left, Image Right
  dimension-card-row(
    num: "៤",
    title: "នវានុវត្តន៍លើផ្នែកឌីជីថល និងទីផ្សារ",
    en-title: "Digital & Market Innovation",
    photo: "../assets/photos/10.jpg",
    color: c-teal,
    icon-name: "trending-up",
    image-left: false,
    height: 39mm,
    body: [ប្រើប្រាស់ទិន្នន័យដើម្បីធ្វើការសម្រេចចិត្ត (លែងផលិតតាមអារម្មណ៍) និងការបង្កើតម៉ាកយីហោ (Branding) ដែលជួយឱ្យផលិតផលជនបទមានការរចនាបែបទំនើប អាចប្រកួតប្រជែងជាមួយផលិតផលនាំចូលបាន។],
  ),
)

#pagebreak()

// PAGE 15: SECTION 1.6 (SPREAD 4 LEFT) - FULL ORIGINAL NARRATIVE & 4 CORE ROLES
// ==============================================================================
#text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand-dark)[ដៃគូអនុវត្តគម្រោង]\
#v(0.6mm)
#text(font: font-khmer-display, size: 12.5pt, weight: "bold", fill: c-teal)[១.៦ តួនាទីរបស់ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP)]\
#v(0.8mm)

#set par(leading: 5pt, justify: true)
#text(font: font-khmer-body, size: 7.6pt, fill: c-charcoal)[
  ក្នុងនាមជាអ្នកអនុវត្ត ASIP ដើរតួជាមជ្ឈមណ្ឌលគំនិត និងជាប្រតិបត្តិករដ៏ជំនាញ ដែលជាស្ពានតភ្ជាប់រវាងអាណត្តិគោលនយោបាយថ្នាក់ជាតិ និងល្បឿននៃការអនុវត្តប្រកបដោយប្រសិទ្ធភាពនៅថ្នាក់ខេត្ត។ ASIP បានធ្វើការផ្លាស់ប្តូរវិស័យដែលមិនសូវមានចលនា ឱ្យទៅជាក្រុមសហគ្រាសដែលមានភាពរហ័សរហួន និងផ្អែកលើទិន្នន័យ ដើម្បីធានាថា «យុទ្ធសាស្ត្របញ្ចកោណ» ត្រូវបានអនុវត្តដោយជោគជ័យ និងទទួលបានលទ្ធផលជាក់ស្តែងដល់សហគ្រាសធុនតូចនិងមធ្យម និងសិប្បករក្នុងមូលដ្ឋាន។
]

#v(0.8mm)
#text(font: font-khmer-body, size: 7.6pt, fill: c-charcoal)[
  ម្យ៉ាងវិញទៀត ASIP ដើរតួជាស្ថាបត្យករផ្នែកឌីជីថលសម្រាប់ខេត្តកំពង់ធំ តាមរយៈការធ្វើឌីជីថលូបនីយកម្មលើសហគ្រាសធុនតូចនិងមធ្យមចំនួន ២០ សម្រាប់រដូវកាលទី១ និងបេក្ខជនបន្តបន្ទាប់ ព្រមទាំងតភ្ជាប់ពួកគេទៅនឹងប្រព័ន្ធពាណិជ្ជកម្មឌីជីថលក្នុងប្រទេស។ លើសពីនេះ ASIP បានដំណើរការក្នុងនាមជាស្ពានតភ្ជាប់ជំនាញវិជ្ជាជីវៈរវាងរាជរដ្ឋាភិបាល មូលនិធិអភិវឌ្ឍន៍ជំនាញ (SDF) និងសហគ្រិនខ្មែរ (KE) តាមរយៈសមត្ថភាពក្នុងការតម្រង់ទិសភាគីពាក់ព័ន្ធថ្នាក់ជាតិទាំងនេះឱ្យដើរក្នុងទិសដៅតែមួយ ធានាថាថវិការដ្ឋត្រូវបានប្រើប្រាស់ដោយតម្លាភាពខ្ពស់ ប្រសិទ្ធភាពប្រតិបត្តិការអតិបរមា និងទទួលបានលទ្ធផលវិជ្ជមានច្បាស់លាស់។
]

#v(0.8mm)
#text(font: font-khmer-body, size: 7.6pt, fill: c-charcoal)[
  តាមរយៈសមិទ្ធផលក្នុងរដូវកាលទី១ ASIP បានដឹកនាំ និងជ្រើសរើសបេក្ខជនជាសហគ្រិនទាំង ២០រូប ដោយជោគជ័យ ក្នុងការជំរុញ និងបង្កើតផលិតផលថ្មីៗជាច្រើនបន្តបន្ទាប់ទៀត។
]

#v(1mm)

// BRAND SHOWCASE: ASIP LOGO & IDENTITY BANNER
#block(
  width: 100%,
  fill: c-paper,
  stroke: 0.6pt + c-sand.transparentize(40%),
  radius: 4pt,
  inset: (x: 4mm, y: 2.2mm),
)[
  #grid(
    columns: (auto, 1fr),
    gutter: 4.5mm,
    align: horizon,
    [
      #block(
        fill: c-white,
        radius: 3.5pt,
        stroke: 0.4pt + c-teal.transparentize(70%),
        inset: (x: 3.5mm, y: 1.8mm),
      )[
        #image("/assets/logos/asip.webp", height: 13.5mm, fit: "contain")
      ]
    ],
    [
      #set align(left)
      #text(font: font-khmer-display, size: 8.8pt, weight: "bold", fill: c-teal)[ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP)]\
      #v(0.2mm)
      #text(font: font-sans, size: 6.8pt, weight: "bold", fill: c-sand-dark)[ANGKOR SOCIAL INNOVATION PARK]\
      #v(0.2mm)
      #text(font: font-khmer-body, size: 6.8pt, fill: c-charcoal.lighten(20%))[ប្រតិបត្តិករអនុវត្ត និងសម្របសម្រួលប្រព័ន្ធអេកូឡូស៊ី InnoLab Kampong Thom]
    ]
  )
]

#v(1mm)
#text(font: font-khmer-body, size: 7.6pt, weight: "bold", fill: c-teal)[
  សកម្មភាព និងតួនាទីស្នូលរបស់ ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP) ក្នុងគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំរួមមាន៖
]

#v(1.2mm)

// Macro for ASIP Role Card (Calibrated 45mm height)
#let asip-network-card(
  num: "១",
  title: "",
  bullets: (),
  tag: none,
  partners: (),
  color: c-teal,
  icon-name: "users",
  width: 100%,
  height: 45mm,
) = block(
  width: width,
  height: height,
  stroke: 0.6pt + color.transparentize(55%),
  radius: 5pt,
  fill: c-white,
  clip: true,
)[
  // Header bar
  #block(
    width: 100%,
    fill: color,
    inset: (x: 3.5mm, top: 2mm, bottom: 2mm),
  )[
    #grid(
      columns: (auto, 1fr, auto),
      gutter: 2.2mm,
      align: horizon,
      circle(radius: 2.8mm, fill: c-white)[
        #align(center + horizon)[#text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: color)[#num]]
      ],
      text(font: font-khmer-display, size: 8pt, weight: "bold", fill: c-white)[#title],
      lucide(icon-name, color: c-white, size: 9pt),
    )
  ]

  // Body content
  #pad(x: 3.5mm, top: 2mm, bottom: 2mm)[
    #if tag != none [
      #box(fill: color.lighten(88%), radius: 2.5pt, inset: (x: 2.2mm, y: 1mm))[
        #text(font: font-khmer-display, size: 6.2pt, weight: "bold", fill: color)[#tag]
      ]
      #v(0.8mm)
    ]

    #if partners.len() > 0 [
      #grid(
        columns: partners.map(_ => 1fr),
        gutter: 1.5mm,
        ..partners.map(p => block(
          width: 100%,
          fill: c-paper,
          stroke: 0.4pt + c-sand.transparentize(50%),
          radius: 2pt,
          inset: (x: 1.2mm, y: 0.8mm),
          align(center)[#text(font: font-khmer-display, size: 5.8pt, weight: "bold", fill: c-sand-dark)[#p]]
        ))
      )
      #v(0.8mm)
    ]

    #set par(leading: 4.2pt, justify: false)
    #for bullet in bullets [
      #grid(
        columns: (auto, 1fr),
        gutter: 1.8mm,
        text(font: font-khmer-body, size: 7pt, fill: color)[•],
        text(font: font-khmer-body, size: 6.8pt, fill: c-charcoal)[#bullet]
      )
      #v(0.5mm)
    ]
  ]
]

// 2x2 Grid of 4 Role Cards
#grid(
  columns: (1fr, 1fr),
  column-gutter: 3.5mm,
  row-gutter: 3.5mm,

  asip-network-card(
    num: "១",
    title: "ប្រតិបត្តិករគម្រោង និងអ្នកដឹកនាំកម្មវិធី",
    tag: "ការបណ្តុះបណ្តាល · ការប្រឹក្សាផ្ទាល់ (Mentorship)",
    color: c-teal,
    icon-name: "users",
    bullets: (
      [ASIP ទទួលខុសត្រូវក្នុងការរៀបចំ និងដំណើរការកម្មវិធីបណ្តុះបណ្តាល ព្រមទាំងផ្តល់ការប្រឹក្សាយោបល់ (Mentorship Program) ដល់ម្ចាស់អាជីវកម្មខ្នាតតូចនិងមធ្យម (SMEs) និងយុវជនជំនាន់ក្រោយ។],
      [កម្មវិធីទាំងនេះ ASIP ជួយបណ្តុះបណ្តាលពួកគាត់ចេះច្នៃប្រឌិត ដោះស្រាយបញ្ហាប្រឈមក្នុងអាជីវកម្ម និងពង្រឹងភាពធន់ (Resilience) ក្នុងទីផ្សារ។],
    ),
  ),

  asip-network-card(
    num: "២",
    title: "ការសហការជាមួយដៃគូអភិវឌ្ឍន៍ជាតិ",
    partners: ("មូលនិធិ SDF", "សហគ្រិនខ្មែរ", "រដ្ឋបាលខេត្ត"),
    color: c-sand-dark,
    icon-name: "handshake",
    bullets: (
      [ASIP បានសហការយ៉ាងជិតស្និទ្ធជាមួយស្ថាប័នរដ្ឋ និងអង្គការដៃគូនានា រួមមាន៖ មូលនិធិអភិវឌ្ឍន៍ជំនាញ (SDF), សហគ្រិនខ្មែរ (Khmer Enterprise - KE) និងរដ្ឋបាលខេត្តកំពង់ធំ។],
      [ដើម្បីធានាការតម្រង់ទិសយុទ្ធសាស្ត្ររួម ប្រសិទ្ធភាពនៃការបែងចែកថវិកា និងការគាំទ្រសហគ្រាសក្នុងតំបន់ឱ្យមាននិរន្តរភាព។],
    ),
  ),

  asip-network-card(
    num: "៣",
    title: "ការកសាងប្រព័ន្ធអេកូឡូស៊ី និងទីផ្សារ",
    tag: "មនុស្ស · ចំណេះដឹង · បច្ចេកវិទ្យានវានុវត្តន៍",
    color: c-sand-dark,
    icon-name: "globe",
    bullets: (
      [តាមរយៈការភ្ជាប់មនុស្ស ចំណេះដឹង និងបច្ចេកវិទ្យា (Connecting people, knowledge, and innovation) ASIP ជួយសម្របសម្រួលឱ្យសហគ្រិនក្នុងខេត្តទទួលបានបណ្តាញទីផ្សារទូលំទូលាយ។],
      [ជួយសហគ្រាសទទួលបានបច្ចេកវិទ្យាកែច្នៃកសិផលទំនើប និងឱកាសទាក់ទាញវិនិយោគិនជាតិ និងអន្តរជាតិ។],
    ),
  ),

  asip-network-card(
    num: "៤",
    title: "ការគាំទ្រផ្នែកច្បាប់ និងទំនាក់ទំនងរដ្ឋាភិបាល",
    tag: "បទប្បញ្ញត្តិ · ការអនុលោមតាមច្បាប់ (Compliance)",
    color: c-teal,
    icon-name: "scale",
    bullets: (
      [តាមរយៈការតភ្ជាប់មនុស្ស ចំណេះដឹង និងបច្ចេកវិទ្យា (Connecting people, knowledge, and innovation) ASIP ជួយសម្របសម្រួលឱ្យសហគ្រិនក្នុងខេត្តកំពង់ធំអាចទទួលបាននូវបណ្តាញទីផ្សារទូលំទូលាយ បច្ចេកវិទ្យាកែច្នៃកសិផលទំនើប និងឱកាសទាក់ទាញទុនវិនិយោគ។],
    ),
  ),
)

#v(1.5mm)

// Bottom Mission Callout
#block(
  width: 100%,
  stroke: 0.6pt + c-teal.transparentize(60%),
  radius: 4pt,
  fill: c-paper,
  inset: (x: 4mm, y: 2mm),
)[
  #grid(
    columns: (auto, 1fr),
    gutter: 2.5mm,
    align: horizon,
    box(fill: c-teal.lighten(85%), radius: 4pt, inset: (x: 2mm, y: 1.5mm))[
      #lucide("landmark", color: c-teal, size: 10pt)
    ],
    [
      #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-teal)[បេសកកម្មស្នូល៖]
      #text(font: font-khmer-body, size: 7pt, fill: c-charcoal)[ ស្ពានតភ្ជាប់រវាងគោលនយោបាយថ្នាក់ជាតិ និងការអនុវត្តជាក់ស្តែងនៅមូលដ្ឋាន ដើម្បីផលប្រយោជន៍របស់សហគ្រាសធុនតូចនិងមធ្យម]
    ]
  )
]

#pagebreak()

// PAGE 16: SECTION 1.7 (SPREAD 4 RIGHT) - ONE ACTION, ONE IMAGE EDITORIAL DESIGN
// ==============================================================================
#text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand-dark)[ដំណាក់កាលអនុវត្តគម្រោង]\
#v(0.6mm)
#text(font: font-khmer-display, size: 13.2pt, weight: "bold", fill: c-teal)[១.៧ ដំណាក់កាលស្នូលទាំង ៧ នៃការអនុវត្តគម្រោង]\
#v(0.8mm)
#text(font: font-khmer-body, size: 8pt, fill: c-muted)[ដំណើរការអនុវត្តជាក់ស្តែងជាជំហានៗប្រកបដោយភាពច្បាស់លាស់ និងការតាមដានយ៉ាងហ្មត់ចត់ ចាប់ពីការជ្រើសរើស រហូតដល់ការប្រកួតប្រជែងជោគជ័យ]
#v(2.6mm)

#let stage-card(num, title, date, desc, photo, icon-name: "check-circle-2") = block(
  width: 100%,
  height: 48mm,
  fill: c-white,
  stroke: 0.6pt + c-line,
  radius: 6pt,
  clip: true,
)[
  #grid(
    columns: (35mm, 1fr),
    rows: (100%),
    [
      #image("../assets/photos/" + photo, width: 100%, height: 100%, fit: "cover")
    ],
    [
      #pad(top: 2.2mm, bottom: 2mm, left: 3.2mm, right: 3mm)[
        #grid(
          columns: (auto, 1fr, auto),
          gutter: 2mm,
          align: horizon,
          [
            #rect(fill: c-teal, radius: 2.5pt, inset: (x: 2.2mm, y: 1mm))[
              #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-sand)[#num]
            ]
          ],
          [
            #text(font: font-khmer-display, size: 6.8pt, weight: "bold", fill: c-sand-dark)[#date]
          ],
          [
            #lucide(icon-name, color: c-sand, size: 9pt)
          ]
        )
        #v(1.2mm)
        #text(font: font-khmer-display, size: 8.2pt, weight: "bold", fill: c-teal)[#title]\
        #v(0.6mm)
        #set par(leading: 4.4pt, justify: true)
        #text(font: font-khmer-body, size: 7pt, fill: c-charcoal)[#desc]
      ]
    ]
  )
]

#grid(
  columns: (1fr, 1fr),
  gutter: 3.5mm,
  stage-card(
    "០១",
    "ការប្រកាសទទួលពាក្យ",
    "កក្កដា–សីហា ២០២៥",
    "យុទ្ធនាការផ្សព្វផ្សាយ និងបើកទទួលពាក្យ ដោយទទួលបានបេក្ខជនសរុប ១១១ នាក់ មកពីបណ្តាស្រុក និងក្រុងនានា។",
    "01.jpg",
    icon-name: "users",
  ),
  stage-card(
    "០២",
    "ការចុះវាយតម្លៃ និងសម្ពោធ",
    "កញ្ញា–តុលា ២០២៥",
    "ចុះវាយតម្លៃផ្ទាល់ដល់មូលដ្ឋានអាជីវកម្ម និងរៀបចំពិធីសម្ពោធ ដោយជ្រើសរើសបាន ២០ សហគ្រាសឆ្នើម។",
    "07.jpg",
    icon-name: "shield-check",
  ),
  stage-card(
    "០៣",
    "វគ្គបណ្តុះបណ្តាលសមត្ថភាព",
    "តុលា–វិច្ឆិកា ២០២៥",
    "វគ្គបណ្តុះបណ្តាលសមត្ថភាពស្នូល ៣ វគ្គធំៗ រួមមាន Design Thinking, គំរូអាជីវកម្ម និងការគ្រប់គ្រង។",
    "12.jpg",
    icon-name: "lightbulb",
  ),
  stage-card(
    "០៤",
    "ពិសោធន៍ និងបង្កើតគំរូ",
    "វិច្ឆិកា–ធ្នូ ២០២៥",
    "ដំណើរការបង្កើតគំនិតច្នៃប្រឌិត ការកែច្នៃផលិតផលគំរូ (Prototyping) និងការធ្វើតេស្តសាកល្បងលើទីផ្សារ។",
    "08.jpg",
    icon-name: "sprout",
  ),
  stage-card(
    "០៥",
    "ទស្សនកិច្ចសិក្សា InnoTour",
    "ធ្នូ ២០២៥",
    [ដំណើរទស្សនកិច្ចសិក្សាដកពិសោធន៍ #box[InnoTour] នៅខេត្តសៀមរាប ដើម្បីផ្លាស់ប្តូរបទពិសោធន៍ជាក់ស្តែង។],
    "03.jpg",
    icon-name: "globe",
  ),
  stage-card(
    "០៦",
    "ផលិតវីដេអូ និងផ្សព្វផ្សាយ",
    "ធ្នូ–មករា ២០២៦",
    "ការផលិតវីដេអូឯកសារអាជីវកម្ម និងយុទ្ធនាការផ្សព្វផ្សាយឌីជីថលលើបណ្តាញសង្គមជូនសហគ្រាស។",
    "14.jpg",
    icon-name: "trending-up",
  ),
)

#v(3.2mm)

// Climax Feature Card: Stage 07 (Grand Finale Pitching & Awards)
#block(
  width: 100%,
  height: 55mm,
  fill: c-white,
  stroke: 1.2pt + c-sand,
  radius: 6pt,
  clip: true,
)[
  #grid(
    columns: (78mm, 1fr),
    rows: (100%),
    [
      #image("../assets/photos/finnal-pitching-2.jpg", width: 100%, height: 100%, fit: "cover")
    ],
    [
      #pad(top: 2.8mm, bottom: 2.5mm, left: 3.8mm, right: 3.8mm)[
        #grid(
          columns: (auto, 1fr, auto),
          gutter: 2.5mm,
          align: horizon,
          [
            #rect(fill: c-sand, radius: 2.5pt, inset: (x: 2.8mm, y: 1.3mm))[
              #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-white)[ដំណាក់កាលទី ០៧]
            ]
          ],
          [
            #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-sand-dark)[មីនា ២០២៦]
          ],
          [
            #rect(fill: c-sand.lighten(85%), radius: 3pt, inset: 1.8mm)[
              #lucide("award", color: c-sand-dark, size: 13pt)
            ]
          ]
        )
        #v(1.6mm)
        #text(font: font-khmer-display, size: 9.6pt, weight: "bold", fill: c-teal)[ទិវាប្រកួតប្រជែងឡើងពេជ្រចុងក្រោយ និងពិធីប្រគល់រង្វាន់]\
        #v(1mm)
        #set par(leading: 4.8pt, justify: true)
        #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
          ទិវាប្រកួតប្រជែងគំនិតនវានុវត្តន៍ចុងក្រោយ (Final Pitching Day) និងពិធីប្រគល់រង្វាន់ជ័យលាភីជូនដល់ម្ចាស់ជ័យលាភីឆ្នើមទាំង ៥ រូប ជាមួយនឹងប្រាក់រង្វាន់ឧបត្ថម្ភសរុប ៤៨,០០០,០០០ រៀល ដើម្បីគាំទ្រដល់ការអភិវឌ្ឍផលិតផល និងពង្រីកទីផ្សារប្រកបដោយនិរន្តរភាព។
        ]
        #v(2mm)
        #grid(
          columns: (1fr, 1fr, 1fr),
          gutter: 2mm,
          rect(fill: c-teal.lighten(94%), radius: 2.5pt, stroke: 0.4pt + c-teal.lighten(70%), inset: (x: 1mm, y: 1mm), align(center)[
            #text(font: font-khmer-display, size: 6.2pt, weight: "bold", fill: c-teal)[រង្វាន់ ៤៨ លានរៀល]
          ]),
          rect(fill: c-sand.lighten(92%), radius: 2.5pt, stroke: 0.4pt + c-sand.lighten(50%), inset: (x: 1mm, y: 1mm), align(center)[
            #text(font: font-khmer-display, size: 6.2pt, weight: "bold", fill: c-sand-dark)[ជ័យលាភី ៥ រូប]
          ]),
          rect(fill: c-teal.lighten(94%), radius: 2.5pt, stroke: 0.4pt + c-teal.lighten(70%), inset: (x: 1mm, y: 1mm), align(center)[
            #text(font: font-khmer-display, size: 6.2pt, weight: "bold", fill: c-teal)[បេក្ខជន ២០ សហគ្រាស]
          ]),
        )
      ]
    ]
  )
]
