#import "../styles.typ": *

// ==============================================================================
// Chapter 5 Editorial Design · Folios ៩១–៩៦ · 6 Pages
// 100% Native Editable Typst Roadmaps & Charts · Zero Static Diagram Images
// Strict Kantumruy Pro 12pt Narrative · Khmer-Only Identity · Balanced Spreads
// ==============================================================================

#let c-teal = rgb("#114554")
#let c-teal-mid = rgb("#1E6478")
#let c-teal-dark = rgb("#0A2B35")
#let c-sand = rgb("#B39246")
#let c-sand-dark = rgb("#B39246")
#let c-sand-light = rgb("#D8B86C")
#let c-paper = rgb("#F7F7F3")
#let c-track = rgb("#ECECE6")
#let c-pre = rgb("#9AA3A8")
#let c-charcoal = rgb("#2B2D2F")
#let c-muted = rgb("#5A5E63")
#let c-white = rgb("#FFFFFF")
#let kpi-stroke = 0.45pt + c-charcoal.transparentize(72%)
#let photo-stroke = 0.5pt + c-sand-dark.transparentize(30%)

#let font-display = "Kantumruy Pro"
#let font-body = "Kantumruy Pro"

#set text(font: "Kantumruy Pro", size: 12pt, weight: 400, fill: c-charcoal, lang: "km")
#set par(leading: 10.5pt, spacing: 10.5pt, justify: false)

#let body-leading = 10.5pt
#let section-leading = 11pt
#let caption-leading = 6.5pt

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

#let lucide(name, color: c-teal, size: 14pt) = {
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

#let caption-txt(content) = {
  set par(leading: caption-leading, justify: false)
  text(size: 9.5pt, weight: 400, fill: c-muted)[#content]
}

#let ch5-header(left-txt, right-txt) = {
  grid(
    columns: (1fr, auto),
    align: horizon,
    text(font: font-display, size: 9.0pt, fill: c-muted)[#left-txt],
    text(font: font-body, size: 9.0pt, fill: c-muted)[#right-txt],
  )
}

#let ch5-footer(side, section-txt, dark: false) = {
  context {
    let p-kh = to-khmer-num(counter(page).get().first())
    let num-col = if dark { white } else { c-teal }
    let txt-col = if dark { white } else { c-muted }
    if side == "left" {
      grid(
        columns: (auto, 1fr),
        align: horizon,
        text(font: font-display, size: 9.5pt, weight: 400, fill: num-col)[#p-kh],
        align(right)[#text(font: font-body, size: 9.0pt, fill: txt-col)[#section-txt]],
      )
    } else {
      grid(
        columns: (1fr, auto),
        align: horizon,
        text(font: font-body, size: 9.0pt, fill: txt-col)[#section-txt],
        text(font: font-display, size: 9.5pt, weight: 400, fill: num-col)[#p-kh],
      )
    }
  }
}

#let join-rule(right: false, dark: false) = place(top + left, dx: if right { 0mm } else { 22mm }, dy: 274mm)[
  #line(length: 188mm, stroke: 0.55pt + if dark { c-sand-light } else { c-sand-dark.transparentize(40%) })
]

#let section-head(num-label, title) = {
  grid(
    columns: (auto, 1fr),
    gutter: 3.5mm,
    align: top,
    text(font: font-display, size: 19pt, weight: 650, fill: c-teal)[#num-label],
    [
      #set par(leading: section-leading, justify: false)
      #text(font: font-display, size: 19pt, weight: 650, fill: c-teal)[#title]
    ],
  )
}

#let sub-title(title, size: 13.5pt, color: c-teal) = {
  set par(leading: 7.8pt, justify: false)
  text(font: font-display, size: size, weight: 600, fill: color)[#title]
}

#let doc-photo(img-path, w: 100%, h: 52mm, align-pos: top + center) = {
  block(width: w, height: h, fill: white, stroke: photo-stroke, clip: true, below: 0pt)[
    #place(align-pos)[
      #image(img-path, width: 100%, height: 100%, fit: "cover")
    ]
  ]
}

#let focal-photo(
  img-path,
  w: 100%,
  h: 52mm,
  aspect: 1.5,
  x-min: 0.0,
  x-max: 1.0,
  y-min: 0.0,
  y-max: 1.0,
  x-center: 0.5,
  y-center: 0.5,
  fill: white,
  stroke: photo-stroke,
  cap: none,
) = {
  block(width: w, height: h, fill: fill, stroke: stroke, clip: true, below: 0pt)[
    #layout(avail => {
      let bw = avail.width
      let bh = h
      let x-span = calc.max(0.05, x-max - x-min)
      let y-span = calc.max(0.05, y-max - y-min)
      let img-w = calc.max(bw / x-span, aspect * bh / y-span)
      let img-h = img-w / aspect

      let x-left-ideal = x-center * img-w - bw / 2
      let x-left-min = x-min * img-w
      let x-left-max = x-max * img-w - bw
      let x-left = calc.max(x-left-min, calc.min(x-left-max, x-left-ideal))

      let y-top-ideal = y-center * img-h - bh / 2
      let y-top-min = y-min * img-h
      let y-top-max = y-max * img-h - bh
      let y-top = calc.max(y-top-min, calc.min(y-top-max, y-top-ideal))

      place(top + left, dx: -x-left, dy: -y-top)[
        #image(img-path, width: img-w, height: img-h)
      ]
    })
  ]
  if cap != none [
    #v(3.2mm)
    #set par(leading: 6.5pt, justify: false)
    #text(font: font-body, size: 9pt, fill: c-muted)[#cap]
  ]
}

#let placeholder-slot(num, current-img, issue-tag, needed-desc, box-w: 100%, box-h: 48mm) = {
  block(
    width: box-w,
    height: box-h,
    fill: rgb("#EEF3F4"),
    stroke: (paint: c-teal, thickness: 1pt, dash: "dashed"),
    radius: 1.5mm,
    inset: (x: 3.5mm, y: 2.5mm),
    below: 0pt,
  )[
    #text(size: 8pt, weight: 650, fill: c-teal)[PLACEHOLDER #num]
    #h(1.2mm)
    #text(size: 7.4pt, weight: 600, fill: rgb("#922E3E"))[· #issue-tag]
    #linebreak()
    #text(size: 7pt, fill: c-muted)[រូបចាស់៖ #current-img]
    #v(1fr)
    #align(center)[
      #set par(leading: 5.5pt, justify: false)
      #text(size: 8pt, weight: 600, fill: c-teal)[ជំនួសរូបភាពថ្មីនៅទីនេះ]
      #linebreak()
      #text(size: 7.6pt, fill: c-charcoal)[#needed-desc]
    ]
    #v(1fr)
  ]
}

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

#let native-hbar(rows, label-w: 50mm, bar-h: 5.8mm, gap: 3.5mm, max-val: 100.0) = {
  stack(
    dir: ttb,
    spacing: gap,
    ..rows.map(r => {
      let pct-w = calc.min(100%, (r.val / max-val) * 100%)
      grid(
        columns: (label-w, 1fr, 34mm),
        gutter: 3mm,
        align: (left + horizon, horizon, right + horizon),
        [
          #text(size: 10.2pt, weight: 600, fill: c-charcoal)[#r.label]
          #if "sub" in r and r.sub != none [
            \ #text(size: 9.2pt, fill: c-muted)[#r.sub]
          ]
        ],
        box(width: 100%, height: bar-h, fill: c-track)[
          #place(left + horizon, rect(width: pct-w, height: bar-h, fill: r.color, stroke: none))
        ],
        text(size: 10.5pt, weight: 650, fill: r.color)[#r.val-kh],
      )
    })
  )
}

#let margin-left-page = (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm)
#let margin-right-page = (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm)

// ==============================================================================
// SPREAD 01 — FOLIOS ៩១–៩២: MONUMENTAL OPENER + STRATEGIC ROADMAP INDEX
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
  fill: white,
  foreground: join-rule(right: true),
  header: none,
  footer: ch5-footer("right", "ទិដ្ឋភាពផែនការយុទ្ធសាស្ត្រ · ជំពូក ០៥"),
)[
  #v(4mm)
  #narrative[
    ផ្អែកលើលទ្ធផលជោគជ័យ និងមេរៀនបទពិសោធន៍ដែលបានប្រមូលផ្តុំពីការអនុវត្តគម្រោងក្នុងរដូវកាលទី ១ គម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ (InnoLab Kampong Thom) បានរៀបចំ និងដាក់ចេញនូវផែនការយុទ្ធសាស្ត្ររយៈពេលមធ្យម សម្រាប់ឆ្នាំ២០២៦ ដល់ឆ្នាំ២០២៨ ក្នុងគោលបំណងបន្តពង្រីកវិសាលភាព ឥទ្ធិពល និងធានានិរន្តរភាពនៃការអភិវឌ្ឍប្រព័ន្ធអេកូឡូស៊ីនវានុវត្តន៍ក្នុងខេត្ត។
  ]

  #v(7mm)
  #sub-title([មាតិកាផែនការយុទ្ធសាស្ត្រ និងការពង្រីកវិសាលភាព])
  #v(2.5mm)

  #let idx-ch5(code, title, period, pg) = block(
    width: 100%,
    inset: (y: 2.7mm),
    stroke: (bottom: 0.4pt + c-charcoal.transparentize(82%)),
  )[
    #grid(
      columns: (11mm, 1fr, 34mm, auto),
      gutter: 2mm,
      align: horizon,
      text(size: 11pt, weight: 600, fill: c-sand-dark)[#code],
      text(size: 11pt, weight: 500, fill: c-charcoal)[#title],
      align(right)[#text(size: 9.5pt, fill: c-muted)[#period]],
      align(right)[#text(size: 10.5pt, weight: 600, fill: c-teal)[#pg]],
    )
  ]

  #idx-ch5("៥.១", "ចក្ខុវិស័យឆ្ពោះទៅឆ្នាំ២០២៨", "៤ រដូវកាល · ១០០ SMEs", "៩៣")
  #idx-ch5("៥.២", "សភាពការណ៍ និងវឌ្ឍនភាពរដូវកាលទី ២", "១១០ បេក្ខជន → ៣០ រូប", "៩៣")
  #idx-ch5("៥.៣", "ការផ្សព្វផ្សាយ និងកិច្ចសហការស្ថាប័នបន្ត", "វិទ្យាស្ថាន និងស្រុកស្ទោង", "៩៤")
  #idx-ch5("៥.៤", "យុទ្ធសាស្ត្រពង្រីក ២៥ រាជធានី-ខេត្ត", "ដំណាក់កាល ១ – ៣", "៩៥")

  #v(8mm)
  #sub-title([គោលដៅគន្លឹះនៃផែនការរយៈពេលមធ្យម ២០២៦–២០២៨])
  #v(6mm)

  #let kpi-col(val, lbl, accent) = block(
    width: 100%,
    stroke: (top: 1.5pt + accent),
    inset: (top: 2.5mm, bottom: 1.5mm),
  )[
    #text(size: 19pt, weight: 650, fill: accent)[#val]\
    #v(0.6mm)
    #set par(leading: 7.5pt, justify: false)
    #text(size: 9.2pt, fill: c-muted)[#lbl]
  ]

  #grid(
    columns: (1fr, 1fr, 1fr, 1fr),
    gutter: 3.5mm,
    kpi-col("១០០", "គោលដៅសហគ្រិនត្រឹម ២០២៨", c-teal),
    kpi-col("៤ រដូវ", "វដ្តគម្រោងបន្តបន្ទាប់", c-sand-dark),
    kpi-col("១១០", "បេក្ខជនរដូវកាលទី ២", c-teal),
    kpi-col("៣០ រូប", "បេក្ខជនជម្រុះចុងក្រោយ", c-sand-dark),
  )

  #v(8.5mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 5mm,
    focal-photo(
      "/assets/chapters/ch05/ph01_sme_winners.jpg",
      h: 52mm,
      y-min: 0.13,
      y-max: 0.79,
      x-center: 0.50,
      y-center: 0.45,
    ),
    focal-photo(
      "/assets/chapters/ch05/ph02_kpit_exhibition.jpg",
      h: 52mm,
      y-min: 0.02,
      y-max: 0.95,
      x-center: 0.50,
      y-center: 0.42,
    ),
  )
  #v(3.2mm)
  #caption-txt[សមិទ្ធផល និងការប្តេជ្ញាចិត្តរួមរបស់សហគ្រិនខេត្តកំពង់ធំ និងក្រុមការងារសម្រាប់ការបន្តដំណើរឆ្ពោះទៅឆ្នាំ២០២៨។]
]

// ==============================================================================
// SPREAD 02 — FOLIOS ៩៣–៩៤: SECTIONS ៥.១, ៥.២ & ៥.៣
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: white,
  foreground: join-rule(),
  header: ch5-header("ជំពូក ០៥ · ផែនការយុទ្ធសាស្ត្រ", "៥.១ – ៥.២ · ចក្ខុវិស័យ ២០២៨ និងរដូវកាលទី ២"),
  footer: ch5-footer("left", "ចក្ខុវិស័យ ២០២៨ និងរដូវកាលទី ២"),
)[
  #section-head("៥.១", [ចក្ខុវិស័យឆ្ពោះទៅឆ្នាំ២០២៨])
  #v(2.5mm)
  #narrative[
    យោងតាមអនុសាសន៍ដឹកនាំ និងទិសដៅយុទ្ធសាស្ត្ររយៈពេលវែង គម្រោង InnoLab Kampong Thom នឹងបន្តពង្រីកសកម្មភាពរបស់ខ្លួនដោយរៀបចំឱ្យមានការប្រកួតប្រជែង និងកម្មវិធីបណ្តុះបណ្តាលបន្តបន្ទាប់ រួមមាន #kh-em[រដូវកាលទី ២, ទី ៣ និងទី ៤]។ តាមរយៈការពង្រីកដំណាក់កាលទាំងនេះ គម្រោងមានគោលដៅយ៉ាងមុតមាំក្នុងការបណ្តុះបណ្តាល ពង្រឹងសមត្ថភាព និងគាំទ្រសហគ្រិន និងសហគ្រាសធុនតូច និងមធ្យម (SMEs) សរុបចំនួន #kh-em[១០០ រូប/អាជីវកម្ម] ឱ្យបានសម្រេចជោគជ័យត្រឹមឆ្នាំ២០២៨ ដែលអាចបង្កើតជាសហគមន៍ធុរកិច្ចដ៏រឹងមាំ និងមានកិច្ចសហការគ្នាល្អក្នុងតំបន់។
  ]

  #v(7mm)
  #block(
    width: 100%,
    stroke: (
      top: 0.45pt + c-charcoal.transparentize(72%),
      bottom: 0.45pt + c-charcoal.transparentize(72%),
    ),
    inset: (x: 0mm, y: 3mm),
  )[
    #text(size: 10.5pt, weight: 600, fill: c-teal)[ផែនទីកំណើនសហគ្រាសគោលដៅតាមរដូវកាល (២០២៥–២០២៨)]
    #v(2.8mm)
    #native-hbar(
      (
        (label: "រដូវកាលទី ១ (២០២៥–២០២៦)", sub: "សម្រេច ១០០% · មូលដ្ឋានគ្រឹះគំរូ", val: 20.0, val-kh: "២០ សហគ្រាស", color: c-teal),
        (label: "រដូវកាលទី ២ (២០២៦–២០២៧)", sub: "កំពុងជ្រើសរើស · បង្កើន +៣០ បន្ថែម", val: 50.0, val-kh: "សរុប ៥០ រូប", color: c-sand-dark),
        (label: "រដូវកាលទី ៣ – ៤ (ដល់ ២០២៨)", sub: "ពង្រីកជាលំដាប់ · គោលដៅពេញលេញ", val: 100.0, val-kh: "១០០ សហគ្រាស", color: c-teal-mid),
      ),
      label-w: 56mm,
      bar-h: 5.5mm,
      gap: 3.2mm,
      max-val: 105.0,
    )
  ]

  #v(8mm)
  #section-head("៥.២", [សភាពការណ៍ និងវឌ្ឍនភាពនៃការរៀបចំរដូវកាលទី ២])
  #v(2.5mm)
  #narrative[
    បន្ទាប់ពីទទួលបានការគាំទ្រ និងការចាប់អារម្មណ៍ខ្លាំងលើរដូវកាលទី ១ ដំណើរការរៀបចំរដូវកាលទី ២ ទទួលបានសញ្ញាវិជ្ជមានយ៉ាងខ្លាំង៖ មានសហគ្រាស និងម្ចាស់អាជីវកម្មចាប់អារម្មណ៍ដាក់ពាក្យស្នើសុំរហូតដល់ #kh-em[១១០ រូប] ហើយបច្ចុប្បន្នគម្រោងកំពុងវាយតម្លៃ និងចម្រាញ់យកសហគ្រាសសក្តានុពលខ្ពស់ចំនួន #kh-em[៣០ រូបចុងក្រោយ]។
  ]

  #v(6.5mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 5mm,
    block(width: 100%, stroke: (top: 1.5pt + c-teal), inset: (top: 2.5mm))[
      #text(size: 10pt, weight: 600, fill: c-teal)[ការដាក់ពាក្យស្នើសុំរដូវកាលទី ២]\
      #text(size: 18pt, weight: 650, fill: c-teal)[១១០ រូប]\
      #text(size: 9pt, fill: c-muted)[កើនឡើងនៃទំនុកចិត្តលើតម្លៃគម្រោង]
    ],
    block(width: 100%, stroke: (top: 1.5pt + c-sand-dark), inset: (top: 2.5mm))[
      #text(size: 10pt, weight: 600, fill: c-sand-dark)[ការជ្រើសរើសបេក្ខជនចុងក្រោយ]\
      #text(size: 18pt, weight: 650, fill: c-sand-dark)[៣០ រូប (២៧,៣%)]\
      #text(size: 9pt, fill: c-muted)[ចម្រាញ់សម្រាប់ការបណ្តុះបណ្តាល]
    ],
  )

  #v(7mm)
  #block(
    width: 100%,
    stroke: (
      top: 0.45pt + c-charcoal.transparentize(72%),
      bottom: 0.45pt + c-charcoal.transparentize(72%),
    ),
    inset: (x: 0mm, y: 3mm),
  )[
    #text(size: 10pt, weight: 600, fill: c-teal)[អត្រាជម្រុះបេក្ខជនរដូវកាលទី ២ (ពីដាក់ពាក្យ → ៣០ រូបចុងក្រោយ)]
    #v(2.5mm)
    #native-hbar(
      (
        (label: "បេក្ខជនដាក់ពាក្យស្នើសុំសរុប", val: 100.0, val-kh: "១១០ រូប", color: c-teal),
        (label: "បេក្ខជនជម្រើសចុងក្រោយ (២៧,៣%)", val: 27.3, val-kh: "៣០ រូប", color: c-sand-dark),
      ),
      label-w: 58mm,
      bar-h: 5.2mm,
      gap: 3mm,
      max-val: 105.0,
    )
  ]
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: white,
  foreground: join-rule(right: true),
  header: ch5-header("៥.៣ · ការផ្សព្វផ្សាយ និងកិច្ចសហការ", "កិច្ចសហប្រតិបត្តិការស្ថាប័នមូលដ្ឋាន"),
  footer: ch5-footer("right", "ការផ្សព្វផ្សាយ និងភាពជាដៃគូស្ថាប័ន"),
)[
  #section-head("៥.៣", [សកម្មភាពផ្សព្វផ្សាយ និងការពង្រីកកិច្ចសហការបន្ត])
  #v(2.5mm)
  #narrative[
    ដើម្បីធានាថាព័ត៌មានស្តីពីគម្រោងបានហូរចូលដល់មូលដ្ឋាន និងទាក់ទាញសហគ្រិនដែលស្ថិតនៅស្រុកឆ្ងាយៗ ក្រុមការងារគម្រោងបានចុះអនុវត្តសកម្មភាពផ្សព្វផ្សាយយ៉ាងសកម្ម តាមរយៈកិច្ចសហការជិតស្និទ្ធជាមួយស្ថាប័នរដ្ឋ អាជ្ញាធរមូលដ្ឋាន គ្រឹះស្ថានអប់រំ និងស្ថាប័នពាក់ព័ន្ធ ដើម្បីកសាងប្រព័ន្ធអេកូឡូស៊ីនវានុវត្តន៍ថ្នាក់មូលដ្ឋានឱ្យកាន់តែរស់រវើក និងបរិយាបន្ន។
  ]

  #v(4mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 5mm,
    block(width: 100%, stroke: (top: 1.2pt + c-teal), inset: (top: 2.5mm, bottom: 1mm))[
      #text(size: 10.5pt, weight: 600, fill: c-teal)[១. វិទ្យាស្ថានពហុបច្ចេកទេសខេត្ត]\
      #v(1.2mm)
      #set par(leading: 10pt, justify: false)
      #text(size: 9.8pt, fill: c-charcoal)[
        សហការរៀបចំកិច្ចប្រជុំផ្សព្វផ្សាយផ្ទាល់ និងប្រើប្រាស់គ្រឹះស្ថានអប់រំបច្ចេកទេសជាមជ្ឈមណ្ឌលតភ្ជាប់សហគ្រិនក្នុងខេត្ត។
      ]
    ],
    block(width: 100%, stroke: (top: 1.2pt + c-sand-dark), inset: (top: 2.5mm, bottom: 1mm))[
      #text(size: 10.5pt, weight: 600, fill: c-sand-dark)[២. រដ្ឋបាលស្រុកស្ទោង និងមូលដ្ឋាន]\
      #v(1.2mm)
      #set par(leading: 10pt, justify: false)
      #text(size: 9.8pt, fill: c-charcoal)[
        ចុះផ្សព្វផ្សាយផ្ទាល់នៅសាលាស្រុកស្ទោង ដើម្បីផ្តល់ឱកាសស្មើភាពដល់ម្ចាស់សិប្បកម្ម និងអាជីវកម្មនៅតាមស្រុកឆ្ងាយៗ។
      ]
    ],
  )

  #v(4.5mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 5mm,
    focal-photo(
      "/assets/training/fieldVisit/image copy 12.png",
      h: 52mm,
      y-min: 0.04,
      y-max: 0.79,
      x-center: 0.50,
      y-center: 0.42,
    ),
    focal-photo(
      "/assets/chapters/ch05/ph03_district_outreach.jpg",
      h: 52mm,
      y-min: 0.03,
      y-max: 0.96,
      x-center: 0.50,
      y-center: 0.44,
    ),
  )
  #v(3.2mm)
  #caption-txt[សកម្មភាពចុះផ្សព្វផ្សាយ និងកិច្ចប្រជុំពិភាក្សាជាមួយអាជ្ញាធរមូលដ្ឋាន គ្រឹះស្ថានអប់រំ និងសហគ្រិនក្នុងខេត្តកំពង់ធំ។]

  #v(5mm)
  #block(width: 100%, stroke: (left: 2pt + c-teal), inset: (left: 3.5mm, y: 1.8mm))[
    #narrative(size: 11.2pt, leading: 9.8pt, fill: c-muted)[
      កិច្ចសហការរវាងរដ្ឋបាលខេត្ត វិទ្យាស្ថានពហុបច្ចេកទេស និងអាជ្ញាធរស្រុក បានក្លាយជាមូលដ្ឋានគ្រឹះសម្រាប់ផ្ទេរបទពិសោធន៍ប្រព័ន្ធអេកូឡូស៊ីនវានុវត្តន៍ទៅកាន់តំបន់ផ្សេងៗទៀតនៅទូទាំងប្រទេស។
    ]
  ]

  #v(5mm)
  #block(width: 100%, stroke: (top: 1.5pt + c-sand-dark), inset: (top: 3mm))[
    #text(size: 10.5pt, weight: 600, fill: c-teal)[ស្ថាប័ន និងដៃគូស្នូលក្នុងយុទ្ធនាការផ្សព្វផ្សាយមូលដ្ឋាន]\
    #v(2.5mm)
    #grid(
      columns: (1fr, 1fr, 1fr),
      gutter: 4mm,
      [
        #text(size: 9.5pt, weight: 600, fill: c-teal)[រដ្ឋបាលខេត្តកំពង់ធំ]\
        #text(size: 9.2pt, fill: c-muted)[សម្របសម្រួលគោលនយោបាយ និងបណ្តាញស្រុក]
      ],
      [
        #text(size: 9.5pt, weight: 600, fill: c-sand-dark)[វិទ្យាស្ថាន TVET]\
        #text(size: 9.2pt, fill: c-muted)[ទីតាំងប្រជុំ និងការគាំទ្រជំនាញបច្ចេកទេស]
      ],
      [
        #text(size: 9.5pt, weight: 600, fill: c-teal)[រដ្ឋបាលស្រុកគោលដៅ]\
        #text(size: 9.2pt, fill: c-muted)[កៀរគរសហគ្រិន និងសិប្បកម្មជនបទ]
      ],
    )
  ]
]

// ==============================================================================
// SPREAD 03 — FOLIOS ៩៥–៩៦: SECTION ៥.៤ NATIONAL EXPANSION & CLOSING KPI SUMMARY
// Confirmed White Editorial Stat Sheet + 2x2 Lucide Icon Factor Matrix
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: white,
  foreground: join-rule(),
  header: ch5-header("ជំពូក ០៥ · ផែនការយុទ្ធសាស្ត្រ", "៥.៤ · យុទ្ធសាស្ត្រពង្រីក ២៥ រាជធានី-ខេត្ត"),
  footer: ch5-footer("left", "ផែនការពង្រីក ៣ ដំណាក់កាលទូទាំងប្រទេស"),
)[
  #v(1mm)
  #section-head("៥.៤", [សក្តានុពល និងយុទ្ធសាស្ត្រពង្រីកទៅ ២៥ រាជធានី-ខេត្ត])
  #v(2.5mm)
  #narrative[
    ផ្អែកលើមូលដ្ឋានគ្រឹះ ជោគជ័យ និងមេរៀនបទពិសោធន៍ពីខេត្តកំពង់ធំ គម្រោង InnoLab គឺ «មានសក្តានុពល និងលទ្ធភាពខ្ពស់ក្នុងការពង្រីកខ្លួនទៅកាន់ខេត្តទាំង ២៥ រាជធានី-ខេត្ត» តាមរយៈផែនការ ៣ ដំណាក់កាល៖
  ]

  #v(5mm)
  #let stat-phase(num, yrs, title, desc, accent) = grid(
    columns: (28mm, 1fr),
    gutter: 4mm,
    align: top,
    [
      #text(font: font-display, size: 24pt, weight: 650, fill: accent)[#num]\
      #text(size: 9pt, weight: 600, fill: c-sand-dark)[#yrs]
    ],
    [
      #text(font: font-display, size: 13.5pt, weight: 600, fill: c-teal)[#title]
      #v(1.2mm)
      #set par(leading: 10pt, justify: false)
      #text(size: 10.5pt, fill: c-charcoal)[#desc]
    ],
  )

  #stat-phase("៤ ខេត្ត", "២០២៦–២០២៨", "ដំណាក់កាលទី ១ · Regional Hubs", "បន្តសម្រេចរដូវកាលទី ២–៤ នៅកំពង់ធំ និងបង្កើតមជ្ឈមណ្ឌលតំបន់ ៣–៤ កន្លែង (សៀមរាប ព្រះវិហារ កំពង់ចាម)។", c-teal)
  #v(5mm)
  #line(length: 100%, stroke: 0.4pt + c-charcoal.transparentize(82%))
  #v(5mm)
  #stat-phase("១៥ ខេត្ត", "២០២៩–២០៣១", "ដំណាក់កាលទី ២ · Hybrid Expansion", "ពង្រីកការគ្របដណ្តប់ដល់ ១០–១៥ ខេត្តបន្ថែម តាមរយៈកម្មវិធីបណ្តុះបណ្តាលកូនកាត់ជាមួយគ្រឹះស្ថាន TVET។", c-sand-dark)
  #v(5mm)
  #line(length: 100%, stroke: 0.4pt + c-charcoal.transparentize(82%))
  #v(4.5mm)
  #stat-phase("២៥ ខេត្ត", "ក្រោយ ២០៣១", "ដំណាក់កាលទី ៣ · បណ្តាញជាតិ", "ធានាវត្តមាន InnoLab គ្រប់ ២៥ រាជធានី-ខេត្ត បង្កើតបណ្តាញនវានុវត្តន៍ជាតិ និងការប្រកួតថ្នាក់ជាតិ។", c-teal)

  #v(5mm)
  #focal-photo(
    "/assets/chapters/ch05/ph04_interprovince_tour.jpg",
    h: 58mm,
    y-min: 0.20,
    y-max: 0.76,
    x-center: 0.50,
    y-center: 0.48,
  )
  #v(3.2mm)
  #caption-txt[ការផ្លាស់ប្តូរបទពិសោធន៍រវាងសហគ្រាសគំរូក្នុងដំណើរទស្សនកិច្ចសិក្សាអន្តរខេត្ត។]
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: white,
  foreground: join-rule(right: true),
  header: ch5-header("៥.៤ · យុទ្ធសាស្ត្រពង្រីក ២៥ រាជធានី-ខេត្ត", "កត្តាគន្លឹះដើម្បីធានាភាពជោគជ័យ"),
  footer: ch5-footer("right", "កត្តាគន្លឹះដើម្បីធានាភាពជោគជ័យ"),
)[
  #v(1mm)
  #text(font: font-display, size: 19pt, weight: 650, fill: c-teal)[កត្តាគន្លឹះដើម្បីធានាភាពជោគជ័យ]
  #v(2.5mm)
  #narrative[
    ដើម្បីឱ្យផែនការពង្រីកវិសាលភាពពីខេត្តកំពង់ធំ ទៅកាន់ខេត្តទាំង ២៥ រាជធានី-ខេត្ត ទទួលបានជោគជ័យ និងនិរន្តរភាព គម្រោងបានកំណត់កត្តាគន្លឹះទាំង ៤ ដូចខាងក្រោម៖
  ]

  #v(6mm)
  #let white-factor(icon-name, num, title, desc, sub-tag, accent) = [
    #line(length: 100%, stroke: 1.4pt + accent)
    #v(3mm)
    #grid(
      columns: (12mm, 1fr),
      gutter: 3.5mm,
      align: top,
      lucide(icon-name, color: accent, size: 22pt),
      [
        #text(size: 9.2pt, weight: 600, fill: c-sand-dark)[កត្តាទី #num · #sub-tag]
        #v(1.2mm)
        #text(font: font-display, size: 12.2pt, weight: 650, fill: c-teal)[#title]
        #v(1.5mm)
        #set par(leading: 9.2pt, justify: false)
        #text(size: 10.2pt, fill: c-charcoal)[#desc]
      ],
    )
  ]

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 8mm,
    row-gutter: 7mm,
    align: top,
    white-factor("handshake", "០១", "ភាពជាដៃគូរដ្ឋ និងឯកជន (PPP)", "សហការជាមួយមន្ទីរឧស្សាហកម្ម វិទ្យាសាស្ត្រ បច្ចេកវិទ្យា និងនវានុវត្តន៍ (MISTI) និងរដ្ឋបាលខេត្ត។", "ស្ថាប័ន និងគោលនយោបាយ", c-teal),
    white-factor("landmark", "០២", "ធនធានហិរញ្ញវត្ថុ", "កៀរគរថវិកាពីដៃគូអភិវឌ្ឍន៍អន្តរជាតិ ឬមូលនិធិអភិវឌ្ឍន៍សហគ្រាស (EDF)។", "និរន្តរភាពហិរញ្ញវត្ថុ", c-sand-dark),
    white-factor("users", "០៣", "ការបណ្តុះបណ្តាលគ្រូបង្គោល", "បង្កើតក្រុមអ្នកជំនាញប្រចាំតំបន់ (Local Mentors) តាមរយៈ Train-the-Trainer។", "ធនធានមនុស្សមូលដ្ឋាន", c-sand-dark),
    white-factor("target", "០៤", "ការសម្របតាមបរិបទខេត្ត", "សម្របតាមសក្តានុពល និងអត្តសញ្ញាណជាក់ស្តែងរបស់ខេត្តនីមួយៗ (Localization)។", "អត្តសញ្ញាណតំបន់", c-teal),
  )

  #v(7mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 5mm,
    focal-photo(
      "/assets/chapters/ch05/ph05_ecosystem_leaders.jpg",
      h: 48mm,
      y-min: 0.14,
      y-max: 0.765,
      x-center: 0.50,
      y-center: 0.45,
    ),
    focal-photo(
      "/assets/chapters/ch05/ph06_auditorium_partners.jpg",
      h: 48mm,
      y-min: 0.13,
      y-max: 0.79,
      x-center: 0.50,
      y-center: 0.48,
    ),
  )
  #v(3.2mm)
  #caption-txt[ក្រុមការងារ មន្ត្រីជំនាញ និងសហគ្រិនក្នុងបរិយាកាសសហប្រតិបត្តិការឆ្ពោះទៅពង្រីកប្រព័ន្ធអេកូឡូស៊ីនវានុវត្តន៍ឆ្នាំ២០២៦–២០២៨។]

  #v(5mm)
  #line(length: 100%, stroke: 1.2pt + c-sand-dark)
  #v(2.8mm)
  #grid(
    columns: (1fr, auto),
    align: horizon,
    [
      #text(size: 9pt, weight: 600, fill: c-sand-dark)[ប្រព័ន្ធអេកូឡូស៊ីភាពជាដៃគូយុទ្ធសាស្ត្រ]\
      #text(size: 11pt, weight: 650, fill: c-teal)[កិច្ចសហការគាំទ្រដោយ SDF, KE, រដ្ឋបាលខេត្តកំពង់ធំ និង ASIP]
    ],
    text(size: 11pt, weight: 650, fill: c-sand-dark)[២០២៦–២០២៨],
  )
]
