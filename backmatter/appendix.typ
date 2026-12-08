#import "../styles.typ": *
#import "../components/catalogue.typ": *

// ==============================================================================
// ឧបសម្ព័ន្ធ៖ សូចនាករគន្លឹះ និងកំណត់ត្រារដ្ឋបាល
// EXACT 2-PAGE SPREAD (PAGES 70–71) — MINIMALIST SWISS HAIRLINE SYSTEM
// ==============================================================================

#metadata("appendix") <appendix-start>

#page(
  paper: "a4",
  margin: (top: 20mm, bottom: 18mm, left: 22mm, right: 22mm),
  fill: c-paper,
  header: none,
  footer: none,
)[
  // Quiet Minimalist Running Header
  #grid(
    columns: (1fr, auto),
    align: horizon,
    text(font: font-sans, size: 6.8pt, weight: "bold", fill: c-muted, tracking: 0.16em)[APPENDIX · KEY PERFORMANCE INDICATORS],
    text(font: font-khmer-display, size: 7.5pt, fill: c-sand-dark)[ឧបសម្ព័ន្ធ · សូចនាករគន្លឹះ],
  )
  #v(2.5mm)
  #line(length: 100%, stroke: 0.45pt + c-line)
  #v(8mm)

  #text(font: font-khmer-display, size: 8pt, weight: "bold", fill: c-sand-dark)[សូចនាករគន្លឹះវាស់វែងផលសម្រេច (KPIs)]
  #v(2mm)
  #text(font: font-khmer-display, size: 20pt, weight: "bold", fill: c-teal)[ឧបសម្ព័ន្ធ៖ សូចនាករគន្លឹះ និងកំណត់ត្រារដ្ឋបាល]
  #v(4mm)
  #set par(leading: 9.5pt, justify: false)
  #text(font: font-khmer-body, size: 8.6pt, fill: c-charcoal)[
    ផ្នែកនេះសង្ខេបនូវរាល់សូចនាករគន្លឹះវាស់វែងផលសម្រេច (KPIs) នៃគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ រដូវកាលទី១ ដែលសម្រេចបានលទ្ធផល ១០០% ស្របតាមផែនការប្រតិបត្តិការដែលបានកំណត់ទុក។
  ]

  #v(7mm)

  #let kpi-row(kpi-id, title, result, rate, accent) = block(
    width: 100%,
    stroke: (top: 0.5pt + c-line),
    inset: (top: 3.5mm, bottom: 3.5mm),
  )[
    #grid(
      columns: (18mm, 1fr, 24mm),
      gutter: 4.5mm,
      align: horizon,
      text(font: font-khmer-display, size: 15pt, weight: "bold", fill: accent)[#kpi-id],
      [
        #text(font: font-khmer-display, size: 8.8pt, weight: "bold", fill: c-teal)[#title]
        #v(1.2mm)
        #set par(leading: 8.2pt, justify: false)
        #text(font: font-khmer-body, size: 7.9pt, fill: c-charcoal)[#result]
      ],
      align(right, text(font: font-khmer-display, size: 17pt, weight: "bold", fill: c-teal)[#rate]),
    )
  ]

  #kpi-row("០១", "ចំនួនសហគ្រាសធុនតូច និងមធ្យមដែលទទួលបានការជ្រើសរើសនិងបណ្តុះបណ្តាល", [KPI 1: ចំនួនសហគ្រាសធុនតូច និងមធ្យមដែលទទួលបានការជ្រើសរើសនិងបណ្តុះបណ្តាល = ២០ សហគ្រាស (សម្រេចបាន ១០០% នៃផែនការ)។], "១០០%", c-sand-dark)
  #kpi-row("០២", "ចំនួនវគ្គបណ្តុះបណ្តាលសមត្ថភាពស្នូល", [KPI 2: ចំនួនវគ្គបណ្តុះបណ្តាលសមត្ថភាពស្នូល = ៣ វគ្គធំៗ (Design Thinking, Customer Journey, Project Management) (សម្រេចបាន ១០០%)។], "១០០%", c-teal)
  #kpi-row("០៣", "ដំណើរទស្សនកិច្ចសិក្សា InnoTour ក្រៅតំបន់", [KPI 3: ដំណើរទស្សនកិច្ចសិក្សា InnoTour ក្រៅតំបន់ = ១ លើក (រយៈពេល ២ ថ្ងៃ នៅខេត្តសៀមរាប) (សម្រេចបាន ១០០%)។], "១០០%", c-sand-dark)
  #kpi-row("០៤", "ការអភិវឌ្ឍផលិតផល/នវានុវត្តន៍ជាក់ស្តែង", [KPI 4: ការអភិវឌ្ឍផលិតផល/នវានុវត្តន៍ជាក់ស្តែង = ១០០% នៃសហគ្រាសដែលបានចូលរួម (សម្រេចបាន ១០០%)។], "១០០%", c-teal)
  #kpi-row("០៥", "ទិវាប្រកួតប្រជែងឡើងពេជ្រចុងក្រោយ និងពិធីប្រគល់រង្វាន់", [KPI 5: ទិវាប្រកួតប្រជែងឡើងពេជ្រចុងក្រោយ និងពិធីប្រគល់រង្វាន់ = ១ លើក (អ្នកចូលរួម ១៦៣ នាក់) (សម្រេចបាន ១០០%)។], "១០០%", c-sand-dark)

  #v(7mm)

  // Monumental Bottom Metric Strip (Zero Boxes!)
  #grid(
    columns: (1fr, 1fr, 1fr, 1fr),
    gutter: 6mm,
    block(stroke: (top: 1.5pt + c-teal), inset: (top: 2.5mm))[
      #text(font: font-khmer-display, size: 22pt, weight: "bold", fill: c-teal)[១១១]\
      #v(1mm)
      #text(font: font-khmer-body, size: 7pt, fill: c-muted)[ពាក្យស្នើសុំសរុប]
    ],
    block(stroke: (top: 1.5pt + c-sand-dark), inset: (top: 2.5mm))[
      #text(font: font-khmer-display, size: 22pt, weight: "bold", fill: c-sand-dark)[២០]\
      #v(1mm)
      #text(font: font-khmer-body, size: 7pt, fill: c-muted)[សហគ្រាសបណ្តុះបណ្តាល]
    ],
    block(stroke: (top: 1.5pt + c-teal), inset: (top: 2.5mm))[
      #text(font: font-khmer-display, size: 22pt, weight: "bold", fill: c-teal)[៤៨ លាន]\
      #v(1mm)
      #text(font: font-khmer-body, size: 7pt, fill: c-muted)[ប្រាក់រង្វាន់ពូជ (រៀល)]
    ],
    block(stroke: (top: 1.5pt + c-sand-dark), inset: (top: 2.5mm))[
      #text(font: font-khmer-display, size: 22pt, weight: "bold", fill: c-sand-dark)[១៦៣]\
      #v(1mm)
      #text(font: font-khmer-body, size: 7pt, fill: c-muted)[អ្នកចូលរួម Pitch Day]
    ],
  )

  #v(1fr)
  #line(length: 100%, stroke: 0.35pt + c-line)
  #v(2.2mm)
  #grid(
    columns: (auto, 1fr),
    gutter: 4mm,
    text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-teal)[៧០],
    text(font: font-sans, size: 7pt, fill: c-muted, tracking: 0.08em)[INNOLAB KAMPONG THOM · APPENDIX (PART 1)],
  )
]

#page(
  paper: "a4",
  margin: (top: 20mm, bottom: 18mm, left: 22mm, right: 22mm),
  fill: c-white,
  header: none,
  footer: none,
)[
  // Quiet Minimalist Running Header
  #grid(
    columns: (1fr, auto),
    align: horizon,
    text(font: font-sans, size: 6.8pt, weight: "bold", fill: c-muted, tracking: 0.16em)[ADMINISTRATIVE RECORD · INSTITUTIONAL PARTNERS],
    text(font: font-khmer-display, size: 7.5pt, fill: c-sand-dark)[កំណត់ត្រារដ្ឋបាល],
  )
  #v(2.5mm)
  #line(length: 100%, stroke: 0.45pt + c-line)
  #v(8mm)

  #text(font: font-khmer-display, size: 8pt, weight: "bold", fill: c-sand-dark)[ដៃគូយុទ្ធសាស្ត្រ និងអភិបាលកិច្ចគម្រោង]
  #v(2mm)
  #text(font: font-khmer-display, size: 20pt, weight: "bold", fill: c-teal)[កំណត់ត្រារដ្ឋបាល និងស្ថាប័នដៃគូគាំទ្រ]
  #v(4mm)
  #set par(leading: 9.5pt, justify: false)
  #text(font: font-khmer-body, size: 8.6pt, fill: c-charcoal)[
    គម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ ត្រូវបានដំណើរការក្រោមការសហការគាំទ្រ និងការចូលរួមយ៉ាងសកម្មពីស្ថាប័នជាតិ ថ្នាក់ក្រោមជាតិ និងដៃគូអភិវឌ្ឍន៍សំខាន់ៗ៖
  ]

  #v(8mm)

  #let partner-row(num, role, name, desc, accent) = block(
    width: 100%,
    stroke: (top: 0.5pt + c-line),
    inset: (top: 4.5mm, bottom: 4.5mm),
  )[
    #grid(
      columns: (14mm, 44mm, 1fr),
      gutter: 4.5mm,
      align: top,
      text(font: font-khmer-display, size: 15pt, weight: "bold", fill: accent)[#num],
      [
        #text(font: font-khmer-display, size: 8.8pt, weight: "bold", fill: c-teal)[#role]\
        #v(1mm)
        #text(font: font-sans, size: 7.2pt, weight: "bold", fill: c-sand-dark)[#name]
      ],
      [
        #set par(leading: 9.2pt, justify: false)
        #text(font: font-khmer-body, size: 8.2pt, fill: c-charcoal)[#desc]
      ],
    )
  ]

  #partner-row("០១", "ប្រតិបត្តិករគម្រោង", "ASIP", [ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (Angkor Social Innovation Park) — ដឹកនាំការរៀបចំ ការបណ្តុះបណ្តាល ការប្រឹក្សា និងការគ្រប់គ្រងគម្រោងទាំងមូល។], c-sand-dark)
  #partner-row("០២", "ដៃគូហិរញ្ញវត្ថុ & ជំនាញ", "SDF", [មូលនិធិអភិវឌ្ឍន៍ជំនាញ (Skills Development Fund) — ផ្តល់ការគាំទ្រថវិកា និងធនធានបណ្តុះបណ្តាលជំនាញសតវត្សរ៍ទី២១។], c-teal)
  #partner-row("០៣", "ដៃគូប្រព័ន្ធអេកូឡូស៊ី", "Khmer Enterprise", [សហគ្រិនខ្មែរ (KE) — គាំទ្រការកសាងសមត្ថភាពសហគ្រិនភាព និងការតភ្ជាប់បណ្តាញទីផ្សារថ្នាក់ជាតិ។], c-sand-dark)
  #partner-row("០៤", "អាជ្ញាធរដែនដី", "រដ្ឋបាលខេត្តកំពង់ធំ", [រដ្ឋបាលខេត្តកំពង់ធំ ដឹកនាំដោយ ឯកឧត្តម នួន ផារ័ត្ន — សម្របសម្រួល និងគាំទ្រយ៉ាងពេញទំហឹងនៅថ្នាក់មូលដ្ឋាន។], c-teal)
  #partner-row("០៥", "គ្រឹះស្ថានអប់រំមូលដ្ឋាន", "TVET Kampong Thom", [វិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ — ផ្តល់ទីតាំងសិក្ខាសាលា ការបណ្តុះបណ្តាល និងកម្មវិធីប្រកួតប្រជែង។], c-sand-dark)

  #v(14mm)

  // Formal Minimalist Publication Signoff
  #align(center)[
    #block(
      width: 86%,
      stroke: (top: 1.8pt + c-sand),
      inset: (top: 5mm),
    )[
      #text(font: font-khmer-display, size: 10.5pt, weight: "bold", fill: c-teal)[
        បញ្ចប់សៀវភៅរបាយការណ៍សមិទ្ធផលគម្រោង InnoLab Kampong Thom
      ]
      #v(2.5mm)
      #text(font: font-khmer-body, size: 8.2pt, fill: c-muted)[
        រៀបចំ និងចងក្រងដោយក្រុមការងារ ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP) · ខែមីនា ឆ្នាំ២០២៦
      ]
    ]
  ]

  #v(1fr)
  #line(length: 100%, stroke: 0.35pt + c-line)
  #v(2.2mm)
  #grid(
    columns: (1fr, auto),
    gutter: 4mm,
    text(font: font-sans, size: 7pt, fill: c-muted, tracking: 0.08em)[INNOLAB KAMPONG THOM · APPENDIX (PART 2)],
    text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-teal)[៧១],
  )
]
