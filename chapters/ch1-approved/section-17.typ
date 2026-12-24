// Approved Chapter 1 review integrated on 2026-12-15.
// Source approval: scratch/ch1-section-17-curve-review/review.typ
#set page(header:none,footer:none)
#import "base.typ": *
#set text(font:"Kantumruy Pro",weight:400,lang:"km",fill:black)
#set par(justify:false,linebreaks:"optimized",leading:body-leading,spacing:11pt)
#let stage-bottom-background = place(top + left, dx: -14mm, dy: 190mm)[
  #block(width: 238mm, height: 107mm, clip: true)[
    #image("/assets/training/training4/DSCF0436.jpg", width: 238mm, height: 159mm, fit: "cover")
  ]
  #place(top + left)[
    #rect(
      width: 238mm,
      height: 54mm,
      stroke: none,
      fill: gradient.linear(
        angle: 90deg,
        (c-paper, 0%),
        (c-paper.transparentize(75%), 80%),
        (c-paper.transparentize(100%), 100%),
      ),
    )
  ]
  #place(top + left, dy: 60mm)[
    #rect(
      width: 238mm,
      height: 47mm,
      stroke: none,
      fill: gradient.linear(
        angle: 90deg,
        (c-charcoal.transparentize(100%), 0%),
        (c-teal-dark.transparentize(35%), 100%),
      ),
    )
  ]
]

#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm),
  fill: c-paper,
  foreground: spread-rule(on-photo: true),
  background: stage-bottom-background,
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "ដំណាក់កាលស្នូលទាំង ៧"),
  footer: ch-footer("left", "១.៧ ដំណាក់កាលស្នូលទាំង ៧ (០១–០២)", "២១", on-photo: true),
)[
  // Gold timeline track anchored at dy=28mm -> exits cleanly off right bleed edge at dx=182mm
  #place(top + left, dx: 0mm, dy: 28mm)[
    #line(start: (0mm, 0mm), end: (188mm, 0mm), stroke: 1.2pt + c-sand-dark)
  ]
  #place(top + left, dx: 4mm, dy: 25.5mm)[
    #circle(radius: 2.5mm, fill: c-teal)
  ]
  #place(top + left, dx: 88mm, dy: 25.5mm)[
    #circle(radius: 2.5mm, fill: c-sand-dark)
  ]

  #atlas-section-head("១.៧", [ដំណាក់កាលស្នូលទាំង ៧ នៃការអនុវត្តគម្រោង])
  #v(heading-gap)
  #set par(leading: compact-leading, justify: false)
  #body-paragraph[
    ដំណើរការអនុវត្តប្រទាក់ក្រឡាគ្នាចំនួន ៧ ដំណាក់កាល ចាប់ពីការប្រកាសទទួលពាក្យ រហូតដល់ទិវាប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ។
  ]

  #v(8mm)

  // Keep the square poster and landscape field photo at a balanced shared image height.
  #grid(
    columns: (1fr, 1fr),
    gutter: 7mm,
    align: top,
    [
      #text(size: 12pt, weight: 600, fill: c-teal)[ដំណាក់កាលទី ១ · កក្កដា–សីហា ២០២៥]
      #v(3.5mm)
      #sub-title("០១", [ការប្រកាសទទួលពាក្យចុះឈ្មោះ], size: 13pt)
      #v(heading-gap)
      #set par(leading: body-leading, justify: false)
      #body-paragraph(narrow: false)[
        យុទ្ធនាការផ្សព្វផ្សាយទូលំទូលាយទូទាំង ៨ ស្រុក-ក្រុង និងបើកទទួលពាក្យចុះឈ្មោះ ដោយទទួលបានសហគ្រិនដាក់ពាក្យសរុប #kh-em[១១១ នាក់] មកពីគ្រប់វិស័យស្នូលក្នុងខេត្តកំពង់ធំ។
      ]
    ],
    [
      #text(size: 12pt, weight: 600, fill: c-sand-dark)[ដំណាក់កាលទី ២ · កញ្ញា–តុលា ២០២៥]
      #v(3.5mm)
      // #07 Field Site Assessment Interview (ch1_ph07.jpg: 1422x948 -> 76x70mm preserves all 4 people around table!)
      #sub-title("០២", [ការចុះវាយតម្លៃ និងសម្ពោធគម្រោង], size: 13pt)
      #v(heading-gap)
      #set par(leading: body-leading, justify: false)
      #body-paragraph(narrow: false)[
        ក្រុមការងារចុះវាយតម្លៃផ្ទាល់ដល់ទីតាំងអាជីវកម្មនៅតាមស្រុក-ក្រុង និងរៀបចំពិធីសម្ពោធគម្រោងជាផ្លូវការ ដោយបានជ្រើសរើសសហគ្រាសឆ្នើមចំនួន #kh-em[២០ សហគ្រាស] ចូលរួមកម្មវិធី។
      ]
    ],
    [
      #image("/assets/chapter1/ការប្រកាសទទួលពាក្យចុះឈ្មោះ 1.7.jpg", width: 70mm)
      #v(caption-gap, weak: true)
      #set par(leading: caption-leading, justify: false)
      #text(size: caption-size, fill: c-muted)[ផ្ទាំងប្រកាសទទួលពាក្យចុះឈ្មោះចូលរួមគម្រោង InnoLab #box[កំពង់ធំ។]]
    ],
    [
      #doc-photo(
        "/assets/chapter1/ch1_ph07.jpg",
        w: 100%,
        h: 70mm,
        cap: "ក្រុមការងារចុះសម្ភាសន៍ និងវាយតម្លៃផ្ទាល់អាជីវកម្មរបស់បេក្ខជន",
      )
    ],
  )
]

// ==============================================================================
// SPREAD 11 RIGHT (PDF PAGE 31 · FOLIO ២២ · RECTO): 1.7 TIMELINE STAGES 03 & 04
// Matching dy=28mm horizontal gold track (y=53mm) meets Folio 21 seamlessly at gutter!
// ==============================================================================


#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm),
  fill: c-paper,
  foreground: spread-rule(right: true),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "ដំណាក់កាលស្នូលទាំង ៧"),
  footer: ch-footer("right", "១.៧ ដំណាក់កាលស្នូលទាំង ៧ (០៣–០៤)", "២២"),
)[
  // Continuous Horizontal Track anchored at EXACT same dy=28mm (y=53mm from page top!)
  #place(top + left, dx: -28mm, dy: 28mm)[
    #line(start: (0mm, 0mm), end: (210mm, 0mm), stroke: 1.2pt + c-sand-dark)
  ]
  #place(top + left, dx: 2mm, dy: 25.5mm)[
    #circle(radius: 2.5mm, fill: c-teal)
  ]
  #place(top + left, dx: 92mm, dy: 25.5mm)[
    #circle(radius: 2.5mm, fill: c-sand-dark)
  ]

  // Matching Masthead & bridge text cleanly above the dy=28mm timeline track
  #text(size: 19pt, weight: 650, fill: c-teal)[វគ្គបណ្តុះបណ្តាលសមត្ថភាព និងពិសោធន៍នវានុវត្តន៍]
  #v(heading-gap)
  #set par(leading: compact-leading, justify: false)
  #text(size: body-size, fill: c-charcoal)[
    ដំណាក់កាលប្រតិបត្តិការស៊ីជម្រៅក្នុងមន្ទីរពិសោធន៍ ដើម្បីផ្លាស់ប្តូរផ្នត់គំនិត និងបង្កើតគំរូផលិតផល#box[សាកល្បងថ្មី។]
  ]

  #v(8mm)

  // Symmetric 2-Column Vertical Flow matching Folio 21 (Stage 03 | Stage 04 directly below gold dots -> ZERO dead gaps!)
  #grid(
    columns: (1fr, 1fr),
    gutter: 7mm,
    align: top,
    [
      #text(size: 12pt, weight: 600, fill: c-teal)[ដំណាក់កាលទី ៣ · តុលា–វិច្ឆិកា ២០២៥]
      #v(3.5mm)
      #sub-title("០៣", [វគ្គបណ្តុះបណ្តាលសមត្ថភាពស្នូល], size: 13pt)
      #v(heading-gap)
      #set par(leading: body-leading, justify: false)
      #body-paragraph(narrow: false)[
        វគ្គបណ្តុះបណ្តាលធំៗទាំង ៣ ផ្តោតលើការផ្លាស់ប្តូរផ្នត់គំនិត Design Thinking គំរូអាជីវកម្ម ការគ្រប់គ្រងធនធានមនុស្ស ហិរញ្ញវត្ថុ និងយុទ្ធសាស្ត្រទីផ្សារទំនើបសម្រាប់ម្ចាស់សហគ្រាសទាំង ២០។
      ]
    ],
    [
      #text(size: 12pt, weight: 600, fill: c-sand-dark)[ដំណាក់កាលទី ៤ · វិច្ឆិកា–ធ្នូ ២០២៥]
      #v(3.5mm)
      #sub-title("០៤", [វគ្គពិសោធន៍នវានុវត្តន៍ និងបង្កើតគំរូ], size: 13pt)
      #v(heading-gap)
      #set par(leading: body-leading, justify: false)
      #body-paragraph(narrow: false)[
        ដំណើរការពិសោធន៍នវានុវត្តន៍ និងការកែច្នៃបង្កើតផលិតផលគំរូសាកល្បងថ្មី (Prototyping) ដោយមានការគាំទ្របច្ចេកទេស និងការបង្វឹក ១-ទល់-១ ដើម្បីត្រៀមដាក់លក់លើទីផ្សារ។
      ]
    ],
  )

  // Two full 3:2 frames step down the page, with captions in the open column beside them.
  #let step-cap(body) = [
    #line(length: 14mm, stroke: 0.9pt + c-sand-dark)
    #v(1mm)
    #set par(leading: caption-leading, justify: false)
    #text(size: caption-size, fill: c-muted, body)
  ]
  #place(top + left, dy: 93mm)[#image("/assets/training/training1/kimhak_98.jpg", width: 105mm, height: 70mm)]
  #place(top + left, dx: 110mm, dy: 93mm)[#block(width: 50mm)[#step-cap[ម្ចាស់សហគ្រាសចូលរួមសិក្សា និងពិភាក្សាក្នុងវគ្គបណ្តុះបណ្តាលសមត្ថភាពស្នូល#box[ទាំង ៣។]]]]
  #place(top + left, dx: 55mm, dy: 167mm)[#image("/assets/training/training1/kimhak_81.jpg", width: 105mm, height: 70mm)]
  #place(top + left, dy: 167mm)[#block(width: 50mm)[#step-cap[ការបង្ហាញគំរូអាជីវកម្ម និងគំនិតកែច្នៃផលិតផលថ្មីៗនៅក្នុងវគ្គពិសោធន៍នវានុវត្តន៍។]]]
]

// ==============================================================================
// SPREAD 12 LEFT (PDF PAGE 32 · FOLIO ២៣ · VERSO): 1.7 TIMELINE STAGES 05 & 06
// Smooth i-ii fade below caption + Aligned dy=13mm cross-gutter track
// ==============================================================================


#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm),
  fill: c-paper,
  foreground: spread-rule(),
  background: finale-background(),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "ដំណាក់កាលស្នូលទាំង ៧"),
  footer: ch-footer("left", "១.៧ ដំណាក់កាលស្នូលទាំង ៧ (០៥–០៦)", "២៣"),
)[
  #place(top + left, dx: -22mm, dy: 12mm)[
    #image("/assets/chapter1/approved/section-17/bridge.svg", width: 22mm, height: 17mm, fit: "stretch")
  ]
  // Continuous Horizontal Track anchored at dy=13mm (y=38mm from page top)
  #place(top + left, dx: 0mm, dy: 13mm)[
    #line(start: (0mm, 0mm), end: (188mm, 0mm), stroke: 1.2pt + c-sand-dark)
  ]
  #place(top + left, dx: 4mm, dy: 10.5mm)[
    #circle(radius: 2.5mm, fill: c-teal)
  ]
  #place(top + left, dx: 73mm, dy: 10.5mm)[
    #circle(radius: 2.5mm, fill: c-sand-dark)
  ]

  #block(height: 6.5mm)[
    #grid(
      columns: (69mm, 1fr),
      gutter: 6mm,
      text(size: 12pt, weight: 600, fill: c-teal)[ដំណាក់កាលទី ៥ · ធ្នូ ២០២៥],
      text(size: 12pt, weight: 600, fill: c-sand-dark)[ដំណាក់កាលទី ៦ · ធ្នូ ២០២៥ – មករា ២០២៦],
    )
  ]

  #v(11mm)

  #grid(
    columns: (84mm, 1fr),
    gutter: 6.5mm,
    align: top,
    [
      #doc-photo(
        "/assets/training/training4/DSM09506.jpg",
        w: 84mm,
        h: 48mm,
        cap: "សិក្ខាកាមទាំង ២០ រូប និងក្រុមការងារចូលរួមកម្មវិធីដកពិសោធន៍ និងសិក្សារៀនសូត្រជាមួយគ្នា។",
      )
    ],
    [
      #sub-title("០៥", [ដំណើរទស្សនកិច្ចសិក្សា InnoTour], size: 13pt)
      #v(heading-gap)
      #set par(leading: body-leading, justify: false)
      #body-paragraph(narrow: false)[
        ដំណើរទស្សនកិច្ចសិក្សាដកពិសោធន៍ InnoTour រយៈពេល ២ ថ្ងៃនៅខេត្តសៀមរាប ដើម្បីឱ្យសហគ្រិនបានទស្សនារោងចក្រកែច្នៃគំរូ ការវេចខ្ចប់ស្តង់ដារ និងផ្លាស់ប្តូរបទពិសោធន៍ដោយផ្ទាល់។
      ]
    ],
  )

  #v(6mm)

  #sub-title("០៦", [ការផលិតវីដេអូឯកសារ និងផ្សព្វផ្សាយឌីជីថល])
  #v(2mm)
  #set par(leading: body-leading, justify: false)
  #body-paragraph[
    ការចុះផលិតខ្សែវីដេអូឯកសារអាជីវកម្មនៅតាមមូលដ្ឋានផ្ទាល់ និងការបើកយុទ្ធនាការផ្សព្វផ្សាយលើបណ្តាញសង្គម ដើម្បីលើកកម្ពស់កិត្តិនាមម៉ាកយីហោរបស់សហគ្រាសក្នុងស្រុក។
  ]
  #v(4mm)
  #doc-photo(
    "/assets/training/training4/DSC_8562.jpg",
    w: 100%,
    h: 92mm,
    cap: "ក្រុមការងារចុះថតវីដេអូឯកសារ និងសម្ភាសន៍ម្ចាស់កសិដ្ឋានផលិតកម្មនៅទីតាំងមូលដ្ឋានផ្ទាល់។",
  )
]

// ==============================================================================
// SPREAD 12 RIGHT (PDF PAGE 33 · FOLIO ២៤ · RECTO): 1.7 TIMELINE FINALE (STAGE 07)
// Matched 19pt c-teal 07 Title + 3 Boxed KPI Indicators + Smooth i-ii Panorama Fade
// ==============================================================================

#page(
  paper: "a4",
  margin: (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm),
  fill: c-paper,
  foreground: spread-rule(right: true),
  background: finale-background(right: true),
  header: ch-header("មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១", "ព្រឹត្តិការណ៍ផ្តាច់ព្រ័ត្រ"),
  footer: ch-footer("right", "១.៧ ដំណាក់កាលទី ៧ · ទិវាប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ", "២៤"),
)[
  // Continuous Horizontal Track anchored at EXACT same dy=13mm arriving from Left Gutter
  #place(top + left, dx: -28mm, dy: 13mm)[
    #line(start: (0mm, 0mm), end: (30mm, 0mm), stroke: 1.4pt + c-sand-dark)
  ]
  #place(top + left, dx: 2mm, dy: 9.5mm)[
    #circle(radius: 3.5mm, fill: c-teal, stroke: 1.2pt + c-sand-dark)
  ]

  #block(height: 6.5mm)[
    #pad(left: 12mm)[
      #text(size: 12pt, weight: 600, fill: c-sand-dark)[ដំណាក់កាលទី ៧ · មីនា ២០២៦ · វគ្គផ្តាច់ព្រ័ត្រ]
    ]
  ]

  #v(10mm)

  // Primary Finale Title (07 and Title wording EXACT same 19pt c-teal 650!)
  #sub-title("០៧", [ទិវាប្រកួតប្រជែងឡើងពេជ្រចុងក្រោយ និងពិធីប្រគល់រង្វាន់ជ័យលាភី], size: 13.5pt)

  #v(group-gap)

  #set par(leading: body-leading, justify: false)
  #body-paragraph[
    ទិវាប្រកួតប្រជែងគំនិតនវានុវត្តន៍ចុងក្រោយបានប្រព្រឹត្តទៅដោយមានអ្នកចូលរួមចំនួន #kh-em[១៦៣ នាក់] ដើម្បីវាយតម្លៃសមិទ្ធផលជាក់ស្តែងរបស់សហគ្រាសទាំង #kh-em[២០] និងស្វែងរកឃើញម្ចាស់ជ័យលាភីកំពូលទាំង #kh-em[៣ រូប] ទទួលបានប្រាក់រង្វាន់ពូជសរុប #kh-em[៤៨,០០០,០០០ រៀល] (១៦ លានរៀលក្នុងមួយសហគ្រាស) ព្រមទាំងពានរង្វាន់ពិសេសចំនួន #kh-em[២] ទៀត សម្រាប់គាំទ្រការអភិវឌ្ឍផលិតផល និងពង្រីកទីផ្សារប្រកបដោយនិរន្តរភាព។
  ]

  #v(7mm)

  // 3 Equal-Height Delicate 0.4pt Soft-Black Stroke-Only Finale Metric Boxes (matches Folio 03)
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 4.5mm,
    [
      #block(width: 100%, height: 23mm, fill: c-paper.transparentize(4%), stroke: kpi-stroke, radius: 0pt, inset: (x: 3.5mm, y: 2.8mm))[
        #align(center + horizon)[
          #text(size: 18pt, weight: 600, fill: c-teal)[៤៨ លាន រៀល]
          #v(1.2mm)
          #text(size: caption-size, fill: c-muted)[ប្រាក់រង្វាន់ពូជសរុប]
        ]
      ]
    ],
    [
      #block(width: 100%, height: 23mm, fill: c-paper.transparentize(4%), stroke: kpi-stroke, radius: 0pt, inset: (x: 3.5mm, y: 2.8mm))[
        #align(center + horizon)[
          #text(size: 18pt, weight: 600, fill: c-sand-dark)[៣ + ២]
          #v(1.2mm)
          #text(size: caption-size, fill: c-muted)[ជ័យលាភីកំពូល និងពានពិសេស]
        ]
      ]
    ],
    [
      #block(width: 100%, height: 23mm, fill: c-paper.transparentize(4%), stroke: kpi-stroke, radius: 0pt, inset: (x: 3.5mm, y: 2.8mm))[
        #align(center + horizon)[
          #text(size: 18pt, weight: 600, fill: c-teal)[១៦៣ នាក់]
          #v(1.2mm)
          #text(size: caption-size, fill: c-muted)[អ្នកចូលរួមទិវាផ្តាច់ព្រ័ត្រ]
        ]
      ]
    ],
  )

  #place(top + left, dy: 227.5mm)[
    #block(width: 160mm)[
      #set par(leading: caption-leading, justify: false)
      #text(size: caption-size, fill: c-muted)[ម្ចាស់សហគ្រាសបង្ហាញផលិតផលនវានុវត្តន៍ និងគំរូអាជីវកម្មជាក់ស្តែងនៅលើវេទិកាប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ ថ្ងៃទី ២១ ខែមីនា ឆ្នាំ២០២៦។]
    ]
  ]
]
