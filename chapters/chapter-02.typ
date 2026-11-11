#import "../styles.typ": *
#import "../components/catalogue.typ": *
#import "../components/report-elements.typ": *

// ==============================================================================
// ជំពូកទី ២៖ កំណត់ត្រាសកម្មភាពប្រតិបត្តិទាំង ១០ នៃគម្រោង
// ==============================================================================

#chapter-opener(
  num: "០២",
  title: [យុទ្ធសាស្ត្រ និង \ #v(2.5mm) ដំណាក់កាលនៃគម្រោង],
  hero-image: "/assets/training/fieldVisit/DSC_8583.jpg",
  apply-gradient: true,
  label-id: "ch-02",
)

// ==============================================================================
// PAGE 19: CHAPTER 2 INTRO & INCEPTION LAUNCH OVERVIEW
// ==============================================================================
#text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand-dark)[យុទ្ធសាស្ត្រ និងដំណាក់កាលនៃគម្រោង]\
#v(0.6mm)
#text(font: font-khmer-display, size: 13.5pt, weight: "bold", fill: c-teal)[ជំពូកទី ២៖ យុទ្ធសាស្ត្រ និងដំណាក់កាលនៃគម្រោង]\
#v(1mm)

#block(
  width: 100%,
  stroke: (left: 3pt + c-teal),
  fill: c-white,
  radius: (right: 4pt),
  inset: (x: 3.5mm, y: 2.8mm),
)[
  #set par(leading: 5.2pt, justify: true)
  #text(font: font-khmer-body, size: 8pt, fill: c-charcoal)[
    ជំពូកទី ២ នេះ គឺជាការចងក្រង និងកត់ត្រាទុកនូវសកម្មភាពប្រតិបត្តិការស្នូល យ៉ាងលម្អិត ដែលបានប្រព្រឹត្តទៅក្នុងដំណាក់កាលទី ១ នៃគម្រោងមន្ទីពិសោធន៍នវានុវត្តន៍កំពង់ធំ ក្រោមការដឹកនាំ និងអនុវត្តដោយ ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP) ក្នុងគោលបំណងកសាង និងពង្រឹងប្រព័ន្ធអេកូឡូស៊ីសហគ្រិនភាពក្នុងខេត្តកំពង់ធំ។
  ]
]

#v(2mm)

// 4 Stat Cards
#grid(
  columns: (1fr, 1fr, 1fr, 1fr),
  gutter: 2.5mm,
  rect(width: 100%, fill: c-white, stroke: 0.6pt + c-line, radius: 4pt, inset: (x: 2mm, y: 1.8mm))[
    #text(font: font-khmer-display, size: 11pt, weight: "bold", fill: c-teal)[១០ សកម្មភាព]\
    #text(font: font-khmer-body, size: 6.6pt, fill: c-muted)[វដ្តប្រតិបត្តិការគម្រោង]
  ],
  rect(width: 100%, fill: c-white, stroke: 0.6pt + c-line, radius: 4pt, inset: (x: 2mm, y: 1.8mm))[
    #text(font: font-khmer-display, size: 11pt, weight: "bold", fill: c-teal)[១១១ រូប]\
    #text(font: font-khmer-body, size: 6.6pt, fill: c-muted)[បេក្ខជនដាក់ពាក្យ]
  ],
  rect(width: 100%, fill: c-white, stroke: 0.6pt + c-line, radius: 4pt, inset: (x: 2mm, y: 1.8mm))[
    #text(font: font-khmer-display, size: 11pt, weight: "bold", fill: c-teal)[២០ សហគ្រាស]\
    #text(font: font-khmer-body, size: 6.6pt, fill: c-muted)[ជម្រុះចូលរួមពេញលេញ]
  ],
  rect(width: 100%, fill: c-white, stroke: 0.6pt + c-line, radius: 4pt, inset: (x: 2mm, y: 1.8mm))[
    #text(font: font-khmer-display, size: 11pt, weight: "bold", fill: c-sand-dark)[២០០ នាក់]\
    #text(font: font-khmer-body, size: 6.6pt, fill: c-muted)[អ្នកចូលរួមពិធីបើក]
  ],
)

#v(2mm)

// Launch Ceremony Section Header
#rect(
  width: 100%,
  fill: c-teal,
  radius: 3pt,
  inset: (x: 3.5mm, y: 2mm),
)[
  #grid(
    columns: (auto, 1fr),
    gutter: 2.5mm,
    align: horizon,
    lucide("sparkles", color: c-sand, size: 10pt),
    text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-white)[
      ពិធីប្រកាសបើកដំណើរការជាផ្លូវការ (Official Inception Launch)
    ]
  )
]

#v(1.5mm)

#set par(leading: 5pt, justify: true)
#text(font: font-khmer-body, size: 7.6pt, fill: c-charcoal)[
  ពិធីប្រកាសបើកដំណើរការជាផ្លូវការត្រូវបានរៀបចំឡើងនៅថ្ងៃទី ១១ ខែតុលា ឆ្នាំ ២០២៥ នៅវិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ ដោយមានអ្នកចូលរួមប្រមាណ ២០០ នាក់។
]

#v(1.5mm)

// [Photo] Event Image
#block(
  width: 100%,
  height: 46mm,
  radius: 4pt,
  stroke: 0.6pt + c-line,
  clip: true,
)[
  #image("/assets/photos/04.jpg", width: 100%, height: 100%, fit: "cover")
]
#v(0.5mm)
#align(center)[
  #text(font: font-khmer-body, size: 6.5pt, fill: c-muted)[
    រូបភាព៖ បរិយាកាសពិធីប្រកាសបើកដំណើរការគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ នៅវិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ
  ]
]

#v(1.5mm)

// VIP Dignitaries & Delegation Box
#block(
  width: 100%,
  fill: c-white,
  stroke: 0.6pt + c-line,
  radius: 4pt,
  inset: (x: 3.5mm, y: 2.5mm),
)[
  #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-teal)[វត្តមានភ្ញៀវកិត្តិយសជាន់ខ្ពស់ និងដៃគូអភិវឌ្ឍន៍៖]\
  #v(0.8mm)
  #set par(leading: 4.8pt, justify: true)
  #text(font: font-khmer-body, size: 7pt, fill: c-charcoal)[
    ភ្ញៀវកិត្តិយសជាន់ខ្ពស់រួមមាន *ឯកឧត្តម វង្សី វិស្សុត* ឧបនាយករដ្ឋមន្ត្រីប្រចាំការ និងជារដ្ឋមន្ត្រីទទួលបន្ទុកទីស្តីការគណៈរដ្ឋមន្ត្រី, *ឯកឧត្តម នួន ផារ័ត្ន* អភិបាលនៃគណៈអភិបាលខេត្តកំពង់ធំ, *ឯកឧត្តមបណ្ឌិត ឈៀង វណ្ណមុនិណ្ឌ* ប្រតិភូរាជរដ្ឋាភិបាលទទួលបន្ទុកជានាយកប្រតិបត្តិ នៃសហគ្រិនខ្មែរ និង *ឯកឧត្ដម គី សុខគីម* នាយកប្រតិបត្ដិ នៃមូលនិធិអភិវឌ្ឍន៍ជំនាញ ព្រមទាំងមានការចូលរួមផងដែរពីភ្ញៀវកិត្តិយសមកពីមន្ទីរ និងអង្គភាពរដ្ឋបាលខេត្តកំពង់ធំ រួមមានមន្ទីរឧស្សាហកម្ម វិទ្យាសាស្ត្រ បច្ចេកវិទ្យា និងនវានុវត្តន៍, មន្ទីរពាណិជ្ជកម្ម, មន្ទីរកិច្ចការបរទេស, មន្ទីរទេសចរណ៍ និងមន្ទីរកិច្ចការនារី រួមជាមួយដៃគូសារព័ត៌មាន និងសហគ្រាសចុងក្រោយទាំង ២០។
  ]
]

#v(1.8mm)

// Objectives Box (Verbatim from docx)
#block(
  width: 100%,
  fill: c-sand.lighten(92%),
  stroke: (left: 3pt + c-sand-dark, rest: 0.4pt + c-sand.lighten(40%)),
  radius: (right: 4pt),
  inset: (x: 3.5mm, y: 2.5mm),
)[
  #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-sand-dark)[គោលបំណងចម្បងនៃព្រឹត្តិការណ៍នេះគឺ៖]\
  #v(0.6mm)
  #set par(leading: 4.6pt, justify: true)
  #text(font: font-khmer-body, size: 6.9pt, fill: c-charcoal)[
    ដើម្បីប្រកាសបើកដំណើរការកម្មវិធី InnoLab កំពង់ធំ ជាផ្លូវការ និងណែនាំពីបេសកកម្មក្នុងការគាំទ្រពង្រឹងសមត្ថភាព SMEs តាមរយៈនវានុវត្តន៍ ការអភិវឌ្ឍជំនាញ និងការណែនាំ, ដើម្បីស្វាគមន៍ និងណែនាំជាផ្លូវការនូវសហគ្រាសចុងក្រោយទាំង ២០ ដែលត្រូវបានជ្រើសរើសពីដំណាក់កាលមុនៗ, ដើម្បីភ្ជាប់ទំនាក់ទំនងរវាង SMEs ទាំងនោះជាមួយក្រសួង-ស្ថាប័នរដ្ឋាភិបាល វិនិយោគិន ស្ថាប័នគាំទ្រ និងដៃគូសារព័ត៌មាន, ដើម្បីលើកកម្ពស់ការយល់ដឹងអំពីប្រព័ន្ធអេកូឡូស៊ីសហគ្រិនភាពក្នុងខេត្តកំពង់ធំ និងដើម្បីបង្ហាញពីអគារបរិក្ខារថ្មីរបស់ InnoLab ព្រមទាំងធនធាននានាដែលកម្មវិធីមានផ្តល់ជូន។

  ]
]

#block(
  width: 100%,
  fill: c-sand.lighten(92%),
  stroke: (left: 3pt + c-sand-dark, rest: 0.4pt + c-sand.lighten(40%)),
  radius: (right: 4pt),
  inset: (x: 3.5mm, y: 2.5mm),
)[
  #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-sand-dark)[ពិធីបើកដំណើរការ]\
  #v(0.6mm)
  #set par(leading: 4.6pt, justify: true)
  #text(font: font-khmer-body, size: 6.9pt, fill: c-charcoal)[
    ពិធីបើកដំណើរការត្រូវបានទទួលស្គាល់ និងគាំទ្រយ៉ាងពេញទំហឹងពីថ្នាក់ដឹកនាំថ្នាក់ជាតិ និងថ្នាក់ក្រោមជាតិ ព្រមទាំងបានបង្កើតនូវសេចក្តីប្រកាសព័ត៌មានជាសាធារណៈដែលត្រូវបានចុះផ្សាយដោយដៃគូសារព័ត៌មាន រួមមាន Khmer Times និង Kiripost ព្រមទាំងបានសាយភាយបន្តតាមរយៈ BTV, Fresh News, CNC Hot News, Cambonomist និងបណ្តាញព័ត៌មានភាសាខ្មែរដទៃទៀត។ 

  ]
]

#block(
  width: 100%,
  fill: c-sand.lighten(92%),
  stroke: (left: 3pt + c-sand-dark, rest: 0.4pt + c-sand.lighten(40%)),
  radius: (right: 4pt),
  inset: (x: 3.5mm, y: 2.5mm),
)[
  #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-sand-dark)[សហគ្រាសចុងក្រោយទាំង ២០]\
  #v(0.6mm)
  #set par(leading: 4.6pt, justify: true)
  #text(font: font-khmer-body, size: 6.9pt, fill: c-charcoal)[
    សហគ្រាសចុងក្រោយទាំង ២០ ទទួលបានការណែនាំ និងការទទួលស្គាល់ជាផ្លូវការ ដែលបង្កើតឱកាសបង្ហាញខ្លួន និងការតភ្ជាប់បណ្តាញទំនាក់ទំនង។ កិច្ចសហការរវាងក្រសួង ម្ចាស់ឧបត្ថម្ភ ដៃគូ និងស្ថាប័នក្នុងតំបន់ត្រូវបានពង្រឹង, ការយល់ដឹងជាសាធារណៈអំពីការគាំទ្រ SMEs ផ្អែកលើនវានុវត្តន៍ត្រូវបានលើកកម្ពស់តាមរយៈការតាំងពិព័រណ៍ និងការចុះផ្សាយ ហើយភ្ញៀវកិត្តិយសបានដើរទស្សនាផលិតផលជាច្រើនដែលបង្ហាញពីភាពត្រៀមខ្លួនរួចជាស្រេចនៃប្រតិបត្តិការ។ 

  ]
]

#pagebreak()

// ==============================================================================
// PAGE 20: SPREAD LEFT - 2 KEYNOTE SPEECHES (VONGSEY VISSOTH & NUON PHARATH)
// ==============================================================================
#text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand-dark)[ប្រសាសន៍គន្លឹះថ្នាក់ដឹកនាំ]\
#v(0.6mm)
#text(font: font-khmer-display, size: 13.5pt, weight: "bold", fill: c-teal)[ខ្លឹមសារនៃប្រសាសន៍គន្លឹះទាំងបី]\
#v(0.6mm)
#set par(leading: 4.8pt, justify: true)
#text(font: font-khmer-body, size: 7.5pt, fill: c-charcoal)[
  ក្នុងឱកាសពិធីប្រកាសបើកដំណើរការជាផ្លូវការ ថ្នាក់ដឹកនាំជាន់ខ្ពស់បានផ្តល់នូវអនុសាសន៍ និងទស្សនវិស័យយុទ្ធសាស្ត្រដ៏មានតម្លៃបំផុតសម្រាប់តម្រង់ទិសប្រព័ន្ធអេកូឡូស៊ីនវានុវត្តន៍ខេត្តកំពង់ធំ៖
]
#v(2.5mm)

// Leader 1: HE Vongsey Vissoth
#block(
  width: 100%,
  height: 100mm,
  stroke: 0.6pt + c-line,
  fill: c-white,
  radius: 5pt,
  clip: true,
)[
  #grid(
    columns: (42mm, 1fr),
    rows: (100%),
    [
      #box(width: 42mm, height: 100mm, clip: true)[
        #image("/assets/photos/ឯកឧត្តម វង្សី វិស្សុត.jpeg", width: 100%, height: 100%, fit: "cover")
      ]
    ],
    pad(x: 3.5mm, y: 3mm)[
      #text(font: font-khmer-display, size: 9pt, weight: "bold", fill: c-teal)[ឯកឧត្តម វង្សី វិស្សុត]\
      #text(font: font-khmer-body, size: 6.8pt, fill: c-sand-dark)[ឧបនាយករដ្ឋមន្ត្រីប្រចាំការ រដ្ឋមន្ត្រីទទួលបន្ទុកទីស្តីការគណៈរដ្ឋមន្ត្រី]\
      #v(0.8mm)
      #line(length: 100%, stroke: 0.4pt + c-line)
      #v(0.8mm)
      #set par(leading: 4.5pt, justify: true)
      #text(font: font-khmer-body, size: 7pt, fill: c-charcoal)[
        ឯកឧត្តម វង្សី វិស្សុត បានផ្តល់កិត្តិយសជាអធិបតីក្នុងពិធីបើក និងថ្លែងសុន្ទរកថាគន្លឹះ ដោយបានសង្កត់ធ្ងន់លើសារៈសំខាន់នៃនវានុវត្តន៍ក្នុងការជំរុញកំណើនសេដ្ឋកិច្ច ការបង្កើតការងារ និងការកសាងអនាគតដ៏រឹងមាំសម្រាប់កម្ពុជា។ នៅក្នុងសុន្ទរកថា ឯកឧត្តម បានរៀបរាប់អំពីសសរស្តម្ភសំខាន់ៗទាំងបីនៃនវានុវត្តន៍៖
      ]
      #v(1mm)
      #rect(width: 100%, fill: c-paper, stroke: 0.4pt + c-sand.lighten(40%), radius: 3pt, inset: (x: 2.5mm, y: 1.8mm))[
        #set par(leading: 4.2pt, justify: true)
        #text(font: font-khmer-body, size: 6.6pt, fill: c-charcoal)[
          *សសរស្តម្ភសំខាន់ៗទាំងបីនៃនវានុវត្តន៍៖*\
          • *បច្ចេកវិទ្យា៖* វិវត្តយ៉ាងរហ័ស បើកបង្ហាញលទ្ធភាពថ្មីៗ និងជួយ SMEs ក្នុងការទាញយកផលប្រយោជន៍ឱ្យអស់ពីលទ្ធភាពពីធនធានរបស់ខ្លួន។\
          • *គំរូអាជីវកម្ម៖* ផ្តល់នូវរចនាសម្ព័ន្ធ និងយុទ្ធសាស្ត្រសម្រាប់បំប្លែងគំនិតឱ្យទៅជាតម្លៃប្រកបដោយចីរភាព។\
          • *ផ្នត់គំនិតសហគ្រិន៖* ផ្តល់នូវចក្ខុវិស័យ ភាពធន់ និងការប្តេជ្ញាចិត្តដែលចាំបាច់ដើម្បីជំរុញនវានុវត្តន៍ឱ្យជោគជ័យ។
        ]
      ]
    ]
  )
]

#v(3mm)

// Leader 2: HE Nuon Pharath
#block(
  width: 100%,
  height: 92mm,
  stroke: 0.6pt + c-line,
  fill: c-white,
  radius: 5pt,
  clip: true,
)[
  #grid(
    columns: (42mm, 1fr),
    rows: (100%),
    [
      #box(width: 42mm, height: 92mm, clip: true)[
        #image("/assets/photos/02.jpg", width: 100%, height: 100%, fit: "cover")
      ]
    ],
    pad(x: 3.5mm, y: 3mm)[
      #text(font: font-khmer-display, size: 9pt, weight: "bold", fill: c-teal)[ឯកឧត្តម នួន ផារ័ត្ន]\
      #text(font: font-khmer-body, size: 6.8pt, fill: c-sand-dark)[អភិបាល នៃគណៈអភិបាលខេត្តកំពង់ធំ]\
      #v(0.8mm)
      #line(length: 100%, stroke: 0.4pt + c-line)
      #v(0.8mm)
      #set par(leading: 4.5pt, justify: true)
      #text(font: font-khmer-body, size: 7pt, fill: c-charcoal)[
        ឯកឧត្តម នួន ផារ័ត្ន បានកោតសរសើរចំពោះការខិតខំប្រឹងប្រែងរួមគ្នារវាងវិស័យសាធារណៈ និងឯកជន ក្នុងការនាំយក InnoLab មកកាន់ខេត្តកំពង់ធំ និងសម្តែងការគាំទ្រយ៉ាងពេញទំហឹងចំពោះគម្រោង InnoLab ក្នុងនាមជាកម្លាំងជំរុញការអភិវឌ្ឍសេដ្ឋកិច្ចក្នុងស្រុក។ ឯកឧត្តមបានគូសបញ្ជាក់អំពីបញ្ហាប្រឈមធំៗចំនួនបី ដែល SMEs កំពុងជួបប្រទះ៖
      ]
      #v(1mm)
      #rect(width: 100%, fill: c-paper, stroke: 0.4pt + c-teal.lighten(60%), radius: 3pt, inset: (x: 2.5mm, y: 1.8mm))[
        #set par(leading: 4.2pt, justify: true)
        #text(font: font-khmer-body, size: 6.6pt, fill: c-charcoal)[
          *បញ្ហាប្រឈមធំៗចំនួនបី ដែល SMEs កំពុងជួបប្រទះ៖*\
          ១. *ប្រព័ន្ធអេកូឡូស៊ីគាំទ្រ៖* កង្វះខាតហេដ្ឋារចនាសម្ព័ន្ធ ការតភ្ជាប់ទីផ្សារ និងធនធានដើម្បីរីកចម្រើន\
          ២. *ជំនាញ និងបច្ចេកវិទ្យា៖* តម្រូវការសម្រាប់ចំណេះដឹងទាន់សម័យ និងការអនុវត្តប្រកបដោយនវានុវត្តន៍\
          ៣. *ការគ្រប់គ្រង៖* តម្រូវការសម្រាប់ការធ្វើឱ្យប្រសើរឡើងនូវរចនាសម្ព័ន្ធអង្គភាព ការអនុលោមតាមច្បាប់ និងផែនការយុទ្ធសាស្ត្រ
        ]
      ]
    ]
  )
]

#pagebreak()

// ==============================================================================
// PAGE 21: SPREAD RIGHT - LEADER 3 (KY SOKKIM), EXHIBITION & MEDIA
// ==============================================================================


// Leader 3: HE Ky Sokkim
#block(
  width: 100%,
  height: 82mm,
  stroke: 0.6pt + c-line,
  fill: c-white,
  radius: 5pt,
  clip: true,
)[
  #grid(
    columns: (42mm, 1fr),
    rows: (100%),
    [
      #box(width: 42mm, height: 82mm, clip: true)[
        #image("/assets/photos/01.jpg", width: 100%, height: 100%, fit: "cover")
      ]
    ],
    pad(x: 3.5mm, y: 3mm)[
      #text(font: font-khmer-display, size: 9pt, weight: "bold", fill: c-teal)[ឯកឧត្ដម គី សុខគីម]\
      #text(font: font-khmer-body, size: 6.8pt, fill: c-sand-dark)[នាយកប្រតិបត្ដិ នៃមូលនិធិអភិវឌ្ឍន៍ជំនាញ (SDF)]\
      #v(0.8mm)
      #line(length: 100%, stroke: 0.4pt + c-line)
      #v(0.8mm)
      #set par(leading: 4.8pt, justify: true)
      #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
        ឯកឧត្ដម គី សុខគីម នាយកប្រតិបត្ដិនៃមូលនិធិអភិវឌ្ឍន៍ជំនាញ (SDF) បានលើកឡើងថា ការអភិវឌ្ឍជំនាញ និងការស្ថាបនាសមត្ថភាព គឺជារឿងខ្វះមិនបានសម្រាប់ SMEs ដើម្បីរក្សាភាពប្រកួតប្រជែង និងក្លាយជាកម្លាំងចលករនៃនវានុវត្តន៍។
      ]
      #v(1mm)
      #rect(width: 100%, fill: c-paper, stroke: 0.4pt + c-sand.lighten(40%), radius: 3pt, inset: (x: 2.5mm, y: 1.8mm))[
        #set par(leading: 4.4pt, justify: true)
        #text(font: font-khmer-body, size: 6.8pt, fill: c-charcoal)[
          *ប្រសាសន៍គន្លឹះស្តីពីការអភិវឌ្ឍជំនាញ៖*\
          តាមរយៈការវិនិយោគលើការបណ្តុះបណ្តាល អាជីវកម្មអាចសម្របខ្លួនទៅនឹងការផ្លាស់ប្តូរនៃទីផ្សារ លើកកម្ពស់ផលិតភាព និងជំរុញកំណើនប្រកបដោយចីរភាព។
        ]
      ]
    ]
  )
]

#v(2.5mm)


#v(2.5mm)


#pagebreak()

#activity-banner("២.១", "ដំណាក់កាលទី ១៖ ដំណើរការជ្រើសរើសសហគ្រាសធុនតូច និងមធ្យម (SMEs)")
#v(1.4mm)

// Lead text box
#block(
  width: 100%,
  stroke: (left: 2.8pt + c-sand-dark),
  fill: c-white,
  radius: (right: 3pt),
  inset: (x: 3.5mm, y: 2.2mm),
)[
  #set par(leading: 4.8pt, justify: true)
  #text(font: font-khmer-body, size: 7.5pt, fill: c-charcoal)[
    ដំណើរការជ្រើសរើសសម្រាប់គម្រោង InnoLab ត្រូវបានរៀបចំឡើងយ៉ាងម៉ត់ចត់ជា ៤ ដំណាក់កាលបន្តបន្ទាប់គ្នា ដើម្បីធានាបាននូវការវាយតម្លៃបេក្ខជនដែលជាសហគ្រាសធុនតូច និងមធ្យម (SMEs) ម្នាក់ៗឱ្យបានច្បាស់លាស់ យុត្តិធម៌ និងគ្រប់ជ្រុងជ្រោយ។ ដំណាក់កាលនីមួយៗសុទ្ធតែបានប្រើប្រាស់លក្ខវិនិច្ឆ័យ និងនីតិវិធីដែលបានកំណត់ច្បាស់លាស់ ដើម្បីរក្សាភាពស៊ីសង្វាក់គ្នានៃដំណើរការជ្រើសរើស ព្រមទាំងស្វែងយល់ឱ្យកាន់តែស៊ីជម្រៅអំពីចំណុចខ្លាំងនៃប្រតិបត្តិការ សមត្ថភាពច្នៃប្រឌិត និងកម្រិតនៃការត្រៀមខ្លួនរបស់ SMEs នីមួយៗ។
  ]
]

#v(1.5mm)

// Metric Strip (111 -> 50 -> 25 -> 20)
#grid(
  columns: (1fr, 1fr, 1fr, 1fr),
  gutter: 2.5mm,
  rect(width: 100%, fill: c-white, stroke: 0.5pt + c-line, radius: 3pt, inset: (x: 2mm, y: 1.6mm))[
    #grid(columns: (auto, 1fr), gutter: 2mm, align: horizon,
      text(font: font-sans, size: 12.5pt, weight: "bold", fill: c-teal)[១១១],
      [#text(font: font-khmer-display, size: 6.8pt, weight: "bold", fill: c-sand-dark)[ដំណាក់កាល ១]\ #text(font: font-khmer-body, size: 6.2pt, fill: c-muted)[ពាក្យអនឡាញ]]
    )
  ],
  rect(width: 100%, fill: c-white, stroke: 0.5pt + c-line, radius: 3pt, inset: (x: 2mm, y: 1.6mm))[
    #grid(columns: (auto, 1fr), gutter: 2mm, align: horizon,
      text(font: font-sans, size: 12.5pt, weight: "bold", fill: c-teal)[៥០],
      [#text(font: font-khmer-display, size: 6.8pt, weight: "bold", fill: c-sand-dark)[ដំណាក់កាល ២]\ #text(font: font-khmer-body, size: 6.2pt, fill: c-muted)[វាយតម្លៃបឋម]]
    )
  ],
  rect(width: 100%, fill: c-white, stroke: 0.5pt + c-line, radius: 3pt, inset: (x: 2mm, y: 1.6mm))[
    #grid(columns: (auto, 1fr), gutter: 2mm, align: horizon,
      text(font: font-sans, size: 12.5pt, weight: "bold", fill: c-teal)[២៥],
      [#text(font: font-khmer-display, size: 6.8pt, weight: "bold", fill: c-sand-dark)[ដំណាក់កាល ៣]\ #text(font: font-khmer-body, size: 6.2pt, fill: c-muted)[ការសម្ភាសន៍]]
    )
  ],
  rect(width: 100%, fill: c-teal, radius: 3pt, inset: (x: 2mm, y: 1.6mm))[
    #grid(columns: (auto, 1fr), gutter: 2mm, align: horizon,
      text(font: font-sans, size: 12.5pt, weight: "bold", fill: c-sand)[២០],
      [#text(font: font-khmer-display, size: 6.8pt, weight: "bold", fill: c-white)[ដំណាក់កាល ៤]\ #text(font: font-khmer-body, size: 6.2pt, fill: c-white.transparentize(20%))[សហគ្រាសជម្រុះ]]
    )
  ],
)

#v(1mm)

// Action Card Component
#let action-card(
  step-num: "១",
  title: "",
  date-badge: "",
  photo-path: "",
  body: "",
  challenges: none,
  header-color: c-teal,
  height: 86mm,
) = block(
  width: 100%,
  height: height,
  stroke: 0.6pt + c-line,
  fill: c-white,
  radius: 4pt,
  clip: true,
)[
  // Card Header
  #block(width: 100%, fill: header-color, inset: (x: 3mm, y: 1.6mm))[
    #grid(
      columns: (auto, 1fr, auto),
      gutter: 2mm,
      align: horizon,
      rect(fill: c-white, radius: 2pt, inset: (x: 2mm, y: 0.8mm))[
        #text(font: font-khmer-display, size: 6.2pt, weight: "bold", fill: header-color)[វគ្គ #step-num]
      ],
      text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-white)[#title],
      text(font: font-khmer-body, size: 5.8pt, fill: c-white.transparentize(15%))[#date-badge],
    )
  ]
  // Photo
  #box(width: 100%, height: 28mm, clip: true)[
    #image(photo-path, width: 100%, height: 100%, fit: "cover")
  ]
  // Body Text
  #pad(x: 3mm, top: 1.8mm, bottom: 1.5mm)[
    #set par(leading: 4.3pt, justify: true)
    #text(font: font-khmer-body, size: 6.5pt, fill: c-charcoal)[#body]
    #if challenges != none [
      #v(0.8mm)
      #rect(width: 100%, fill: c-paper, stroke: 0.4pt + c-line, radius: 2.5pt, inset: (x: 2mm, y: 1.4mm))[
        #set par(leading: 3.9pt, justify: true)
        #text(font: font-khmer-body, size: 6pt, fill: c-charcoal)[
          *បញ្ហាប្រឈម៖* #challenges
        ]
      ]
    ]
  ]
]

// 2x2 Action Cards with 1 Image Per Action
#grid(
  columns: (1fr, 1fr),
  column-gutter: 3mm,
  row-gutter: 2mm,
  // Card 1
  action-card(
    step-num: "១",
    title: "ការជ្រើសរើសតាមអនឡាញជាសាធារណៈ",
    date-badge: "១ កក្កដា – ១៥ សីហា ២០២៥",
    photo-path: "/assets/photos/08.jpg",
    body: [បានប្រព្រឹត្តទៅចាប់ពីថ្ងៃទី ១ ខែកក្កដា រហូតដល់កាលបរិច្ឆេទឈប់ទទួលពាក្យនៅថ្ងៃទី ១៥ ខែសីហា ឆ្នាំ ២០២៥ ដោយមានការផ្សព្វផ្សាយយ៉ាងទូលំទូលាយតាមបណ្តាញសង្គមរបស់ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP) មូលនិធិអភិវឌ្ឍន៍ជំនាញ (SDF) និងសហគ្រិនខ្មែរ (KE) រួមមាន ហ្វេសប៊ុក និងតេឡេក្រាម។ ដំណាក់កាលនេះត្រូវបានបិទបញ្ចប់ដោយទទួលបានពាក្យសុំសរុបចំនួន ១១១ ដែលពាក្យសុំទាំងអស់នេះត្រូវបានបញ្ជូនបន្តទៅវគ្គពិនិត្យ និងវាយតម្លៃបឋម។],
    header-color: c-teal,
    height: 86mm,
  ),
  // Card 2
  action-card(
    step-num: "២",
    title: "ការពិនិត្យ និងវាយតម្លៃបឋម",
    date-badge: "១៥ – ១៧ សីហា ២០២៥",
    photo-path: "/assets/photos/09.jpg",
    body: [បានប្រព្រឹត្តទៅចាប់ពីថ្ងៃទី ១៥ ដល់ថ្ងៃទី ១៧ ខែសីហា ឆ្នាំ ២០២៥ ដើម្បីពិនិត្យឯកសារបេក្ខជន។ លទ្ធផលត្រូវបានប្រកាសនៅលើបណ្តាញសង្គម ព្រមទាំងផ្ញើតាមរយៈអ៊ីមែល និងទូរសព្ទនៅថ្ងៃទី ១៨ ខែសីហា និងបានសម្រេចជ្រើសរើសបេក្ខជនជម្រុះជុំចុងក្រោយចំនួន ៥០ SMEs សម្រាប់ឈានទៅវគ្គសម្ភាសន៍បន្តបន្ទាប់។],
    header-color: c-sand-dark,
    height: 86mm,
  ),
  // Card 3
  action-card(
    step-num: "៣",
    title: "ការសម្ភាស (Interviews)",
    date-badge: "២៣ សីហា ២០២៥",
    photo-path: "/assets/photos/07.jpg",
    body: [បានប្រព្រឹត្តទៅនៅថ្ងៃទី ២៣ ខែសីហា ឆ្នាំ ២០២៥ ដោយមានការជ្រើសដោយផ្ទាល់ពីក្រុមការងាឧទ្យាននវានុវត្តន៍សង្គមអង្គរ ដើម្បីវាយតម្លៃ SMEs ទាំង ៥០ ដែលបានជាប់ជម្រុះ តាមរយៈការសម្ភាសដែលមានរចនាសម្ព័ន្ធច្បាស់លាស់, ផ្ទៀងផ្ទាត់ និងធ្វើឱ្យកាន់តែច្បាស់លាស់នូវព័ត៌មានដែលទទួលបានពីដំណាក់កាលដាក់ពាក្យ និងដំណាក់កាលវាយតម្លៃបឋម, ស្វែងយល់ពីសមត្ថភាពប្រតិបត្តិការ និងបញ្ហាប្រឈមរបស់ SMEs នីមួយៗ ព្រមទាំងធានាឱ្យបាននូវការវាយតម្លៃមួយប្រកបដោយយុត្តិធម៌ និងស៊ីសង្វាក់គ្នា។ បញ្ហាប្រឈមរួមមាន ភាពឆ្គាំឆ្គងនៃកាលវិភាគអាជីវកម្មរបស់ SMEs, ភាពយឺតយ៉ាវដែលបណ្តាលមកពីការយល់ដឹងផ្នែកឌីជីថលនៅមានកម្រិតនៅពេលចូលរួមសម្ភាសតាមប្រព័ន្ធនិម្មិត (Virtual Interviews), ឧបសគ្គផ្នែកភាសាដែលប៉ះពាល់ដល់ភាពច្បាស់លាស់នៃចម្លើយមួយចំនួន, ការលំបាកក្នុងការរក្សាភាពស៊ីសង្វាក់គ្នានៃការវាយតម្លៃរវាងអ្នកសម្ភាសខុសៗគ្នា និងការឆ្លើយតបយឺតយ៉ាវពី SMEs មួយចំនួន។ SMEs ចំនួន ២៥ ត្រូវបានជ្រើសរើសសម្រាប់ដំណាក់កាលចុះជួបផ្ទាល់បឋម ហើយផ្នែកបន្ទាប់ស្តីពីការចុះជួបផ្ទាល់បឋម ],

    header-color: c-sand-dark,
    height: 94mm,
  ),
  // Card 4
  action-card(
    step-num: "៤",
    title: "ការចុះជួបផ្ទាល់បឋម (Field Visits)",
    date-badge: "២ – ៦ កញ្ញា ២០២៥",
    photo-path: "/assets/training/fieldVisit/DSC_8583.jpg",
    body: [បានប្រព្រឹត្តទៅចាប់ពីថ្ងៃទី ២ ដល់ថ្ងៃទី ៦ ខែកញ្ញា ឆ្នាំ ២០២៥ ហើយលទ្ធផលត្រូវបានប្រកាសនៅថ្ងៃទី ១៣ ខែកញ្ញា គឺដើម្បីផ្ទៀងផ្ទាត់ប្រតិបត្តិការអាជីវកម្ម និងដំណើរការផលិតកម្មជាក់ស្តែងនៅនឹងកន្លែង, កត់ត្រាព័ត៌មានអាជីវកម្មនីមួយៗសម្រាប់ផ្សព្វផ្សាយ, បំពេញកម្រងសំណួរដែលមាន ៥ ផ្នែក (គ្របដណ្តប់លើ ព័ត៌មានអាជីវកម្មមូលដ្ឋាន, ភាពត្រៀមខ្លួនផ្នែកនវានុវត្តន៍និងការច្នៃប្រឌិត, បញ្ហាប្រឈមរបស់អាជីវកម្ម, ឱកាសអាជីវកម្ម និងការយល់ដឹងអំពីគម្រោង InnoLab) និងដើម្បីផ្ទៀងផ្ទាត់ឡើងវិញនូវរាល់ព័ត៌មានទាំងអស់ដែលបានប្រមូលក្នុងដំណាក់កាលមុនៗ។ ],
    challenges: [ការលំបាកក្នុងការសម្របសម្រួលកាលវិភាគចុះជួបឱ្យស្របនឹងអាជីវកម្មដែលកំពុងមមាញឹក ឬអាជីវកម្មតាមរដូវកាល, កិច្ចសហការ ឬការត្រៀមលក្ខណៈមិនទាន់បានស្មើគ្នារបស់ SMEs មួយចំនួន, ស្ថានភាពអាកាសធាតុ និងផ្លូវធ្វើដំណើរដែលប៉ះពាល់ដល់ការធ្វើដំណើរ និងភស្តុភារក្នុងការធ្វើដំណើរទៅកាន់ SMEs នៅតំបន់ដាច់ស្រយាលនៃខេត្តកំពង់ធំ។ ក្រុមការងារបានបញ្ចប់ការវាយតម្លៃដល់ទីតាំងផ្ទាល់របស់ SMEs ទាំង ២៥ ដើម្បីជ្រើសរើសក្រុមសហគ្រាសចុងក្រោយចំនួន ២០ SMEs។],
    header-color: c-teal,
    height: 94mm,
  ),
)

#pagebreak()

#activity-banner("២.២", "២.២ ដំណាក់កាលទី ២៖ សកម្មភាពចុះផ្សព្វផ្សាយផ្ទាល់")
#v(2mm)

// Lead text: Event Date & Context
#block(
  width: 100%,
  stroke: (left: 3pt + c-teal),
  fill: c-white,
  radius: (right: 4pt),
  inset: (x: 3.5mm, y: 2.8mm),
)[
  #set par(leading: 5.5pt, justify: true)
  #text(font: font-khmer-body, size: 8.2pt, fill: c-charcoal)[
    សកម្មភាពចុះផ្សព្វផ្សាយផ្ទាល់ត្រូវបានរៀបចំឡើងនៅថ្ងៃទី ២៥ ខែកក្កដា ឆ្នាំ ២០២៥ នៅវិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ (TVET Kampong Thom) ក្នុងអំឡុងពេលនៃការបើកទទួលពាក្យសុំជ្រើសរើស។
  ]
]

#v(2.5mm)

// 3 Highlights Metrics
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 2.8mm,
  rect(width: 100%, fill: c-white, stroke: 0.5pt + c-line, radius: 3pt, inset: (x: 3mm, y: 2mm))[
    #text(font: font-khmer-display, size: 7.8pt, weight: "bold", fill: c-teal)[២៥ កក្កដា ២០២៥]\
    #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[កាលបរិច្ឆេទយុទ្ធនាការ]
  ],
  rect(width: 100%, fill: c-white, stroke: 0.5pt + c-line, radius: 3pt, inset: (x: 3mm, y: 2mm))[
    #text(font: font-khmer-display, size: 7.8pt, weight: "bold", fill: c-sand-dark)[TVET Kampong Thom]\
    #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[វិទ្យាស្ថានពហុបច្ចេកទេស]
  ],
  rect(width: 100%, fill: c-teal, radius: 3pt, inset: (x: 3mm, y: 2mm))[
    #text(font: font-khmer-display, size: 7.8pt, weight: "bold", fill: c-sand)[SMEs Outreach]\
    #text(font: font-khmer-body, size: 6.8pt, fill: c-white.transparentize(15%))[ការផ្សព្វផ្សាយផ្ទាល់]
  ],
)

#v(2.5mm)

// [Photo]
#block(
  width: 100%,
  height: 98mm,
  radius: 4pt,
  stroke: 0.6pt + c-line,
  clip: true,
)[
  #image("/assets/training/training1/kimhak_33.jpg", width: 100%, height: 100%, fit: "cover")
]
#v(0.8mm)
#align(center)[
  #text(font: font-khmer-body, size: 7pt, fill: c-muted)[
    រូបភាព៖ បរិយាកាសនៃសិក្ខាសាលាចុះផ្សព្វផ្សាយព័ត៌មានគម្រោង InnoLab Kampong Thom ដល់សហគ្រិននៅវិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ
  ]
]

#v(2.8mm)

// Strategic Objectives Box (Verbatim text)
#block(
  width: 100%,
  fill: c-white,
  stroke: 0.6pt + c-line,
  radius: 4pt,
  inset: (x: 4mm, y: 3.5mm),
)[
  #grid(
    columns: (auto, 1fr),
    gutter: 2.2mm,
    align: horizon,
    lucide("target", color: c-teal, size: 11pt),
    text(font: font-khmer-display, size: 8.8pt, weight: "bold", fill: c-teal)[
      យុទ្ធសាស្ត្រ និងគោលបំណងនៃការចុះផ្សព្វផ្សាយផ្ទាល់
    ]
  )
  #v(1.2mm)
  #line(length: 100%, stroke: 0.4pt + c-line)
  #v(1.2mm)
  #set par(leading: 5.5pt, justify: true)
  #text(font: font-khmer-body, size: 8pt, fill: c-charcoal)[
    នេះជាសកម្មភាពផ្សព្វផ្សាយបន្ថែមដែលជាផ្នែកមួយនៃយុទ្ធសាស្ត្រចូលរួមរបស់ភាគីពាក់ព័ន្ធក្នុងគម្រោង ក្នុងគោលបំណងពង្រីកការយល់ដឹងអំពីគម្រោង InnoLab ឱ្យកាន់តែទូលំទូលាយ បង្ហាញពីអត្ថប្រយោជន៍ និងតម្លៃនៃគម្រោង ឱ្យអ្នកចូលរួមយល់ដឹងកាន់តែច្បាស់អំពីភាពពាក់ព័ន្ធរបស់គម្រោងទៅនឹងការអភិវឌ្ឍ SMEs, ដើម្បីជំរុញ និងលើកទឹកចិត្តឱ្យមានការចុះឈ្មោះកាន់តែច្រើនពី SMEs ។
  ]
]

#v(2.8mm)

// Dignitaries & Delegation Box (Verbatim text)
#block(
  width: 100%,
  fill: c-paper,
  stroke: (left: 3.2pt + c-sand-dark, rest: 0.5pt + c-sand.lighten(40%)),
  radius: (right: 4pt),
  inset: (x: 4mm, y: 3.2mm),
)[
  #grid(
    columns: (auto, 1fr),
    gutter: 2.2mm,
    align: horizon,
    lucide("users", color: c-sand-dark, size: 11pt),
    text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand-dark)[
      វត្តមានភ្ញៀវកិត្តិយសពិសេសចូលរួមក្នុងកម្មវិធី
    ]
  )
  #v(1mm)
  #line(length: 100%, stroke: 0.4pt + c-sand.lighten(40%))
  #v(1mm)
  #set par(leading: 5.2pt, justify: true)
  #text(font: font-khmer-body, size: 7.8pt, fill: c-charcoal)[
    ភ្ញៀវកិត្តិយសពិសេសរួមមាន៖\
    • *លោក ឯក ហៀង* — នាយកវិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ (TVET Kampong Thom)\
    • *Mr. Chorden* — មកពីស្ថាប័ន 3CorsEco\
    • *លោកស្រី ថេង សុខលាភ* — តំណាងស្ថាប័នដៃគូគម្រោង
  ]
]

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

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 3.5mm,
  rect(
    width: 100%,
    fill: c-paper,
    stroke: 0.5pt + c-sand.transparentize(20%),
    radius: 3pt,
    inset: (x: 3.5mm, y: 4.5mm),
  )[
    #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-sand-dark)[វគ្គបណ្តុះបណ្តាលទី ១]
    #v(1mm)
    #text(font: font-khmer-display, size: 9.5pt, weight: "bold", fill: c-teal)[ការរចនាគំនិត]
    #v(0.5mm)
    #text(font: font-sans, size: 6.8pt, fill: c-muted)[Design Thinking]
    #v(1.2mm)
    #set par(leading: 5.5pt)
    #text(font: font-khmer-body, size: 7.4pt, fill: c-charcoal)[
      វិធីសាស្ត្រស្វែងយល់តម្រូវការអ្នកប្រើប្រាស់ និងការវិភាគ SWOT។      *កាលបរិច្ឆេទ៖* ១១ តុលា ២០២៥      *គ្រូបង្គោល៖* លោក ឈត ឆរ៉ាវុធ
    ]
  ],
  rect(
    width: 100%,
    fill: c-paper,
    stroke: 0.5pt + c-sand.transparentize(20%),
    radius: 3pt,
    inset: (x: 3.5mm, y: 4.5mm),
  )[
    #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-sand-dark)[វគ្គបណ្តុះបណ្តាលទី ២]
    #v(1mm)
    #text(font: font-khmer-display, size: 9.5pt, weight: "bold", fill: c-teal)[តម្រូវការអតិថិជន]
    #v(0.5mm)
    #text(font: font-sans, size: 6.8pt, fill: c-muted)[Customer Journeys]
    #v(1.2mm)
    #set par(leading: 5.5pt)
    #text(font: font-khmer-body, size: 7.4pt, fill: c-charcoal)[
      ការធ្វើផែនទីដំណើរអតិថិជន និងលំហាត់បេសកកម្មសម្ងាត់នៅផ្សារថ្មី។      *កាលបរិច្ឆេទ៖* ២៦ តុលា ២០២៥      *គ្រូបង្គោល៖* កញ្ញា គឹម កុសុម៉ា
    ]
  ],
  rect(
    width: 100%,
    fill: c-teal,
    radius: 3pt,
    inset: (x: 3.5mm, y: 4.5mm),
  )[
    #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-sand)[វគ្គបណ្តុះបណ្តាលទី ៣]
    #v(1mm)
    #text(font: font-khmer-display, size: 9.5pt, weight: "bold", fill: c-white)[គ្រប់គ្រងគម្រោង]
    #v(0.5mm)
    #text(font: font-sans, size: 6.8pt, fill: c-sand-light)[Project Management]
    #v(1.2mm)
    #set par(leading: 5.5pt)
    #text(font: font-khmer-body, size: 7.4pt, fill: c-white.transparentize(15%))[
      ក្របខ័ណ្ឌគ្រប់គ្រងគម្រោង និងការប្រឹក្សាយោបល់ផ្ទាល់មួយទល់មួយ។      *កាលបរិច្ឆេទ៖* ០៩ វិច្ឆិកា ២០២៥      *គ្រូបង្គោល៖* លោកស្រី ហួង ភានី
    ]
  ],
)

#pagebreak()

#activity-banner("២.៣-១", "១. វគ្គបណ្តុះបណ្តាលលើកទី ១ — ការរចនាគំនិត (Design Thinking)")
#v(1.5mm)

#grid(
  columns: (52mm, 52mm, 60mm),
  gutter: 3mm,
  rect(width: 100%, fill: c-white, stroke: (left: 2.5pt + c-sand-dark), radius: (right: 3pt), inset: (x: 2.5mm, y: 2.8mm))[
    #align(center + horizon)[
      #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-sand-dark)[កាលបរិច្ឆេទ] #h(1.5mm)
      #text(font: font-khmer-body, size: 8pt, fill: c-teal)[១១ តុលា ២០២៥]
    ]
  ],
  rect(width: 100%, fill: c-white, stroke: (left: 2.5pt + c-teal), radius: (right: 3pt), inset: (x: 2.5mm, y: 2.8mm))[
    #align(center + horizon)[
      #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-sand-dark)[គ្រូបង្គោល] #h(1.5mm)
      #text(font: font-khmer-body, size: 8pt, fill: c-teal)[លោក ឈត ឆរ៉ាវុធ]
    ]
  ],
  rect(width: 100%, fill: c-teal, stroke: (left: 2.5pt + c-sand), radius: (right: 3pt), inset: (x: 2.5mm, y: 2.8mm))[
    #align(center + horizon)[
      #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-sand)[អ្នកចូលរួម] #h(1.5mm)
      #text(font: font-khmer-body, size: 8pt, fill: c-white)[២០ សហគ្រាស (១៩ នាក់)]
    ]
  ],
)
#v(2.5mm)

#block(
  width: 100%,
  height: 84mm,
  radius: 3pt,
  clip: true,
)[
  #image("../assets/training/training1/kimhak_98.jpg", width: 100%, height: 100%, fit: "cover")
]
#v(1.2mm)
#align(center)[
  #text(font: font-khmer-body, size: 7.2pt, fill: c-muted)[រូបភាព៖ សិក្ខាកាមចូលរួមអនុវត្តជាក់ស្តែងជាក្រុមលើការវិភាគ SWOT និងការបង្កើតដំណោះស្រាយទីផ្សារតម្រង់ទិសអតិថិជន]
]
#v(3mm)

#grid(
  columns: (1.2fr, 1fr),
  gutter: 3.5mm,
  rect(
    width: 100%,
    fill: c-paper,
    stroke: 0.5pt + c-sand.transparentize(30%),
    radius: 3pt,
    inset: (x: 4mm, y: 4mm),
  )[
    #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-teal)[ខ្លឹមសារ និងការអនុវត្តជាក់ស្តែង]
    #v(1.2mm)
    #set par(leading: 5.6pt, justify: true)
    #text(font: font-khmer-body, size: 7.6pt, fill: c-charcoal)[
      អំពីការរចនាគំនិត គឺជាវិធីសាស្ត្រមានរចនាសម្ព័ន្ធក្នុងការស្វែងយល់ពីតម្រូវការអ្នកប្រើប្រាស់ និងបង្កើតដំណោះស្រាយទីផ្សារដែលតម្រង់ទិសអតិថិជនជាមជ្ឈមណ្ឌល និងត្រូវបានរៀបចំដោយផ្ទាល់នៅថ្ងៃទី ១១ ខែតុលា ឆ្នាំ ២០២៥ ដោយមានគ្រូបង្គោល៖ លោក ឈត ឆរ៉ាវុធ។      សិក្ខាកាមបានចូលរួមក្នុងលំហាត់ជាក្រុម ការវិភាគ SWOT និងកិច្ចការផ្ទាល់ខ្លួនដើម្បីកំណត់ឱកាសច្នៃប្រឌិតនៅក្នុងអាជីវកម្មរបស់ពួកគេ។ នេះគឺជាវគ្គដែលបង្ហាញពីគម្លាតធំជាងគេរវាងការយល់ឃើញផ្ទាល់ខ្លួនទោះជាយ៉ាងណា ក្រោយវគ្គសិក្សា ការវាយតម្លៃការយល់ដឹងដោយខ្លួនឯងលើ Design Thinking បានកើនឡើងយ៉ាងខ្លាំងក្លា។
    ]
  ],
  rect(
    width: 100%,
    fill: c-paper,
    stroke: 0.5pt + c-sand.transparentize(30%),
    radius: 3pt,
    inset: (x: 4mm, y: 4mm),
  )[
    #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-teal)[ការវាយតម្លៃលទ្ធផល និងការពេញចិត្ត]
    #v(1.5mm)
    #grid(
      columns: (1fr, 1fr),
      gutter: 2mm,
      align(center)[
        #text(font: font-sans, size: 14pt, weight: "bold", fill: c-muted)[២,៣៧]
        #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[មុនវគ្គសិក្សា]
      ],
      align(center)[
        #text(font: font-sans, size: 14pt, weight: "bold", fill: c-teal)[៣,៨៤]
        #text(font: font-khmer-body, size: 6.8pt, fill: c-teal)[ក្រោយវគ្គសិក្សា]
      ],
    )
    #v(1.2mm)
    #line(length: 100%, stroke: 0.5pt + c-sand.lighten(40%))
    #v(1.2mm)
    #set par(leading: 5.2pt)
    #text(font: font-khmer-body, size: 7.3pt, fill: c-charcoal)[
      • ការយល់ដឹងកើនឡើង៖ *+១,៤៧ ពិន្ទុ* (+៦២%)      • ការពេញចិត្តសរុប៖ *៣,៥៣ ក្នុងចំណោម ៤ ពិន្ទុ* (៨៨.២% ពេញចិត្តខ្លាំង)      • បង្ហាញពីការយល់ឃើញ និងការអនុវត្តប្រកបដោយប្រសិទ្ធភាព
    ]
  ],
)

#pagebreak()

#activity-banner("២.៣-២", "២. វគ្គបណ្តុះបណ្តាលលើកទី ២ — ការកំណត់តម្រូវការអតិថិជន និងដំណើរការនៃការប្រើប្រាស់")
#v(1.5mm)

#grid(
  columns: (52mm, 52mm, 60mm),
  gutter: 3mm,
  rect(width: 100%, fill: c-white, stroke: (left: 2.5pt + c-sand-dark), radius: (right: 3pt), inset: (x: 2.5mm, y: 2.8mm))[
    #align(center + horizon)[
      #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-sand-dark)[កាលបរិច្ឆេទ] #h(1.5mm)
      #text(font: font-khmer-body, size: 8pt, fill: c-teal)[២៦ តុលា ២០២៥]
    ]
  ],
  rect(width: 100%, fill: c-white, stroke: (left: 2.5pt + c-teal), radius: (right: 3pt), inset: (x: 2.5mm, y: 2.8mm))[
    #align(center + horizon)[
      #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-sand-dark)[គ្រូបង្គោល] #h(1.5mm)
      #text(font: font-khmer-body, size: 8pt, fill: c-teal)[កញ្ញា គឹម កុសុម៉ា]
    ]
  ],
  rect(width: 100%, fill: c-teal, stroke: (left: 2.5pt + c-sand), radius: (right: 3pt), inset: (x: 2.5mm, y: 2.8mm))[
    #align(center + horizon)[
      #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-sand)[សកម្មភាព] #h(1.5mm)
      #text(font: font-khmer-body, size: 8pt, fill: c-white)[បេសកកម្មសម្ងាត់នៅផ្សារថ្មី]
    ]
  ],
)
#v(2.5mm)

#block(
  width: 100%,
  height: 84mm,
  radius: 3pt,
  clip: true,
)[
  #image("../assets/training/training1/HAK_-8.jpg", width: 100%, height: 100%, fit: "cover")
]
#v(1.2mm)
#align(center)[
  #text(font: font-khmer-body, size: 7.2pt, fill: c-muted)[រូបភាព៖ សិក្ខាកាមចូលរួមលំហាត់ «បេសកកម្មសម្ងាត់» ចុះសង្កេតឥរិយាបថអតិថិជនជាក់ស្តែងនៅផ្សារថ្មីខេត្តកំពង់ធំ]
]
#v(3mm)

#grid(
  columns: (1.2fr, 1fr),
  gutter: 3.5mm,
  rect(
    width: 100%,
    fill: c-paper,
    stroke: 0.5pt + c-sand.transparentize(30%),
    radius: 3pt,
    inset: (x: 4mm, y: 4mm),
  )[
    #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-teal)[ខ្លឹមសារ និងការចុះអនុវត្តផ្ទាល់]
    #v(1.2mm)
    #set par(leading: 5.6pt, justify: true)
    #text(font: font-khmer-body, size: 7.6pt, fill: c-charcoal)[
      វគ្គនេះផ្តោតលើការជួយ SMEs ឱ្យយល់ស៊ីជម្រៅអំពីអតិថិជនតាមរយៈការធ្វើផែនទីដំណើរអតិថិជន ការសម្គាល់ចំណុចត្រូវការ និងការកែសម្រួលតម្លៃស្នូលនៃផលិតផល និងត្រូវបានរៀបចំឡើងដោយផ្ទាល់នៅថ្ងៃទី ២៦ ខែតុលា ឆ្នាំ ២០២៥ ដោយកញ្ញា គឹម កុសុម៉ា។      សិក្ខាកាមបានធ្វើកិច្ចការក្រុមដែលតម្រូវឱ្យឆ្លុះបញ្ចាំងពីផ្នែកទីផ្សាររបស់ខ្លួន និងការធ្វើលំហាត់ «បេសកកម្មសម្ងាត់» ដោយចុះសង្កេតឥរិយាបថអតិថិជនជាក់ស្តែងនៅផ្សារថ្មីខេត្តកំពង់ធំ។ អ្នកចូលរួមមួយចំនួនមានការលំបាកក្នុងការបែងចែករវាង «អ្វីដែលពួកគេជឿថាអតិថិជនចង់បាន» និង «អ្វីដែលអតិថិជនត្រូវការពិតប្រាកដ» ដោយសារភាពមិនទាន់ស៊ាំនឹងការស្រាវជ្រាវឥរិយាបថដោយផ្ទាល់។
    ]
  ],
  rect(
    width: 100%,
    fill: c-paper,
    stroke: 0.5pt + c-sand.transparentize(30%),
    radius: 3pt,
    inset: (x: 4mm, y: 4mm),
  )[
    #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-teal)[ការវាយតម្លៃលទ្ធផល និងការពេញចិត្ត]
    #v(1.5mm)
    #grid(
      columns: (1fr, 1fr),
      gutter: 2mm,
      align(center)[
        #text(font: font-sans, size: 14pt, weight: "bold", fill: c-muted)[២,២៥]
        #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[មុនវគ្គសិក្សា]
      ],
      align(center)[
        #text(font: font-sans, size: 14pt, weight: "bold", fill: c-teal)[៣,៧០]
        #text(font: font-khmer-body, size: 6.8pt, fill: c-teal)[ក្រោយវគ្គសិក្សា]
      ],
    )
    #v(1.2mm)
    #line(length: 100%, stroke: 0.5pt + c-sand.lighten(40%))
    #v(1.2mm)
    #set par(leading: 5.2pt)
    #text(font: font-khmer-body, size: 7.3pt, fill: c-charcoal)[
      • ការយល់ដឹងកើនឡើង៖ *+១,៤៥ ពិន្ទុ* (+៦៤%)      • ការពេញចិត្តសរុបមានមធ្យមភាគ៖ *៣,៥ ក្នុងចំណោម ៤ ពិន្ទុ*      • ជួយសហគ្រាសបែងចែកតម្រូវការជាក់ស្តែងរបស់អតិថិជន
    ]
  ],
)

#pagebreak()

#activity-banner("២.៣-៣", "៣. វគ្គបណ្តុះបណ្តាលលើកទី ៣ — ការគ្រប់គ្រងគម្រោងច្នៃប្រឌិត")
#v(1.5mm)

#grid(
  columns: (52mm, 52mm, 60mm),
  gutter: 3mm,
  rect(width: 100%, fill: c-white, stroke: (left: 2.5pt + c-sand-dark), radius: (right: 3pt), inset: (x: 2.5mm, y: 2.8mm))[
    #align(center + horizon)[
      #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-sand-dark)[កាលបរិច្ឆេទ] #h(1.5mm)
      #text(font: font-khmer-body, size: 8pt, fill: c-teal)[០៩ វិច្ឆិកា ២០២៥]
    ]
  ],
  rect(width: 100%, fill: c-white, stroke: (left: 2.5pt + c-teal), radius: (right: 3pt), inset: (x: 2.5mm, y: 2.8mm))[
    #align(center + horizon)[
      #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-sand-dark)[គ្រូបង្គោល] #h(1.5mm)
      #text(font: font-khmer-body, size: 8pt, fill: c-teal)[លោកស្រី ហួង ភានី]
    ]
  ],
  rect(width: 100%, fill: c-teal, stroke: (left: 2.5pt + c-sand), radius: (right: 3pt), inset: (x: 2.5mm, y: 2.8mm))[
    #align(center + horizon)[
      #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-sand)[វិធីសាស្ត្រ] #h(1.5mm)
      #text(font: font-khmer-body, size: 8pt, fill: c-white)[ការប្រឹក្សាយោបល់ ១ ទល់ ១]
    ]
  ],
)
#v(2.5mm)

#block(
  width: 100%,
  height: 84mm,
  radius: 3pt,
  clip: true,
)[
  #image("../assets/training/training1/HAK_-10.jpg", width: 100%, height: 100%, fit: "cover")
]
#v(1.2mm)
#align(center)[
  #text(font: font-khmer-body, size: 7.2pt, fill: c-muted)[រូបភាព៖ សិក្ខាកាមទទួលការណែនាំ និងប្រឹក្សាយោបល់ផ្ទាល់មួយទល់មួយជាមួយគ្រូបង្គោលលើផែនការគម្រោងនវានុវត្តន៍]
]
#v(3mm)

#grid(
  columns: (1.2fr, 1fr),
  gutter: 3.5mm,
  rect(
    width: 100%,
    fill: c-paper,
    stroke: 0.5pt + c-sand.transparentize(30%),
    radius: 3pt,
    inset: (x: 4mm, y: 4mm),
  )[
    #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-teal)[ខ្លឹមសារ និងការអនុវត្តជាក់ស្តែង]
    #v(1.2mm)
    #set par(leading: 5.6pt, justify: true)
    #text(font: font-khmer-body, size: 7.6pt, fill: c-charcoal)[
      នេះជាវគ្គបំពាក់បំប៉នដល់ SMEs នូវក្របខ័ណ្ឌគ្រប់គ្រងគម្រោងស្នូល ដើម្បីបំប្លែងគំនិតនវានុវត្តន៍ឱ្យទៅជាសកម្មភាពជាក់ស្តែងប្រកបដោយប្រសិទ្ធភាព និងភាពប្រាកដនិយម។ វគ្គបណ្តុះបណ្តាលនេះធ្វើឡើងនៅថ្ងៃទី ៩ ខែវិច្ឆិកា ឆ្នាំ ២០២៥ ដោយ លោកស្រី ហួង ភានី។      សិក្ខាកាមទទួលបានការប្រឹក្សាយោបល់ផ្ទាល់មួយទល់មួយជាមួយគ្រូបង្គោល ដើម្បីកែសម្រួលផែនការ កាលវិភាគពេលវេលា និងការបែងចែកធនធានសម្រាប់គម្រោងនវានុវត្តន៍របស់ពួកគេ។ នៅចុងបញ្ចប់នៃវគ្គនេះ SMEs ជាច្រើនបានប្រែក្លាយគំនិតអរូបីឱ្យទៅជាផែនការគម្រោងដែលអាចអនុវត្តបាន ជាមួយនឹងជំហានដែលបានកំណត់ច្បាស់លាស់។
    ]
  ],
  rect(
    width: 100%,
    fill: c-paper,
    stroke: 0.5pt + c-sand.transparentize(30%),
    radius: 3pt,
    inset: (x: 4mm, y: 4mm),
  )[
    #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-teal)[ការវាយតម្លៃលទ្ធផល (Pre vs Post)]
    #v(1.5mm)
    #grid(
      columns: (1fr, 1fr),
      gutter: 2mm,
      align(center)[
        #text(font: font-sans, size: 14pt, weight: "bold", fill: c-muted)[២,៥៣]
        #text(font: font-khmer-body, size: 6.8pt, fill: c-muted)[មុនវគ្គសិក្សា]
      ],
      align(center)[
        #text(font: font-sans, size: 14pt, weight: "bold", fill: c-teal)[៣,៨៨]
        #text(font: font-khmer-body, size: 6.8pt, fill: c-teal)[ក្រោយវគ្គសិក្សា]
      ],
    )
    #v(1.2mm)
    #line(length: 100%, stroke: 0.5pt + c-sand.lighten(40%))
    #v(1.2mm)
    #set par(leading: 5.2pt)
    #text(font: font-khmer-body, size: 7.3pt, fill: c-charcoal)[
      • ការយល់ដឹងកើនឡើង៖ *+១,៣៥ ពិន្ទុ* (+៥៣%)      • ការស្ទង់មតិបានបង្ហាញពីការកើនឡើងនៃកម្រិតការយល់ដឹងលើការគ្រប់គ្រងគម្រោងពីមធ្យមភាគ ២,៥៣ ទៅ ៣,៨៨ ក្នុងចំណោម ៤ ពិន្ទុ      • បំប្លែងគំនិតអរូបីទៅជាផែនការសកម្មភាពជាក់ស្តែង
    ]
  ],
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
  gutter: 3.5mm,
  rect(
    width: 100%,
    fill: c-paper,
    stroke: 0.5pt + c-sand.transparentize(30%),
    radius: 3pt,
    inset: (x: 3.5mm, y: 3.8mm),
  )[
    #text(font: font-khmer-display, size: 8pt, weight: "bold", fill: c-teal)[គោលបំណង និងកម្មវិធី]
    #v(1mm)
    #set par(leading: 5.4pt, justify: true)
    #text(font: font-khmer-body, size: 7.3pt, fill: c-charcoal)[
      គោលបំណងដែលបានចែងគឺដើម្បីកសាងយន្តការផ្ទៃក្នុងដែលគាំទ្រដល់លំហូរជាបន្តបន្ទាប់នៃគំនិតច្នៃប្រឌិត, ជំរុញការសិក្សាតាមរយៈការប្រឈមផ្ទាល់នឹងគំរូអាជីវកម្មដែលជោគជ័យ, ជួយអ្នកចូលរួមក្នុងការយកគំនិតទាំងនោះទៅអនុវត្តក្នុងការសាកល្បងនវានុវត្តន៍ដែលគាំទ្រដោយគំរូជំនួយឥតសំណង (In-kind Grant) និងដើម្បីលើកកម្ពស់កិច្ចសហការរវាង SMEs, អ្នកសម្របសម្រួលនវានុវត្តន៍ និងប្រព័ន្ធអេកូឡូស៊ីក្នុងតំបន់។ កម្មវិធីនេះបានរួមបញ្ចូលគ្នានូវការចុះទស្សនកិច្ចតាមទីតាំង ការពិភាក្សាដេញដោល ករណីធ្វើត្រាប់តាមអាជីវកម្ម (Business Simulations) និងការប្រកួតប្រជែងការច្នៃប្រឌិត។
    ]
  ],
  rect(
    width: 100%,
    fill: c-paper,
    stroke: 0.5pt + c-sand.transparentize(30%),
    radius: 3pt,
    inset: (x: 3.5mm, y: 3.8mm),
  )[
    #text(font: font-khmer-display, size: 8pt, weight: "bold", fill: c-teal)[សកម្មភាពថ្ងៃទី ១ & កិច្ចពិភាក្សាដេញដោល]
    #v(1mm)
    #set par(leading: 5.4pt, justify: true)
    #text(font: font-khmer-body, size: 7.3pt, fill: c-charcoal)[
      សកម្មភាពថ្ងៃទី ១៖ ទស្សកិច្ច និងការយល់ដឹងពីនវានុត្តន៍បែបវប្បធម៌ នៅប្រាសាទបាគង ព្រមទាំងកិច្ចពិភាក្សាដេញដោលទីមួយមានការចូលរួមពី លោក គួច សេងថៃ (Anon Cambodia) និងលោកស្រី ប៉ាន់ សុផានី (Cultu Craft) លើនវានុវត្តន៍សិប្បកម្ម។ កិច្ចពិភាក្សាទីពីរមាន លោក ពិន ពណ្ណរាយ (គ្រួសារលតឆា), លោកស្រី សោម ចំណាប់ (វីស៊ី សាច់ក្រកបាត់ដំបង) និងលោក ភត់ សុផាន់បូរី (ពេជ្រចិន្តា ហ្វ្រ៊ូត ប្រូដាក់សិន) លើនវានុវត្តន៍ម្ហូបអាហារ។ បេក្ខជនទាំង ២០ នាក់បានចូលរួមយ៉ាងពេញលេញ និងធ្វើបេសកកម្មប្រកួតប្រជែងនៅផ្សារអង្គរ។ ការផ្តល់ពិន្ទុភាគច្រើនប្រមូលផ្តុំនៅកម្រិត ៣ និង ៤។
    ]
  ],
)

#pagebreak()

#activity-banner("២.៤-ខ", "សកម្មភាពថ្ងៃទី ២៖ គំរូសហគ្រាសសង្គម និងការធ្វើត្រាប់តាមអាជីវកម្ម")
#v(1.8mm)

#set par(leading: 5.8pt, justify: true)
#text(font: font-khmer-body, size: 8.2pt, fill: c-charcoal)[
  សកម្មភាពថ្ងៃទី ២៖ បានប្រព្រឹត្តនៅមជ្ឈមណ្ឌល សេនទ័រ ដង្គរ (Senteur d'Angkor) និងភោជនីយដ្ឋាន ឡាហ្គូន (Lagoon Restaurant) ដោយមានការពង្រឹងការទទួលខុសត្រូវសង្គម (Social Responsibility) និងចូលរួមសហគមន៍ក្នុងចំណោម SMEs, បង្ហាញអ្នកចូលរួមឱ្យឃើញពីប្រតិបត្តិការអាជីវកម្មប្រកបដោយចីរភាព និងការច្នៃប្រឌិត, ហើយក៏មានពេលវេលាមានកម្រិតក្នុងការស្វែងយល់ពីលទ្ធផលនៃករណីធ្វើត្រាប់តាមអាជីវកម្មឱ្យបានស៊ីជម្រៅ។ ទោះជាយ៉ាងណា លទ្ធផលទទួលបានរួមមាន ផ្នត់គំនិតនវានុវត្តន៍ និងការគិតជាយុទ្ធសាស្ត្រកាន់តែរឹងមាំក្នុងចំណោមអ្នកចូលរួម។
]
#v(2.5mm)

#block(
  width: 100%,
  height: 82mm,
  radius: 3pt,
  clip: true,
)[
  #image("../assets/training/training4/DSCF0436.jpg", width: 100%, height: 100%, fit: "cover")
]
#v(1.2mm)
#align(center)[
  #text(font: font-khmer-body, size: 7.2pt, fill: c-muted)[រូបភាព៖ សិក្ខាកាមសិក្សាពីខ្សែច្រវាក់កែច្នៃប្រកបដោយនិរន្តរភាព និងទំនួលខុសត្រូវសង្គមនៅ Senteur d'Angkor និង Lagoon Restaurant]
]
#v(3mm)

#grid(
  columns: (1fr, 1.25fr),
  gutter: 3.5mm,
  rect(
    width: 100%,
    fill: c-teal,
    radius: 3pt,
    inset: (x: 4mm, y: 4mm),
  )[
    #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand)[ករណីធ្វើត្រាប់តាមអាជីវកម្ម]
    #v(1.8mm)
    #grid(
      columns: (1fr, 1fr),
      gutter: 2mm,
      align(center)[
        #text(font: font-sans, size: 14pt, weight: "bold", fill: c-white)[៦០–៦៥%]        #text(font: font-khmer-body, size: 6.8pt, fill: c-sand-light)[កម្រិត ៣ (ល្អ)]
      ],
      align(center)[
        #text(font: font-sans, size: 14pt, weight: "bold", fill: c-white)[៣០–៣៥%]        #text(font: font-khmer-body, size: 6.8pt, fill: c-sand-light)[កម្រិត ៤ (ល្អឥតខ្ចោះ)]
      ],
    )
    #v(1.8mm)
    #set par(leading: 5.2pt)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-white.transparentize(15%))[
      • ចន្លោះពីប្រហែល ៥ ដល់ ១០ ភាគរយបានវាយតម្លៃនៅកម្រិត ២      • បង្ហាញថាអ្នកចូលរួមភាគច្រើនបានសង្កេត និងយល់ដឹងពីលំហាត់បានយ៉ាងល្អ ទោះបីជាបទពិសោធន៍លើកដំបូង
    ]
  ],
  rect(
    width: 100%,
    fill: c-paper,
    stroke: 0.5pt + c-sand.transparentize(30%),
    radius: 3pt,
    inset: (x: 4mm, y: 4mm),
  )[
    #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-teal)[ការពេញចិត្តជារួមថ្ងៃទី ២ & ការឆ្លុះបញ្ចាំង]
    #v(1.5mm)
    #set par(leading: 5.6pt, justify: true)
    #text(font: font-khmer-body, size: 7.5pt, fill: c-charcoal)[
      ការពេញចិត្តជារួមចំពោះថ្ងៃទី ២ បានប្រមូលផ្តុំម្តងទៀតនៅកម្រិត ៣ និង ៤ ដែលគ្របដណ្តប់ចន្លោះពីប្រហែល ២៦ ដល់ ៦៨ ភាគរយនៃចម្លើយ (ផ្អែកទៅតាមសំណួរជាក់លាក់នីមួយៗ) ដោយមានត្រឹមតែប្រហែល ៥ ភាគរយប៉ុណ្ណោះដែលផ្តល់ពិន្ទុលើទិដ្ឋភាពណាមួយនៅកម្រិត ២។      លទ្ធផលទទួលបានរួមមាន ផ្នត់គំនិតនវានុវត្តន៍ និងការគិតជាយុទ្ធសាស្ត្រកាន់តែរឹងមាំ ព្រមទាំងការកសាងទំនុកចិត្តក្នុងការអនុវត្តជាក់ស្តែងក្នុងអាជីវកម្មផ្ទាល់ខ្លួន។
    ]
  ],
)

#pagebreak()

// ============================================================
// ២.៥ ដំណាក់កាលទី ៥៖ សកម្មភាពផលិតវីដេអូឯកសារ (DOCUMENTARY VIDEO PRODUCTION)
// PAGE 1: LIGHT INTERLOCKING EDITORIAL (Option 1)
// ============================================================

#block(width: 100%)[
  // Top Row: Title Left + Tall Photo Right
  #grid(
    columns: (1fr, 56mm),
    gutter: 4mm,
    align: bottom,
    [
      #text(font: font-khmer-body, size: 7.8pt, weight: "bold", fill: c-sand-dark, tracking: 1.5pt)[
        ដំណាក់កាលទី ៥ • សកម្មភាពផលិតវីដេអូឯកសារ
      ]      #v(1mm)
      #text(font: font-khmer-body, size: 32pt, weight: "black", fill: c-teal)[
        INNOLAB
      ]
      #v(2mm)
    ],
    [
      #block(
        width: 100%,
        height: 60mm,
        radius: 4pt,
        clip: true,
        stroke: 0.5pt + c-line,
      )[
        #image("../assets/photos/07.jpg", width: 100%, height: 100%, fit: "cover")
      ]
    ]
  )

  #v(3.5mm)

  // Middle Hero Photo (Wide Camera Viewfinder)
  #block(
    width: 100%,
    height: 74mm,
    radius: 4pt,
    clip: true,
    stroke: 0.5pt + c-line,
  )[
    #image("../assets/training/training4/DSCF0230.jpg", width: 100%, height: 100%, fit: "cover")
  ]

  #v(3.5mm)

  // Lower Section: Tall Photo Left + Content & Title Right
  #grid(
    columns: (56mm, 1fr),
    gutter: 4mm,
    align: top,
    [
      #block(
        width: 100%,
        height: 70mm,
        radius: 4pt,
        clip: true,
        stroke: 0.5pt + c-line,
      )[
        #image("../assets/photos/10.jpg", width: 100%, height: 100%, fit: "cover")
      ]
    ],
    [
      // Middle Right Photo
      #block(
        width: 100%,
        height: 36mm,
        radius: 4pt,
        clip: true,
        stroke: 0.5pt + c-line,
      )[
        #image("../assets/training/training4/DSCF0436.jpg", width: 100%, height: 100%, fit: "cover")
      ]
      
      #v(3mm)
      
      // Giant Title Right
      #text(font: font-khmer-body, size: 26pt, weight: "black", fill: c-teal)[
        DOCUMENTARY
      ]      #v(0.5mm)
      #text(font: font-khmer-body, size: 7.6pt, weight: "bold", fill: c-sand-dark)[
        BEHIND THE SCENES: CAPTURING SME STORIES ON FIELD
      ]
    ]
  )
]

#pagebreak()

// ============================================================
// PAGE 2: DARK POSTER GALLERY (Option 2)
// ============================================================

#page(
  paper: "a4",
  margin: (top: 18mm, bottom: 16mm, left: 18mm, right: 18mm),
  header: none,
  footer: context {
    block(width: 100%)[
      #grid(
        columns: (1fr, auto),
        align(left)[
          #text(font: fonts.display, size: 8pt, weight: 600, fill: colors.sand)[INNOLAB KAMPONG THOM]
        ],
        align(right)[
          #text(font: font-khmer-display, size: 9.5pt, weight: 700, fill: colors.white)[
            #to-khmer-num(counter(page).get().first())
          ]
        ],
      )
    ]
  },
  fill: c-teal,
)[
  // Top Mosaic Photos Grid
  #grid(
    columns: (44mm, 1fr, 50mm),
    gutter: 3.5mm,
    
    // Left column: 2 photos
    [
      #block(width: 100%, height: 44mm, radius: 3pt, clip: true)[
        #image("../assets/training/training4/DSC_8562.jpg", width: 100%, height: 100%, fit: "cover")
      ]
      #v(3.5mm)
      #block(width: 100%, height: 46mm, radius: 3pt, clip: true)[
        #image("../assets/photos/13.jpg", width: 100%, height: 100%, fit: "cover")
      ]
    ],

    // Center column: 1 tall/hero photo + 1 wide photo
    [
      #block(width: 100%, height: 52mm, radius: 3pt, clip: true)[
        #image("../assets/photos/14.jpg", width: 100%, height: 100%, fit: "cover")
      ]
      #v(3.5mm)
      #block(width: 100%, height: 38mm, radius: 3pt, clip: true)[
        #image("../assets/photos/DSC_8464.jpg", width: 100%, height: 100%, fit: "cover")
      ]
    ],

    // Right column: meta details on top + 1 photo
    [
      #block(
        width: 100%,
        height: 38mm,
        stroke: (left: 1.5pt + c-sand),
        inset: (left: 3.5mm, y: 1.5mm),
      )[
        #text(font: font-khmer-body, size: 6.8pt, weight: "bold", fill: c-sand-light, tracking: 1pt)[
          ដំណាក់កាលទី ៥
        ]
        #v(1mm)
        #text(font: font-khmer-body, size: 8pt, weight: "bold", fill: c-white)[
          សកម្មភាពផលិត \ វីដេអូឯកសារ
        ]
        #v(1mm)
        #text(font: font-khmer-body, size: 6.2pt, fill: c-white.transparentize(35%))[
          ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ \ ខេត្តកំពង់ធំ
        ]
      ]
      #v(3.5mm)
      #block(width: 100%, height: 52mm, radius: 3pt, clip: true)[
        #image("../assets/photos/08.jpg", width: 100%, height: 100%, fit: "cover")
      ]
    ]
  )

  #v(3.5mm)

  // Middle Horizontal Photo Band (Split 2 photos)
  #grid(
    columns: (1fr, 1fr),
    gutter: 3.5mm,
    block(width: 100%, height: 50mm, radius: 3pt, clip: true)[
      #image("../assets/photos/03.jpg", width: 100%, height: 100%, fit: "cover")
    ],
    block(width: 100%, height: 50mm, radius: 3pt, clip: true)[
      #image("../assets/photos/15.jpg", width: 100%, height: 100%, fit: "cover")
    ]
  )

  #v(1fr)

  // Huge Concert / Gallery Headline at Bottom
  #grid(
    columns: (1fr, auto),
    gutter: 4mm,
    align: bottom,
    [
      #text(font: fonts.display, size: 32pt, weight: "black", fill: c-sand-light)[
        DOCUMENTARY
      ]
      #v(-2mm)
      #text(font: fonts.display, size: 22pt, weight: "bold", fill: c-white)[
        PRODUCTION
      ]
      #v(2mm)
      #set par(leading: 5.5pt, justify: false)
      #text(font: font-khmer-body, size: 8.8pt, fill: c-white.transparentize(30%))[
        សកម្មភាពផលិតវីដេអូឯកសារស្តីពីសហគ្រាសធុនតូច និងមធ្យមទាំង ២០ ក្នុងខេត្តកំពង់ធំ
      ]
    ],
    [
      #align(right)[
        #text(font: fonts.display, size: 7.5pt, weight: "bold", fill: c-sand-light)[
          INNOLAB SEASON 1
        ]
        #v(1mm)
        #text(font: fonts.display, size: 7pt, fill: c-white.transparentize(40%))[
          ASIP • SDF • KE \ KAMPONG THOM
        ]
      ]
    ]
  )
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
    #line(length: 100%, stroke: 1.5pt + c-sand)
    #v(1.5mm)
    #text(font: font-khmer-display, size: 8pt, weight: "bold", fill: c-sand-dark)[១. ដំណាក់កាលសិក្សា]    #v(0.5mm)
    #text(font: font-sans, size: 6.2pt, fill: c-muted)[Learning Stage]
    #v(1.5mm)
    #set par(leading: 5.2pt, justify: true)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
      SMEs បានរចនា និងដំណើរការការពិសោធន៍ផ្ទាល់ខ្លួន ដោយមានការណែនាំ និងគាំទ្រជាបន្តបន្ទាប់ដើម្បីកែសម្រួលវិធីសាស្ត្រ និងដោះស្រាយបញ្ហា។
    ]
  ],

  // Phase 2
  [
    #line(length: 100%, stroke: 1.5pt + c-teal)
    #v(1.5mm)
    #text(font: font-khmer-display, size: 8pt, weight: "bold", fill: c-teal)[២. ការស្រាវជ្រាវទីផ្សារ]    #v(0.5mm)
    #text(font: font-sans, size: 6.2pt, fill: c-muted)[Market Research]
    #v(1.5mm)
    #set par(leading: 5.2pt, justify: true)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
      ប្រមូលទិន្នន័យអតិថិជនគោលដៅ អភិវឌ្ឍ Buyer Persona និងបង្កើតព្រមទាំងផ្ទៀងផ្ទាត់គំរូសាកល្បងដំបូង (Prototype) ជាមួយអ្នកប្រើប្រាស់ពិត។
    ]
  ],

  // Phase 3
  [
    #line(length: 100%, stroke: 1.5pt + c-sand)
    #v(1.5mm)
    #text(font: font-khmer-display, size: 8pt, weight: "bold", fill: c-sand-dark)[៣. ត្រៀមធ្វើបទបង្ហាញ]    #v(0.5mm)
    #text(font: font-sans, size: 6.2pt, fill: c-muted)[Pitching Prep]
    #v(1.5mm)
    #set par(leading: 5.2pt, justify: true)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
      រៀបចំស្លាយបទបង្ហាញដែលមានរចនាសម្ព័ន្ធទាក់ទាញ ការហាត់សម (Mock Pitching) យកមតិ Mentors និងបង្កើនទំនុកចិត្តលើឆាក។
    ]
  ],
)

#v(4mm)

// Photo: Mentorship in action
#block(
  width: 100%,
  height: 64mm,
  radius: 4pt,
  clip: true,
  stroke: 0.5pt + c-line,
)[
  #image("../assets/photos/16.jpg", width: 100%, height: 100%, fit: "cover")
]
#v(1.2mm)
#align(center)[
  #text(font: font-khmer-body, size: 6.6pt, fill: c-muted)[
    រូបភាព៖ សកម្មភាពផ្តល់ការប្រឹក្សាផ្ទាល់ One-on-One Mentorship និងការអភិវឌ្ឍផលិតផលគំរូនវានុវត្តន៍ (Prototypes)
  ]
]

#v(4mm)

// Challenges & Outcomes 2-Column Grid — 100% BOX-FREE (Clean Editorial Columns)
#grid(
  columns: (1fr, 1.1fr),
  gutter: 7mm,
  
  // Left: Challenges
  [
    #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-sand-dark)[បញ្ហាប្រឈមក្នុងដំណើរការអនុវត្ត]
    #v(1mm)
    #line(length: 100%, stroke: 0.6pt + c-sand.transparentize(50%))
    #v(2mm)
    #set par(leading: 5.4pt, justify: true)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
      ក្នុងអំឡុងពេលអនុវត្តកម្មវិធីនេះ សហគ្រាសធុនតូច និងមធ្យម (SMEs) បានប្រឈមមុខនឹងការលំបាកមួយចំនួន ដូចជាការខ្វះខាតសមត្ថភាពក្នុងការប្រមូល និងវិភាគទិន្នន័យអតិថិជនឱ្យបានស៊ីជម្រៅ ព្រមទាំងភាពស្មុគស្មាញក្នុងការបំប្លែងគំនិតច្នៃប្រឌិតឱ្យទៅជាគំរូសាកល្បងជាក់ស្តែង (Prototype)។ លើសពីនេះ ពួកគាត់ក៏ជួបការលំបាកក្នុងការរក្សាតុល្យភាពរវាងការចូលរួមក្នុងកម្មវិធី និងការគ្រប់គ្រងប្រតិបត្តិការអាជីវកម្មប្រចាំថ្ងៃ ខណៈដែលល្បឿននៃការរៀនសូត្រមានភាពខុសៗគ្នា។ មិនតែប៉ុណ្ណោះ ការឡើងបង្ហាញគំនិតអាជីវកម្ម (Pitching) ក៏ជាឧបសគ្គមួយក្នុងដំណាក់កាលដំបូងផងដែរ ដោយសារកង្វះខាតទំនុកចិត្ត និងរចនាសម្ព័ន្ធ។
    ]
  ],

  // Right: Outcomes
  [
    #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-teal)[លទ្ធផលជាវិជ្ជមាន និងការផ្លាស់ប្តូរ]
    #v(1mm)
    #line(length: 100%, stroke: 0.6pt + c-teal.transparentize(50%))
    #v(2mm)
    #set par(leading: 5.4pt, justify: true)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
      ទោះបីជាយ៉ាងណាក៏ដោយ ជារួមវគ្គបណ្តុះបណ្តាលនេះបានផ្តល់នូវលទ្ធផលជាវិជ្ជមានជាច្រើន ដោយបានជួយពង្រឹងការយល់ដឹងរបស់អ្នកចូលរួមយ៉ាងស៊ីជម្រៅអំពីដំណើរការនវានុវត្តន៍ និងកែលម្អសមត្ថភាពក្នុងការធ្វើការស្រាវជ្រាវទីផ្សារព្រមទាំងការអនុវត្តការយល់ដឹងពីអតិថិជន។ កម្មវិធីនេះក៏បានជួយពង្រឹងគំរូអាជីវកម្ម និងគំរូសាកល្បងរបស់ពួកគេឱ្យកាន់តែមានភាពច្បាស់លាស់ ព្រមទាំងបានបង្កើនទំនុកចិត្ត និងជំនាញក្នុងការធ្វើបទបង្ហាញគំនិតអាជីវកម្មប្រកបដោយភាពទាក់ទាញ និងផ្តល់បទពិសោធន៍ការងារដ៏មានតម្លៃតាមរយៈការដោះស្រាយបញ្ហាជាក់ស្តែង។
    ]
  ],
)

#pagebreak()

// ==============================================================================
// PAGE 32: SECTION 2.7 - FINAL PITCH DAY INCEPTION & DIGNITARIES
// ==============================================================================
#activity-banner("២.៧", "ដំណាក់កាលទី ៧៖ ថ្ងៃប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ (Final Pitch Day)")
#v(1.8mm)

// Event Meta Grid (Date, Venue, Participants, Milestone)
#grid(
  columns: (1fr, 1fr, 1fr, 1.2fr),
  gutter: 2.5mm,
  rect(width: 100%, fill: c-white, stroke: 0.6pt + c-line, radius: 3pt, inset: (x: 2.5mm, y: 2mm))[
    #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-sand-dark)[កាលបរិច្ឆេទ]    #v(0.3mm)
    #text(font: font-khmer-body, size: 7.6pt, weight: "bold", fill: c-teal)[២១ មីនា ២០២៦]
  ],
  rect(width: 100%, fill: c-white, stroke: 0.6pt + c-line, radius: 3pt, inset: (x: 2.5mm, y: 2.5mm))[
    #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-sand-dark)[ពេលវេលា]    #v(0.3mm)
    #text(font: font-khmer-body, size: 7.6pt, weight: "bold", fill: c-teal)[៨:០០ ព្រឹក - ៥:០០ រសៀល]
  ],
  rect(width: 100%, fill: c-white, stroke: 0.6pt + c-line, radius: 3pt, inset: (x: 2.5mm, y: 2.5mm))[
    #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-sand-dark)[អ្នកចូលរួមសរុប]    #v(0.3mm)
    #text(font: font-khmer-body, size: 7.6pt, weight: "bold", fill: c-sand-dark)[១៦៣ នាក់]
  ],
  rect(width: 100%, fill: c-teal, radius: 3pt, inset: (x: 2.5mm, y: 2.5mm))[
    #text(font: font-khmer-display, size: 7.2pt, weight: "bold", fill: c-sand)[ទីតាំងប្រារព្ធពិធី]    #v(0.3mm)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-white)[វិទ្យាស្ថានពហុបច្ចេកទេសកំពង់ធំ]
  ],
)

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

// Special Awards & Certificates (2 Columns)
#grid(
  columns: (1fr, 1fr),
  gutter: 3mm,
  rect(
    width: 100%,
    fill: c-paper,
    stroke: 0.5pt + c-sand.transparentize(30%),
    radius: 3pt,
    inset: (x: 3.5mm, y: 2.8mm),
  )[
    #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-sand-dark)[ពានរង្វាន់ពិសេស (Special Awards)]    #v(0.8mm)
    #set par(leading: 5pt)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-charcoal)[
      • *លោក អាន លីហ៊ាន់* — ឈ្នះរង្វាន់ «សហគ្រិនសកម្ម»      • *លោក ឡូន ឆួង* — ឈ្នះរង្វាន់ «សហគ្រិនមានប្រជាប្រិយភាព»
    ]
  ],
  rect(
    width: 100%,
    fill: c-teal,
    radius: 3pt,
    inset: (x: 3.5mm, y: 2.8mm),
  )[
    #text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: c-sand)[ការទទួលស្គាល់ និងវិញ្ញាបនបត្រ]    #v(0.8mm)
    #set par(leading: 5pt)
    #text(font: font-khmer-body, size: 7.2pt, fill: c-white.transparentize(10%))[
      • បេក្ខជនចុងក្រោយទាំង ២០ រូប ទទួលបានវិញ្ញាបនបត្របញ្ជាក់ការចូលរួម និងកាដូវត្ថុអនុស្សាវរីយ៍ផ្លូវការ។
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
