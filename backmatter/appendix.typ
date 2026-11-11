#import "../styles.typ": *
#import "../components/catalogue.typ": *

// ==============================================================================
// ឧបសម្ព័ន្ធ៖ សូចនាករគន្លឹះ និងកំណត់ត្រារដ្ឋបាល
// EXACT 2-PAGE SPREAD (PAGES 70–71)
// ==============================================================================

#metadata("appendix") <appendix-start>

#page(
  paper: "a4",
  margin: (top: 22mm, bottom: 20mm, left: 22mm, right: 22mm),
  fill: c-paper,
  header: none,
  footer: none,
)[
  // Header
  #grid(
    columns: (1fr, 1fr),
    align: (left, right),
    text(font: font-khmer-display, size: 8pt, weight: "bold", fill: c-teal)[ឧបសម្ព័ន្ធ៖ សូចនាករគន្លឹះ និងកំណត់ត្រារដ្ឋបាល],
    text(font: font-sans, size: 7.5pt, fill: c-muted)[ឧបសម្ព័ន្ធ · សូចនាករគន្លឹះវាស់វែងផលសម្រេច],
  )
  #v(2mm)
  #line(length: 100%, stroke: 0.8pt + c-sand)
  #v(4mm)

  #text(font: font-khmer-display, size: 16pt, weight: "bold", fill: c-teal)[ឧបសម្ព័ន្ធ៖ សូចនាករគន្លឹះ និងកំណត់ត្រារដ្ឋបាល]
  #v(1.5mm)
  #set par(leading: 6pt, justify: true)
  #text(font: font-khmer-body, size: 8.5pt, fill: c-charcoal)[
    ផ្នែកនេះសង្ខេបនូវរាល់សូចនាករគន្លឹះវាស់វែងផលសម្រេច (KPIs) នៃគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ រដូវកាលទី១ ដែលសម្រេចបានលទ្ធផល ១០០% ស្របតាមផែនការប្រតិបត្តិការដែលបានកំណត់ទុក។
  ]

  #v(4mm)

  #let kpi-box(kpi-id, title, result, rate) = block(
    width: 100%,
    stroke: 0.6pt + c-teal.transparentize(70%),
    radius: 4pt,
    fill: c-white,
    inset: (x: 4.5mm, y: 3.5mm),
  )[
    #grid(
      columns: (22mm, 1fr, auto),
      gutter: 3.5mm,
      align: horizon,
      [
        #rect(fill: c-teal, radius: 2.5pt, inset: (x: 2.5mm, y: 1.5mm))[
          #text(font: font-sans, size: 8.5pt, weight: "bold", fill: c-sand)[#kpi-id]
        ]
      ],
      [
        #text(font: font-khmer-display, size: 8.8pt, weight: "bold", fill: c-teal)[#title]        #v(0.5mm)
        #text(font: font-khmer-body, size: 8pt, fill: c-charcoal)[#result]
      ],
      [
        #rect(fill: c-sand-light, radius: 2.5pt, inset: (x: 3mm, y: 1.5mm))[
          #text(font: font-khmer-display, size: 8pt, weight: "bold", fill: c-teal)[#rate]
        ]
      ]
    )
  ]

  #stack(
    spacing: 3mm,
    kpi-box("KPI 1", "ចំនួនសហគ្រាសធុនតូច និងមធ្យមដែលទទួលបានការជ្រើសរើសនិងបណ្តុះបណ្តាល", [KPI 1: ចំនួនសហគ្រាសធុនតូច និងមធ្យមដែលទទួលបានការជ្រើសរើសនិងបណ្តុះបណ្តាល = ២០ សហគ្រាស (សម្រេចបាន ១០០% នៃផែនការ)។], "១០០%"),
    kpi-box("KPI 2", "ចំនួនវគ្គបណ្តុះបណ្តាលសមត្ថភាពស្នូល", [KPI 2: ចំនួនវគ្គបណ្តុះបណ្តាលសមត្ថភាពស្នូល = ៣ វគ្គធំៗ (Design Thinking, Customer Journey, Project Management) (សម្រេចបាន ១០០%)។], "១០០%"),
    kpi-box("KPI 3", "ដំណើរទស្សនកិច្ចសិក្សា InnoTour ក្រៅតំបន់", [KPI 3: ដំណើរទស្សនកិច្ចសិក្សា InnoTour ក្រៅតំបន់ = ១ លើក (រយៈពេល ២ ថ្ងៃ នៅខេត្តសៀមរាប) (សម្រេចបាន ១០០%)។], "១០០%"),
    kpi-box("KPI 4", "ការអភិវឌ្ឍផលិតផល/នវានុវត្តន៍ជាក់ស្តែង", [KPI 4: ការអភិវឌ្ឍផលិតផល/នវានុវត្តន៍ជាក់ស្តែង = ១០០% នៃសហគ្រាសដែលបានចូលរួម (សម្រេចបាន ១០០%)។], "១០០%"),
    kpi-box("KPI 5", "ទិវាប្រកួតប្រជែងឡើងពេជ្រចុងក្រោយ និងពិធីប្រគល់រង្វាន់", [KPI 5: ទិវាប្រកួតប្រជែងឡើងពេជ្រចុងក្រោយ និងពិធីប្រគល់រង្វាន់ = ១ លើក (អ្នកចូលរួម ១៦៣ នាក់) (សម្រេចបាន ១០០%)។], "១០០%"),
  )

  #v(4mm)

  #block(
    width: 100%,
    stroke: 0.6pt + c-line,
    radius: 4pt,
    fill: c-paper,
    inset: (x: 4.5mm, y: 3.5mm),
  )[
    #text(font: font-khmer-display, size: 9pt, weight: "bold", fill: c-teal)[កំណត់ត្រាបរិមាណទិន្នន័យរួមនៃគម្រោង]    #v(1mm)
    #grid(
      columns: (1fr, 1fr, 1fr, 1fr),
      gutter: 2.5mm,
      align: center,
      [
        #text(font: font-khmer-display, size: 13pt, weight: "bold", fill: c-teal)[១១១]        #text(font: font-khmer-body, size: 7pt, fill: c-muted)[ពាក្យស្នើសុំសរុប]
      ],
      [
        #text(font: font-khmer-display, size: 13pt, weight: "bold", fill: c-sand-dark)[២០]        #text(font: font-khmer-body, size: 7pt, fill: c-muted)[សហគ្រាសបណ្តុះបណ្តាល]
      ],
      [
        #text(font: font-khmer-display, size: 13pt, weight: "bold", fill: c-teal)[៤៨ លាន]        #text(font: font-khmer-body, size: 7pt, fill: c-muted)[ប្រាក់រង្វាន់ពូជ (រៀល)]
      ],
      [
        #text(font: font-khmer-display, size: 13pt, weight: "bold", fill: c-sand-dark)[១៦៣]        #text(font: font-khmer-body, size: 7pt, fill: c-muted)[អ្នកចូលរួម Pitch Day]
      ],
    )
  ]

  #place(top + left, dx: 0mm, dy: 246mm)[
    #line(length: 100%, stroke: 0.5pt + c-line)
  ]
  #place(top + left, dx: 0mm, dy: 250mm)[
    #catalogue-folio(
      "៧០",
      header-right: "INNOLAB KAMPONG THOM · APPENDIX (PART 1)",
      side: "left",
      width: 100%,
    )
  ]
]

#pagebreak()

#page(
  paper: "a4",
  margin: (top: 22mm, bottom: 20mm, left: 22mm, right: 22mm),
  fill: c-paper,
  header: none,
  footer: none,
)[
  // Header
  #grid(
    columns: (1fr, 1fr),
    align: (left, right),
    text(font: font-khmer-display, size: 8pt, weight: "bold", fill: c-teal)[កំណត់ត្រារដ្ឋបាល និងស្ថាប័នពាក់ព័ន្ធ],
    text(font: font-sans, size: 7.5pt, fill: c-muted)[កំណត់ត្រារដ្ឋបាល និងស្ថាប័នដៃគូ],
  )
  #v(2mm)
  #line(length: 100%, stroke: 0.8pt + c-sand)
  #v(5mm)

  #text(font: font-khmer-display, size: 13pt, weight: "bold", fill: c-teal)[កំណត់ត្រារដ្ឋបាល និងស្ថាប័នដៃគូគាំទ្រ]  #v(1.5mm)
  #set par(leading: 6pt, justify: true)
  #text(font: font-khmer-body, size: 8.5pt, fill: c-charcoal)[
    គម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ ត្រូវបានដំណើរការក្រោមការសហការគាំទ្រ និងការចូលរួមយ៉ាងសកម្មពីស្ថាប័នជាតិ ថ្នាក់ក្រោមជាតិ និងដៃគូអភិវឌ្ឍន៍សំខាន់ៗ៖
  ]

  #v(3mm)

  #let partner-row(role, name, desc) = block(
    width: 100%,
    stroke: 0.5pt + c-line,
    radius: 3.5pt,
    fill: c-white,
    inset: (x: 4mm, y: 3mm),
  )[
    #grid(
      columns: (42mm, 1fr),
      gutter: 3.5mm,
      align: top,
      [
        #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: c-teal)[#role]        #v(0.3mm)
        #text(font: font-sans, size: 7pt, fill: c-muted)[#name]
      ],
      [
        #set par(leading: 5.2pt, justify: true)
        #text(font: font-khmer-body, size: 8pt, fill: c-charcoal)[#desc]
      ]
    )
  ]

  #stack(
    spacing: 2.8mm,
    partner-row("ប្រតិបត្តិករគម្រោង", "ASIP", [ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (Angkor Social Innovation Park) — ដឹកនាំការរៀបចំ ការបណ្តុះបណ្តាល ការប្រឹក្សា និងការគ្រប់គ្រងគម្រោងទាំងមូល។]),
    partner-row("ដៃគូហិរញ្ញវត្ថុ & ជំនាញ", "SDF", [មូលនិធិអភិវឌ្ឍន៍ជំនាញ (Skills Development Fund) — ផ្តល់ការគាំទ្រថវិកា និងធនធានបណ្តុះបណ្តាលជំនាញសតវត្សរ៍ទី២១។]),
    partner-row("ដៃគូប្រព័ន្ធអេកូឡូស៊ី", "Khmer Enterprise", [សហគ្រិនខ្មែរ (KE) — គាំទ្រការកសាងសមត្ថភាពសហគ្រិនភាព និងការតភ្ជាប់បណ្តាញទីផ្សារថ្នាក់ជាតិ។]),
    partner-row("អាជ្ញាធរដែនដី", "រដ្ឋបាលខេត្តកំពង់ធំ", [រដ្ឋបាលខេត្តកំពង់ធំ ដឹកនាំដោយ ឯកឧត្តម នួន ផារ័ត្ន — សម្របសម្រួល និងគាំទ្រយ៉ាងពេញទំហឹងនៅថ្នាក់មូលដ្ឋាន។]),
    partner-row("គ្រឹះស្ថានអប់រំមូលដ្ឋាន", "TVET Kampong Thom", [វិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ — ផ្តល់ទីតាំងសិក្ខាសាលា ការបណ្តុះបណ្តាល និងកម្មវិធីប្រកួតប្រជែង។]),
  )

  #v(8mm)

  // Formal Publication Signoff
  #align(center)[
    #block(
      width: 90%,
      stroke: 0.8pt + c-sand,
      radius: 4pt,
      fill: c-paper,
      inset: (x: 6mm, y: 4mm),
    )[
      #text(font: font-khmer-display, size: 10pt, weight: "bold", fill: c-teal)[
        បញ្ចប់សៀវភៅរបាយការណ៍សមិទ្ធផលគម្រោង InnoLab Kampong Thom
      ]      #v(1mm)
      #text(font: font-khmer-body, size: 8pt, fill: c-charcoal)[
        រៀបចំ និងចងក្រងដោយក្រុមការងារ ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP) · ខែមីនា ឆ្នាំ២០២៦
      ]
    ]
  ]

  #place(top + left, dx: 0mm, dy: 246mm)[
    #line(length: 100%, stroke: 0.5pt + c-line)
  ]
  #place(top + left, dx: 0mm, dy: 250mm)[
    #catalogue-folio(
      "៧១",
      header-right: "INNOLAB KAMPONG THOM · APPENDIX (PART 2)",
      side: "right",
      width: 100%,
    )
  ]
]
