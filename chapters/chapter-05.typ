#import "../styles.typ": *

// ==============================================================================
// Chapter 5 — Modern Minimal Editorial Redesign Prototype (Folios ៩១–៩៦ · 6 Pages)
// Matched 1:1 with Chapter 4 Modern Minimal Visual System
// Strict Kantumruy Pro hierarchy · Pure Khmer labels · Calm Negative Space
// ==============================================================================

#let c-teal = rgb("#114554")
#let c-teal-mid = rgb("#4E757E")
#let c-teal-soft = rgb("#8BA6AC")
#let c-teal-dark = rgb("#0A2B35")
#let c-sand = rgb("#B39246")
#let c-sand-dark = rgb("#B39246")
#let c-sand-light = rgb("#D8B86C")
#let c-paper = rgb("#F7F7F3")
#let c-track = rgb("#F1F2EE")
#let c-pre = rgb("#CFD6D5")
#let c-charcoal = rgb("#2B2D2F")
#let c-muted = rgb("#5A5E63")
#let c-white = rgb("#FFFFFF")

#let card-stroke = 0.45pt + c-charcoal.transparentize(80%)
#let hairline = 0.4pt + c-charcoal.transparentize(84%)
#let photo-stroke = 0.4pt + c-charcoal.transparentize(84%)

#set text(font: "Kantumruy Pro", size: 12pt, weight: 400, fill: c-charcoal, lang: "km")
#set par(leading: 10.5pt, spacing: 11pt, justify: false)

#let to-khmer-num(n) = {
  let s = str(n)
  let kh = ("០", "១", "២", "៣", "៤", "៥", "៦", "៧", "៨", "៩")
  let out = ""
  for c in s.clusters() {
    if c >= "0" and c <= "9" {
      out += kh.at(int(c))
    } else {
      out += c
    }
  }
  out
}

#let kh-em(txt) = text(weight: 500)[#txt]

#let lucide(name, color: c-teal, size: 16pt) = {
  let raw-svg = read("/assets/icons/lucide/" + name + ".svg")
  let hex-str = color.to-hex()
  let colored-svg = raw-svg.replace("stroke=\"currentColor\"", "stroke=\"" + hex-str + "\"")
  box(width: size, height: size, baseline: 15%)[
    #image(bytes(colored-svg), width: size, height: size)
  ]
}

#let narrative(fill: c-charcoal, size: 12pt, leading: 10.5pt, content) = par(
  justify: true,
  linebreaks: "simple",
  leading: leading,
  text(size: size, weight: 400, fill: fill, content),
)

#let ch5-header(left-txt, right-txt) = {
  grid(
    columns: (1fr, auto),
    align: (left, right),
    text(size: 9pt, fill: c-muted)[#left-txt],
    text(size: 9pt, fill: c-muted)[#right-txt],
  )
}

#let ch5-footer(side, label, dark: false) = context {
  let folio = to-khmer-num(counter(page).get().first())
  let fg = if dark { white.transparentize(18%) } else { c-muted }
  let folio-fg = if dark { white } else { c-teal }
  if side == "left" {
    grid(
      columns: (auto, 1fr),
      align: (left, right),
      text(size: 9.5pt, weight: 400, fill: folio-fg)[#folio],
      text(size: 9pt, fill: fg)[#label],
    )
  } else {
    grid(
      columns: (1fr, auto),
      align: (left, right),
      text(size: 9pt, fill: fg)[#label],
      text(size: 9.5pt, weight: 400, fill: folio-fg)[#folio],
    )
  }
}

#let join-rule(right: false, dark: false) = {
  let col = if dark { c-sand-light } else { c-sand-dark.transparentize(40%) }
  let dx = if right { 0mm } else { 22mm }
  place(top + left, dx: dx, dy: 274mm)[
    #line(length: 188mm, stroke: 0.55pt + col)
  ]
}

// Strict Chapter 1 V3 & Chapter 4 Heading Hierarchy
#let section-head(num, title) = {
  set par(leading: 11pt, justify: false)
  grid(
    columns: (auto, 1fr),
    gutter: 3.5mm,
    align: top,
    text(size: 19pt, weight: 650, fill: c-teal)[#num],
    text(size: 19pt, weight: 650, fill: c-teal)[#title],
  )
}

#let clean-title(title, size: 13.5pt) = {
  set par(leading: 9.5pt, justify: false)
  text(size: size, weight: 600, fill: c-teal)[#title]
}

// Centered Minimal KPI Strip (matches Chapter 4)
#let kpi-strip(items, val-size: 20pt) = {
  grid(
    columns: items.map(_ => 1fr),
    gutter: 5mm,
    ..items.map(it => {
      let accent = it.at("color", default: c-teal)
      block(
        width: 100%,
        stroke: (top: 0.55pt + accent),
        inset: (top: 3.2mm, bottom: 1mm),
      )[
        #align(center)[
          #text(size: val-size, weight: 650, fill: accent)[#it.val]\
          #v(1.1mm)
          #text(size: 10pt, weight: 600, fill: c-charcoal)[#it.label]\
          #if "sub" in it and it.sub != none [
            #v(0.6mm)
            #set par(leading: 8pt, justify: false)
            #text(size: 9pt, fill: c-muted)[#it.sub]
          ]
        ]
      ]
    })
  )
}

// Minimalist Editorial Takeaway Note (matches Chapter 4)
#let key-takeaway(title, body) = {
  block(
    width: 100%,
    stroke: (left: 1.2pt + c-sand-dark),
    inset: (left: 4.5mm, y: 1mm),
  )[
    #text(size: 10.2pt, weight: 600, fill: c-sand-dark)[#title]\
    #v(1mm)
    #narrative(size: 11pt, leading: 9.5pt, fill: c-charcoal)[#body]
  ]
}

// Clean Photo Helpers (Face-First framing, subtle neutral hairline border)
#let focal-photo(
  path,
  h: 64mm,
  y-min: 0.0,
  y-max: 1.0,
  x-center: 0.5,
  y-center: 0.5,
) = layout(sz => context {
  let raw = image(path)
  let dims = measure(raw)
  let aspect = dims.width / dims.height
  let w = sz.width
  let span = calc.max(0.15, y-max - y-min)
  let h-from-w = w / aspect
  let h-req = h / (span * 0.96)
  let render-h = calc.max(h, calc.max(h-from-w, h-req))
  let render-w = render-h * aspect
  let yc = (y-min + y-max) / 2.0
  let focus-y = (0.65 * yc) + (0.35 * y-center)
  let dy-raw = (h / 2.0) - (focus-y * render-h)
  let dy-clamped = calc.min(0mm, calc.max(h - render-h, dy-raw))
  let dx-raw = (w / 2.0) - (x-center * render-w)
  let dx-clamped = calc.min(0mm, calc.max(w - render-w, dx-raw))
  block(width: w, height: h, clip: true, stroke: photo-stroke)[
    #place(top + left, dx: dx-clamped, dy: dy-clamped)[
      #image(path, width: render-w, height: render-h)
    ]
  ]
})

#let photo-caption(txt) = block(width: 100%, above: 2.4mm)[
  #set par(leading: 6.5pt, justify: false)
  #text(size: 9.5pt, fill: c-muted)[#txt]
]

#let opening-crop() = {
  place(top + left)[
    #block(width: 210mm, height: 297mm, clip: true)[
      #image("/assets/photos/04.jpg", width: 210mm, height: 297mm, fit: "cover")
    ]
  ]
  place(top + left)[
    #rect(
      width: 210mm,
      height: 297mm,
      stroke: none,
      fill: gradient.linear(
        angle: 90deg,
        (c-teal-dark.transparentize(18%), 0%),
        (c-teal-dark.transparentize(65%), 38%),
        (c-teal-dark.transparentize(72%), 62%),
        (c-teal-dark.transparentize(8%), 100%),
      ),
    )
  ]
}

// Minimalist Chart Card & Horizontal Bar (matches Chapter 4)
#let chart-card(title: none, fig-num: none, body) = {
  block(width: 100%, stroke: card-stroke, inset: (x: 6mm, y: 5mm))[
    #if title != none [
      #text(size: 11pt, weight: 600, fill: c-teal)[#title]
      #v(4mm)
    ]
    #body
  ]
  if fig-num != none [
    #v(2.2mm)
    #align(center)[#text(size: 10.8pt, weight: 600, fill: c-teal)[(រូបភាពទី#fig-num)]]
  ]
}

#let minimal-hbar(rows, label-w: 56mm, bar-h: 5.2mm, gap: 4mm, max-val: 100.0) = {
  stack(
    dir: ttb,
    spacing: gap,
    ..rows.map(r => {
      let pct-w = calc.min(100%, calc.max(1.5%, (r.val / max-val) * 100%))
      let bar-col = r.at("color", default: c-teal)
      grid(
        columns: (label-w, 1fr, 28mm),
        gutter: 3.5mm,
        align: (left + horizon, horizon, right + horizon),
        text(size: 10.2pt, weight: 500, fill: c-charcoal)[#r.label],
        box(width: 100%, height: bar-h, fill: c-track)[
          #place(left + horizon, rect(width: pct-w, height: bar-h, fill: bar-col, stroke: none))
        ],
        text(size: 10.5pt, weight: 650, fill: bar-col)[#r.val-kh],
      )
    })
  )
}

// Keep the key word whole at line ends
#show "នវានុវត្តន៍": it => box(it)

#let margin-left-page = (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm)
#let margin-right-page = (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm)

// ==============================================================================
// PAGE 91–92: CHAPTER OPENER & STRATEGIC OVERVIEW
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: c-teal-dark,
  background: [
    #opening-crop()
    #place(top + left, dx: 12mm, dy: 146mm)[
      #grid(
        columns: (auto, auto),
        gutter: 4mm,
        text(size: 370pt, weight: 650, fill: rgb("#9CB7B9").transparentize(86%), stroke: 1.1pt + c-sand-light.transparentize(45%))[០],
        text(size: 370pt, weight: 650, fill: rgb("#9CB7B9").transparentize(72%), stroke: 1.1pt + rgb("#9CB7B9").transparentize(55%))[៥],
      )
    ]
  ],
  foreground: join-rule(dark: true),
  header: none,
  footer: ch5-footer("left", "ជំពូក ០៥ · ផែនការ និងទិសដៅយុទ្ធសាស្ត្រ ២០២៦–២០២៨", dark: true),
)[
  #metadata([ផែនការ និងទិសដៅយុទ្ធសាស្ត្រ ២០២៦–២០២៨]) <ch-05>
  #v(20mm)
  #text(size: 16pt, weight: 600, fill: c-sand-light)[ជំពូក ០៥]
  #v(3.2mm)
  #line(length: 26mm, stroke: 1.4pt + c-sand-light)
  #v(5mm)
  #set par(leading: 13.5pt, justify: false)
  #text(size: 36pt, weight: 650, fill: white)[
    ផែនការ និងទិសដៅយុទ្ធសាស្ត្រ\
    ឆ្នាំ២០២៦–២០២៨
  ]
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: rgb("#FBFBFA"),
  foreground: join-rule(right: true),
  header: none,
  footer: ch5-footer("right", "ទិដ្ឋភាពផែនការយុទ្ធសាស្ត្រ · ជំពូក ០៥"),
)[
  #v(2mm)
  #clean-title([ទិដ្ឋភាពទូទៅនៃផែនការយុទ្ធសាស្ត្រ ២០២៦–២០២៨], size: 19pt)
  #v(3.5mm)
  #narrative[
    ផ្អែកលើលទ្ធផលជោគជ័យ និងមេរៀនបទពិសោធន៍ពីរដូវកាលទី ១ គម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ (InnoLab Kampong Thom) បានដាក់ចេញនូវផែនការយុទ្ធសាស្ត្ររយៈពេលមធ្យមសម្រាប់ #kh-em[ឆ្នាំ២០២៦–២០២៨] ដើម្បីពង្រីកវិសាលភាព បង្កើនចំនួនសហគ្រាសគោលដៅ និងកសាងប្រព័ន្ធអេកូឡូស៊ីនវានុវត្តន៍ប្រកបដោយនិរន្តរភាព។
  ]

  #v(6.5mm)
  #kpi-strip(
    (
      (val: "១០០", label: "សហគ្រិនគោលដៅ", sub: "ត្រឹមឆ្នាំ២០២៨", color: c-teal),
      (val: "៤ រដូវ", label: "វដ្តគម្រោងបន្ត", sub: "២០២៥–២០២៨", color: c-sand-dark),
      (val: "១១០ រូប", label: "បេក្ខជនរដូវទី ២", sub: "ដាក់ពាក្យស្នើសុំ", color: c-teal),
      (val: "៣០ រូប", label: "ជម្រើសចុងក្រោយ", sub: "រដូវកាលទី ២", color: c-sand-dark),
    ),
    val-size: 18.5pt,
  )

  #v(7mm)
  #clean-title([មាតិកាផែនការយុទ្ធសាស្ត្រ និងការពង្រីកវិសាលភាព], size: 13pt)
  #v(2.5mm)

  #let idx-ch5(code, title, period, pg) = block(
    width: 100%,
    inset: (y: 2.8mm),
    stroke: (bottom: hairline),
  )[
    #grid(
      columns: (11mm, 1fr, 38mm, auto),
      gutter: 2mm,
      align: horizon,
      text(size: 10.5pt, weight: 650, fill: c-sand-dark)[#code],
      text(size: 10.8pt, weight: 500, fill: c-charcoal)[#title],
      align(right)[#text(size: 9.2pt, fill: c-muted)[#period]],
      align(right)[#text(size: 10.5pt, weight: 600, fill: c-teal)[#pg]],
    )
  ]

  #idx-ch5("៥.១", "ចក្ខុវិស័យឆ្ពោះទៅឆ្នាំ២០២៨", "៤ រដូវកាល · ១០០ សហគ្រាស", "៩៣")
  #idx-ch5("៥.២", "សភាពការណ៍ និងវឌ្ឍនភាពរដូវកាលទី ២", "១១០ បេក្ខជន → ៣០ រូប", "៩៣")
  #idx-ch5("៥.៣", "ការផ្សព្វផ្សាយ និងកិច្ចសហការស្ថាប័នបន្ត", "វិទ្យាស្ថាន និងស្រុកស្ទោង", "៩៤")
  #idx-ch5("៥.៤", "យុទ្ធសាស្ត្រពង្រីក ២៥ រាជធានី-ខេត្ត", "ផែនការ ៣ ដំណាក់កាល", "៩៥")

  #v(7mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 5mm,
    focal-photo(
      "/assets/chapters/ch05/ph01_sme_winners.jpg",
      h: 72mm,
      y-min: 0.13,
      y-max: 0.79,
      x-center: 0.50,
      y-center: 0.45,
    ),
    focal-photo(
      "/assets/chapters/ch05/ph02_kpit_exhibition.jpg",
      h: 72mm,
      y-min: 0.02,
      y-max: 0.85,
      x-center: 0.50,
      y-center: 1.42,
    ),
  )
  #photo-caption([សមិទ្ធផល និងការប្តេជ្ញាចិត្តរួមរបស់សហគ្រិនខេត្តកំពង់ធំ និងក្រុមការងារសម្រាប់ការបន្តដំណើរឆ្ពោះទៅឆ្នាំ២០២៨។])
]

// ==============================================================================
// PAGE 93–94: SECTIONS 5.1, 5.2 & 5.3
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: rgb("#FBFBFA"),
  foreground: join-rule(),
  header: ch5-header("ជំពូក ០៥ · ផែនការយុទ្ធសាស្ត្រ", "៥.១ – ៥.២ · ចក្ខុវិស័យ ២០២៨ និងរដូវកាលទី ២"),
  footer: ch5-footer("left", "ចក្ខុវិស័យ ២០២៨ និងវឌ្ឍនភាពរដូវកាលទី ២ (រូបភាពទី១ – ២)"),
)[
  #section-head("៥.១", [ចក្ខុវិស័យឆ្ពោះទៅឆ្នាំ២០២៨])
  #v(2.8mm)
  #narrative[
    គម្រោងនឹងបន្តរៀបចំការប្រកួតប្រជែង និងកម្មវិធីបណ្តុះបណ្តាល #kh-em[រដូវកាលទី ២, ទី ៣ និងទី ៤] ដោយកំណត់គោលដៅបំប៉នសមត្ថភាព និងគាំទ្រសហគ្រាសធុនតូច និងមធ្យមសរុបចំនួន #kh-em[១០០ សហគ្រាស] ឱ្យសម្រេចជោគជ័យត្រឹមឆ្នាំ២០២៨ ដើម្បីបង្កើតជាសហគមន៍ធុរកិច្ចដ៏រឹងមាំក្នុងតំបន់។
  ]

  #v(4.5mm)
  #chart-card(title: "ផែនទីកំណើនសហគ្រាសគោលដៅតាមរដូវកាល (២០២៥–២០២៨)", fig-num: "១")[
    #minimal-hbar(
      (
        (label: "រដូវកាលទី ១ (២០២៥–២០២៦)", val: 20.0, val-kh: "២០ សហគ្រាស", color: c-teal),
        (label: "រដូវកាលទី ២ (២០២៦–២០២៧)", val: 50.0, val-kh: "សរុប ៥០ រូប", color: c-sand-dark),
        (label: "រដូវកាលទី ៣ – ៤ (ត្រឹម ២០២៨)", val: 100.0, val-kh: "១០០ សហគ្រាស", color: c-teal),
      ),
      label-w: 56mm,
      bar-h: 5.2mm,
      gap: 4mm,
      max-val: 100.0,
    )
  ]

  #v(6mm)
  #section-head("៥.២", [សភាពការណ៍ និងវឌ្ឍនភាពរដូវកាលទី ២])
  #v(2.8mm)
  #narrative[
    បន្ទាប់ពីភាពជោគជ័យនៃរដូវកាលទី ១ ការបើកទទួលពាក្យសម្រាប់រដូវកាលទី ២ ទទួលបានការចាប់អារម្មណ៍ខ្ពស់ ដោយមានម្ចាស់អាជីវកម្មដាក់ពាក្យស្នើសុំរហូតដល់ #kh-em[១១០ រូប] ហើយគម្រោងកំពុងចម្រាញ់យកសហគ្រាសសក្តានុពលខ្ពស់ចំនួន #kh-em[៣០ រូបចុងក្រោយ]។
  ]

  #v(4.5mm)
  #chart-card(title: "អត្រាជម្រុះបេក្ខជនរដូវកាលទី ២ (ពីដាក់ពាក្យដល់ជម្រើសចុងក្រោយ)", fig-num: "២")[
    #minimal-hbar(
      (
        (label: "បេក្ខជនដាក់ពាក្យស្នើសុំសរុប", val: 110.0, val-kh: "១១០ រូប", color: c-teal),
        (label: "បេក្ខជនជម្រើសចុងក្រោយ (២៧,៣%)", val: 30.0, val-kh: "៣០ រូប", color: c-sand-dark),
      ),
      label-w: 60mm,
      bar-h: 5.2mm,
      gap: 4mm,
      max-val: 110.0,
    )
  ]

  #v(5.5mm)
  #key-takeaway(
    "សញ្ញាណនៃទំនុកចិត្តខ្ពស់ពីសហគមន៍ធុរកិច្ច",
    "ចំនួនបេក្ខជនដាក់ពាក្យរហូតដល់ ១១០ រូប បង្ហាញពីការទទួលស្គាល់យ៉ាងទូលំទូលាយលើគុណតម្លៃជាក់ស្តែងនៃកម្មវិធីបណ្តុះបណ្តាល និងការគាំទ្របច្ចេកទេសរបស់គម្រោង។",
  )
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: rgb("#FBFBFA"),
  foreground: join-rule(right: true),
  header: ch5-header("៥.៣ · ការផ្សព្វផ្សាយ និងកិច្ចសហការ", "កិច្ចសហប្រតិបត្តិការស្ថាប័នមូលដ្ឋាន"),
  footer: ch5-footer("right", "ការផ្សព្វផ្សាយ និងភាពជាដៃគូស្ថាប័ន"),
)[
  #section-head("៥.៣", [ការផ្សព្វផ្សាយ និងការពង្រីកកិច្ចសហការបន្ត])
  #v(2.8mm)
  #narrative[
    ដើម្បីឱ្យព័ត៌មាននៃគម្រោងបានទៅដល់សហគ្រិននៅតាមមូលដ្ឋាន និងស្រុកឆ្ងាយៗ ក្រុមការងារបានចុះផ្សព្វផ្សាយផ្ទាល់តាមរយៈកិច្ចសហការជិតស្និទ្ធជាមួយស្ថាប័នស្នូលទាំង ៣ ក្នុងខេត្តកំពង់ធំ៖
  ]

  #v(5mm)
  #let partner-row(no, title, desc) = block(
    width: 100%,
    stroke: (bottom: hairline),
    inset: (bottom: 3.5mm),
  )[
    #grid(
      columns: (9mm, 1fr),
      gutter: 3mm,
      align: top,
      text(size: 11.5pt, weight: 650, fill: c-sand-dark)[#no],
      [
        #text(size: 11pt, weight: 600, fill: c-teal)[#title]\
        #v(0.8mm)
        #text(size: 10.2pt, fill: c-charcoal)[#desc]
      ],
    )
  ]

  #stack(
    dir: ttb,
    spacing: 3.5mm,
    partner-row("០១", "រដ្ឋបាលខេត្តកំពង់ធំ", "សម្របសម្រួលគោលនយោបាយ និងតភ្ជាប់បណ្តាញរដ្ឋបាលក្រុង-ស្រុកទូទាំងខេត្តកំពង់ធំ។"),
    partner-row("០២", "វិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ", "ប្រើប្រាស់គ្រឹះស្ថានអប់រំបច្ចេកទេសជាមជ្ឈមណ្ឌលប្រជុំផ្សព្វផ្សាយ និងគាំទ្រជំនាញបច្ចេកទេសដល់សហគ្រិន។"),
    partner-row("០៣", "រដ្ឋបាលស្រុកស្ទោង និងមូលដ្ឋានជនបទ", "ចុះផ្សព្វផ្សាយផ្ទាល់នៅសាលាស្រុកស្ទោង ដើម្បីផ្តល់ឱកាសស្មើភាពដល់សិប្បកម្ម និងអាជីវកម្មនៅស្រុកឆ្ងាយៗ។"),
  )

  #v(6mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 5mm,
    focal-photo(
      "/assets/training/fieldVisit/image copy 12.png",
      h: 88mm,
      y-min: 0.04,
      y-max: 0.79,
      x-center: 0.50,
      y-center: 0.42,
    ),
    focal-photo(
      "/assets/chapters/ch05/ph03_district_outreach.jpg",
      h: 88mm,
      y-min: 0.0,
      y-max: 1.0,
      x-center: 0.575,
      y-center: 0.5,
    ),
  )
  #photo-caption([សកម្មភាពចុះផ្សព្វផ្សាយ និងកិច្ចប្រជុំពិភាក្សាជាមួយអាជ្ញាធរមូលដ្ឋាន គ្រឹះស្ថានអប់រំ និងសហគ្រិនក្នុងខេត្តកំពង់ធំ។])

  #v(6mm)
  #key-takeaway(
    "គំរូប្រព័ន្ធអេកូឡូស៊ីថ្នាក់មូលដ្ឋានដែលអាចពង្រីកបាន",
    "កិច្ចសហការរវាងរដ្ឋបាលខេត្ត វិទ្យាស្ថានបច្ចេកទេស និងអាជ្ញាធរស្រុក បានបង្កើតជាគំរូសហប្រតិបត្តិការដ៏មានប្រសិទ្ធភាព សម្រាប់ផ្ទេរបទពិសោធន៍ទៅកាន់បណ្តាខេត្តដទៃទៀត។",
  )
]

// ==============================================================================
// PAGE 95–96: SECTION 5.4 NATIONAL EXPANSION & 4 KEY SUCCESS FACTORS
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: rgb("#FBFBFA"),
  foreground: join-rule(),
  header: ch5-header("ជំពូក ០៥ · ផែនការយុទ្ធសាស្ត្រ", "៥.៤ · យុទ្ធសាស្ត្រពង្រីក ២៥ រាជធានី-ខេត្ត"),
  footer: ch5-footer("left", "ផែនការពង្រីក ៣ ដំណាក់កាលទូទាំងប្រទេស"),
)[
  #section-head("៥.៤", [យុទ្ធសាស្ត្រពង្រីកទៅកាន់ ២៥ រាជធានី-ខេត្ត])
  #v(2.8mm)
  #narrative[
    ផ្អែកលើមូលដ្ឋានគ្រឹះ និងបទពិសោធន៍ជោគជ័យពីខេត្តកំពង់ធំ គម្រោង InnoLab មានសក្តានុពលខ្ពស់ក្នុងការពង្រីកវិសាលភាពទៅកាន់ #kh-em[២៥ រាជធានី-ខេត្ត] តាមរយៈផែនការយុទ្ធសាស្ត្រ ៣ ដំណាក់កាល៖
  ]

  #v(5.5mm)
  #let phase-row(target, period, stage-title, desc, accent) = block(
    width: 100%,
    stroke: (bottom: hairline),
    inset: (bottom: 4.5mm),
  )[
    #grid(
      columns: (30mm, 1fr),
      gutter: 5mm,
      align: top,
      block(
        width: 100%,
        stroke: (top: 0.6pt + accent),
        inset: (top: 2mm),
      )[
        #align(center)[
          #text(size: 19pt, weight: 650, fill: accent)[#target]\
          #v(0.8mm)
          #text(size: 9pt, weight: 600, fill: c-muted)[#period]
        ]
      ],
      [
        #text(size: 12.5pt, weight: 600, fill: c-teal)[#stage-title]\
        #v(1.2mm)
        #narrative(size: 10.8pt, leading: 9.5pt)[#desc]
      ],
    )
  ]

  #stack(
    dir: ttb,
    spacing: 4.5mm,
    phase-row(
      "៤ ខេត្ត",
      "២០២៦–២០២៨",
      "ដំណាក់កាលទី ១ · ការកសាងមជ្ឈមណ្ឌលតំបន់",
      "បន្តអនុវត្តរដូវកាលទី ២–៤ នៅខេត្តកំពង់ធំ និងបង្កើតមជ្ឈមណ្ឌលតំបន់ចំនួន ៣–៤ កន្លែងបន្ថែម ដូចជាខេត្តសៀមរាប ព្រះវិហារ និងកំពង់ចាម។",
      c-teal,
    ),
    phase-row(
      "១៥ ខេត្ត",
      "២០២៩–២០៣១",
      "ដំណាក់កាលទី ២ · ការពង្រីកតាមទម្រង់កូនកាត់",
      "ពង្រីកការគ្របដណ្តប់ដល់ ១០–១៥ ខេត្តបន្ថែម តាមរយៈកម្មវិធីបណ្តុះបណ្តាលរួមគ្នាជាមួយបណ្តាញគ្រឹះស្ថានអប់រំបច្ចេកទេស (TVET) តាមបណ្តាខេត្ត។",
      c-sand-dark,
    ),
    phase-row(
      "២៥ ខេត្ត",
      "ក្រោយ ២០៣១",
      "ដំណាក់កាលទី ៣ · បណ្តាញនវានុវត្តន៍ថ្នាក់ជាតិ",
      "ធានាវត្តមានគម្រោង InnoLab គ្រប់ ២៥ រាជធានី-ខេត្ត ដើម្បីចងក្រងជាបណ្តាញសហគ្រិននវានុវត្តន៍ជាតិ និងវេទិកាប្រកួតប្រជែងថ្នាក់ជាតិ។",
      c-teal,
    ),
  )

  #v(6mm)
  #focal-photo(
    "/assets/chapters/ch05/ph04_interprovince_tour.jpg",
    h: 106mm,
    y-min: 0.20,
    y-max: 0.76,
    x-center: 0.50,
    y-center: 0.48,
  )
  #photo-caption([ការផ្លាស់ប្តូរបទពិសោធន៍រវាងសហគ្រាសគំរូក្នុងដំណើរទស្សនកិច្ចសិក្សាអន្តរខេត្ត។])
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: rgb("#FBFBFA"),
  foreground: join-rule(right: true),
  header: ch5-header("៥.៤ · យុទ្ធសាស្ត្រពង្រីក ២៥ រាជធានី-ខេត្ត", "កត្តាគន្លឹះដើម្បីធានាភាពជោគជ័យ"),
  footer: ch5-footer("right", "កត្តាគន្លឹះដើម្បីធានាភាពជោគជ័យ"),
)[
  #clean-title([កត្តាគន្លឹះទាំង ៤ ដើម្បីធានាភាពជោគជ័យ និងនិរន្តរភាព], size: 19pt)
  #v(3mm)
  #narrative[
    ដើម្បីឱ្យផែនការពង្រីកវិសាលភាពពីខេត្តកំពង់ធំ ទៅកាន់ខេត្តទាំង ២៥ រាជធានី-ខេត្ត សម្រេចបានជោគជ័យ និងមាននិរន្តរភាពយូរអង្វែង គម្រោងបានកំណត់កត្តាគន្លឹះចំនួន ៤ ដូចខាងក្រោម៖
  ]

  #v(5.5mm)
  #let factor-card(icon-name, num, tag, title, desc, accent) = block(
    width: 100%,
    stroke: (top: 0.55pt + accent),
    inset: (top: 3.5mm),
  )[
    #grid(
      columns: (9mm, 1fr),
      gutter: 3mm,
      align: top,
      lucide(icon-name, color: accent, size: 18pt),
      [
        #text(size: 9pt, weight: 600, fill: c-sand-dark)[កត្តាទី #num · #tag]\
        #v(1mm)
        #text(size: 11.5pt, weight: 650, fill: c-teal)[#title]\
        #v(1.2mm)
        #set par(leading: 9pt, justify: false)
        #text(size: 10.2pt, fill: c-charcoal)[#desc]
      ],
    )
  ]

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 7mm,
    row-gutter: 6mm,
    align: top,
    factor-card(
      "handshake",
      "០១",
      "ស្ថាប័ន និងគោលនយោបាយ",
      "ភាពជាដៃគូរដ្ឋ និងឯកជន (PPP)",
      "សហការជិតស្និទ្ធជាមួយមន្ទីរឧស្សាហកម្ម វិទ្យាសាស្ត្រ បច្ចេកវិទ្យា និងនវានុវត្តន៍ (MISTI) និងរដ្ឋបាលខេត្ត។",
      c-teal,
    ),
    factor-card(
      "landmark",
      "០២",
      "និរន្តរភាពហិរញ្ញវត្ថុ",
      "ការកៀរគរធនធានហិរញ្ញវត្ថុ",
      "កៀរគរការគាំទ្រពីដៃគូអភិវឌ្ឍន៍ និងមូលនិធិអភិវឌ្ឍន៍សហគ្រាស (EDF) សម្រាប់ទ្រទ្រង់ប្រតិបត្តិការ។",
      c-sand-dark,
    ),
    factor-card(
      "users",
      "០៣",
      "ធនធានមនុស្សមូលដ្ឋាន",
      "ការកសាងក្រុមគ្រូបង្គោលប្រចាំតំបន់",
      "បណ្តុះបណ្តាលអ្នកជំនាញ និងទីប្រឹក្សាប្រចាំខេត្ត ដើម្បីបន្តផ្ទេរចំណេះដឹងដល់សហគ្រាសមូលដ្ឋាន។",
      c-sand-dark,
    ),
    factor-card(
      "target",
      "០៤",
      "អត្តសញ្ញាណតំបន់",
      "ការសម្របតាមបរិបទសេដ្ឋកិច្ចខេត្ត",
      "រៀបចំកម្មវិធីឱ្យស្របតាមសក្តានុពលផលិតផល និងអត្តសញ្ញាណជាក់ស្តែងនៃខេត្តនីមួយៗ។",
      c-teal,
    ),
  )

  #v(6.5mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 5mm,
    focal-photo(
      "/assets/chapters/ch05/ph05_ecosystem_leaders.jpg",
      h: 66mm,
      y-min: 0.215,
      y-max: 0.8,
      x-center: 0.50,
      y-center: 0.5,
    ),
    focal-photo(
      "/assets/chapters/ch05/ph06_auditorium_partners.jpg",
      h: 66mm,
      y-min: 0.13,
      y-max: 0.79,
      x-center: 0.50,
      y-center: 0.48,
    ),
  )
  #photo-caption([ក្រុមការងារ មន្ត្រីជំនាញ និងសហគ្រិនក្នុងបរិយាកាសសហប្រតិបត្តិការឆ្ពោះទៅពង្រីកប្រព័ន្ធអេកូឡូស៊ីនវានុវត្តន៍ឆ្នាំ២០២៦–២០២៨។])

  #v(5.5mm)
  #block(
    width: 100%,
    stroke: (top: 0.55pt + c-sand-dark),
    inset: (top: 3.2mm),
  )[
    #align(center)[
      #text(size: 9pt, weight: 600, fill: c-sand-dark)[ប្រព័ន្ធអេកូឡូស៊ីភាពជាដៃគូយុទ្ធសាស្ត្រ · ២០២៦–២០២៨]\
      #v(0.8mm)
      #text(size: 10.8pt, weight: 650, fill: c-teal)[កិច្ចសហការគាំទ្រដោយ SDF, KE, រដ្ឋបាលខេត្តកំពង់ធំ និង ASIP]
    ]
  ]
]
