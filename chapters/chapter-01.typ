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

#pagebreak()

// ==============================================================================
// PAGE 10: SECTION 1.2 (SPREAD 2 LEFT)
// ==============================================================================
#text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand-dark)[គុណតម្លៃយុទ្ធសាស្ត្រនៃនវានុវត្តន៍]#v(0.8mm)
#text(font: font-khmer-display, size: 13.5pt, weight: "bold", fill: c-teal)[១.២ គុណតម្លៃ និងសារៈសំខាន់យុទ្ធសាស្ត្រទាំង ៥ នៃនវានុវត្តន៍]#v(1mm)

#set par(leading: 5.6pt, justify: true)
#text(font: font-khmer-body, size: 8.4pt, fill: c-charcoal)[
  នវានុវត្តន៍ មិនមែនគ្រាន់តែជាការធ្វើឱ្យប្រសើរឡើងនូវបច្ចេកទេសប៉ុណ្ណោះទេ ប៉ុន្តែវាគឺជាយន្តការមូលដ្ឋាន ដែលចាំបាច់ក្នុងការធ្វើឱ្យសេដ្ឋកិច្ចខេត្តកំពង់ធំ ផ្លាស់ប្តូរពីការចិញ្ចឹមជីវិត ទៅជាការចូលរួមក្នុងទីផ្សារ ដែលមានតម្លៃខ្ពស់៖
]

#v(2mm)

// 100% NATIVE TYPST INFOGRAPHIC CHART (THE 5 STRATEGIC VALUES)
// Clean open layout with InnoLab Brand Color Code & no outer border
#let chart-node(
  num: "១",
  title: "",
  bullet-1: "",
  bullet-2: "",
  badge-color: c-teal,
  icon-name: "trending-up",
  width: 76mm,
) = block(
  width: width,
  stroke: 0.6pt + badge-color.transparentize(65%),
  radius: 6pt,
  fill: c-white,
  inset: (x: 4.2mm, top: 3.2mm, bottom: 3.8mm),
)[
  #set align(left)
  #grid(
    columns: (auto, 1fr, auto),
    gutter: 2.2mm,
    align: (left + horizon, left + horizon, right + horizon),
    circle(radius: 3.5mm, fill: badge-color)[
      #align(center + horizon)[#text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-white)[#num]]
    ],
    text(font: font-khmer-display, size: 9.6pt, weight: "bold", fill: badge-color)[#title],
    lucide(icon-name, color: badge-color, size: 12pt),
  )
  #v(1mm)
  #line(length: 100%, stroke: 0.5pt + c-line)
  #v(1mm)
  #set par(leading: 5.4pt, justify: true)
  #text(font: font-khmer-body, size: 8.6pt, fill: c-charcoal)[
    • #bullet-1
    #v(1mm)
    • #bullet-2
  ]
]

#block(
  width: 100%,
  height: 195mm,
  inset: 0pt,
)[
  // Connecting decorative background radiating lines (InnoLab Palette)
  #place(top + left, dx: 85mm, dy: 90mm)[
    #place(line(start: (0mm, 0mm), end: (-45mm, -45mm), stroke: 1.2pt + c-teal.transparentize(80%)))
    #place(line(start: (0mm, 0mm), end: (45mm, -45mm), stroke: 1.2pt + c-sand-dark.transparentize(75%)))
    #place(line(start: (0mm, 0mm), end: (45mm, 15mm), stroke: 1.2pt + c-sand.transparentize(70%)))
    #place(line(start: (0mm, 0mm), end: (-45mm, 15mm), stroke: 1.2pt + c-teal-dark.transparentize(80%)))
    #place(line(start: (0mm, 0mm), end: (0mm, 42mm), stroke: 1.2pt + c-teal.transparentize(80%)))
  ]

  // CARD 1: TOP LEFT (InnoLab Teal)
  #place(top + left, dx: 3mm, dy: 10mm)[
    #chart-node(
      num: "១",
      title: "ការបន្ថែមតម្លៃសេដ្ឋកិច្ច",
      icon-name: "trending-up",
      bullet-1: [ផ្លាស់ប្តូរពីការនាំចេញផលិតផលឆៅ (ដូចជាគ្រាប់ស្វាយចន្ទី ឬត្នោតឆៅ) ទៅជាទំនិញដែលបានកែច្នៃ និងមានម៉ាកយីហោ],
      bullet-2: [រក្សាទុកប្រាក់ចំណេញបាននៅក្នុងមូលដ្ឋាន និងបង្កើតឱកាសការងារដែលមានគុណភាពខ្ពស់],
      badge-color: c-teal,
      width: 76mm,
    )
  ]

  // CARD 2: TOP RIGHT (InnoLab Sand Dark)
  #place(top + right, dx: -3mm, dy: 10mm)[
    #chart-node(
      num: "២",
      title: "និរន្តរភាពទីផ្សារ",
      icon-name: "store",
      bullet-1: [បំពេញតាមស្តង់ដារអនាម័យ និងការវេចខ្ចប់ដ៏តឹងរ៉ឹង ដែលតម្រូវដោយទីផ្សារទីក្រុងទំនើបៗ],
      bullet-2: [តភ្ជាប់គម្លាតរវាងការផលិតនៅជនបទ និងតម្រូវការរបស់អ្នកប្រើប្រាស់],
      badge-color: c-sand-dark,
      width: 76mm,
    )
  ]

  // CENTER HUB (THE CORE INNOVATION ENGINE - InnoLab Teal & Gold)
  #place(top + left, dx: 58mm, dy: 65mm)[
    #block(
      width: 54mm,
      height: 54mm,
      fill: c-teal,
      radius: 27mm,
      stroke: 2.2pt + c-sand,
      inset: (x: 3mm, y: 5mm),
    )[
      #align(center + horizon)[
        #box(fill: c-sand.lighten(30%), radius: 10pt, inset: (x: 3.5mm, y: 1.5mm))[
          #lucide("cog", color: c-teal-dark, size: 10pt)
        ]
        #v(1mm)
        #text(font: font-khmer-display, size: 13pt, weight: "bold", fill: c-white)[នវានុវត្តន៍]
        #v(0.8mm)
        #text(font: font-khmer-body, size: 7.5pt, fill: c-sand-light)[យន្តការស្នូលសម្រាប់សេដ្ឋកិច្ចខេត្តកំពង់ធំ]
        #v(0.5mm)
        #line(length: 30mm, stroke: 0.6pt + c-sand.transparentize(40%))
        #v(0.5mm)
        #text(font: font-khmer-body, size: 7pt, weight: "bold", fill: c-white)[«ពីការចិញ្ចឹមជីវិត ទៅទីផ្សារតម្លៃខ្ពស់»]
      ]
    ]
  ]

  // CARD 5: MIDDLE-BOTTOM LEFT (InnoLab Dark Teal)
  #place(top + left, dx: 2mm, dy: 67mm)[
    #chart-node(
      num: "៥",
      title: [និរន្តរភាពស្ថាប័ន \ #v(-0.4mm) រយៈពេលវែង],
      icon-name: "landmark",
      bullet-1: [ដើរតួជាស្ពានតភ្ជាប់ទៅនឹងការតម្រង់ទិសគោលនយោបាយជាតិ ដូចជាសន្តិសុខស្បៀង],
      bullet-2: [ធ្វើទំនើបកម្មរចនាសម្ព័ន្ធ ក្លាយជាសហគ្រាសមានការរៀបចំត្រឹមត្រូវ និងគោរពច្បាប់],
      badge-color: c-teal-dark,
      width: 54mm,
    )
  ]

  // CARD 3: MIDDLE-BOTTOM RIGHT (InnoLab Sand Dark)
  #place(top + right, dx: -2mm, dy: 67mm)[
    #chart-node(
      num: "៣",
      title: [ប្រសិទ្ធភាព \ #v(-0.4mm) ធនធានចក្រា],
      icon-name: "recycle",
      bullet-1: [ការកែច្នៃសំណល់ឡើងវិញ (Upcycling) — បំប្លែងសំណល់កសិកម្មទៅជាផលិតផលបន្ទាប់បន្សំ],
      bullet-2: [កាត់បន្ថយការចំណាយប្រតិបត្តិការ កាត់បន្ថយផលប៉ះពាល់បរិស្ថាន និងបង្កើតចំណូលថ្មី],
      badge-color: c-sand-dark,
      width: 54mm,
    )
  ]

  // CARD 4: BOTTOM SPANNING CARD (InnoLab Teal)
  #place(top + center, dy: 132mm)[
    #chart-node(
      num: "៤",
      title: "ភាពធន់ផ្អែកលើទិន្នន័យ",
      icon-name: "bar-chart-3",
      bullet-1: [ការប្រើប្រាស់ឧបករណ៍ឌីជីថល និងការគ្រប់គ្រងគម្រោងដែលមានរចនាសម្ព័ន្ធច្បាស់លាស់],
      bullet-2: [ធ្វើការសម្រេចចិត្តផ្លាស់ប្តូរយុទ្ធសាស្ត្រ ដោយផ្អែកលើចិត្តសាស្ត្រអ្នកប្រើប្រាស់ និងមតិត្រឡប់ពីទីផ្សារជាក់ស្តែង ជាជាងការសន្មត់ ឬការស្មាន],
      badge-color: c-teal,
      width: 136mm,
    )
  ]

  // Bottom caption note
  #place(bottom + center, dy: -2mm)[
    #text(font: font-khmer-body, size: 7pt, fill: c-muted)[ប្រភព៖ ក្របខ័ណ្ឌយុទ្ធសាស្ត្រគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ (InnoLab Kampong Thom)]
  ]
]

#pagebreak()

// ==============================================================================
// PAGE 11: SECTION 1.3 PART 1 (SPREAD 2 RIGHT)
// ==============================================================================
#text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand-dark)[ការតម្រង់ទិសគោលនយោបាយ]#v(0.5mm)
#text(font: font-khmer-display, size: 12.5pt, weight: "bold", fill: c-teal)[១.៣ គម្រោង InnoLab Kampong Thom និងការផ្សារភ្ជាប់យុទ្ធសាស្ត្របញ្ចកោណ]#v(0.6mm)
#set par(leading: 5pt, justify: true)
#text(font: font-khmer-body, size: 8pt, fill: c-charcoal)[
  មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ (InnoLab Kampong Thom) គឺជាមជ្ឈមណ្ឌលកណ្ដាល ដែលបង្កើតឡើងដើម្បីជំរុញសហគ្រាសធុនតូច និងមធ្យមឱ្យមានការបង្កើតថ្មីប្រកបដោយនវានុវត្តន៍ភាពទៅលើផលិតផល ឬសេវាកម្ម និងផ្សារភ្ជាប់សហគ្រិនជាប្រព័ន្ធអេកូឡូស៊ីមួយនៅខេត្តកំពង់ធំ ដោយផ្តោតលើវិស័យធំៗចំនួន ៤ រួមមាន៖ ទេសចរណ៍ កម្មន្តសាល កសិកម្ម និងសិប្បកម្ម ក្រោមពាក្យស្លោក «ផ្សារភ្ជាប់សហគ្រាស និងនវានុវត្តន៍ភាព (Connect SMEs, Connect Innovations)»។
]

#v(0.8mm)
#align(center)[
  #block(
    width: 82%,
    radius: 4pt,
    clip: true,
    stroke: 0.5pt + c-teal.transparentize(50%),
  )[
    #image("/assets/photos/innolabPoster.jpg", width: 100%)
  ]
]
#v(0.8mm)

#text(font: font-khmer-body, size: 8pt, fill: c-charcoal)[
គម្រោងនេះស្របតាមចក្ខុវិស័យប្រទាក់ក្រឡាគ្នារបស់ខេត្តកំពង់ធំ ក្រោមការដឹកនាំរបស់ ឯកឧត្តម វង្សី វិស្សុត ឧបនាយករដ្ឋមន្ត្រីប្រចាំការ រដ្ឋមន្ត្រីទទួលបន្ទុកទីស្តីការគណៈរដ្ឋមន្ត្រី ដោយមានគោលបំណង «ប្រែក្លាយខេត្តកំពង់ធំឱ្យទៅជាមជ្ឈមណ្ឌលកសិឧស្សាហកម្មឈានមុខនៅក្នុងប្រទេសកម្ពុជាមុនឆ្នាំ២០២៩» រួមជាមួយបេសកកម្មក្នុងការលើកកម្ពស់ផលិតភាព និងសមត្ថភាពប្រកួតប្រជែងរបស់សហគ្រិន និងសហគមន៍ខេត្តកំពង់ធំឱ្យទទួលបានជោគជ័យនៅលើទីផ្សារជាតិ និងអន្តរជាតិ។
]
#v(0.6mm)
#text(font: font-khmer-body, size: 8pt, fill: c-charcoal)[
  គម្រោងត្រូវបានរៀបចំឡើងដើម្បីបម្រើឱ្យសសរស្តម្ភសំខាន់ៗនៃយុទ្ធសាស្ត្របញ្ចកោណ រួមមាន៖
]
#v(0.8mm)

// Macro for Side Pillar Cards
#let pillar-card-p11(num, line1, line2, body, badge-color: c-teal, width: 57mm) = block(
  width: width,
  stroke: 0.5pt + badge-color.transparentize(65%),
  radius: 4pt,
  fill: c-white,
  inset: (x: 2.5mm, top: 1.8mm, bottom: 2mm),
)[
  #set align(left)
  #grid(
    columns: (auto, 1fr),
    gutter: 1.8mm,
    align: horizon,
    circle(radius: 2.8mm, fill: badge-color)[
      #align(center + horizon)[#text(font: font-khmer-display, size: 7pt, weight: "bold", fill: c-white)[#num]]
    ],
    [
      #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: badge-color)[#line1]
      #if line2 != "" [ \ #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: badge-color)[#line2] ]
    ]
  )
  #v(0.3mm)
  #line(length: 100%, stroke: 0.3pt + c-line)
  #v(0.3mm)
  #set par(leading: 4pt, justify: false)
  #text(font: font-khmer-body, size: 6.8pt, fill: c-charcoal)[#body]
]

// Macro for Top Center Card
#let top-pillar-card-p11(num, title, body, badge-color: c-sand-dark, width: 74mm) = block(
  width: width,
  stroke: 0.5pt + badge-color.transparentize(60%),
  radius: 4pt,
  fill: c-white,
  inset: (x: 2.8mm, top: 1.8mm, bottom: 2mm),
)[
  #set align(center)
  #grid(
    columns: (auto, auto),
    gutter: 1.8mm,
    align: horizon,
    circle(radius: 2.8mm, fill: badge-color)[
      #align(center + horizon)[#text(font: font-khmer-display, size: 7pt, weight: "bold", fill: c-white)[#num]]
    ],
    text(font: font-khmer-display, size: 7.8pt, weight: "bold", fill: badge-color)[#title]
  )
  #v(0.3mm)
  #line(length: 60%, stroke: 0.3pt + c-line)
  #v(0.3mm)
  #set par(leading: 4pt, justify: true)
  #text(font: font-khmer-body, size: 6.8pt, fill: c-charcoal)[#body]
]

// Compact Pentagon Chart with Flow Arrows ALWAYS IN FRONT of boxes
#let pentagon-cycle-chart-p11() = block(
  width: 100%,
  height: 72mm,
  inset: 0pt,
)[
  #let cx = 85mm
  #let cy = 37mm

  // Layer 1: Center Pentagon Shape (Back)
  #place(top + left, dx: cx - 15mm, dy: cy - 15mm)[
    #box(width: 30mm, height: 30mm)[
      #place(polygon(
        fill: c-paper,
        stroke: 1.8pt + c-sand,
        (15mm + 0mm, 15mm - 14.5mm),
        (15mm + 13.8mm, 15mm - 4.5mm),
        (15mm + 8.5mm, 15mm + 11.7mm),
        (15mm - 8.5mm, 15mm + 11.7mm),
        (15mm - 13.8mm, 15mm - 4.5mm),
      ))

      #place(center + horizon)[
        #box(fill: c-sand.lighten(35%), radius: 8pt, inset: (x: 2mm, y: 0.8mm))[
          #lucide("lightbulb", color: c-sand-dark, size: 8.5pt)
        ]
        #v(0.2mm)
        #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-teal)[យុទ្ធសាស្ត្របញ្ចកោណ]
        #v(0.1mm)
        #text(font: font-khmer-body, size: 5.2pt, fill: c-sand-dark)[ចំណុចតម្រង់ទិស]
      ]
    ]
  ]

  // Layer 2: All 5 Pillar Cards (Middle)
  // NODE 1: TOP CENTER
  #place(top + center, dy: 0mm)[
    #top-pillar-card-p11(
      "១",
      "ការអភិវឌ្ឍធនធានមនុស្ស",
      [បំពាក់បំប៉នជំនាញសតវត្សរ៍ទី២១ ដល់ម្ចាស់អាជីវកម្ម និងបុគ្គលិកមូលដ្ឋាន។],
      badge-color: c-sand-dark,
      width: 74mm,
    )
  ]

  // NODE 2: TOP RIGHT
  #place(top + right, dx: 0mm, dy: 21mm)[
    #pillar-card-p11(
      "២",
      "ការធ្វើពិពិធកម្មសេដ្ឋកិច្ច",
      "និងបង្កើនភាពប្រកួតប្រជែង",
      [លើកកម្ពស់ផលិតផលក្នុងស្រុកឱ្យប្រកួតប្រជែងជាមួយទំនិញនាំចូល។],
      badge-color: c-teal,
      width: 57mm,
    )
  ]

  // NODE 3: BOTTOM RIGHT
  #place(top + right, dx: 0mm, dy: 49mm)[
    #pillar-card-p11(
      "៣",
      "ការអភិវឌ្ជាក់វិស័យឯកជន",
      "និងការងារ",
      [ពង្រឹងភាពរឹងមាំរបស់សហគ្រាសធុនតូច និងមធ្យម ដើម្បីបង្កើតការងារប្រកបដោយគុណភាព។],
      badge-color: c-sand-dark,
      width: 57mm,
    )
  ]

  // NODE 4: BOTTOM LEFT
  #place(top + left, dx: 0mm, dy: 49mm)[
    #pillar-card-p11(
      "៤",
      "ការអភិវឌ្ឍប្រកបដោយ",
      "ចីរភាព និងបរិយាបន្ន",
      [លើកទឹកចិត្តដល់ការប្រើប្រាស់បច្ចេកវិទ្យាបៃតង និងការការពារបរិស្ថាន។],
      badge-color: c-teal,
      width: 57mm,
    )
  ]

  // NODE 5: TOP LEFT
  #place(top + left, dx: 0mm, dy: 21mm)[
    #pillar-card-p11(
      "៥",
      "ការអភិវឌ្ឍសេដ្ឋកិច្ច",
      "និងសង្គមឌីជីថល",
      [ជំរុញការប្រើប្រាស់ឧបករណ៍ឌីជីថលក្នុងការគ្រប់គ្រង និងទីផ្សារ។],
      badge-color: c-teal-dark,
      width: 57mm,
    )
  ]

  // Layer 3: Flow Direction Arrow Badges (FRONT - rendered ON TOP of boxes)
  // Arrow 1 -> 2 (Top-Right: pointing down-right)
  #place(top + left, dx: cx + 16mm, dy: cy - 17mm)[
    #circle(radius: 3.4mm, fill: c-sand-dark, stroke: 1.3pt + c-white)[
      #align(center + horizon)[#rotate(35deg)[#lucide("arrow-right", color: c-white, size: 6pt)]]
    ]
  ]

  // Arrow 2 -> 3 (Right vertical: pointing down)
  #place(top + left, dx: cx + 20mm, dy: cy + 6mm)[
    #circle(radius: 3.4mm, fill: c-teal, stroke: 1.3pt + c-white)[
      #align(center + horizon)[#lucide("arrow-down", color: c-white, size: 6pt)]
    ]
  ]

  // Arrow 3 -> 4 (Bottom horizontal: pointing left)
  #place(top + left, dx: cx - 3.4mm, dy: cy + 18mm)[
    #circle(radius: 3.4mm, fill: c-sand-dark, stroke: 1.3pt + c-white)[
      #align(center + horizon)[#lucide("arrow-left", color: c-white, size: 6pt)]
    ]
  ]

  // Arrow 4 -> 5 (Left vertical: pointing up)
  #place(top + left, dx: cx - 26mm, dy: cy + 6mm)[
    #circle(radius: 3.4mm, fill: c-teal, stroke: 1.3pt + c-white)[
      #align(center + horizon)[#lucide("arrow-up", color: c-white, size: 6pt)]
    ]
  ]

  // Arrow 5 -> 1 (Top-Left: pointing up-right)
  #place(top + left, dx: cx - 22mm, dy: cy - 17mm)[
    #circle(radius: 3.4mm, fill: c-teal-dark, stroke: 1.3pt + c-white)[
      #align(center + horizon)[#rotate(-35deg)[#lucide("arrow-right", color: c-white, size: 6pt)]]
    ]
  ]
]

#pentagon-cycle-chart-p11()

#v(1.5mm)

// Cohort 1 Highlights
#block(
  width: 100%,
  stroke: 0.6pt + c-teal.transparentize(70%),
  radius: 4pt,
  fill: c-white,
  inset: (x: 4mm, y: 2mm),
)[
  #grid(
    columns: (1fr, 1fr, 1fr, 1fr),
    gutter: 2.5mm,
    align: center,
    [
      #text(font: font-khmer-display, size: 11pt, weight: "bold", fill: c-teal)[១១១]\
      #text(font: font-khmer-body, size: 6.5pt, fill: c-muted)[បេក្ខជនដាក់ពាក្យ]
    ],
    [
      #text(font: font-khmer-display, size: 11pt, weight: "bold", fill: c-sand-dark)[២០]\
      #text(font: font-khmer-body, size: 6.5pt, fill: c-muted)[សហគ្រាសជម្រុះ]
    ],
    [
      #text(font: font-khmer-display, size: 11pt, weight: "bold", fill: c-teal)[៣ វគ្គ]\
      #text(font: font-khmer-body, size: 6.5pt, fill: c-muted)[បណ្តុះបណ្តាលស្នូល]
    ],
    [
      #text(font: font-khmer-display, size: 11pt, weight: "bold", fill: c-sand-dark)[១០០%]\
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

// Macro for 4-Quadrant Ecosystem Node
#let eco-quadrant-node(num, title, body, color: c-teal, icon-name: "globe", width: 71mm) = block(
  width: width,
  stroke: 0.6pt + color.transparentize(65%),
  radius: 5pt,
  fill: c-white,
  inset: (x: 3.5mm, top: 3mm, bottom: 3.2mm),
)[
  #set align(left)
  #grid(
    columns: (auto, 1fr, auto),
    gutter: 2.2mm,
    align: (left + horizon, left + horizon, right + horizon),
    rect(fill: color, radius: 2.5pt, inset: (x: 2.4mm, y: 1.2mm))[
      #text(font: font-khmer-display, size: 7.8pt, weight: "bold", fill: c-white)[#num]
    ],
    text(font: font-khmer-display, size: 8.6pt, weight: "bold", fill: color)[#title],
    lucide(icon-name, color: color, size: 11pt),
  )
  #v(0.6mm)
  #line(length: 100%, stroke: 0.4pt + c-line)
  #v(0.6mm)
  #set par(leading: 4.8pt, justify: false)
  #text(font: font-khmer-body, size: 7.6pt, fill: c-charcoal)[#body]
]

// 100% NATIVE 4-QUADRANT PROVINCIAL-NATIONAL ECOSYSTEM INFOGRAPHIC
#let ecosystem-quadrant-chart() = block(
  width: 100%,
  height: 138mm,
  inset: 0pt,
)[
  // Chart Title
  #place(top + center, dy: 0mm)[
    #text(font: font-khmer-display, size: 10pt, weight: "bold", fill: c-teal)[រចនាសម្ព័ន្ធប្រព័ន្ធអេកូឡូស៊ីសេដ្ឋកិច្ចខេត្ត-ជាតិ សម្រាប់គម្រោងអភិវឌ្ឍន៍ប្រកបដោយចីរភាព]
    #v(0.5mm)
    #rect(width: 25mm, height: 1.5pt, fill: c-sand)
  ]

  #let cx = 85mm
  #let cy = 72mm

  // Layer 1: Center Circle Hub
  #place(top + left, dx: cx - 21mm, dy: cy - 21mm)[
    #circle(
      radius: 21mm,
      fill: c-paper,
      stroke: 2.2pt + c-teal,
    )[
      #align(center + horizon)[
        #box(fill: c-teal.lighten(85%), radius: 10pt, inset: (x: 2.8mm, y: 1.5mm))[
          #lucide("layers", color: c-teal, size: 11pt)
        ]
        #v(0.6mm)
        #text(font: font-khmer-display, size: 8.2pt, weight: "bold", fill: c-teal)[ប្រព័ន្ធអេកូឡូស៊ីសេដ្ឋកិច្ច]
        #v(0.2mm)
        #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-sand-dark)[ទ្រទ្រង់គ្នាទៅវិញទៅមក]
        #v(0.6mm)
        #rect(fill: c-teal-dark, radius: 2pt, inset: (x: 2.5mm, y: 1.2mm))[
          #text(font: font-khmer-body, size: 6pt, fill: c-white)[កំពង់ធំ ⇄ រាជធានីភ្នំពេញ]
        ]
      ]
    ]
  ]

  // Layer 2: All 4 Quadrant Cards
  // QUADRANT 1: TOP-LEFT
  #place(top + left, dx: 0mm, dy: 14mm)[
    #eco-quadrant-node(
      "១",
      "ការតភ្ជាប់ពីថ្នាក់ខេត្តទៅថ្នាក់ជាតិ",
      [ធ្វើសមាហរណកម្ម SMEs ក្នុងស្រុកទៅក្នុងបណ្តាញពាណិជ្ជកម្មជាតិ លុបបំបាត់ភាពឯកោនៃទីផ្សារសេដ្ឋកិច្ច និងធានានូវលំហូរនៃកសិផលទៅកាន់តំបន់មានតម្រូវការខ្ពស់។],
      color: c-teal,
      width: 70mm,
    )
  ]

  // QUADRANT 2: TOP-RIGHT
  #place(top + right, dx: 0mm, dy: 14mm)[
    #eco-quadrant-node(
      "២",
      "អភិបាលកិច្ច និងសហប្រតិបត្តិការ",
      icon-name: "landmark",
      [យន្តការអភិបាលកិច្ចមួយដែលបង្រួបបង្រួមរវាងមន្ទីរជំនាញខេត្ត និងថ្នាក់ជាតិ បានកាត់បន្ថយឧបសគ្គបច្ចេកទេស និងគាំទ្រយ៉ាងពេញលេញដល់សហគ្រាសក្នុងតំបន់។],
      color: c-sand-dark,
      width: 70mm,
    )
  ]

  // QUADRANT 3: BOTTOM-RIGHT
  #place(top + right, dx: 0mm, dy: 80mm)[
    #eco-quadrant-node(
      "៣",
      "ការរួមបញ្ចូលគ្នាដើម្បីនិរន្តរភាព",
      icon-name: "recycle",
      [ការរួមបញ្ចូលគ្នានៃធនធាន និងការតភ្ជាប់ជាមួយ "ធនាគារស្បៀងកម្ពុជា" ដើម្បីធានានូវសន្តិសុខស្បៀង ជំរុញសេដ្ឋកិច្ចចក្រា និងកាត់បន្ថយការខ្ជះខ្ជាយ។],
      color: c-sand,
      width: 70mm,
    )
  ]

  // QUADRANT 4: BOTTOM-LEFT
  #place(top + left, dx: 0mm, dy: 80mm)[
    #eco-quadrant-node(
      "៤",
      "ភាពធន់នៃប្រព័ន្ធអេកូឡូស៊ី",
      icon-name: "trending-up",
      [ការបណ្តុះបណ្តាលសហគ្រិនឱ្យមានភាពធន់ អនុវត្តវិធីសាស្ត្ររួមមាន Design Thinking និង Agile Management ដើម្បីឆ្លើយតបទៅនឹងទីផ្សារជាតិ។],
      color: c-teal-dark,
      width: 70mm,
    )
  ]

  // Layer 3: Flow Direction Arrow Badges (ALWAYS IN FRONT - rendered ON TOP)
  // Arrow 1 -> 2 (Top horizontal: pointing right)
  #place(top + left, dx: cx - 4.5mm, dy: cy - 25.5mm)[
    #circle(radius: 4.5mm, fill: c-teal, stroke: 1.4pt + c-white)[
      #align(center + horizon)[#lucide("arrow-right", color: c-white, size: 7.5pt)]
    ]
  ]

  // Arrow 2 -> 3 (Right vertical: pointing down)
  #place(top + left, dx: cx + 21mm, dy: cy - 4.5mm)[
    #circle(radius: 4.5mm, fill: c-sand-dark, stroke: 1.4pt + c-white)[
      #align(center + horizon)[#lucide("arrow-down", color: c-white, size: 7.5pt)]
    ]
  ]

  // Arrow 3 -> 4 (Bottom horizontal: pointing left)
  #place(top + left, dx: cx - 4.5mm, dy: cy + 21mm)[
    #circle(radius: 4.5mm, fill: c-sand, stroke: 1.4pt + c-white)[
      #align(center + horizon)[#lucide("arrow-left", color: c-white, size: 7.5pt)]
    ]
  ]

  // Arrow 4 -> 1 (Left vertical: pointing up)
  #place(top + left, dx: cx - 30mm, dy: cy - 4.5mm)[
    #circle(radius: 4.5mm, fill: c-teal-dark, stroke: 1.4pt + c-white)[
      #align(center + horizon)[#lucide("arrow-up", color: c-white, size: 7.5pt)]
    ]
  ]

  // Bottom Central Goal Banner
  #place(bottom + center, dy: -1mm)[
    #rect(
      fill: c-paper,
      stroke: 0.6pt + c-teal.transparentize(60%),
      radius: 4pt,
      inset: (x: 5mm, y: 2.2mm),
    )[
      #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-teal)[គោលដៅ៖]
      #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[ បង្កើតសេដ្ឋកិច្ចខេត្តរឹងមាំ តភ្ជាប់ទៅថ្នាក់ជាតិ និងមាននិរន្តរភាពយូរអង្វែង]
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
