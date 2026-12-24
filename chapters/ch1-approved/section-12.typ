// Approved Chapter 1 Section 1.2 editorial roadmap integrated on 2026-12-18.
// Folios ០៥ (verso) · ០៦ (recto) · ០៧ (verso)

#set page(header: none, footer: none)

#let teal = rgb("#114554")
#let gold = rgb("#B39246")
#let paper = rgb("#FBFBFA")
#let charcoal = rgb("#2B2D2F")
#let muted = rgb("#5A5E63")
#let hairline = 0.4pt + charcoal.transparentize(80%)

#set text(font: "Kantumruy Pro", size: 12pt, weight: 400, lang: "km", fill: charcoal)
#set par(leading: 10pt, spacing: 0pt, linebreaks: "simple", justify: false)

#let kh-em(body) = text(weight: 500, body)
#let copy(body) = [
  #set par(justify: true, linebreaks: "simple", leading: 10pt)
  #text(size: 12pt)[#body]
]
#let copy-l(body) = [
  #set par(justify: false, linebreaks: "simple", leading: 9.5pt)
  #text(size: 11.2pt)[#body]
]
#let cap(body) = [
  #set par(justify: false, leading: 6.5pt)
  #text(size: 9.5pt, fill: muted)[#body]
]
#let at(x, y, w, body) = place(top + left, dx: x, dy: y)[#block(width: w, spacing: 0pt)[#body]]

#let lucide(name, color: teal, size: 14pt) = {
  let raw-svg = read("/assets/icons/lucide/" + name + ".svg")
  let colored = raw-svg.replace("stroke=\"currentColor\"", "stroke=\"" + color.to-hex() + "\"")
  box(width: size, height: size)[#image(bytes(colored), width: size, height: size)]
}

#let photo(path, w, h, fx: 0.5, fy: 0.5, zoom: 1.0) = {
  let iw = calc.max(w, h * 1.5) * zoom
  let ih = iw / 1.5
  let dx = calc.min(0mm, calc.max(w - iw, w / 2 - fx * iw))
  let dy = calc.min(0mm, calc.max(h - ih, h / 2 - fy * ih))
  block(width: w, height: h, clip: true, spacing: 0pt)[
    #place(top + left, dx: dx, dy: dy)[#image(path, width: iw, height: ih)]
  ]
}

#let badge(num, dest: false) = box(baseline: 22%)[
  #circle(radius: 4.2mm, fill: if dest { gold } else { teal }, stroke: 0.55pt + gold)[
    #align(center + horizon)[#text(size: 9.5pt, weight: 650, fill: white)[#num]]
  ]
]

#let track-node(cx, cy, num, dest: false) = {
  let r = 5.2mm
  let ring = r + 1.6mm
  place(top + left, dx: cx - ring, dy: cy - ring)[
    #circle(radius: ring, fill: paper, stroke: 0.6pt + gold)
  ]
  place(top + left, dx: cx - r, dy: cy - r)[
    #circle(radius: r, fill: if dest { gold } else { teal }, stroke: none)[
      #align(center + horizon)[#text(size: 11pt, weight: 650, fill: white)[#num]]
    ]
  ]
}

#let sheet(side, num, body) = page(
  paper: "a4",
  margin: 0mm,
  fill: paper,
  foreground: {
    at(if side == "verso" { 22mm } else { 28mm }, 15mm, 160mm)[#grid(
      columns: (1fr, auto),
      text(size: 9pt, fill: muted)[មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១], text(size: 9pt, fill: muted)[គុណតម្លៃ និងសារៈសំខាន់យុទ្ធសាស្ត្រ],
    )]
    place(top + left, dx: if side == "verso" { 22mm } else { 0mm }, dy: 274mm)[
      #line(length: 188mm, stroke: 0.55pt + gold.transparentize(40%))
    ]
    if side == "verso" {
      at(22mm, 279.5mm, 160mm)[#grid(
        columns: (auto, 1fr),
        align: horizon,
        text(size: 9.5pt, fill: teal)[#num], align(right)[#text(size: 9pt, fill: muted)[ជំពូក ០១ · ១.២]],
      )]
    } else {
      at(28mm, 279.5mm, 160mm)[#grid(
        columns: (1fr, auto),
        align: horizon,
        text(size: 9pt, fill: muted)[ជំពូក ០១ · ១.២], text(size: 9.5pt, fill: teal)[#num],
      )]
    }
  },
  body,
)

#let subtitle(body) = text(size: 13.5pt, weight: 600, fill: teal, body)

#let step-head(num, title, icon-name, dest: false) = grid(
  columns: (auto, auto, 1fr),
  gutter: 2.6mm,
  align: horizon,
  badge(num, dest: dest), subtitle(title), align(right)[#lucide(icon-name, color: gold, size: 6.2mm)],
)

// ==============================================================================
// FOLIO ០៥ (VERSO) — INTRO · HERO PHOTO · LEVEL 5-STEP OVERVIEW TRACK
// ==============================================================================
#let stations = (
  ("០១", "trending-up", [ការបន្ថែមតម្លៃ \ សេដ្ឋកិច្ច]),
  ("០២", "bar-chart-3", [និរន្តរភាព \ ទីផ្សារ]),
  ("០៣", "recycle", [ប្រសិទ្ធភាព \ ធនធានចក្រា]),
  ("០៤", "cpu", [ភាពធន់ផ្អែក \ លើទិន្នន័យ]),
  ("០៥", "shield-check", [និរន្តរភាពស្ថាប័ន \ រយៈពេលវែង]),
)

#sheet("verso", "០៥", [
  #at(22mm, 25mm, 160mm)[#grid(
    columns: (auto, 1fr),
    gutter: 3.5mm,
    align: top,
    text(size: 19pt, weight: 650, fill: teal)[១.២],
    [#set par(leading: 11pt)
      #text(size: 19pt, weight: 650, fill: teal)[គុណតម្លៃ និងសារៈសំខាន់យុទ្ធសាស្ត្រទាំង ៥ នៃនវានុវត្តន៍]],
  )]

  #at(22mm, 44mm, 160mm)[
    #subtitle[យន្តការផ្លាស់ប្តូរសេដ្ឋកិច្ច]
    #v(4.2mm)
    #copy[នវានុវត្តន៍មិនមែនគ្រាន់តែជាការធ្វើឱ្យប្រសើរឡើងនូវបច្ចេកទេសប៉ុណ្ណោះទេ ប៉ុន្តែវាគឺជា #kh-em[យន្តការមូលដ្ឋានដែលចាំបាច់] ក្នុងការធ្វើឱ្យសេដ្ឋកិច្ចខេត្តកំពង់ធំផ្លាស់ប្តូរពីការចិញ្ចឹមជីវិត ទៅជាការចូលរួមក្នុងទីផ្សារដែលមានតម្លៃ#box[ខ្ពស់។]]
    #v(5mm)
    #subtitle[ទិសដៅគុណតម្លៃទាំង ៥]
    #v(4.2mm)
    #copy[ការផ្លាស់ប្តូរនេះផ្តោតលើសសរស្តម្ភគុណតម្លៃស្នូលចំនួន ៥ ដែលជួយឱ្យសហគ្រាសធុនតូច និងមធ្យមក្នុងមូលដ្ឋានអាចពង្រឹងផលិតភាព លើកកម្ពស់គុណភាពវេចខ្ចប់ កាត់បន្ថយសំណល់ផលិតកម្ម និងឈានទៅប្រកួតប្រជែងលើទីផ្សារ#box[ជាតិ។]]
  ]

  #at(22mm, 106mm, 160mm)[#photo("/assets/photos/04.jpg", 160mm, 82mm, fx: 0.5, fy: 0.42)]
  #at(22mm, 191mm, 160mm)[#cap[អគារវិទ្យាស្ថានពហុបច្ចេកទេសភូមិភាគតេជោសែនកំពង់ធំ ដែលជាទីតាំងរៀបចំវគ្គបណ្តុះបណ្តាលមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ។]]

  #at(22mm, 206mm, 160mm)[
    #line(length: 100%, stroke: hairline)
    #v(3.5mm)
    #text(size: 14.5pt, weight: 600, fill: gold)[ពីផលិតផលឆៅ → ទំនិញកែច្នៃមានម៉ាកយីហោ និងស្តង់ដារជាតិ]
  ]

  #let track-y = 238mm
  #let track-x0 = 38mm
  #let track-step = 32mm
  #place(top + left, dx: track-x0, dy: track-y)[
    #line(length: track-step * 4, stroke: 0.9pt + teal.transparentize(55%))
  ]
  #for (i, st) in stations.enumerate() {
    let cx = track-x0 + track-step * i
    at(cx - 4mm, 222mm, 8mm)[#align(center)[#lucide(st.at(1), color: teal, size: 7.5mm)]]
    track-node(cx, track-y, st.at(0), dest: i == 4)
    at(cx - 15.5mm, 248mm, 31mm)[
      #set par(leading: 5.5pt, justify: false)
      #align(center)[#text(size: 10pt, weight: 600, fill: teal)[#st.at(2)]]
    ]
  }
])

// ==============================================================================
// FOLIO ០៦ (RECTO) — STATIONS ០១ & ០២ (FULL SOURCE TEXT + BALANCED PLATES)
// ==============================================================================
#sheet("recto", "០៦", [
  #let module-wide(y0, num, title, icon-name, body, img, fx, fy, caption) = {
    at(28mm, y0, 160mm)[
      #step-head(num, title, icon-name)
      #v(4mm)
      #body
      #v(4mm)
      #photo(img, 160mm, 78mm, fx: fx, fy: fy)
      #v(2.6mm)
      #cap[#caption]
    ]
  }

  #module-wide(
    25mm,
    "០១",
    [ការបន្ថែមតម្លៃសេដ្ឋកិច្ច],
    "trending-up",
    copy[តាមរយៈការផ្លាស់ប្តូរពីការនាំចេញផលិតផលឆៅ (ដូចជាគ្រាប់ស្វាយចន្ទី ឬត្នោតឆៅ) ទៅជាទំនិញដែលបានកែច្នៃ និងមានម៉ាកយីហោ អាជីវកម្មអាចរក្សាទុកប្រាក់ចំណេញបាននៅក្នុងមូលដ្ឋាន និងបង្កើតឱកាសការងារដែលមានគុណភាព#box[ខ្ពស់។]],
    "/assets/photos/13.jpg",
    0.5,
    0.4,
    [ការកែច្នៃ និងវេចខ្ចប់ផលិតផលចំណីអាហារជាមួយស្តង់ដារអនាម័យ។],
  )



  #module-wide(
    149mm,
    "០២",
    [និរន្តរភាពទីផ្សារ],
    "bar-chart-3",
    copy[នវានុវត្តន៍អនុញ្ញាតឱ្យសហគ្រាសធុនតូច និងមធ្យមបំពេញតាមស្តង់ដារអនាម័យ និងការវេចខ្ចប់ដ៏តឹងរ៉ឹង ដែលតម្រូវដោយទីផ្សារទីក្រុងទំនើបៗ ដែលជាការតភ្ជាប់គម្លាតរវាងការផលិតនៅជនបទ និងតម្រូវការរបស់អ្នក#box[ប្រើប្រាស់។]],
    "/assets/chapters/ch05/ph02_kpit_exhibition.jpg",
    0.5,
    0.45,
    [វេទិកាផលិតផលកែច្នៃប្រកបដោយស្តង់ដារទាំងអនាម័យ និងទីផ្សារ។],
  )
])

// ==============================================================================
// FOLIO ០៧ (VERSO) — STATIONS ០៣ & ០៤ (2-UP TOP) + STATION ០៥ (WIDE BOTTOM)
// ==============================================================================
#sheet("verso", "០៧", [
  #at(22mm, 25mm, 160mm)[
    #grid(
      columns: (77mm, 77mm),
      gutter: 6mm,
      align: top,
      [
        #step-head("០៣", [ប្រសិទ្ធភាពធនធានចក្រា], "recycle")
        #v(4mm)
        #copy-l[តាមរយៈនវានុវត្តន៍ក្នុងការកែច្នៃសំណល់ឡើងវិញ — ដូចជាការបំប្លែងសំណល់កសិកម្មទៅជាផលិតផលបន្ទាប់បន្សំ — សហគ្រាសកាត់បន្ថយការចំណាយប្រតិបត្តិការ កាត់បន្ថយផលប៉ះពាល់បរិស្ថាន និងបង្កើតប្រភពចំណូលថ្មីពីវត្ថុធាតុដើមដែលពីមុនធ្លាប់តែត្រូវបោះចោល។]
        #v(4mm)
        #photo("/assets/chapters/ch02/ph03_sacha_plant.jpg", 77mm, 51.4mm)
      ],
      [
        #step-head("០៤", [ភាពធន់ផ្អែកលើទិន្នន័យ], "cpu")
        #v(4mm)
        #copy-l[ការប្រើប្រាស់ឧបករណ៍ឌីជីថល និងការគ្រប់គ្រងគម្រោងដែលមានរចនាសម្ព័ន្ធច្បាស់លាស់ អនុញ្ញាតឱ្យម្ចាស់អាជីវកម្មធ្វើការសម្រេចចិត្តផ្លាស់ប្តូរយុទ្ធសាស្ត្រ ដោយផ្អែកលើចិត្តសាស្ត្រអ្នកប្រើប្រាស់ និងមតិត្រឡប់ពីទីផ្សារជាក់ស្តែង ជាជាងការសន្មត់ ឬការស្មាន។]
        #v(4mm)
        #photo("/assets/chapter1/ch1_ph06.jpg", 77mm, 51.4mm)
      ],
    )
  ]

 

  #at(22mm, 139mm, 160mm)[
    #step-head("០៥", [និរន្តរភាពស្ថាប័នរយៈពេលវែង], "shield-check", dest: true)
    #v(4.2mm)
    #copy[នវានុវត្តន៍ដើរតួជាស្ពានតភ្ជាប់ទៅនឹងការតម្រង់ទិសគោលនយោបាយជាតិ។ តាមរយៈ#sym.zws;ការធ្វើទំនើបកម្ម#sym.zws;រចនាសម្ព័ន្ធ#sym.zws;របស់ពួកគេ សហគ្រាសទាំងនោះក្លាយជាអង្គភាពដែលមានការរៀបចំត្រឹមត្រូវ និងគោរពច្បាប់ ដែលអាចគាំទ្រដល់គោលដៅជាតិដូចជាសន្តិសុខ#box[ស្បៀង។]]
    #v(4mm)
    #photo("/assets/photos/15.jpg", 160mm, 78mm, fx: 0.5, fy: 0.36)
    #v(2.6mm)
    #cap[ភាពជាដៃគូរវាងអាជ្ញាធរខេត្ត ស្ថាប័នថ្នាក់ជាតិ និងសហគ្រាសក្នុងមូលដ្ឋាន។]
  ]
])
