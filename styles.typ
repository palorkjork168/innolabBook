// ============================================================
// INNOLAB KAMPONG THOM
// REPORT DESIGN SYSTEM — VERSION 1
// ============================================================


// ------------------------------------------------------------
// COLORS
// ------------------------------------------------------------

#let colors = (
  primary: rgb("#114554"),
  sage: rgb("#DDE8E2"),
  sand: rgb("#D8B86C"),

  paper: rgb("#F7F7F3"),
  white: rgb("#FFFFFF"),

  text: rgb("#202627"),
  gray: rgb("#737B7C"),
  light-gray: rgb("#E7E9E7"),
  line: rgb("#D9DEDC"),
)


// ------------------------------------------------------------
// FONTS
// ------------------------------------------------------------

#import "components/photos.typ": report-photo, photos
#import "components/patterns.typ": *
#import "components/editorial.typ": *
#import "components/catalogue.typ": *

#let fonts = (
  main: ("Kantumruy Pro", "Arial"),
  display: ("Barlow", "Kantumruy Pro", "Arial"),
)


// ------------------------------------------------------------
// TYPOGRAPHY
// ------------------------------------------------------------

#let body-size = 10.5pt


// ------------------------------------------------------------
// DEFAULT REPORT PAGE
// ------------------------------------------------------------

#let report-page(body) = {
  set page(
    paper: "a4",

    margin: (
      top: 23mm,
      bottom: 20mm,
      left: 22mm,
      right: 18mm,
    ),

    fill: colors.white,

    header: context {
      if counter(page).get().first() > 1 {
        block(
          width: 100%,
        )[
          #grid(
            columns: (1fr, 1fr),

            align(left)[
              #text(
                font: font-khmer-body,
                size: 7.5pt,
                weight: 600,
                fill: colors.gray,
              )[
                មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ
              ]
            ],

            align(right)[
              #text(
                font: fonts.main,
                size: 7.5pt,
                fill: colors.gray,
              )[
                របាយការណ៍គម្រោង
              ]
            ],
          )

          #v(2mm)

          #line(
            length: 100%,
            stroke: (
              paint: colors.line,
              thickness: 0.6pt,
            ),
          )
        ]
      }
    },

    footer: context {
      if counter(page).get().first() > 1 {
        block(
          width: 100%,
        )[
          #line(
            length: 100%,
            stroke: (
              paint: colors.line,
              thickness: 0.6pt,
            ),
          )

          #v(2mm)

          #grid(
            columns: (1fr, auto),

            align(left)[
              #text(
                font: font-khmer-body,
                size: 8pt,
                weight: 600,
                fill: colors.gray,
              )[
                មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ
              ]
            ],

            align(right)[
              #text(
                font: font-khmer-display,
                size: 9.5pt,
                weight: 700,
                fill: colors.primary,
              )[
                #to-khmer-num(counter(page).get().first())
              ]
            ],
          )
        ]
      }
    },
  )

  set text(
    font: fonts.main,
    size: body-size,
    fill: colors.text,
    lang: "km",
  )

  set par(
    leading: 8.5pt,
    justify: false,
  )

  body
}


// ============================================================
// FRONT MATTER
// ============================================================


// ------------------------------------------------------------
// LOGO ASSETS & HELPERS
// ------------------------------------------------------------

#let logo-assets = (
  "innolab": "/assets/logos/innolab.webp",
  "asip": "/assets/logos/asip.webp",
  "sdf": "/assets/logos/SDF-logo.png",
  "ke": "/assets/logos/ke-logo.webp",
)

#let resolve-logo(name-or-path) = {
  if type(name-or-path) != str { return none }
  let k = lower(name-or-path).trim()
  if k in ("innolab", "innolab logo", "innolab kampong thom") or k.contains("innolab") {
    return logo-assets.at("innolab")
  } else if k in ("asip", "asip logo", "angkor social innovation park") or k.contains("asip") {
    return logo-assets.at("asip")
  } else if k in ("sdf", "sdf logo", "skills development fund") or k.contains("sdf") {
    return logo-assets.at("sdf")
  } else if k in ("ke", "ke logo", "khmer enterprise") or k.contains("ke") {
    return logo-assets.at("ke")
  } else if (
    name-or-path.starts-with("/")
      or name-or-path.starts-with(".")
      or name-or-path.ends-with(".png")
      or name-or-path.ends-with(".webp")
      or name-or-path.ends-with(".svg")
  ) {
    return name-or-path
  }
  return none
}

// Normalized visual heights for logos to balance differing aspect ratios
#let resolve-logo-height(name-or-path, default: 13mm) = {
  if type(name-or-path) != str { return default }
  let k = lower(name-or-path).trim()
  if k.contains("innolab") {
    return 15mm
  } else if k.contains("asip") {
    return 16mm
  } else if k.contains("sdf") {
    return 12mm
  } else if k.contains("ke") {
    return 11mm
  }
  return default
}

#let real-logo(
  name-or-path,
  height: auto,
  fit: "contain",
  alt: none,
) = {
  let path = resolve-logo(name-or-path)
  let h = if height != auto { height } else { resolve-logo-height(name-or-path) }
  if path != none {
    image(path, height: h, fit: fit, alt: alt)
  }
}

#let partner-logo(
  name-or-path,
  label: none,
  height: auto,
  cell-height: 22mm,
  width: 100%,
) = {
  let path = resolve-logo(name-or-path)
  if path != none {
    let h = if height != auto { height } else { resolve-logo-height(name-or-path) }
    block(
      width: width,
      height: cell-height,
    )[
      #align(center + horizon)[
        #image(path, height: h, fit: "contain")
      ]
    ]
  } else {
    // Missing logo placeholder (preserves clean institutional box)
    let display-label = if label != none { label } else { name-or-path }
    block(
      width: width,
      height: cell-height,
      stroke: (
        paint: colors.line,
        thickness: 0.7pt,
      ),
      radius: 1.5mm,
      fill: colors.white,
    )[
      #align(center + horizon)[
        #text(
          font: fonts.display,
          size: 8pt,
          weight: 600,
          fill: colors.gray,
        )[
          #display-label
        ]
      ]
    ]
  }
}

// Backward-compatible logo-placeholder that automatically uses real logos when available
#let logo-placeholder(
  label: "LOGO",
  width: 28mm,
  height: 18mm,
) = {
  let path = resolve-logo(label)
  if path != none {
    let is-innolab = lower(label).contains("innolab")
    if is-innolab {
      let h = if height != auto and height != 100% and height < 18mm { height } else { 15mm }
      image(path, height: h, fit: "contain")
    } else {
      let h = resolve-logo-height(label)
      let ch = if height != auto and height != 100% { height } else { 22mm }
      block(
        width: width,
        height: ch,
      )[
        #align(center + horizon)[
          #image(path, height: h, fit: "contain")
        ]
      ]
    }
  } else {
    block(
      width: width,
      height: height,
      stroke: (
        paint: colors.line,
        thickness: 0.7pt,
      ),
      radius: 1.5mm,
      fill: colors.white,
    )[
      #align(center + horizon)[
        #text(
          font: fonts.display,
          size: 8pt,
          weight: 600,
          fill: colors.gray,
        )[
          #label
        ]
      ]
    ]
  }
}


// ------------------------------------------------------------
// COVER & WRAPAROUND SYSTEM
// ------------------------------------------------------------

// Cover B "Golden sun", approved 2026-12-24. Back, spine and front share one 432 mm scene.
// Artwork: assets/cover/cover-panorama-night.png, built from cover-panorama-v2.jpg by tools/build_cover_art.py.
#let cov-teal = rgb("#114554")
#let cov-deep = rgb("#0A2B35")
#let cov-sand = rgb("#B39246")
#let cov-light = rgb("#D8B86C")
#let cov-paper = rgb("#F7F7F3")
#let cov-ink = rgb("#2B2D2F")

#let cov-edition = [របាយការណ៍ផ្លូវការនៃសមិទ្ធផលគម្រោង · រដូវកាលទី ១ (២០២៥–២០២៦)]
#let cov-title = [មន្ទីរពិសោធន៍\ នវានុវត្តន៍កំពង់ធំ]
#let cov-motto = [ផ្សារភ្ជាប់សហគ្រាស និងនវានុវត្តន៍ភាព]
#let cov-motto-en = [Connect SMEs, Connect Innovations]
#let cov-scope = [ការកត់ត្រាសកម្មភាព សមិទ្ធផល និងមេរៀនដែលទទួលបាន]
#let cov-honour = [ឯកឧត្តម វង្សី វិស្សុត]
#let cov-honour-role = [ឧបនាយករដ្ឋមន្ត្រីប្រចាំការ\ រដ្ឋមន្ត្រីទទួលបន្ទុកទីស្តីការគណៈរដ្ឋមន្ត្រី]
#let cov-credit = [រៀបចំ និងអនុវត្តដោយ ASIP · គាំទ្រថវិកាដោយ SDF & KE · សហការជាមួយរដ្ឋបាលខេត្តកំពង់ធំ]
#let cov-at(x, y, w, body) = place(top + left, dx: x, dy: y, block(width: w, body))
#let cov-logos(with-innolab: false) = place(top + left, dy: 271mm, block(width: 210mm, height: 26mm, fill: white, stroke: (top: 0.75pt + cov-sand))[
  #align(center + horizon, grid(
    columns: if with-innolab { 4 } else { 3 }, align: horizon, gutter: if with-innolab { 12mm } else { 16mm },
    ..if with-innolab { (image(resolve-logo("innolab"), height: 13mm),) },
    image(resolve-logo("asip"), height: 11.5mm), image(resolve-logo("sdf"), height: 11mm), image(resolve-logo("ke"), height: 10mm),
  ))
])
#let cov-dedication(label, name, role) = [
  #set par(leading: 6.5pt)
  #text(size: 9.5pt, weight: 600, fill: label)[គោរពជូន៖]
  #v(2.6mm)
  #text(size: 12.5pt, weight: 650, fill: name, cov-honour)
  #v(2.8mm)
  #text(size: 9.5pt, fill: role, cov-honour-role)
]


// One continuous 432 mm scene: cov-back 0–210, cov-spine 210–222, cov-front 222–432.
#let cov-scene(dx, w) = place(top + left, block(width: w, height: 297mm, clip: true, fill: cov-deep)[
  #place(top + left, rect(width: w, height: 271mm, fill: gradient.linear(angle: 90deg, (rgb("#07222B"), 0%), (rgb("#0E3A47"), 45%), (rgb("#2A5A5C"), 68%), (rgb("#6E7350"), 78%), (rgb("#6E7350"), 100%))))
  #place(top + left, dx: 320mm - dx, dy: 116mm, circle(radius: 54mm, fill: gradient.linear(angle: 90deg, rgb("#EBCF8A"), rgb("#B39246"))))
  #place(top + left, dx: -dx, dy: 12mm, image("/assets/cover/cover-panorama-night.png", width: 432mm, height: 271mm))
  #place(top + left, dy: 271mm, rect(width: w, height: 26mm, fill: white))
])

#let cov-front = block(width: 210mm, height: 297mm)[
  #cov-at(22mm, 24mm, 166mm)[
    #text(size: 10.5pt, weight: 600, fill: cov-light, cov-edition)
    #v(13mm)
    #set par(leading: 20pt)
    #text(size: 53pt, weight: 700, fill: white, cov-title)
    #v(9mm)
    #text(size: 14pt, weight: 700, fill: cov-light, tracking: 0.14em)[INNOLAB KAMPONG THOM]
  ]
  #cov-at(22mm, 134mm, 66mm, cov-dedication(cov-light, white, white.transparentize(15%)))
  #cov-at(22mm, 238mm, 166mm)[
    #text(size: 13pt, weight: 600, fill: white)[#cov-motto #h(1.5mm)#text(fill: cov-light)[·]#h(1.5mm) #text(size: 11.5pt, cov-motto-en)]
    #v(4mm)
    #text(size: 10pt, fill: white.transparentize(8%), cov-scope)
    #v(4mm)
    #text(size: 8.2pt, fill: cov-light, cov-credit)
  ]
  #cov-logos(with-innolab: true)
]

#let cov-soft = white.transparentize(10%)
#let cov-stage(num, cov-title, desc) = block(width: 100%, stroke: (top: 0.5pt + cov-light.transparentize(35%)), inset: (top: 3mm))[
  #text(size: 9.5pt, weight: 600, fill: cov-light, num)
  #v(2.6mm)
  #text(size: 11.5pt, weight: 600, fill: white, cov-title)
  #v(2.8mm)
  #set par(leading: 6.5pt)
  #text(size: 9.5pt, fill: cov-soft, desc)
]
#let cov-stat(val, label, col) = [
  #text(size: 15pt, weight: 700, fill: col, val)
  #v(2mm)
  #text(size: 8.2pt, fill: rgb("#5A5E63"), label)
]
#let cov-back = block(width: 210mm, height: 297mm)[
  #cov-at(22mm, 24mm, 166mm)[
    #text(size: 10.5pt, weight: 600, fill: cov-light)[មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · សេចក្តីសង្ខេបប្រតិបត្តិ]
    #v(8mm)
    #set par(leading: 13pt)
    #text(size: 23pt, weight: 700, fill: white)[ដំណើរនៃនវានុវត្តន៍ និងការរីកចម្រើន\ នៃសហគ្រាសខេត្តកំពង់ធំ]
    #v(8mm)
    #line(length: 26mm, stroke: 1.8pt + cov-light)
    #v(7mm)
    #show "នវានុវត្តន៍": it => box(it)
    #set par(leading: 10.5pt, justify: true, linebreaks: "simple")
    #text(size: 12pt, fill: cov-soft)[មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ (InnoLab Kampong Thom) គឺជាគំនិតផ្តួចផ្តើមនវានុវត្តន៍ថ្នាក់ក្រោមជាតិដំបូងគេបង្អស់ ដែលអនុវត្តដោយឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP) ក្រោមការគាំទ្រថវិកាពីមូលនិធិអភិវឌ្ឍន៍ជំនាញ (SDF) និងសហគ្រិនខ្មែរ (KE) សហការជាមួយរដ្ឋបាលខេត្តកំពង់ធំ ដើម្បីបណ្តុះបណ្តាលសហគ្រាសឆ្នើម ២០ រូប ឱ្យកែលម្អផលិតផល និងពង្រីកទីផ្សារប្រកបដោយចីរភាព។]
  ]
  #cov-at(22mm, 104mm, 166mm)[
    #text(size: 13.5pt, weight: 600, fill: cov-light)[កម្មវិធីបណ្តុះបណ្តាលស្នូលទាំង ៤ ដំណាក់កាល]
    #v(4.5mm)
    #grid(columns: (1fr, 1fr), column-gutter: 8mm, row-gutter: 5mm,
      cov-stage([ដំណាក់កាលទី ០១], [ការច្នៃគំនិត និងយល់ចិត្តអតិថិជន], [ស្វែងយល់ពីតម្រូវការទីផ្សារ និងបញ្ហាប្រឈមពិតប្រាកដ]),
      cov-stage([ដំណាក់កាលទី ០២], [ការអភិវឌ្ឍគំរូផលិតផលថ្មី], [ការបង្កើតគំរូសាកល្បង និងការផ្ទៀងផ្ទាត់ទីផ្សារ]),
      cov-stage([ដំណាក់កាលទី ០៣], [ការគ្រប់គ្រងគម្រោងនវានុវត្តន៍], [ប្រតិបត្តិការ ហិរញ្ញវត្ថុ និងយុទ្ធសាស្ត្រទីផ្សារឌីជីថល]),
      cov-stage([ដំណាក់កាលទី ០៤], [ទស្សនកិច្ចសិក្សា និងប្រកួតប្រជែង], [InnoTour ខេត្តសៀមរាប និងទិវាប្រកួតផ្តាច់ព្រ័ត្រ]),
    )
  ]
  #place(top + left, dy: 271mm, block(width: 210mm, height: 26mm, fill: white, stroke: (top: 0.75pt + cov-sand), inset: (x: 22mm))[
    #align(horizon, grid(columns: (auto, auto, auto, 1fr), column-gutter: 9mm, align: horizon,
      cov-stat([១០០%], [នវានុវត្តន៍ផលិតផល], cov-teal),
      cov-stat([៤៨ លាន], [ប្រាក់រង្វាន់ពូជ (រៀល)], cov-sand),
      cov-stat([២០], [ករណីសិក្សាសហគ្រាស], cov-teal),
      align(right)[
        #text(size: 8.5pt, weight: 600, fill: cov-teal)[បោះពុម្ពផ្សាយដោយ ASIP]
        #v(2.4mm)
        #text(size: 8pt, weight: 600, fill: cov-sand)[PUB-ID: INNOLAB-KPT-S1-2026]
      ],
    ))
  ])
]

#let cov-spine = block(width: 12mm, height: 297mm)[
  #place(top + center, dy: 24mm, text(size: 7pt, weight: 700, fill: cov-light)[ASIP])
  #place(top + center, dy: 40mm, rotate(-90deg, reflow: true, box(width: 130mm, align(right, text(size: 10pt, weight: 650, fill: white)[មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ #text(fill: cov-light, weight: 500)[· រដូវកាលទី ១ (២០២៥–២០២៦)]]))))
  #place(top + left, dy: 271mm, block(width: 12mm, height: 26mm, fill: white, stroke: (top: 0.75pt + cov-sand), align(center + horizon, text(size: 7.5pt, weight: 700, fill: cov-teal)[២០២៦])))
]

#let cover-sheet(width, body) = page(width: width, height: 297mm, margin: 0mm, header: none, footer: none)[
  #set text(font: "Kantumruy Pro", lang: "km")
  #set par(justify: false, spacing: 0pt)
  #body
]
#let cover-page() = cover-sheet(210mm)[#cov-scene(222mm, 210mm)#cov-front]
#let back-cover-page() = cover-sheet(210mm)[#cov-scene(0mm, 210mm)#cov-back]
#let cover-spread() = cover-sheet(432mm)[
  #cov-scene(0mm, 432mm)
  #place(top + left, cov-back)
  #place(top + left, dx: 210mm, cov-spine)
  #place(top + left, dx: 222mm, cov-front)
]


// ------------------------------------------------------------
// TITLE PAGE
// ------------------------------------------------------------

#let title-page() = {
  page(
    paper: "a4",

    margin: (
      top: 28mm,
      bottom: 24mm,
      left: 24mm,
      right: 24mm,
    ),

    fill: colors.white,
    header: none,
    footer: none,
  )[
    #real-logo("innolab", height: 14mm)

    #v(30mm)

    #block[
      #set par(leading: 11pt)
      #text(
        font: fonts.main,
        size: 29pt,
        weight: 700,
        fill: colors.primary,
      )[
        មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ
      ]
    ]

    #v(3mm)

    #text(
      font: fonts.display,
      size: 20pt,
      weight: 600,
      fill: colors.primary,
    )[
      INNOLAB KAMPONG THOM
    ]

    #v(12mm)

    #line(
      length: 28mm,
      stroke: (
        paint: colors.sand,
        thickness: 1.2pt,
      ),
    )

    #v(8mm)

    #text(
      font: fonts.main,
      size: 13pt,
      weight: 600,
      fill: colors.text,
    )[
      របាយការណ៍ផ្លូវការនៃសមិទ្ធផលគម្រោង
      រដូវកាលទី១
    ]

    #v(3mm)

    #text(
      font: fonts.display,
      size: 11pt,
      fill: colors.gray,
    )[
      SEASON 1 / 2025–2026
    ]

    #v(35mm)

    #text(
      font: fonts.main,
      size: 9pt,
      fill: colors.gray,
    )[
      រៀបចំដោយ
    ]

    #v(2mm)

    #text(
      font: fonts.main,
      size: 11pt,
      weight: 600,
      fill: colors.primary,
    )[
      ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ
    ]

    #text(
      font: fonts.display,
      size: 9pt,
      fill: colors.gray,
    )[
      Angkor Social Innovation Park (ASIP)
    ]

    #v(18mm)

    #line(
      length: 100%,
      stroke: (
        paint: colors.line,
        thickness: 0.6pt,
      ),
    )

    #v(5mm)

    #text(
      font: fonts.main,
      size: 8pt,
      fill: colors.gray,
    )[
      ខេត្តកំពង់ធំ · ព្រះរាជាណាចក្រកម្ពុជា
    ]
  ]
}


// ------------------------------------------------------------
// PARTNER / CREDITS PAGE
// ------------------------------------------------------------

#let credits-page() = {
  page(
    paper: "a4",
    margin: (top: 25mm, bottom: 25mm, left: 22mm, right: 22mm),
    fill: c-paper,
    header: none,
    footer: none,
  )[
    #v(4mm)

    // 1. Centered Title
    #align(center)[
      #text(
        font: font-khmer-display,
        size: 20pt,
        weight: "bold",
        fill: c-teal,
      )[
        សេចក្តីបញ្ជាក់អំពីវិសាលភាពរបាយការណ៍
      ]
    ]

    #v(4mm)

    // 2. Full-width Dividing Line
    #line(length: 100%, stroke: 1.2pt + c-sand)

    #v(8mm)

    // 3. Centered Body Text (Matching Figma Specification)
    #align(center)[
      #block(width: 155mm)[
        #set par(leading: 11pt, justify: false)
        #text(
          font: font-khmer-body,
          size: 10.5pt,
          fill: c-charcoal,
        )[
          របាយការណ៍នេះជាឯកសារផ្លូវការកម្រិតយុទ្ធសាស្ត្រ ដែលរៀបចំឡើងដោយ ក្រុមហ៊ុន ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ ដើម្បីកត់ត្រា និងបូកសរុបសកម្មភាព សមិទ្ធផលជាក់ស្តែង បរិវត្តកម្មរបស់សហគ្រាសធុនតូច និងមធ្យម (SMEs) ព្រមទាំងការវាយតម្លៃផលប៉ះពាល់នៃគម្រោង *មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ រដូវកាលទី១* ដែលបានអនុវត្តក្នុងចន្លោះឆ្នាំ ២០២៥–២០២៦ ក្នុងភូមិសាស្ត្រខេត្តកំពង់ធំ។
        ]
      ]
    ]

    // Bottom datum & folio
    #place(top + left, dx: 0mm, dy: 242mm)[
      #line(length: 100%, stroke: 0.5pt + c-line)
    ]
    #place(top + left, dx: 0mm, dy: 247mm)[
      #catalogue-folio(
        "i",
        header-right: "មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · វិសាលភាពរបាយការណ៍",
        side: "right",
        width: 100%,
      )
    ]
  ]
}

// ============================================================
// TABLE OF CONTENTS
// ============================================================


// ------------------------------------------------------------
// TOC ENTRY
// ------------------------------------------------------------

#let toc-entry(
  number,
  title,
  page,
  english: none,
) = {
  grid(
    columns: (17mm, 1fr, auto),
    gutter: 4mm,

    text(
      font: fonts.display,
      size: 18pt,
      weight: 700,
      fill: colors.primary,
    )[
      #number
    ],

    [
      #text(
        font: fonts.main,
        size: 10.5pt,
        weight: 600,
        fill: colors.text,
      )[
        #title
      ]

      #if english != none {
        v(1mm)

        text(
          font: fonts.display,
          size: 8pt,
          weight: 500,
          fill: colors.gray,
        )[
          #english
        ]
      }
    ],

    text(
      font: fonts.display,
      size: 11pt,
      weight: 600,
      fill: colors.primary,
    )[
      #page
    ],
  )

  v(5mm)

  line(
    length: 100%,
    stroke: (
      paint: colors.light-gray,
      thickness: 0.5pt,
    ),
  )

  v(5mm)
}


// ------------------------------------------------------------
// TOC PAGE
// ------------------------------------------------------------

#let toc-page() = {
  page(
    paper: "a4",

    margin: (
      top: 25mm,
      bottom: 22mm,
      left: 22mm,
      right: 18mm,
    ),

    fill: colors.white,
    header: none,
    footer: none,
  )[
    #text(
      font: fonts.display,
      size: 11pt,
      weight: 600,
      fill: colors.primary,
    )[
      CONTENTS
    ]

    #v(3mm)

    #text(
      font: fonts.main,
      size: 27pt,
      weight: 700,
      fill: colors.primary,
    )[
      មាតិកា
    ]

    #v(12mm)

    #toc-entry(
      "01",
      "ទិដ្ឋភាពទូទៅនៃគម្រោង",
      "07",
      english: "PROJECT OVERVIEW",
    )

    #toc-entry(
      "02",
      "បរិបទ មូលហេតុ និងបញ្ហាប្រឈម",
      "13",
      english: "CONTEXT, RATIONALE & CHALLENGES",
    )

    #toc-entry(
      "03",
      "ដំណើរការ និងការអនុវត្តគម្រោង",
      "21",
      english: "PROGRAM JOURNEY & IMPLEMENTATION",
    )

    #toc-entry(
      "04",
      "ការបណ្តុះបណ្តាល ការណែនាំ និងការចូលរួម",
      "31",
      english: "TRAINING, MENTORING & ENGAGEMENT",
    )

    #toc-entry(
      "05",
      "លទ្ធផល និងផលប៉ះពាល់",
      "43",
      english: "RESULTS & IMPACT",
    )

    #toc-entry(
      "06",
      "ករណីសិក្សាសហគ្រាស",
      "55",
      english: "SME CASE STUDIES",
    )

    #toc-entry(
      "07",
      "ការឡើងធ្វើបទបង្ហាញ បញ្ហាប្រឈម និងមេរៀន",
      "79",
      english: "FINAL PITCH, CHALLENGES & LESSONS",
    )

    #toc-entry(
      "08",
      "ទិសដៅអនាគត និងអនុសាសន៍",
      "89",
      english: "FUTURE DIRECTION & RECOMMENDATIONS",
    )

    #v(5mm)

    #text(
      font: fonts.main,
      size: 8pt,
      fill: colors.gray,
    )[
      *ចំណាំ:* លេខទំព័រខាងលើជាបណ្ដោះអាសន្ន
      ហើយនឹងត្រូវធ្វើបច្ចុប្បន្នភាព
      នៅពេលបញ្ចប់ការរៀបចំមាតិកាទាំងមូល។
    ]
  ]
}


// ============================================================
// CHAPTER SYSTEM
// ============================================================


// ------------------------------------------------------------
// CHAPTER OPENER
// ------------------------------------------------------------

#let chapter-title(
  number,
  title,
  english: none,
  intro: none,
  photo: auto,
  caption: auto,
  focus: auto,
  highlights: none,
  variant: auto, // "lower-left" | "lower-right" | "center" | "top-left" | auto
) = {
  let num-str = if type(number) == int {
    if number < 10 { "0" + str(number) } else { str(number) }
  } else {
    str(number)
  }

  // Resolve layout variation across chapters 01–08
  let layout-var = if variant != auto {
    variant
  } else if num-str in ("01", "05") {
    "lower-left"
  } else if num-str in ("02", "06") {
    "lower-right"
  } else if num-str in ("03", "07") {
    "center"
  } else {
    "top-left"
  }

  // Left Opener Dominant Photo Assignment
  let default-left-photo = if num-str == "01" {
    "/assets/photos/01.jpg"
  } else if num-str == "02" {
    "/assets/photos/03.jpg"
  } else if num-str == "03" {
    "/assets/photos/07.jpg"
  } else if num-str == "04" {
    "/assets/photos/02.jpg"
  } else if num-str == "05" {
    "/assets/photos/04.jpg"
  } else if num-str == "06" {
    "/assets/photos/03.jpg"
  } else if num-str == "07" {
    "/assets/photos/40.jpg"
  } else {
    "/assets/photos/18.jpg"
  }

  let actual-left-photo = if photo != auto and photo != none {
    if type(photo) == str and photo.starts-with("../") { "/" + photo.slice(3) } else { photo }
  } else {
    default-left-photo
  }

  // Right Page Connected Companion Photo Assignment
  let default-right-photo = if num-str == "01" {
    "/assets/photos/02.jpg"
  } else if num-str == "02" {
    "/assets/training/training1/HAK_-10.jpg"
  } else if num-str == "03" {
    "/assets/photos/15.jpg"
  } else if num-str == "04" {
    "/assets/photos/16.jpg"
  } else if num-str == "05" {
    "/assets/photos/12.jpg"
  } else if num-str == "06" {
    "/assets/photos/14.jpg"
  } else if num-str == "07" {
    "/assets/photos/39.jpg"
  } else {
    "/assets/photos/10.jpg"
  }

  let default-caption = if num-str == "01" {
    "រូបភាព៖ សកម្មភាពគម្រោង InnoLab Kampong Thom រដូវកាលទី១"
  } else if num-str == "02" {
    "រូបភាព៖ កិច្ចពិភាក្សា និងការកំណត់បញ្ហាប្រឈមរបស់សហគ្រាសក្នុងមូលដ្ឋាន"
  } else if num-str == "03" {
    "រូបភាព៖ ការចុះអនុវត្ត និងដំណើរការកម្មវិធី InnoLab ជាក់ស្តែង"
  } else if num-str == "04" {
    "រូបភាព៖ សកម្មភាពបណ្តុះបណ្តាល ការណែនាំ និងការកសាងសមត្ថភាពសហគ្រាស"
  } else if num-str == "05" {
    "រូបភាព៖ លទ្ធផលជាក់ស្តែងនៃការកែលម្អផលិតផល និងស្តង់ដារសហគ្រាស"
  } else if num-str == "06" {
    "រូបភាព៖ សហគ្រាសធុនតូច និងមធ្យមទាំង ២០ ក្នុងខេត្តកំពង់ធំ"
  } else if num-str == "07" {
    "រូបភាព៖ ទិវា Final Pitching Day និងការប្រកាសជ័យលាភីសហគ្រាស"
  } else {
    "រូបភាព៖ ទិសដៅបន្ត និងការកសាងប្រព័ន្ធអេកូឡូស៊ីនវានុវត្តន៍"
  }
  let actual-caption = if caption == auto { default-caption } else { caption }

  let default-focus = if num-str == "01" {
    "ការស្វែងយល់ពីបរិបទគម្រោង ចក្ខុវិស័យ និងគោលបំណងយុទ្ធសាស្ត្រនៃការបង្កើត InnoLab"
  } else if num-str == "02" {
    "ការវិភាគលើបញ្ហាប្រឈមជាប្រព័ន្ធ ឱកាសទីផ្សារ និងតម្រូវការគាំទ្រសហគ្រាសក្នុងមូលដ្ឋាន"
  } else if num-str == "03" {
    "ដំណើរការអនុវត្តជាជំហានៗ ចាប់ពីការជ្រើសរើស ការបណ្តុះបណ្តាល រហូតដល់ការតាមដាន"
  } else if num-str == "04" {
    "វិធីសាស្ត្របណ្តុះបណ្តាល ការណែនាំផ្ទាល់ និងការកសាងសមត្ថភាពនវានុវត្តន៍ជាក់ស្តែង"
  } else if num-str == "05" {
    "ទិន្នន័យវាយតម្លៃលទ្ធផល ការប្រៀបធៀបមុន-ក្រោយ និងការផ្លាស់ប្តូរសមត្ថភាពសហគ្រាស"
  } else if num-str == "06" {
    "ទិន្នន័យស៊ីជម្រៅនៃករណីសិក្សាសហគ្រាសទាំង ២០ ក្នុងវិស័យកសិកម្ម កែច្នៃ និងសិប្បកម្ម"
  } else if num-str == "07" {
    "លទ្ធផល Final Pitch ជ័យលាភី ការវាយតម្លៃរបស់គណៈកម្មការ និងមេរៀនបទពិសោធន៍"
  } else {
    "ផែនការបន្តសម្រាប់រដូវកាលទី២ និងអនុសាសន៍គោលនយោបាយសម្រាប់គាំទ្រសហគ្រាស"
  }
  let actual-focus = if focus == auto { default-focus } else { focus }

  // ------------------------------------------------------------
  // PAGE 1: LEFT OPENER (Photographic Full-Bleed with AAA Contrast)
  // ------------------------------------------------------------
  page(
    paper: "a4",
    margin: 0mm,
    fill: colors.primary,
    header: none,
    footer: none,
  )[
    // Dynamic TOC label anchor
    #place(top + left)[#metadata(num-str) #label("ch-" + num-str)]

    // 1. Dominant Photographic Background (fit: "cover")
    #place(top + left)[
      #image(actual-left-photo, width: 210mm, height: 297mm, fit: "cover")
    ]

    // 2. Non-Destructive Deep Teal Contrast Overlay Tint
    #place(top + left)[
      #rect(width: 210mm, height: 297mm, fill: colors.primary.transparentize(24%))
    ]

    // 3. Directional Gradient Mask for Controlled Layout Variations
    #if layout-var == "lower-left" [
      #place(bottom + left)[
        #rect(
          width: 210mm,
          height: 195mm,
          fill: gradient.linear(angle: 90deg, colors.primary.transparentize(5%), colors.primary.transparentize(85%)),
        )
      ]
    ] else if layout-var == "lower-right" [
      #place(bottom + right)[
        #rect(
          width: 190mm,
          height: 195mm,
          fill: gradient.linear(angle: 135deg, colors.primary.transparentize(5%), colors.primary.transparentize(85%)),
        )
      ]
    ] else if layout-var == "center" [
      #place(center + horizon)[
        #rect(
          width: 210mm,
          height: 180mm,
          fill: gradient.linear(angle: 0deg, colors.primary.transparentize(5%), colors.primary.transparentize(65%)),
        )
      ]
    ] else [
      // "top-left"
      #place(top + left)[
        #rect(
          width: 200mm,
          height: 200mm,
          fill: gradient.linear(angle: -45deg, colors.primary.transparentize(5%), colors.primary.transparentize(85%)),
        )
      ]
    ]

    // 4. Tone-on-tone Architectural SVG Pattern
    #chapter-bg-pattern(number: num-str)

    // 5. Header Tag & Content Block (Positioned per Layout Variant)
    #if layout-var == "lower-left" [
      // Top Label Tag
      #place(top + left, dx: 26mm, dy: 30mm)[
        #block(
          fill: colors.primary.transparentize(20%),
          radius: 2pt,
          inset: (x: 8pt, y: 4pt),
          stroke: 0.6pt + colors.sand,
        )[
          #text(font: fonts.display, size: 8.5pt, weight: 700, fill: colors.sand, tracking: 2pt)[
            CHAPTER #num-str · INNOLAB KAMPONG THOM
          ]
        ]
      ]

      // Lower-Left Main Title Block
      #place(bottom + left, dx: 26mm, dy: -32mm)[
        #block(width: 158mm)[
          #text(font: fonts.display, size: 105pt, weight: 800, fill: colors.white)[#num-str]
          #v(2mm)
          #line(length: 38mm, stroke: 2.5pt + colors.sand)
          #v(6mm)
          #block[
            #set par(leading: 13.5pt, justify: false)
            #text(font: fonts.main, size: 27pt, weight: 700, fill: colors.white)[#title]
          ]
          #if english != none [
            #v(5mm)
            #text(font: fonts.display, size: 13pt, weight: 600, fill: colors.sage, tracking: 1.5pt)[#upper(english)]
          ]
        ]
      ]
    ] else if layout-var == "lower-right" [
      // Top Label Tag
      #place(top + left, dx: 26mm, dy: 30mm)[
        #block(
          fill: colors.primary.transparentize(20%),
          radius: 2pt,
          inset: (x: 8pt, y: 4pt),
          stroke: 0.6pt + colors.sand,
        )[
          #text(font: fonts.display, size: 8.5pt, weight: 700, fill: colors.sand, tracking: 2pt)[
            CHAPTER #num-str · INNOLAB KAMPONG THOM
          ]
        ]
      ]

      // Lower-Right Main Title Block
      #place(bottom + right, dx: -24mm, dy: -32mm)[
        #block(width: 152mm)[
          #text(font: fonts.display, size: 105pt, weight: 800, fill: colors.white)[#num-str]
          #v(2mm)
          #line(length: 38mm, stroke: 2.5pt + colors.sand)
          #v(6mm)
          #block[
            #set par(leading: 13.5pt, justify: false)
            #text(font: fonts.main, size: 27pt, weight: 700, fill: colors.white)[#title]
          ]
          #if english != none [
            #v(5mm)
            #text(font: fonts.display, size: 13pt, weight: 600, fill: colors.sage, tracking: 1.5pt)[#upper(english)]
          ]
        ]
      ]
    ] else if layout-var == "center" [
      // Top Label Tag
      #place(top + left, dx: 26mm, dy: 30mm)[
        #block(
          fill: colors.primary.transparentize(20%),
          radius: 2pt,
          inset: (x: 8pt, y: 4pt),
          stroke: 0.6pt + colors.sand,
        )[
          #text(font: fonts.display, size: 8.5pt, weight: 700, fill: colors.sand, tracking: 2pt)[
            CHAPTER #num-str · INNOLAB KAMPONG THOM
          ]
        ]
      ]

      // Vertically Centered Main Title Block
      #place(center + horizon, dx: 0mm, dy: 6mm)[
        #block(width: 158mm)[
          #grid(
            columns: (auto, 1fr),
            gutter: 7mm,
            align: horizon,
            [
              #text(font: fonts.display, size: 95pt, weight: 800, fill: colors.white)[#num-str]
            ],
            [
              #line(length: 28mm, stroke: 2.5pt + colors.sand)
              #v(4mm)
              #block[
                #set par(leading: 12.5pt, justify: false)
                #text(font: fonts.main, size: 25pt, weight: 700, fill: colors.white)[#title]
              ]
              #if english != none [
                #v(4.5mm)
                #text(font: fonts.display, size: 12.5pt, weight: 600, fill: colors.sage, tracking: 1.5pt)[#upper(english)]
              ]
            ],
          )
        ]
      ]
    ] else [
      // Top-Left Main Title Block
      #place(top + left, dx: 26mm, dy: 32mm)[
        #block(width: 158mm)[
          #text(font: fonts.display, size: 8.5pt, weight: 700, fill: colors.sand, tracking: 2pt)[
            CHAPTER #num-str · INNOLAB KAMPONG THOM
          ]
          #v(8mm)
          #text(font: fonts.display, size: 105pt, weight: 800, fill: colors.white)[#num-str]
          #v(2mm)
          #line(length: 38mm, stroke: 2.5pt + colors.sand)
          #v(6mm)
          #block[
            #set par(leading: 13.5pt, justify: false)
            #text(font: fonts.main, size: 27pt, weight: 700, fill: colors.white)[#title]
          ]
          #if english != none [
            #v(5mm)
            #text(font: fonts.display, size: 13pt, weight: 600, fill: colors.sage, tracking: 1.5pt)[#upper(english)]
          ]
        ]
      ]
    ]

    // Bottom Institutional Label
    #place(bottom + left, dx: 26mm, dy: -18mm)[
      #grid(
        columns: (auto, auto),
        gutter: 3mm,
        align: horizon,
        text(
          font: fonts.display,
          size: 8.5pt,
          weight: 600,
          fill: colors.sand,
          tracking: 2pt,
        )[
          SEASON 1 / 2025–2026
        ],
        text(
          font: fonts.main,
          size: 8.5pt,
          fill: colors.sage.transparentize(20%),
        )[
          · របាយការណ៍បូកសរុបលទ្ធផលគម្រោង
        ],
      )
    ]
  ]

  // ------------------------------------------------------------
  // PAGE 2: RIGHT INTRO PAGE (Photographic Continuation & Overview)
  // ------------------------------------------------------------
  page(
    paper: "a4",
    margin: (top: 24mm, bottom: 22mm, left: 24mm, right: 22mm),
    fill: colors.paper,
    header: none,
    footer: none,
  )[
    // Top Section Bar
    #grid(
      columns: (1fr, auto),
      align: (left, right),
      text(
        font: fonts.display,
        size: 8.5pt,
        weight: 700,
        fill: colors.sand,
        tracking: 2pt,
      )[
        CHAPTER #num-str OVERVIEW
      ],
      text(
        font: fonts.main,
        size: 8.5pt,
        weight: 600,
        fill: colors.gray,
      )[
        ទិដ្ឋភាពទូទៅនៃជំពូក
      ],
    )
    #v(2.5mm)
    #line(length: 100%, stroke: 0.75pt + colors.line)

    #v(6mm)

    // Intro Heading
    #text(
      font: fonts.main,
      size: 16pt,
      weight: 700,
      fill: colors.primary,
    )[
      សេចក្តីផ្តើម និងខ្លឹមសារសង្ខេប
    ]

    #v(3.5mm)

    // Chapter Intro Paragraph (100% PRESERVED)
    #if intro != none {
      block(
        width: 100%,
        stroke: (left: 3pt + colors.sand),
        inset: (left: 5mm, y: 1.5mm),
      )[
        #set par(leading: 6.8pt, justify: false)
        #text(
          font: fonts.main,
          size: 10pt,
          fill: colors.text,
          weight: 400,
        )[
          #intro
        ]
      ]
    }

    #v(6mm)

    // Connected Photographic Feature Card
    #block(
      width: 100%,
      height: 68mm,
      radius: 3pt,
      clip: true,
      stroke: 0.6pt + colors.line,
    )[
      #image(default-right-photo, width: 100%, height: 100%, fit: "cover")
      #place(top + left, dx: 3.5mm, dy: 3.5mm)[
        #block(
          fill: colors.primary.transparentize(15%),
          radius: 2pt,
          inset: (x: 6pt, y: 3pt),
          stroke: 0.5pt + colors.sand,
        )[
          #text(font: fonts.display, size: 7.5pt, weight: 700, fill: colors.sand, tracking: 1pt)[
            CHAPTER #num-str ARCHIVE
          ]
        ]
      ]
    ]

    #v(2mm)

    #editorial-caption(actual-caption, meta-tag: "បណ្ណសារ INNOLAB · ២០២៥")

    #v(5mm)

    // Structured Key Focus Card
    #block(
      width: 100%,
      fill: colors.white,
      radius: 3pt,
      inset: (x: 5mm, y: 4mm),
      stroke: 0.6pt + colors.line,
    )[
      #grid(
        columns: (auto, 1fr),
        gutter: 4mm,
        align: horizon,
        block(
          fill: colors.sage,
          radius: 2pt,
          inset: (x: 2.5mm, y: 1.5mm),
          text(
            font: fonts.display,
            size: 8pt,
            weight: 700,
            fill: colors.primary,
            tracking: 1.5pt,
          )[
            KEY FOCUS
          ],
        ),
        block[
          #set par(leading: 7.5pt, justify: false)
          #text(
            font: fonts.main,
            size: 8.5pt,
            fill: colors.text,
          )[
            #actual-focus
          ]
        ],
      )
    ]
  ]
}


// ------------------------------------------------------------
// SECTION TITLE
// ------------------------------------------------------------

#let section-title(
  title,
  english: none,
  tag: none,
  variant: auto,
) = {
  if variant in ("left", "right", "full-width", "compact") {
    v(6mm)
    editorial-section-banner(title, english: english, tag: tag, variant: variant)
    v(4mm)
  } else {
    v(7mm)
    block[
      #set par(leading: 10.5pt, justify: false)
      #text(
        font: fonts.main,
        size: 18pt,
        weight: 700,
        fill: colors.primary,
      )[
        #title
      ]
    ]
    if english != none [
      #v(4.5mm)
      #text(
        font: fonts.display,
        size: 9.5pt,
        weight: 600,
        fill: colors.gray,
        tracking: 1pt,
      )[#upper(english)]
    ]
    v(3.5mm)
  }
}


// ------------------------------------------------------------
// SUBSECTION TITLE
// ------------------------------------------------------------

#let subsection-title(title) = {
  v(5mm)

  block[
    #set par(leading: 8.5pt, justify: false)
    #text(
      font: fonts.main,
      size: 13pt,
      weight: 600,
      fill: colors.primary,
    )[
      #title
    ]
  ]

  v(2.5mm)
}


// ============================================================
// CONTENT COMPONENTS
// ============================================================


// ------------------------------------------------------------
// STATISTIC CARD
// ------------------------------------------------------------

#let stat(value, label, height: auto) = {
  block(
    width: 100%,
    height: height,
    breakable: false,
    inset: (x: 5.5mm, y: 5mm),
    fill: colors.sage,
    radius: 2mm,
  )[
    #text(
      font: fonts.display,
      size: 32pt,
      weight: 700,
      fill: colors.primary,
    )[#value]

    #v(2.5mm)

    #block[
      #set par(leading: 7.5pt, justify: false)
      #text(
        font: fonts.main,
        size: 8.5pt,
        weight: 600,
        fill: colors.text,
      )[#label]
    ]
  ]
}


// ------------------------------------------------------------
// IMAGE PLACEHOLDER
// ------------------------------------------------------------

#let image-placeholder(
  id,
  description: none,
  ratio: "4:3",
  height: none,
  fit: none,
) = {
  report-photo(
    id,
    description: description,
    height: height,
    fit: fit,
    ratio: ratio,
    placeholder: false,
    colors: colors,
    fonts: fonts,
  )
}


// ------------------------------------------------------------
// CAPTION
// ------------------------------------------------------------

#let caption(..args) = {
  let pos = args.pos()
  let body = if pos.len() > 1 {
    pos.at(1)
  } else if pos.len() == 1 {
    pos.at(0)
  } else {
    ""
  }
  v(2mm)
  editorial-caption(body)
  v(3mm)
}


// ------------------------------------------------------------
// CALLOUT
// ------------------------------------------------------------

#let callout(title, body, height: auto) = {
  block(
    width: 100%,
    height: height,
    breakable: false,
    fill: colors.paper,
    stroke: (
      paint: colors.line,
      thickness: 0.7pt,
    ),
    radius: 2mm,
    inset: (x: 6mm, y: 5mm),
  )[
    #block[
      #set par(leading: 7.5pt, justify: false)
      #text(
        font: fonts.display,
        size: 10.5pt,
        weight: 700,
        fill: colors.primary,
      )[
        #title
      ]
    ]

    #v(2.5mm)

    #block[
      #set par(leading: 7.8pt, justify: false)
      #text(
        font: fonts.main,
        size: 9.5pt,
        fill: colors.text,
      )[
        #body
      ]
    ]
  ]
}

// ============================================================
// CHAPTER 02 COMPONENTS
// ============================================================


// ------------------------------------------------------------
// CHALLENGE CARD
// ------------------------------------------------------------

#let challenge-card(
  number,
  title,
  body,
  height: auto,
) = {
  block(
    width: 100%,
    height: height,
    breakable: false,
    fill: colors.paper,
    radius: 2mm,
    inset: (x: 5.5mm, y: 5mm),
    stroke: (
      paint: colors.line,
      thickness: 0.6pt,
    ),
  )[
    #grid(
      columns: (12mm, 1fr),
      gutter: 4mm,

      [
        #text(
          font: fonts.display,
          size: 20pt,
          weight: 700,
          fill: colors.primary,
        )[
          #number
        ]
      ],

      [
        #block[
          #set par(leading: 6.8pt, justify: false)
          #text(
            font: fonts.display,
            size: 11pt,
            weight: 700,
            fill: colors.primary,
          )[
            #title
          ]
        ]

        #v(2.5mm)

        #block[
          #set par(leading: 6.5pt, justify: false)
          #text(
            font: fonts.main,
            size: 9.2pt,
            fill: colors.text,
          )[
            #body
          ]
        ]
      ],
    )
  ]
}


// ------------------------------------------------------------
// SIMPLE FLOW STEP
// ------------------------------------------------------------

#let flow-step(
  label,
  body,
  height: auto,
) = {
  block(
    width: 100%,
    height: height,
    breakable: false,
    fill: colors.sage,
    radius: 2mm,
    inset: (x: 5.5mm, y: 5mm),
  )[
    #text(
      font: fonts.display,
      size: 9pt,
      weight: 600,
      fill: colors.primary,
    )[
      #label
    ]

    #v(2.5mm)

    #block[
      #set par(leading: 6.5pt, justify: false)
      #text(
        font: fonts.main,
        size: 10pt,
        weight: 600,
        fill: colors.text,
      )[
        #body
      ]
    ]
  ]
}

// ============================================================
// CHAPTER 03 COMPONENTS
// ============================================================


// ------------------------------------------------------------
// FUNNEL STAGE
// ------------------------------------------------------------

#let funnel-stage(
  value,
  label,
  note: none,
  fill: colors.sage,
  height: auto,
) = {
  block(
    width: 100%,
    height: height,
    breakable: false,
    fill: fill,
    radius: 2mm,
    inset: (
      top: 5mm,
      bottom: 5mm,
      left: 5mm,
      right: 5mm,
    ),
  )[
    #align(center)[
      #text(
        font: fonts.display,
        size: 30pt,
        weight: 700,
        fill: colors.primary,
      )[
        #value
      ]

      #v(2.5mm)

      #block[
        #set par(leading: 8pt, justify: false)
        #text(
          font: fonts.main,
          size: 9.5pt,
          weight: 600,
          fill: colors.text,
        )[
          #label
        ]
      ]

      #if note != none {
        v(2mm)

        block[
          #set par(leading: 7.2pt, justify: false)
          #text(
            font: fonts.main,
            size: 7.8pt,
            fill: colors.gray,
          )[
            #note
          ]
        ]
      }
    ]
  ]
}


// ------------------------------------------------------------
// TIMELINE ITEM
// ------------------------------------------------------------

#let timeline-item(
  number,
  period,
  title,
  body,
) = {
  grid(
    columns: (15mm, 1fr),
    gutter: 5mm,

    [
      #align(center)[
        #block(
          width: 12mm,
          height: 12mm,
          fill: colors.primary,
          radius: 50%,
        )[
          #align(center + horizon)[
            #text(
              font: fonts.display,
              size: 9pt,
              weight: 700,
              fill: colors.white,
            )[
              #number
            ]
          ]
        ]
      ]
    ],

    [
      #text(
        font: fonts.display,
        size: 8pt,
        weight: 600,
        fill: colors.gray,
      )[
        #period
      ]

      #v(1.5mm)

      #block[
        #set par(leading: 7pt, justify: false)
        #text(
          font: fonts.display,
          size: 11.5pt,
          weight: 700,
          fill: colors.primary,
        )[
          #title
        ]
      ]

      #v(2.5mm)

      #block[
        #set par(leading: 6.5pt, justify: false)
        #text(
          font: fonts.main,
          size: 9.2pt,
          fill: colors.text,
        )[
          #body
        ]
      ]
    ],
  )

  v(5mm)
}


// ------------------------------------------------------------
// ACTIVITY LABEL
// ------------------------------------------------------------

#let activity-label(
  number,
  title,
  height: auto,
) = {
  block(
    width: 100%,
    height: height,
    breakable: false,
    fill: colors.paper,
    radius: 2mm,
    stroke: (
      paint: colors.line,
      thickness: 0.6pt,
    ),
    inset: (x: 5mm, y: 4.5mm),
  )[
    #text(
      font: fonts.display,
      size: 8pt,
      weight: 600,
      fill: colors.gray,
    )[
      ACTIVITY #number
    ]

    #v(2.5mm)

    #block[
      #set par(leading: 6.5pt, justify: false)
      #text(
        font: fonts.main,
        size: 9.5pt,
        weight: 600,
        fill: colors.text,
      )[
        #title
      ]
    ]
  ]
}


// ------------------------------------------------------------
// DATE MARKER
// ------------------------------------------------------------

#let date-marker(
  day,
  month,
  year,
  height: auto,
) = {
  block(
    width: 34mm,
    height: height,
    breakable: false,
    fill: colors.primary,
    radius: 2mm,
    inset: 4mm,
  )[
    #align(center)[
      #text(
        font: fonts.display,
        size: 24pt,
        weight: 700,
        fill: colors.white,
      )[
        #day
      ]

      #v(1mm)

      #text(
        font: fonts.main,
        size: 8pt,
        weight: 600,
        fill: colors.white,
      )[
        #month
      ]

      #v(1mm)

      #text(
        font: fonts.display,
        size: 8pt,
        fill: colors.white,
      )[
        #year
      ]
    ]
  ]
}
