#import "../styles.typ": *

// Chapter 1 V4 & Chapter 2 V2 Unified Editorial System · Chapter 3 (Folios ៥៣–៧៤ · 22 Pages)
// Strict Kantumruy Pro · Khmer-Only Identity · Zero Box Double Borders · Balanced Bottoms
// ==============================================================================

#let c-teal = rgb("#114554")
#let c-teal-dark = rgb("#0A2B35")
#let c-sand = rgb("#B39246")
#let c-sand-dark = rgb("#B39246")
#let c-sand-light = rgb("#D8B86C")
#let c-paper = rgb("#FBFBFA")
#let c-charcoal = rgb("#2B2D2F")
#let c-muted = rgb("#5A5E63")
#let c-white = rgb("#FFFFFF")
#let c-studio-top = rgb("#D5EAEB")
#let c-studio-mid = rgb("#E9F2F0")
#let c-studio-bot = rgb("#F4ECDA")
#let kpi-stroke = 0.4pt + c-charcoal.transparentize(72%)
#let photo-stroke = 0.5pt + c-sand-dark.transparentize(30%)

#let font-display = "Kantumruy Pro"
#let font-body = "Kantumruy Pro"

#set text(font: "Kantumruy Pro", size: 12pt, weight: 400, fill: c-charcoal, lang: "km")
#set par(leading: 10.5pt, spacing: 11pt, justify: false)

#let body-leading = 10.5pt
#let compact-leading = 9.8pt
#let section-leading = 11pt
#let caption-leading = 6.5pt
#let heading-gap = 2.8mm
#let caption-gap = 3.2mm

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

#let narrative(fill: c-charcoal, size: 12pt, leading: 10.5pt, content) = par(
  justify: true,
  linebreaks: "simple",
  leading: leading,
  text(size: size, weight: 400, fill: fill, content),
)

#let ch3-header(left-txt, right-txt) = {
  grid(
    columns: (1fr, auto),
    align: horizon,
    text(font: font-display, size: 9.0pt, fill: c-muted)[#left-txt],
    text(font: font-body, size: 9.0pt, fill: c-muted)[#right-txt],
  )
}

#let ch3-footer(side, section-txt, dark: false) = {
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

// Confirmed Ch1/Ch2 Primary Title Rule: exact same size (19pt), color (c-teal), weight (650), hanging indent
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

// Confirmed Ch1/Ch2 Subtitle Rule: 13.5pt, weight 600, c-teal
#let sub-title(title, size: 13.5pt, color: c-teal) = {
  set par(leading: 7.5pt, justify: false)
  text(font: font-display, size: size, weight: 600, fill: color)[#title]
}

#let lucide(name, color: c-teal, size: 12pt) = {
  let raw-svg = read("/assets/icons/lucide/" + name + ".svg")
  let hex-str = color.to-hex()
  let colored-svg = raw-svg.replace("stroke=\"currentColor\"", "stroke=\"" + hex-str + "\"")
  box(width: size, height: size, baseline: 15%)[
    #image(bytes(colored-svg), width: size, height: size)
  ]
}

#let sme-spec-rail(case-num, founder, sector, compact: false) = {
  let row-gap = if compact { 1.4mm } else { 2mm }
  let pad-y = if compact { 1.8mm } else { 2.5mm }
  let rule-soft = 0.35pt + c-charcoal.transparentize(82%)
  block(width: 100%, stroke: (top: 0.75pt + c-teal, bottom: 0.45pt + c-sand-dark.transparentize(40%)), inset: (y: pad-y))[
    #grid(
      columns: (22mm, 1fr),
      column-gutter: 3mm,
      row-gutter: row-gap,
      text(size: 9.5pt, weight: 600, fill: c-muted)[លេខករណី],
      text(size: 10pt, weight: 600, fill: c-teal)[#case-num · រដូវកាលទី ១],
      grid.hline(stroke: rule-soft),
      text(size: 9.5pt, weight: 600, fill: c-muted)[ស្ថាបនិក],
      text(size: 10pt, weight: 500, fill: c-charcoal)[#founder],
      grid.hline(stroke: rule-soft),
      text(size: 9.5pt, weight: 600, fill: c-muted)[វិស័យស្នូល],
      text(size: 10pt, fill: c-charcoal)[#sector],
    )
  ]
}

#let sme-pull(eyebrow: none, body-txt, large: false) = {
  block(
    width: 100%,
    stroke: (left: 2pt + c-sand-dark),
    inset: (left: 4mm, top: 1.2mm, bottom: 1.2mm),
  )[
    #if eyebrow != none [
      #text(size: 9.2pt, weight: 600, fill: c-sand-dark)[#eyebrow]
      #v(1mm)
    ]
    #set par(leading: if large { 11.5pt } else { 10.5pt }, justify: false)
    #text(size: if large { 12.6pt } else { 12pt }, weight: 500, fill: c-teal)[#body-txt]
  ]
}

#let sme-norm = (
  "10limSaphea.png": (scale_w: 1.1629, h_over_bw: 1.2404, cx: 0.5017, crown: 0.0625),
  "11thongKuy.png": (scale_w: 1.1070, h_over_bw: 1.1807, cx: 0.5092, crown: 0.0625),
  "12vonVong.png": (scale_w: 1.2035, h_over_bw: 1.2837, cx: 0.4733, crown: 0.0703),
  "13nhibSarun-Photoroom.png": (scale_w: 1.1250, h_over_bw: 1.2000, cx: 0.4800, crown: 0.0594),
  "14somSitha-Photoroom.png": (scale_w: 1.1436, h_over_bw: 1.2199, cx: 0.5825, crown: 0.0625),
  "15chemThida-Photoroom.png": (scale_w: 1.3127, h_over_bw: 1.4002, cx: 0.5483, crown: 0.0609),
  "16inLaihout-Photoroom.png": (scale_w: 1.2969, h_over_bw: 1.3833, cx: 0.5283, crown: 0.0609),
  "17pinPhirom-Photoroom.png": (scale_w: 1.1677, h_over_bw: 1.2455, cx: 0.5025, crown: 0.0609),
  "18ouongChanThorn-Photoroom.png": (scale_w: 1.1250, h_over_bw: 1.2000, cx: 0.5400, crown: 0.0750),
  "19youSokunThea-Photoroom.png": (scale_w: 1.2516, h_over_bw: 1.3351, cx: 0.5533, crown: 0.0594),
  "1songSeng.png": (scale_w: 1.3975, h_over_bw: 1.2643, cx: 0.5422, crown: 0.1002),
  "20suongSophorn-Photoroom.png": (scale_w: 1.0906, h_over_bw: 1.1634, cx: 0.5383, crown: 0.0641),
  "2lonChaung.png": (scale_w: 1.6000, h_over_bw: 1.4175, cx: 0.5469, crown: 0.1852),
  "3maoSai.png": (scale_w: 1.2066, h_over_bw: 1.3668, cx: 0.5070, crown: 0.1531),
  "4anLihian.png": (scale_w: 1.5660, h_over_bw: 1.5268, cx: 0.4789, crown: 0.1426),
  "5saoBunO.png": (scale_w: 1.5441, h_over_bw: 1.5561, cx: 0.4664, crown: 0.1566),
  "6oulChomNab.png": (scale_w: 1.5228, h_over_bw: 1.3657, cx: 0.4945, crown: 0.0819),
  "7ponSreyNeang.png": (scale_w: 1.4819, h_over_bw: 1.5097, cx: 0.5164, crown: 0.1656),
  "8sangSokkhieng.png": (scale_w: 1.0350, h_over_bw: 1.1040, cx: 0.5000, crown: 0.0625),
  "9lokKienSry.png": (scale_w: 0.9681, h_over_bw: 1.0326, cx: 0.5442, crown: 0.0594),
)

#let env-photo(img-path) = {
  let photo-stem = img-path.replace("/assets/20SME/", "").replace(".webp", "")
  let fname = if photo-stem == "13nhibSarun" {
    "13nhibSarun-Photoroom.png"
  } else if photo-stem == "14somSitha" {
    "14somSitha-Photoroom.png"
  } else if photo-stem == "15chemThida" {
    "15chemThida-Photoroom.png"
  } else if photo-stem == "16inLaihout" {
    "16inLaihout-Photoroom.png"
  } else if photo-stem == "17pinPhirom" {
    "17pinPhirom-Photoroom.png"
  } else if photo-stem == "18ouongChanThorn" {
    "18ouongChanThorn-Photoroom.png"
  } else if photo-stem == "19youSokunThea" {
    "19youSokunThea-Photoroom.png"
  } else if photo-stem == "20suongSophorn" {
    "20suongSophorn-Photoroom.png"
  } else {
    photo-stem + ".png"
  }
  let m = sme-norm.at(fname)
  let img-w = 84mm * m.scale_w
  let img-h = 84mm * m.h_over_bw
  let dx = 42mm - m.cx * img-w
  let dy = 4.8mm - m.crown * img-h
  block(
    width: 84mm,
    height: 64mm,
    clip: true,
    fill: gradient.linear(
      angle: 105deg,
      (c-studio-top, 0%),
      (c-studio-mid, 48%),
      (c-studio-bot, 100%),
    ),
    below: 0pt,
  )[
    #place(top + left, dx: dx, dy: dy)[
      #image("/assets/20SME-bgRemove/" + fname, width: img-w, height: img-h)
    ]
  ]
}

#let hero-side-stack(content) = block(width: 100%, height: 64mm)[
  #place(center + horizon)[#content]
]

#let focal-photo(
  img-path,
  w: 100%,
  h: 41mm,
  aspect: 1.5,
  x-min: 0.0,
  x-max: 1.0,
  y-min: 0.0,
  y-max: 1.0,
  x-center: 0.5,
  y-center: 0.5,
  fill: none,
  stroke: none,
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
    #text(font: font-body, size: 9.5pt, fill: c-muted)[#cap]
  ]
}

// Exact Chapter 1 & Chapter 2 Opener dark atmospheric dim + lower teal fade
#let opening-crop() = {
  place(top + left)[
    #block(width: 210mm, height: 297mm, clip: true)[
      #image("/assets/photos/14.jpg", width: 210mm, height: 297mm, fit: "cover")
    ]
  ]
  place(top + left)[
    #rect(width: 210mm, height: 297mm, stroke: none, fill: gradient.linear(
      angle: 90deg,
      (c-teal-dark.transparentize(22%), 0%),
      (c-teal-dark.transparentize(36%), 42%),
      (c-teal.transparentize(8%), 70%),
      (c-teal, 100%),
    ))
  ]
}

#let margin-left-page = (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm)
#let margin-right-page = (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm)

// Clean Replaceable Placeholder Helper for Chapter 3
#let placeholder-slot(num, current-img, issue-tag, needed-desc, box-w: 100%, box-h: 41mm) = {
  block(
    width: box-w,
    height: box-h,
    fill: rgb("#EEF3F4"),
    stroke: (paint: c-teal, thickness: 1pt, dash: "dashed"),
    radius: 1.5mm,
    inset: (x: 4mm, y: 2.5mm),
    below: 0pt,
  )[
    #text(size: 8.2pt, weight: 650, fill: c-teal)[PLACEHOLDER #num]
    #h(1.5mm)
    #text(size: 7.6pt, weight: 600, fill: rgb("#922E3E"))[· #issue-tag (រូបចាស់៖ #current-img)]
    #v(1fr)
    #align(center)[
      #text(size: 8.2pt, weight: 600, fill: c-teal)[ជំនួសរូបភាពថ្មីនៅទីនេះ · ]
      #text(size: 8.0pt, fill: c-charcoal)[#needed-desc]
    ]
    #v(1fr)
  ]
}

// ==============================================================================
// SPREAD 01 — PAGES 01–02 (FOLIOS ៥៣–៥៤): MONUMENTAL OPENER + ALL-20 CASE INDEX
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: c-teal,
  background: [
    #opening-crop()
    #place(top + left, dx: 5mm, dy: 154mm)[
      #grid(
        columns: (auto, auto),
        gutter: 4mm,
        text(size: 400pt, weight: 400, fill: c-teal.transparentize(100%), stroke: 1.25pt + rgb("#9CB7B9"))[០],
        text(size: 400pt, weight: 400, fill: rgb("#9CB7B9"))[៣],
      )
    ]
  ],
  foreground: join-rule(dark: true),
  header: none,
  footer: ch3-footer("left", "ជំពូក ០៣ · កម្រងករណីសិក្សាសហគ្រាសឆ្នើមទាំង ២០", dark: true),
)[
  #metadata([កម្រងករណីសិក្សាសហគ្រាសឆ្នើមទាំង ២០]) <ch-03>
  #v(26mm)
  #let opener-size = 40pt
  #text(size: opener-size, weight: 650, fill: white)[ជំពូក ០៣]
  #v(5mm)
  #set par(leading: 13.5pt, justify: false)
  #text(size: opener-size, weight: 650, fill: white)[
    កម្រងករណីសិក្សា\
    សហគ្រាសឆ្នើមទាំង ២០
  ]
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: white,
  foreground: join-rule(right: true),
  header: none,
  footer: ch3-footer("right", "វិស័យអាជីវកម្មគន្លឹះទាំង ៤ · មាតិកាសហគ្រាស"),
)[
  #v(2mm)
  #narrative[
    ជំពូកទី ៣ នេះ គឺជាការបង្ហាញយ៉ាងលម្អិតអំពីដំណើរជីវិតអាជីវកម្ម ការតស៊ូជំនះឧបសគ្គ និងការបង្កើតនវានុវត្តន៍ជាក់ស្តែងរបស់សហគ្រាសគំរូទាំង ២០ ក្នុងខេត្តកំពង់ធំ ដែលបានឆ្លងកាត់ការបណ្តុះបណ្តាល និងអភិវឌ្ឍផលិតផលជាមួយ #kh-em[InnoLab] ឆ្ពោះទៅរកការប្រកួតប្រជែងលើទីផ្សារទំនើប។
  ]

  #v(4.5mm)
  #text(size: 14pt, weight: 600, fill: c-teal)[មាតិកាករណីសិក្សាសហគ្រាសទាំង ២០]
  #v(2.5mm)

  #let idx-row(num, label, ref) = block(width: 100%, inset: (bottom: 1.8mm))[
    #grid(
      columns: (11mm, 1fr, auto),
      gutter: 2mm,
      align: horizon,
      text(size: 10.2pt, weight: 500, fill: c-sand-dark)[#num],
      text(size: 10.2pt, fill: c-charcoal)[#label],
      text(size: 9.5pt, fill: c-muted)[#ref],
    )
  ]

  #grid(
    columns: (1fr, 1fr),
    gutter: 6mm,
    align: top,
    [
      #idx-row("៣.០១", "ក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក", "៥៥")
      #idx-row("៣.០២", "កសិដ្ឋាន ម៉ៅ សៃ", "៥៦")
      #idx-row("៣.០៣", "បច្ចេកវិទ្យាគ្រឿងយន្ដ 007 AI", "៥៧")
      #idx-row("៣.០៤", "ជីធម្មជាតិ ប្រាសាទសាមគ្គី", "៥៨")
      #idx-row("៣.០៥", "ជីទឹកកសិករយើង", "៥៩")
      #idx-row("៣.០៦", "អាហារដ្ឋាន តាអូជំនោរស្ទឹងសែន", "៦០")
      #idx-row("៣.០៧", "សិប្បកម្មប្រេង សណ្ដែកផ្កាយ", "៦១")
      #idx-row("៣.០៨", "LCDC Eco Green", "៦២")
      #idx-row("៣.០៩", "សហគ្រាសមេគង្គអូឌឺ", "៦៣")
      #idx-row("៣.១០", "សិប្បកម្មចន្ទី អេសអេស ខេអេច", "៦៤")
    ],
    [
      #idx-row("៣.១១", "សិប្បកម្ម ស្រេង ហ៊ុន", "៦៥")
      #idx-row("៣.១២", "សហគមន៍ស្វាយចន្ទីទំរឹង", "៦៦")
      #idx-row("៣.១៣", "សហគមន៍សណ្ដាន់សាមគ្គី", "៦៧")
      #idx-row("៣.១៤", "សិប្បកម្មសហគមន៍ តាំង ក្រូច", "៦៨")
      #idx-row("៣.១៥", "Khmer Pantry", "៦៩")
      #idx-row("៣.១៦", "ស្វាយចន្ទីជ័យសំបូរ", "៧០")
      #idx-row("៣.១៧", "សិប្បកម្មសុវណ្ណភូមិ", "៧១")
      #idx-row("៣.១៨", "សិប្បកម្មត្រី សោភ័ណសុម៉េង", "៧២")
      #idx-row("៣.១៩", "សហគមន៍ទេសចរណ៍សំបូរព្រៃគុក", "៧៣")
      #idx-row("៣.២០", "សិប្បកម្មកំប្លោក និងអាហារដ្ឋាន", "៧៤")
    ],
  )

  #v(3.5mm)
  #line(length: 100%, stroke: 0.55pt + c-sand-dark.transparentize(45%))
  #v(3.5mm)

  #text(size: 13.5pt, weight: 600, fill: c-teal)[វិស័យអាជីវកម្មគន្លឹះទាំង ៤]
  #v(2.5mm)
  #let sec-tile(icon-name, num, title, desc, count-lbl) = block(
    width: 100%,
    stroke: 0.45pt + c-charcoal.transparentize(78%),
    fill: white,
    radius: 0pt,
    inset: (x: 3mm, y: 2.5mm),
  )[
    #grid(
      columns: (9.5mm, 1fr, auto),
      gutter: 2.6mm,
      align: top,
      block(width: 9.5mm, height: 9.5mm, fill: rgb("#F4F2EC"), radius: 0pt)[
        #align(center + horizon)[#lucide(icon-name, color: c-teal, size: 12pt)]
      ],
      [
        #set par(leading: 7.5pt, justify: false)
        #text(size: 10.6pt, weight: 600, fill: c-teal)[#title]
        #v(0.8mm)
        #text(size: 9pt, fill: c-charcoal)[#desc]
        #v(0.8mm)
        #text(size: 8.2pt, fill: c-muted)[វិស័យ #num · #count-lbl]
      ],
      box(baseline: 0%)[#rotate(-45deg)[#lucide("arrow-right", color: c-sand-dark, size: 8.5pt)]],
    )
  ]
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 4mm,
    row-gutter: 3mm,
    sec-tile("sprout", "០១", "កសិ-កែច្នៃ និងបន្ថែមតម្លៃ", "ការកែច្នៃកសិផលក្នុងស្រុក និងពូជដំណាំ", "កសិកម្ម & ចំណី"),
    sec-tile("layers", "០២", "សិប្បកម្ម និងផលិតផលក្នុងស្រុក", "ការច្នៃប្រឌិតសម្ភារៈ និងសិប្បកម្មប្រពៃណី", "សិប្បកម្មមូលដ្ឋាន"),
    sec-tile("store", "០៣", "សេវាកម្ម និងបដិសណ្ឋារកិច្ច", "ទេសចរណ៍សហគមន៍ និងម្ហូបអាហារ", "សេវាកម្មតំបន់"),
    sec-tile("cpu", "០៤", "បច្ចេកវិទ្យា និងគំរូអាជីវកម្មថ្មី", "កសិកម្មឆ្លាតវៃ គ្រឿងយន្ត និងជីធម្មជាតិ", "នវានុវត្តន៍ថ្មី"),
  )

  #v(3.5mm)
  #focal-photo(
    "/assets/chapters/ch03/ph01_wide_cohort_kt.jpg",
    w: 160mm,
    h: 41mm,
    y-min: 0.25,
    y-max: 0.68,
    x-center: 0.50,
    y-center: 0.48,
  )
  #v(caption-gap)
  #set par(leading: caption-leading, justify: false)
  #text(size: 9.5pt, fill: c-muted)[
    សហគ្រិនគំរូក្នុងខេត្តកំពង់ធំ ចែករំលែកដំណើរច្នៃប្រឌិតផលិតផល និងការអភិវឌ្ឍគំរូអាជីវកម្មថ្មីៗ។
  ]
]

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: c-paper,
  foreground: join-rule(),
  header: ch3-header("៣ · កម្រងករណីសិក្សា", "៣.០១ · ពូជដំណាំកសិកម្ម"),
  footer: ch3-footer("left", "ក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក"),
)[
  #section-head("៣.០១", "ក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក")
  #v(1.8mm)
  #text(size: 10pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោក ឡុក គៀនស្រ៊ី] #h(2.5mm)·#h(2.5mm) វិស័យ៖ ពូជដំណាំកសិកម្ម #h(2.5mm)·#h(2.5mm) #text(weight: 600, fill: c-sand-dark)[★ ជ័យលាភីលេខ ១]]
  #v(2.5mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(50%))
  #v(3.5mm)

  #grid(
    columns: (84mm, 1fr),
    gutter: 6mm,
    align: center,
    env-photo("/assets/20SME/9lokKienSry.webp"),
    hero-side-stack([
      #block(
        width: 100%,
        stroke: (left: 2pt + c-sand-dark),
        inset: (left: 4mm, top: 1mm, bottom: 1mm),
      )[
        #set par(leading: 11.5pt, justify: false)
        #text(size: 12pt, weight: 500, fill: c-teal)[«ការកសាងឧស្សាហកម្មគ្រាប់ពូជក្នុងស្រុកដ៏រឹងមាំមួយ ដែលអាចនាំចេញទៅកាន់តំបន់ និងស្រុកនានា»]
      ]
      #v(3.5mm)
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.8mm, y: 3mm))[
        #grid(
          columns: (24mm, 1fr),
          column-gutter: 3mm,
          row-gutter: 2mm,
          text(size: 10pt, weight: 600, fill: c-muted)[លេខករណី],
          text(size: 10.5pt, weight: 600, fill: c-teal)[៣.០១ · រដូវកាលទី ១],
          text(size: 10pt, weight: 600, fill: c-muted)[ស្ថាបនិក],
          text(size: 10.5pt, weight: 500, fill: c-charcoal)[លោក ឡុក គៀនស្រ៊ី],
          text(size: 10pt, weight: 600, fill: c-muted)[វិស័យស្នូល],
          text(size: 10.5pt, fill: c-charcoal)[ពូជដំណាំកសិកម្ម],
        )
      ]]),
  )

  #v(4mm)
  #narrative[ដើម្បីលុបបំបាត់ការពឹងផ្អែកយ៉ាងខ្លាំងរបស់កម្ពុជាលើការនាំចូលគ្រាប់ពូជកសិកម្មពីប្រទេសជិតខាង លោក ឡុក គៀនស្រ៊ី ស្ថាបនិកក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក បានជំរុញចក្ខុវិស័យការកសាងឧស្សាហកម្មគ្រាប់ពូជក្នុងស្រុកដ៏រឹងមាំមួយ ដែលអាចនាំចេញទៅកាន់តំបន់ និងស្រុកនានា។ ក្រុមហ៊ុនគ្រាប់ពូជមួយនេះផ្តោតការយកចិត្តទុកដាក់លើការស្រាវជ្រាវវិទ្យាសាស្ត្រជាក់ស្តែងនៅក្នុងស្រុក ដើម្បបង្កាត់ពូជដំណាំដែលមានភាពធន់ និងស្របទៅនឹងអាកាសធាតុរបស់ប្រទេសកម្ពុជា។]

  #v(4mm)
  #sub-title("នវានុវត្តន៍ជីវបច្ចេកវិទ្យាពូជពោតដំណើបស F1", size: 13.5pt)
  #v(2.2mm)
  #narrative[ដោយមានការគាំទ្រពីគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ នវានុវត្តន៍ដ៏លេចធ្លោបំផុតរបស់ក្រុមហ៊ុន ខេ អេស ស៊ីដ ឯ.ក គឺការអភិវឌ្ឍហ្សែនរយៈពេលវែង និងការធ្វើឱ្យមានស្ថិរភាពដោយជោគជ័យនៅក្នុងឆ្នាំ២០២៥ នូវពូជគ្រាប់ពោតដំណើបស F1 ហាយប្រ៊ីដ ដែលជាកម្មសិទ្ធិបញ្ញាផ្ទាល់ខ្លួន។ របកគំហើញនៃនវានុវត្តន៍កសិ-ជីវសាស្ត្រនេះ គឺស្ថិតនៅលើការរៀបចំផ្នែកហ្សែនឱ្យស្របទៅតាមអាកាសធាតុ និងរចនាសម្ព័ន្ធដំណាំដែលអាចផ្តល់ផលប្រយោជន៍បានយ៉ាងច្រើន។ ពូជ F1 ហាយប្រ៊ីដនេះ ត្រូវបានបង្កាត់ឡើងជាពិសេសសម្រាប់តំបន់ត្រូពិច ដែលវាជួយពន្យារពេលប្រមូលផលបានពី ៥ ទៅ ៧ ថ្ងៃ ដោយផ្តល់នូវភាពបត់បែនយ៉ាងខ្លាំងដល់ការងារបង្កបង្កើនផល។ តាមរយៈការធានាថាដំណាំដែលនៅសល់ អាចយកទៅធ្វើជាចំណីសត្វដែលមានគុណភាពខ្ពស់បានថែមទៀតនោះ នវានុវត្តន៍នៃការបង្កាត់ពូជចំគោលដៅនេះ បានជួយបង្កើនចំណូលដល់កសិដ្ឋានយ៉ាងច្រើនកុះករ និងបង្កើតបានជាពូជដំណាំដ៏មានសក្តានុពល និងមានគុណភាពខ្ពស់មួយសម្រាប់វិស័យជីវបច្ចេកវិទ្យារបស់កម្ពុជា។]
]


#page(
  paper: "a4",
  margin: margin-right-page,
  fill: c-paper,
  foreground: join-rule(right: true),
  header: ch3-header("៣ · កម្រងករណីសិក្សា", "៣.០២ · កសិកម្មឆ្លាតវៃអុីដ្រូប៉ូនិច"),
  footer: ch3-footer("right", "កសិដ្ឋាន ម៉ៅ សៃ"),
)[
  #section-head("៣.០២", "កសិដ្ឋាន ម៉ៅ សៃ")
  #v(1.8mm)
  #text(size: 10pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោក ម៉ៅ សៃ] #h(2.5mm)·#h(2.5mm) វិស័យ៖ កសិកម្មឆ្លាតវៃអុីដ្រូប៉ូនិច]
  #v(2.4mm)
  #line(length: 100%, stroke: 0.45pt + c-sand-dark.transparentize(45%))
  #v(3.3mm)

  #grid(
    columns: (1fr, 84mm),
    gutter: 6mm,
    align: center,
    hero-side-stack([
      #block(
        width: 100%,
        stroke: (left: 2pt + c-sand-dark),
        inset: (left: 4mm, top: 1mm, bottom: 1mm),
      )[
        #set par(leading: 11.5pt, justify: false)
        #text(size: 12pt, weight: 500, fill: c-teal)[«ការលើកកម្ពស់សហគមន៍តាមរយៈការផ្ទេរបច្ចេកទេស និងការបង្កើតបណ្តាញទីផ្សារកសិកម្មសុវត្ថិភាព⁠»]
      ]
      #v(3.5mm)
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.8mm, y: 3mm))[
        #grid(
          columns: (24mm, 1fr),
          column-gutter: 3mm,
          row-gutter: 2mm,
          text(size: 10pt, weight: 600, fill: c-muted)[លេខករណី],
          text(size: 10.5pt, weight: 600, fill: c-teal)[៣.០២ · រដូវកាលទី ១],
          text(size: 10pt, weight: 600, fill: c-muted)[ស្ថាបនិក],
          text(size: 10.5pt, weight: 500, fill: c-charcoal)[លោក ម៉ៅ សៃ],
          text(size: 10pt, weight: 600, fill: c-muted)[វិស័យស្នូល],
          text(size: 10.5pt, fill: c-charcoal)[កសិកម្មឆ្លាតវៃអុីដ្រូប៉ូនិច],
        )
      ]
    ]),
    env-photo("/assets/20SME/3maoSai.webp"),
  )

  #v(4mm)
  #narrative(size: 11.5pt, leading: 9.6pt)[លោក ម៉ៅ សៃ និស្សិតបញ្ចប់ការសិក្សាថ្នាក់បរិញ្ញាបត្រផ្នែកវិទ្យាសាស្ត្រកសិកម្ម បានវិលត្រឡប់មកកាន់ស្រុកកំណើតរបស់លោកនៅខេត្តកំពង់ធំវិញ ដើម្បីបង្កើតអាជីវកម្មកសិកម្មបែបទំនើបនិងឈានមុខគេមួយ។ ដោយមានការគាំទ្រពីក្រុមគ្រួសារ លោកបានរចនាប្រព័ន្ធកសិដ្ឋានទ្វេដង ប្រកបដោយជោគជ័យ ហើយលោកបានដាំដុះបន្លែបែបអុីដ្រូប៉ូនិច (វារីវប្បកម្ម/ដាំក្នុងទឹក) និងការដាំដុះលើដីបែបប្រពៃណីទន្ទឹមគ្នា ដែលការណ៍នេះជំរុញឱ្យលោកបង្កើនកំណើនផលដំណាំ និងកាត់បន្ថយការពឹងផ្អែកលើសារធាតុគីមី។ ដោយប្តេជ្ញាចិត្តចំពោះការលើកកម្ពស់សហគមន៍ លោក ម៉ៅ សៃ បានប្រើប្រាស់កសិដ្ឋានរបស់លោកជាមជ្ឈមណ្ឌលអប់រំមួយ តាមរយៈការផ្ដល់វគ្គបណ្តុះបណ្តាលជូនដល់កសិករលើការគ្រប់គ្រងដំណាំ និងការដំឡើងប្រព័ន្ធដាំដុះ។ បន្ថែមពីនេះទៀត លោកក៏បានចិញ្ចឹមកង្កែបនៅពីក្រោមទីតាំងដាំដុះអុីដ្រូប៉ូនិចផងដែរ ដែលការណ៍នេះបង្កើតបានជាប្រភពចំណូលបន្ទាប់បន្សំរបស់លោក។]

  #v(4mm)
  #sub-title("នវានុវត្តន៍ប្រព័ន្ធអុីដ្រូប៉ូនិច និងការវេចខ្ចប់", size: 13.5pt)
  #v(2.2mm)
  #narrative(size: 11.5pt, leading: 9.6pt)[តាមរយៈការចូលរួមនៅក្នុងគម្រោងមន្ទីរពិសោធន៍នវាវនុត្តន៍កំពង់ធំ លោក ម៉ៅ សៃ បាន និងកំពុងជំរុញការរួមបញ្ចូលបច្ចេកវិទ្យានៅក្នុងការដាំដុះទៅកាន់កម្រិតខ្ពស់មួយកម្រិតទៀត តាមរយៈការអភិវឌ្ឍលើរចនាសម្ព័ន្ធប្រព័ន្ធអុីដ្រូប៉ូនិច និងដំណោះស្រាយការវេចខ្ចប់ក្នុងស្រុក។ ជាជាងការពឹងផ្អែកលើឧបករណ៍ដែលមានស្រាប់នៅលើទីផ្សារ នវានុវត្តន៍របស់លោកផ្តោតលើការកែលម្អវិស្វកម្មរចនាសម្ព័ន្ធ ដើម្បីបង្កើនប្រសិទ្ធភាពនៃការប្រើប្រាស់ទឹក និងទទួលបានទិន្នផលជាអតិបរមា ព្រមទាំងជំរុញការវេចខ្ចប់ ដែលរចនាឡើងជាពិសេសដើម្បីពន្យារអាយុកាលរក្សាទុករបស់បន្លែដាំក្នុងទឹក។ គំនិតនវានុវត្តន៍ទាំងពីរនេះ បានផ្សារភ្ជាប់គម្លាតរវាងវិទ្យាសាស្ត្រកសិកម្មកម្រិតមន្ទីរពិសោធន៍ និងទីផ្សារជាក់ស្តែងនៅក្នុងស្រុក។ តាមរយៈការធ្វើទំនើបកម្មរចនាសម្ព័ន្ធប្រព័ន្ធទាំងនេះ និងការលើកកម្ពស់វិធីរក្សាទុកកសិផល លោកកំពុងបង្កើតគំរូមួយ ដែលធានាថាអ្នកបរិភោគទទួលបានកសិផលស្រស់ៗ និងមានគុណភាពខ្ពស់ ព្រមទាំងផ្តល់ឱ្យកសិករខ្នាតតូចនូវផែនការមេដ៏ជាក់ស្តែងមួយសម្រាប់ពាណិជ្ជកម្មផ្នែកកសិកម្មដែលមានបច្ចេកវិទ្យាខ្ពស់។]
]


#page(
  paper: "a4",
  margin: margin-left-page,
  fill: c-paper,
  foreground: join-rule(),
  header: ch3-header("៣ · កម្រងករណីសិក្សា", "៣.០៣ · គ្រឿងចក្រកសិកម្មទំនើប"),
  footer: ch3-footer("left", "បច្ចេកវិទ្យាគ្រឿងយន្ដ 007 AI"),
)[
  #section-head("៣.០៣", "បច្ចេកវិទ្យាគ្រឿងយន្ដ 007 AI")
  #v(1.8mm)
  #text(size: 10pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោក អុល ចំណាប់​] #h(2.5mm)·#h(2.5mm) វិស័យ៖ គ្រឿងចក្រកសិកម្មទំនើប #h(2.5mm)·#h(2.5mm) #text(weight: 600, fill: c-sand-dark)[★ ជ័យលាភីលេខ ៣]]
  #v(2.5mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(50%))
  #v(3.5mm)

  #grid(
    columns: (84mm, 1fr),
    gutter: 6mm,
    align: center,
    env-photo("/assets/20SME/6oulChomNab.webp"),
    hero-side-stack([
      #block(
        width: 100%,
        stroke: (left: 2pt + c-sand-dark),
        inset: (left: 4mm, top: 1mm, bottom: 1mm),
      )[
        #set par(leading: 11.5pt, justify: false)
        #text(size: 12pt, weight: 500, fill: c-teal)[«ការកែច្នៃឧបករណ៍បាញ់ថ្នាំលើដ្រូនឱ្យសមស្របនឹងបរិបទកសិកម្មកម្ពុជា ដើម្បីកាត់បន្ថយការចំណាយ»]
      ]
      #v(3.5mm)
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.8mm, y: 3mm))[
        #grid(
          columns: (24mm, 1fr),
          column-gutter: 3mm,
          row-gutter: 2mm,
          text(size: 10pt, weight: 600, fill: c-muted)[លេខករណី],
          text(size: 10.5pt, weight: 600, fill: c-teal)[៣.០៣ · រដូវកាលទី ១],
          text(size: 10pt, weight: 600, fill: c-muted)[ស្ថាបនិក],
          text(size: 10.5pt, weight: 500, fill: c-charcoal)[លោក អុល ចំណាប់​],
          text(size: 10pt, weight: 600, fill: c-muted)[វិស័យស្នូល],
          text(size: 10.5pt, fill: c-charcoal)[គ្រឿងចក្រកសិកម្មទំនើប],
        )
      ]]),
  )

  #v(4mm)
  #narrative[លោក អុល ចំណាប់ និស្សិតបញ្ចប់ការសិក្សាផ្នែកមេកានិច និងអគ្គិសនី និងធ្លាប់បានសិក្សាស្វែងយល់ផ្ទាល់ពីប្រព័ន្ធស្វ័យប្រវត្តិកម្រិតខ្ពស់អំឡុងពេលធ្វើការនៅប្រទេសកូរ៉េ បានបង្កើតបច្ចេកវិទ្យាគ្រឿងយន្ដត្រាក់ទ័រ 007 AI  នៅក្រុងស្ទឹងសែន ខេត្តកំពង់ធំ ដើម្បីជួយសម្រាលទុក្ខលំបាករបស់កសិករកម្ពុជាពីការធ្វើពលកម្មដោយដៃផ្ទាល់។ ក្រោយត្រឡប់មកស្រុកកំណើតវិញ លោកបានបង្កើតត្រាក់ទ័រគំរូដំបូងបង្អស់សម្រាប់ទីផ្សារក្នុងស្រុកនៅក្នុងឆ្នាំ២០១៤ ហើយបានពង្រីកផលិតកម្មនេះទៅជាខ្សែសង្វាក់ផលិតផលត្រាក់ទ័រដែលមានប្រមាណ ១០ម៉ូដែល ហើយបានឆ្លងកាត់ការសាកល្បងជាក់ស្តែងនៅតាមវាលស្រែផងដែរ។ ត្រាក់ទ័រទាំងនេះមានភាពធន់ និងត្រូវបានដំឡើងឡើងជាពិសេសឱ្យស្របទៅតាមស្ថានភាពដីក្នុងស្រុក និងបង្កើនផលិតភាពកសិកម្ម។]

  #v(4mm)
  #sub-title("នវានុវត្តន៍វិស្វកម្មគ្រឿងចក្រឆ្លាតវៃ 007 AI", size: 13.5pt)
  #v(2.2mm)
  #narrative[តាមរយៈគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ លោក អុល ចំណាប់ វិវត្តបានរចនាសម្ព័ន្ធត្រាក់ទ័រឆ្លាតវៃជំនាន់ថ្មី ដែលរួមបញ្ចូលបច្ចេកវិទ្យាមេកានិចកសិកម្មច្បាស់លាស់ ដោយផ្អែកលើទិន្នន័យជាក់ស្តែងពីវាលស្រែ និងការទទួលបានមតិកែលម្អពីកសិករផ្ទាល់។ ដើម្បីកាត់បន្ថយការនាំចូលគ្រឿងចក្រពីបរទេស នវានុវត្តន៍របស់លោកផ្តោតលើការបង្កើនប្រសិទ្ធភាពម៉ាស៊ីន ការបែងចែកទម្ងន់ និងការដំឡើងមុខកាត់ផ្លែរាស់ ដើម្បីកាត់បន្ថយការប្រើប្រាស់ថាមពលច្រើន ព្រមទាំងបង្កើនចំនួនផ្ទៃដីអតិបរមា ដែលម៉ាស៊ីនអាចរាស់បានក្នុងមួយម៉ោង។ តាមរយៈការកែលម្អរចនាសម្ព័ន្ធប្រព័ន្ធមេកានិកទាំងនេះ លោកបាន និងកំពុងផ្លាស់ប្តូរត្រាក់ទ័របែបប្រពៃណីឱ្យទៅជាគ្រឿងចក្រដែលមានលក្ខណៈអនុវត្តជាក់ស្តែងខ្ពស់ ងាយស្រួលបញ្ជា និងមានប្រសិទ្ធភាពខ្ពស់។ នវានុវត្តន៍ផ្នែកវិស្វកម្មចំគោលដៅនេះ អនុញ្ញាតឱ្យកសិករខ្នាតតូចអាចកាត់បន្ថយការប្រើប្រាស់កម្លាំងពលកម្ម និងការចំណាយលើប្រេងឥន្ធនៈ ដែលការណ៍នេះឆ្ពោះទៅរកការធ្វើកសិកម្មបែបយន្តូបនីយកម្មប្រកបដោយចីរភាពនៅទូទាំងតំបន់។]
]


#page(
  paper: "a4",
  margin: margin-right-page,
  fill: c-paper,
  foreground: join-rule(right: true),
  header: ch3-header("៣ · កម្រងករណីសិក្សា", "៣.០៤ · ជីធម្មជាតិសរីរាង្គ"),
  footer: ch3-footer("right", "ផលិតជីធម្មជាតិ ១០០% ប្រាសាទសាមគ្គី"),
)[
  #section-head("៣.០៤", "ផលិតជីធម្មជាតិ ១០០% ប្រាសាទសាមគ្គី")
  #v(1.8mm)
  #text(size: 10pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោក វន វ៉ុង] #h(2.5mm)·#h(2.5mm) វិស័យ៖ ជីធម្មជាតិសរីរាង្គ]
  #v(2.5mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(50%))
  #v(3.5mm)

  #grid(
    columns: (1fr, 84mm),
    gutter: 6mm,
    align: center,
    hero-side-stack([
      #block(
        width: 100%,
        stroke: (left: 2pt + c-sand-dark),
        inset: (left: 4mm, top: 1.5mm, bottom: 1.5mm),
      )[
        #text(size: 9.5pt, weight: 600, fill: c-sand-dark)[ទិសដៅនវានុវត្តន៍ស្នូល]
        #v(1.2mm)
        #set par(leading: 11pt, justify: false)
        #text(size: 12.2pt, weight: 600, fill: c-teal)[នវានុវត្តន៍គ្រាប់ជីសរីរាង្គកម្រិតខ្ពស់បែបវដ្តបិទជិត]
      ]
      #v(3.5mm)
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.8mm, y: 3mm))[
        #grid(
          columns: (24mm, 1fr),
          column-gutter: 3mm,
          row-gutter: 2mm,
          text(size: 10pt, weight: 600, fill: c-muted)[លេខករណី],
          text(size: 10.5pt, weight: 600, fill: c-teal)[៣.០៤ · រដូវកាលទី ១],
          text(size: 10pt, weight: 600, fill: c-muted)[ស្ថាបនិក],
          text(size: 10.5pt, weight: 500, fill: c-charcoal)[លោក វន វ៉ុង],
          text(size: 10pt, weight: 600, fill: c-muted)[វិស័យស្នូល],
          text(size: 10.5pt, fill: c-charcoal)[ជីធម្មជាតិសរីរាង្គ],
        )
      ]]),
    env-photo("/assets/20SME/12vonVong.webp"),
  )

  #v(4mm)
  #narrative[ដើម្បីដោះស្រាយបញ្ហាប្រឈម ដូចជាបញ្ហាកាកសំណល់កសិដ្ឋានដ៏ច្រើនលើសលុប និងការពឹងផ្អែកយ៉ាងខ្លាំងលើជីគីមី ដែលកំពុងតែកេងចំណេញលើការចំណាយរបស់កសិករខ្នាតតូច លោក វន វ៉ុង ក៏បានបង្កើតអាជីវកម្មផលិតជីធម្មជាតិ ១០០% ប្រាសាទសាមគ្គី។ ដោយផ្អែកលើការបណ្តុះបណ្តាលឯកទេស និងវគ្គចុះកម្មសិក្សានៅខេត្តតាកែវ លោកបានពង្រីកប្រតិបត្តិការរបស់ខ្លួននៅក្នុងឆ្នាំ២០២៥ ដើម្បីបង្កើតខ្សែច្រវាក់ផ្គត់ផ្គង់ក្នុងស្រុកដ៏រឹងមាំមួយ តាមរយៈការប្រមូលទិញចំបើង កាកសំណល់សត្វ និងសារធាតុផ្ទុកកាបូនដោយផ្ទាល់ពីសហគមន៍កសិកម្មជុំវិញ។ ការណ៍នេះបានផ្លាស់ប្តូរកាកសំណល់កសិដ្ឋានឱ្យទៅជាធនធានរួមរបស់សហគមន៍។]

  #v(4mm)
  #sub-title("នវានុវត្តន៍គ្រាប់ជីសរីរាង្គកម្រិតខ្ពស់បែបវដ្តបិទជិត", size: 13.5pt)
  #v(2.2mm)
  #narrative[លោក វន វ៉ុង បានធ្វើនវានុវត្តន៍ជីវ-គីមីបែបវដ្តបិទជិត ដែលផ្តោតលើការកែច្នៃជីសរីរាង្គឱ្យទៅជាគ្រាប់ជីកម្រិតខ្ពស់។ ជំនួសឱ្យការចែកចាយជីកំប៉ុសដែលពិបាកគ្រប់គ្រង លោកបានប្រើប្រាស់វិស្វកម្មឯកទេស ដើម្បីបង្ហាប់កាកសំណល់កសិកម្ម  ដែលសម្បូរទៅដោយជាតិកាបូន ឱ្យទៅជាគ្រាប់ជីស្តង់ដារដែលមានស្ថិរភាពខ្ពស់។ នវានុវត្តន៍នេះ បង្កើនសមត្ថភាពរក្សាទុកសារធាតុចិញ្ចឹមចាំបាច់ក្នុងដី និងបង្កើនកម្រិតកាបូន ក្នុងទម្រង់មួយដែលអាចប្រើប្រាស់យ៉ាងស៊ីសង្វាក់គ្នាជាមួយឧបករណ៍បាចជីសម័យទំនើប។ តាមរយៈការផ្លាស់ប្តូរសារធាតុសរីរាង្គ ឱ្យទៅជាទម្រង់គ្រាប់ដែលងាយស្រួលប្រើ និងរលាយយឺតៗ ប្រព័ន្ធនេះបានជួយពន្លឿនការស្តារដីឡើងវិញក្នុងរយៈពេលវែង កាត់បន្ថយការពឹងផ្អែកលើជីគីមី និងបង្កើតបានជាគំរូផលិតកម្មបែបវដ្តដែលអាចពង្រីកវិសាលភាពបានខ្ពស់ ហើយអាចផ្លាស់ប្តូរកាកសំណល់ក្នុងស្រុកឱ្យទៅជាទ្រព្យសម្បត្តិសកម្មផ្នែកកសិកម្មដែលមានតម្លៃបន្ថែមខ្ពស់។]
]


#page(
  paper: "a4",
  margin: margin-left-page,
  fill: c-paper,
  foreground: join-rule(),
  header: ch3-header("៣ · កម្រងករណីសិក្សា", "៣.០៥ · ជីទឹកកសិកម្មសរីរាង្គ"),
  footer: ch3-footer("left", "ជីទឹកកសិករយើង"),
)[
  #section-head("៣.០៥", "ជីទឹកកសិករយើង")
  #v(1.8mm)
  #text(size: 10pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោកស្រី យូ សុគន្ធា] #h(2.5mm)·#h(2.5mm) វិស័យ៖ ជីទឹកកសិកម្មសរីរាង្គ]
  #v(2.5mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(50%))
  #v(3.5mm)

  #grid(
    columns: (84mm, 1fr),
    gutter: 6mm,
    align: center,
    env-photo("/assets/20SME/19youSokunThea.webp"),
    hero-side-stack([
      #block(
        width: 100%,
        stroke: (left: 2pt + c-sand-dark),
        inset: (left: 4mm, top: 1.5mm, bottom: 1.5mm),
      )[
        #text(size: 9.5pt, weight: 600, fill: c-sand-dark)[ទិសដៅនវានុវត្តន៍ស្នូល]
        #v(1.2mm)
        #set par(leading: 11pt, justify: false)
        #text(size: 12.2pt, weight: 600, fill: c-teal)[នវានុវត្តន៍ជីទឹកសរីរាង្គ-អសរីរាង្គទ្វេដង]
      ]
      #v(3.5mm)
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.8mm, y: 3mm))[
        #grid(
          columns: (24mm, 1fr),
          column-gutter: 3mm,
          row-gutter: 2mm,
          text(size: 10pt, weight: 600, fill: c-muted)[លេខករណី],
          text(size: 10.5pt, weight: 600, fill: c-teal)[៣.០៥ · រដូវកាលទី ១],
          text(size: 10pt, weight: 600, fill: c-muted)[ស្ថាបនិក],
          text(size: 10.5pt, weight: 500, fill: c-charcoal)[លោកស្រី យូ សុគន្ធា],
          text(size: 10pt, weight: 600, fill: c-muted)[វិស័យស្នូល],
          text(size: 10.5pt, fill: c-charcoal)[ជីទឹកកសិកម្មសរីរាង្គ],
        )
      ]]),
  )

  #v(4mm)
  #narrative[លោកស្រី យូ សុគន្ធា បានបង្កើតសហគ្រាស ជីទឹកកសិករយើង នៅក្នុងខេត្តកំពង់ធំ ឡើង ដើម្បីជួយកសិករខ្នាតតូចឱ្យរួចផុតពីវដ្តនៃការចំណាយខ្ពស់លើជីគីមី និងបញ្ហាដីខូចខ្លាំង។ តាមរយៈការសាកល្បងយ៉ាងដិតដល់នៅលើចម្ការផ្ទាល់ជាមួយដំណាំច្រើនប្រភេទ រួមមាន ស្រូវ ដំឡូងមី បន្លែ និងស្វាយចន្ទី អស់រយៈពេលជាង ៣ ឆ្នាំ លោកស្រីបានយកមតិកែលម្អពិតៗពីកសិករ មកបង្កើតជាអាជីវកម្មកសិកម្មមួយដ៏ត្រឹមត្រូវនៅក្នុងស្រុក ដែលឈានមុខគេក្នុងការជួយស្តារ និងថែបំប៉នដីឡើងវិញប្រកបដោយចីរភាព។]

  #v(4mm)
  #sub-title("នវានុវត្តន៍ជីទឹកសរីរាង្គ-អសរីរាង្គទ្វេដង", size: 13.5pt)
  #v(2.2mm)
  #narrative[ជោគជ័យដ៏ធំធេងរបស់សហគ្រាសមួយនេះ គឺការបង្កើតគំនិតច្នៃប្រឌិតថ្មីផ្នែកកសិកម្ម ដោយផ្សំបញ្ចូលគ្នារវាងជីវសាស្ត្រ និងគីមី៖ នោះគឺ «ជីទឹកសរីរាង្គ-អសរីរាង្គ» ក្នុងកម្រិតមួយដ៏ល្អបំផុត។ ចំណុចពិសេសបំផុត គឺស្ថិតនៅលើបច្ចេកវិទ្យាលាយផ្សំរូបមន្ត និងការរក្សាសារធាតុចិញ្ចឹមឱ្យនៅថេរ ដើម្បីធ្វើធ្វើយ៉ាងណាឱ្យសារធាតុសរីរាង្គ និងសារធាតុអសរីរាង្គមានតុល្យភាពគ្នាយ៉ាងល្អឥតខ្ចោះ ក្នុងទម្រង់ជាទឹកដែលងាយរលាយ។ ជីទឹកឯកទេសមួយនេះ ផ្តល់ផលប្រយោជន៍ទ្វេរដង៖ គឺជួយកែប្រែរចនាសម្ព័ន្ធដីឱ្យរក្សាជាតិកាបូនបានយូរ និងជួយឱ្យរុក្ខជាតិស្រូបយកសារធាតុចិញ្ចឹមបានលឿន ព្រមទាំងបង្កើនប្រព័ន្ធការពារកសិផលពីជំងឺផ្សេងៗ។ តាមរយៈការបង្កើតជីទឹកដ៏ច្បាស់លាស់នេះ ជំនួសឱ្យការប្រើប្រាស់ជីគីមីគ្រាប់បែបបុរាណ នវានុវត្តន៍នេះបានជួយកាត់បន្ថយថ្លៃដើមរបស់កសិករយ៉ាងច្រើនកុះករ ជួយស្តារដីស្រទាប់លើដែលហិនហោចឱ្យមានជីជាតិឡើងវិញ និងផ្តល់នូវគំរូដ៏មានប្រសិទ្ធភាពមួយសម្រាប់ជំរុញវិស័យកសិកម្មបៃតង និងវៃឆ្លាតនឹងអាកាសធាតុនៅកម្ពុជា។]
]


#page(
  paper: "a4",
  margin: margin-right-page,
  fill: c-paper,
  foreground: join-rule(right: true),
  header: ch3-header("៣ · កម្រងករណីសិក្សា", "៣.០៦ · ម្ហូបអាហារ និងបដិសណ្ឋារកិច្ច"),
  footer: ch3-footer("right", "អាហារដ្ឋាន តាអូជំនោរស្ទឹងសែន"),
)[
  #section-head("៣.០៦", "អាហារដ្ឋាន តាអូជំនោរស្ទឹងសែន")
  #v(1.8mm)
  #text(size: 10pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោក សៅ ប៊ុនអ៊ូ] #h(2.5mm)·#h(2.5mm) វិស័យ៖ ម្ហូបអាហារ និងបដិសណ្ឋារកិច្ច]
  #v(2.5mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(50%))
  #v(3.5mm)

  #grid(
    columns: (1fr, 84mm),
    gutter: 6mm,
    align: center,
    hero-side-stack([
      #block(
        width: 100%,
        stroke: (left: 2pt + c-sand-dark),
        inset: (left: 4mm, top: 1.5mm, bottom: 1.5mm),
      )[
        #text(size: 9.5pt, weight: 600, fill: c-sand-dark)[ទិសដៅនវានុវត្តន៍ស្នូល]
        #v(1.2mm)
        #set par(leading: 11pt, justify: false)
        #text(size: 12.2pt, weight: 600, fill: c-teal)[នវានុវត្តន៍បច្ចេកវិទ្យាវេចខ្ចប់អាហារស្រាប់]
      ]
      #v(3.5mm)
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.8mm, y: 3mm))[
        #grid(
          columns: (24mm, 1fr),
          column-gutter: 3mm,
          row-gutter: 2mm,
          text(size: 10pt, weight: 600, fill: c-muted)[លេខករណី],
          text(size: 10.5pt, weight: 600, fill: c-teal)[៣.០៦ · រដូវកាលទី ១],
          text(size: 10pt, weight: 600, fill: c-muted)[ស្ថាបនិក],
          text(size: 10.5pt, weight: 500, fill: c-charcoal)[លោក សៅ ប៊ុនអ៊ូ],
          text(size: 10pt, weight: 600, fill: c-muted)[វិស័យស្នូល],
          text(size: 10.5pt, fill: c-charcoal)[ម្ហូបអាហារ និងបដិសណ្ឋារកិច្ច],
        )
      ]]),
    env-photo("/assets/20SME/5saoBunO.webp"),
  )

  #v(4mm)
  #narrative[តាមរយៈបទពិសោធន៍នៃការបង្កើតអាហារដ្ឋានតាអូ ជំនោរស្ទឹងសែន​ ជាច្រើនទស្សវត្តន៍ លោក សៅ ប៊ុនអ៊ូ ដែលជាអតីតយុទ្ធជន បានរកឃើញនូវរបកគំហើញថ្មីមួយផ្នែកចំណីអាហារ ពោលគឺការផលិត «ស៊ុបក្រចកជើងគោ» ដែលជាមុខម្ហូបប្រចាំអាហារដ្ឋានរបស់លោក ឱ្យទៅជាអាហារដែលអាចញុំាបានភ្លាមៗគ្រប់ទីកន្លែង តាមរយៈការកម្ដៅឡើងវិញ។]

  #v(4mm)
  #sub-title("នវានុវត្តន៍បច្ចេកវិទ្យាវេចខ្ចប់អាហារស្រាប់", size: 13.5pt)
  #v(2.2mm)
  #narrative[បច្ចុប្បន្ន តាមរយៈគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ លោក សៅ ប៊ុនអ៊ូ បានជំរុញនវានុវត្តន៍ផ្នែកវេចខ្ចប់ចំណីអាហារនេះឱ្យកាន់តែរីកចម្រើនទៅមុខទៀត និងជំរុញផលិតផលចូលទៅកាន់ទីផ្សារបន្ថែមទៀត។ នវានុវត្តន៍របស់លោកផ្តោតលើវិធីសាស្ត្រការវេចខ្ចប់ ដែលរចនាឡើងដើម្បីពន្យារអាយុកាលរក្សាទុក និងសម្រួលដល់ការដឹកជញ្ជូនទៅទីឆ្ងាយ ដោយមិនបាត់បង់រសជាតិដើម។ ការប្រែក្លាយអាហារដែលតម្រូវឱ្យមានការចម្អិនជាច្រើនដំណាក់កាល ឱ្យទៅជាអាហារវេចខ្ចប់ងាយស្រួលដែលមានគុណភាពខ្ពស់ និងឆ្អិនរួចជាស្រេចសម្រាប់ការបរិភោគ បានផ្សារភ្ជាប់គម្លាតរវាងម្ហូបអាហារបែបប្រពៃណីទៅនឹងតម្រូវការរបស់អ្នកបរិភោគសម័យទំនើប។]
  #v(4.5mm)
  #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 4.5mm, y: 3.5mm))[
    #grid(
      columns: (84mm, 1fr),
      gutter: 5mm,
      align: center,
      text(size: 11.5pt, weight: 600, fill: c-teal)[សមិទ្ធផលស្នូល InnoLab],
      [
        #set par(leading: 9.8pt, justify: false)
        #text(size: 11pt, fill: c-charcoal)[សហគ្រាស «អាហារដ្ឋាន តាអូជំនោរស្ទឹងសែន» បង្កើតដំណោះស្រាយនវានុវត្តន៍លើ «នវានុវត្តន៍បច្ចេកវិទ្យាវេចខ្ចប់អាហារស្រាប់» ក្នុងវិស័យម្ហូបអាហារ និងបដិសណ្ឋារកិច្ច។]
      ],
    )
  ]
]


#page(
  paper: "a4",
  margin: margin-left-page,
  fill: c-paper,
  foreground: join-rule(),
  header: ch3-header("៣ · កម្រងករណីសិក្សា", "៣.០៧ · កសិកម្ម និងកែច្នៃប្រេង"),
  footer: ch3-footer("left", "សិប្បកម្មផលិតប្រេង សណ្ដែកផ្កាយ"),
)[
  #section-head("៣.០៧", "សិប្បកម្មផលិតប្រេង សណ្ដែកផ្កាយ")
  #v(1.5mm)
  #text(size: 10pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោក សុង សេង​] #h(2.5mm)·#h(2.5mm) វិស័យ៖ កសិកម្ម និងកែច្នៃប្រេង]
  #v(2mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(50%))
  #v(2.5mm)

  #grid(
    columns: (84mm, 1fr),
    gutter: 6mm,
    align: center,
    env-photo("/assets/20SME/1songSeng.webp"),
    hero-side-stack([#v(1mm)
      #block(
        width: 100%,
        stroke: (left: 2pt + c-sand-dark),
        inset: (left: 4mm, top: 1mm, bottom: 1mm),
      )[
        #set par(leading: 11.5pt, justify: false)
        #text(size: 12pt, weight: 500, fill: c-teal)[«ការចាប់យកអត្ថប្រយោជន៍ផ្នែកសុខភាពពីប្រេងសណ្ដែកផ្កាយ ជូនដល់ប្រជាជនកម្ពុជា»]
      ] #v(2.5mm) #block(width: 100%, stroke: kpi-stroke, inset: (x: 3.5mm, y: 2.5mm))[#text(size: 9.8pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោក សុង សេង​] #h(2.5mm)·#h(2.5mm) វិស័យ៖ កសិកម្ម និងកែច្នៃប្រេង]]]),
  )

  #v(1mm)
  #narrative(size: 11.5pt, leading: 9.6pt)[សមាគមសួស្តីកម្ពុជា ត្រូវបានបង្កើតឡើងនៅថ្ងៃទី២៤ ខែកក្កដា ឆ្នាំ១៩៩៣ ដោយលោក សុង សេង និងបានចុះបញ្ជីជាផ្លូវការជាមួយក្រសួងមហាផ្ទៃ។ បច្ចុប្បន្ន សមាគមបានប្រែក្លាយទៅជាអង្គភាពពាណិជ្ជកម្មដ៏គួរឱ្យទុកចិត្តមួយ ដែលផ្ដោតសំខាន់លើការចាប់យកអត្ថប្រយោជន៍ផ្នែកសុខភាពពីប្រេងសណ្ដែកផ្កាយ ដែលជាអាហារ ពីតំបន់អាម៉ាហ្សូន សម្បូរទៅដោយអាស៊ីតខ្លាញ់អូមេហ្គា ប្រូតេអ៊ីន និងសារធាតុប្រឆាំងអុកស៊ីតកម្ម ជូនដល់ប្រជាជនកម្ពុជា។ ដោយប្រទេសកម្ពុជាមានច្បាប់អាជីវកម្មដ៏តឹងរឹង និងមានការទទួលខុសត្រូវខ្ពស់ផ្នែកសង្គម សមាគមបានសហការជាមួយគ្រួសារកសិករប្រមាណ ៤៥ គ្រួសារ នៅក្នុងខេត្តមណ្ឌលគីរី ដើម្បីដាំដុះសណ្ដែកផ្កាយតាមបែបធម្មជាតិ និងគ្មានសារធាតុគីមី។ ផលិតផលបច្ចុប្បន្នរបស់ លោក សុង សេង រួមមាន ប្រេងអូមេហ្គា គ្រាប់សណ្ដែកផ្កាយលីង តែសណ្ដែកម្សាយ និងម្សៅសណ្ដែកផ្សាយ ដែលត្រូវបានចែកចាយលក់ក្នុងស្រុកមាននៅទូទាំងរាជធានីភ្នំពេញ ខេត្តសៀមរាប និងខេត្តកំពង់ធំ តាមរយៈប្រព័ន្ធពាណិជ្ជកម្មអេឡិចត្រូនិក ឱសថស្ថាន និងម៉ាតនានា ហើយសមាគមរបស់លោកក៏មានការលក់បោះដុំគ្រាប់សណ្ដែកផ្កាយចេញទៅកាន់ទីផ្សារអន្តរជាតិផងដែរ។ នាពេលអនាគត សមាគមសួស្តីកម្ពុជា មានគោលបំណងពង្រីកប្រែក្លាយសមាគមទៅជាជាសហគ្រាសដ៏ធំមួយ ដែលមានការសហការជាមួយដៃគូវិនិយោគអន្តរជាតិនានា ក្នុងការជំរុញកំណើនសេដ្ឋកិច្ចជាតិប្រកបដោយចីរភាព។]

  #v(2mm)
  #sub-title("ដំណោះស្រាយនវានុវត្តន៍", size: 13.5pt)
  #v(1.2mm)
  #narrative(size: 11.5pt, leading: 9.6pt)[ដើម្បីជំរុញកំណើននេះ សមាគមត្រូវសង្កត់ធ្ងន់លើការវិវត្តផលិតផលប្រកបដោយនវានុវត្តន៍។ តាមរយៈគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ លោក សុង សេង កំពុងជំរុញគំនិតផ្តួចផ្តើមនវានុវត្តន៍ដ៏ថ្មីមួយ ដោយលោកនឹងផលិតគ្រាប់សណ្ដែកផ្កាយដែលឆ្អិនស្រាប់ និងងាយស្រួលក្នុងការបរិភោគ។ ដោយទទួលស្គាល់ថាអ្នកប្រើប្រាស់សម័យបច្ចុប្បន្ន ផ្តល់អាទិភាពលើសុខភាព និងភាពងាយស្រួល ការធ្វើនវានុវត្តន៍នេះបានផ្លាស់ប្តូរនូវវិធីបរិភោគគ្រាប់សណ្ដែកផ្កាយនេះ។ តាមរយៈការកែច្នៃគ្រាប់ធញ្ញជាតិបែបប្រពៃណីឱ្យទៅជាទម្រង់ថ្មីដែលសមស្របនឹងបរិបទបច្ចុប្បន្ន នឹងផ្ដល់នូវភាពងាយស្រួលខ្ពស់ និងងាយស្រួលក្នុងការបរិភោគ។ គម្រោង មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ បានផ្សារភ្ជាប់គម្លាតរវាងការរស់នៅដ៏មមាញឹកនាសម័យទំនើប និងអាហារូបត្ថម្ភដែលមានគុណភាពខ្ពស់។ អ្វីដែលសំខាន់បំផុតនោះគឺ គ្រាប់សណ្ដែកផ្កាយដែលឆ្អិនស្រាប់ និងប្រេងសណ្ដែកផ្កាយនេះនឹងផ្ទុកនូវសារធាតុចិញ្ចឹមដ៏ច្រើនរួមមាន អូមេហ្គា-៣, ៦, ៩ និងវីតាមីន E ដែលធានាថាអ្នកបរិភោគនឹងទទួលបានសុខភាពល្អ ដូចជាកាត់បន្ថយការរលាក និងជួយទ្រទ្រង់ដល់សុខភាពបេះដូង។]
]


#page(
  paper: "a4",
  margin: margin-right-page,
  fill: c-paper,
  foreground: join-rule(right: true),
  header: ch3-header("៣ · កម្រងករណីសិក្សា", "៣.០៨ · កសិកម្មធម្មជាតិ Eco Green"),
  footer: ch3-footer("right", "LCDC Eco Green"),
)[
  #section-head("៣.០៨", "LCDC Eco Green")
  #v(1.8mm)
  #text(size: 10pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោក អាន​ លីហ៊ាន់] #h(2.5mm)·#h(2.5mm) វិស័យ៖ កសិកម្មធម្មជាតិ Eco Green #h(2.5mm)·#h(2.5mm) #text(weight: 600, fill: c-sand-dark)[★ ពានរង្វាន់ «សហគ្រិនសកម្មជាងគេ»]]
  #v(2.5mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(50%))
  #v(3.5mm)

  #grid(
    columns: (1fr, 84mm),
    gutter: 6mm,
    align: center,
    hero-side-stack([
      #block(
        width: 100%,
        stroke: (left: 2pt + c-sand-dark),
        inset: (left: 4mm, top: 1mm, bottom: 1mm),
      )[
        #set par(leading: 11.5pt, justify: false)
        #text(size: 12pt, weight: 500, fill: c-teal)[«ការកែច្នៃកសិផលបែបវដ្តបិទជិត និងការលើកកម្ពស់តម្លៃបន្ថែមរបស់កសិករជនបទ»]
      ]
      #v(3.5mm)
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.8mm, y: 3mm))[
        #grid(
          columns: (24mm, 1fr),
          column-gutter: 3mm,
          row-gutter: 2mm,
          text(size: 10pt, weight: 600, fill: c-muted)[លេខករណី],
          text(size: 10.5pt, weight: 600, fill: c-teal)[៣.០៨ · រដូវកាលទី ១],
          text(size: 10pt, weight: 600, fill: c-muted)[ស្ថាបនិក],
          text(size: 10.5pt, weight: 500, fill: c-charcoal)[លោក អាន​ លីហ៊ាន់],
          text(size: 10pt, weight: 600, fill: c-muted)[វិស័យស្នូល],
          text(size: 10.5pt, fill: c-charcoal)[កសិកម្មធម្មជាតិ Eco Green],
        )
      ]]),
    env-photo("/assets/20SME/4anLihian.webp"),
  )

  #v(4mm)
  #narrative[លោក អាន លីហ៊ាន់ ស្ថាបនិក អិលស៊ីឌីស៊ី អេកូ គ្រីន (LCDC Eco Green) ដែលជាគំនិតផ្តួចផ្តើមក្នុងការជំរុញកសិកម្មប្រកបដោយចីរភាព តាមរយៈការប្រើប្រាស់ប្រព័ន្ធផលិតកម្មស្រូវអង្ករ ជាមួយនិងការចិញ្ចឹមទា ដែលក្នុងនោះ សត្វទាដើរតួនាទីយ៉ាងសំខាន់ក្នុងការកម្ចាត់សត្វល្អិត និងផ្តល់ជីធម្មជាតិដល់ដំណាំស្រែ ដើម្បីលុបបំបាត់ការប្រើប្រាស់សារធាតុគីមី។ ខណៈពេលដែលគំរូអាជីវកម្មនេះទទួលបានជោគជ័យក្នុងការផ្តល់អំណាចដល់បណ្តាញសហករណ៍កសិករក្នុងស្រុក ក្នុងការគ្រប់គ្រងខ្សែច្រវាក់ផ្គត់ផ្គង់ និងលើកកម្ពស់តម្លៃកសិផល​ របត់នៃការវិវត្តន៍ដែលឈានមុខគេបំផុតនោះគឺ គំនិតផ្តួចផ្តើមនវានុវត្តន៍ចំណីអាហារបែបវដ្តបិទជិត ដែលជំរុញដោយគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ។]

  #v(4mm)
  #sub-title("នវានុវត្តន៍វដ្តបិទជិត និងម្ហូបកែច្នៃស្រាប់", size: 13.5pt)
  #v(2.2mm)
  #narrative[ជំនួសឱ្យការពឹងផ្អែកទាំងស្រុងលើការលក់កសិផលធម្មតា លោក លីហ៊ាន់ កំពុងផ្លាស់ប្តូរទិន្នផលដែលទទួលបានពីកសិដ្ឋានឱ្យទៅជាផលិតផលម្ហូបអាហារវេចខ្ចប់ស្រាប់ ដូចជាពងទាខ និងសម្លម្ជូរទាជាដើម។ នវានុវត្តន៍នេះ បង្កើតឱ្យមានខ្សែច្រវាក់តម្លៃបែបវដ្តដ៏មានផលចំណេញខ្ពស់ តាមរយៈការច្នៃបង្វិល ទាំងសត្វទា និងពងទា។ តាមរយៈការរួមបញ្ចូលគ្នានូវរសជាតិបែបប្រពៃណីក្នុងស្រុក និងការកែច្នៃកសិផលបែបទំនើប អិលស៊ីឌីស៊ី អេកូ គ្រីន បានណែនាំនូវខ្សែច្រវាក់ផលិតផលពាណិជ្ជកម្មដែលអាចពង្រីកវិសាលភាពបាន និងជួយបង្កើនទិន្នផលកសិដ្ឋានយ៉ាងច្រើនកុះករ និងធានាបាននូវប្រភពចំណូលថ្មីមួយទៀតសម្រាប់គ្រួសារនៅតាមជនបទ។]
]


#page(
  paper: "a4",
  margin: margin-left-page,
  fill: c-paper,
  foreground: join-rule(),
  header: ch3-header("៣ · កម្រងករណីសិក្សា", "៣.០៩ · ទឹកស្អាត និងសុខភាព"),
  footer: ch3-footer("left", "សហគ្រាសធុនតូចមេគង្គអូឌឺ"),
)[
  #section-head("៣.០៩", "សហគ្រាសធុនតូចមេគង្គអូឌឺ")
  #v(1.8mm)
  #text(size: 10pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោកស្រី ប៉ុង ស្រីនាង] #h(2.5mm)·#h(2.5mm) វិស័យ៖ ទឹកស្អាត និងសុខភាព]
  #v(2.5mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(50%))
  #v(3.5mm)

  #grid(
    columns: (84mm, 1fr),
    gutter: 6mm,
    align: center,
    env-photo("/assets/20SME/7ponSreyNeang.webp"),
    hero-side-stack([
      #block(
        width: 100%,
        stroke: (left: 2pt + c-sand-dark),
        inset: (left: 4mm, top: 1.5mm, bottom: 1.5mm),
      )[
        #text(size: 9.5pt, weight: 600, fill: c-sand-dark)[ទិសដៅនវានុវត្តន៍ស្នូល]
        #v(1.2mm)
        #set par(leading: 11pt, justify: false)
        #text(size: 12.2pt, weight: 600, fill: c-teal)[នវានុវត្តន៍ប្រព័ន្ធចម្រោះទឹកស្អាតលំហូរជាប់ជានិច្ច]
      ]
      #v(3.5mm)
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.8mm, y: 3mm))[
        #grid(
          columns: (24mm, 1fr),
          column-gutter: 3mm,
          row-gutter: 2mm,
          text(size: 10pt, weight: 600, fill: c-muted)[លេខករណី],
          text(size: 10.5pt, weight: 600, fill: c-teal)[៣.០៩ · រដូវកាលទី ១],
          text(size: 10pt, weight: 600, fill: c-muted)[ស្ថាបនិក],
          text(size: 10.5pt, weight: 500, fill: c-charcoal)[លោកស្រី ប៉ុង ស្រីនាង],
          text(size: 10pt, weight: 600, fill: c-muted)[វិស័យស្នូល],
          text(size: 10.5pt, fill: c-charcoal)[ទឹកស្អាត និងសុខភាព],
        )
      ]]),
  )

  #v(4mm)
  #narrative[លោកស្រី ប៉ុង ស្រីនាង បានបង្កើតសហគ្រាសមេគង្គ អូឌីនៅក្នុងឆ្នាំ២០១៤ ដើម្បីផ្គត់ផ្គង់ទឹកពិសាស្អាតក្នុងតម្លៃសមរម្យជូនដល់ប្រជាជននៅក្នុងខេត្តកំពង់ធំ។ បន្ទាប់ពីជួបប្រទះបញ្ហាប្រឈមផ្នែកគុណភាពទឹក លោកស្រីបានកសាងម៉ាកយីហោនេះឡើងវិញតាមរយៈការកែលម្អប្រព័ន្ធបច្ចេកទេសយ៉ាងដិតដល់។ ដោយទាញយកប្រភពទឹកពីអណ្តូងក្នុងស្រុក លោកស្រីបានកែប្រែប្រតិបត្តិការផលិតរបស់ខ្លួនទៅជាប្រព័ន្ធផលិតកម្មដែលមានស្តង់ដារ និងមានច្រើនដំណាក់កាល ហើយថែមទាំងទទួលបានការចុះបញ្ជីជាផ្លូវការជាមួយក្រសួងឧស្សាហកម្ម វិទ្យាសាស្ត្រ បច្ចេកវិទ្យា និងនវានុវត្តន៍ នៅក្នុងឆ្នាំ២០២៦ ផងដែរ។]

  #v(4mm)
  #sub-title("នវានុវត្តន៍ប្រព័ន្ធចម្រោះទឹកស្អាតលំហូរជាប់ជានិច្ច", size: 13.5pt)
  #v(2.2mm)
  #narrative[គំនិតនវានុវត្តន៍របស់មេគង្គ អូឌី ទទួលបានជោគជ័យដោយផ្អែកលើប្រព័ន្ធវិស្វកម្មប្រព្រឹត្តិកម្មទឹក​ដែលមានរចនាសម្ព័ន្ធច្បាស់លាស់ និងស្របតាមស្ថានភាពជាក់ស្តែងក្នុងស្រុក ហើយត្រូវបានរចនាឡើងជាពិសេសដើម្បីដោះស្រាយបញ្ហាគុណភាពទឹក។ ដើម្បីលុបបំបាត់សារធាតុគីមី និងការពារការប្រែពណ៌ទឹក លោកស្រី ប៉ុង ស្រីនាង បានបង្កើតក្របខ័ណ្ឌប្រព័ន្ធចម្រោះទឹកបែបលំហូរជាប់ជានិច្ច ដែលរួមបញ្ចូលទាំងការកម្ចាត់កំទេចកំទីល្អិតៗ ការចម្រោះកម្រិតខ្ពស់ច្រើនដំណាក់កាល និងវិធីសម្លាប់មេរោគ។ អ្វីដែលសំខាន់បំផុតនោះគឺ ប្រព័ន្ធនេះបានរួមបញ្ចូលការត្រួតពិនិត្យគុណភាពទឹកភ្លាមៗអំឡុងដំណាក់កាលនៃដំណើរការផលិត។ ការបង្កើនប្រសិទ្ធភាពបែបវដ្តបិទជិតដ៏តឹងរឹងនេះ បានធានានូវភាពថ្លា សុវត្ថិភាព និងស្ថិរភាពរសជាតិរបស់ទឹកមុនពេលច្រកដប ហើយការណ៍នេះបានផ្លាស់ប្តូរឱ្យការផលិតទឹករបស់លោកស្រីមានតម្លៃសមរម្យនិងក្លាយទៅជាអាជីវកម្មចែកចាយទឹកស្អាតដែលមានភាពធន់ផ្នែកបច្ចេកវិទ្យា និងទទួលបានការទទួលស្គាល់ផ្នែកស្ដង់ដារ។]
]


#page(
  paper: "a4",
  margin: margin-right-page,
  fill: c-paper,
  foreground: join-rule(right: true),
  header: ch3-header("៣ · កម្រងករណីសិក្សា", "៣.១០ · កែច្នៃស្វាយចន្ទី"),
  footer: ch3-footer("right", "សិប្បកម្មកែច្នៃចន្ទីអេសអេស ខេអេច"),
)[
  #section-head("៣.១០", "សិប្បកម្មកែច្នៃចន្ទីអេសអេស ខេអេច")
  #v(1.8mm)
  #text(size: 10pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោក សាំង សុខឃៀង] #h(2.5mm)·#h(2.5mm) វិស័យ៖ កែច្នៃស្វាយចន្ទី]
  #v(2.5mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(50%))
  #v(3.5mm)

  #grid(
    columns: (1fr, 84mm),
    gutter: 6mm,
    align: center,
    hero-side-stack([
      #block(
        width: 100%,
        stroke: (left: 2pt + c-sand-dark),
        inset: (left: 4mm, top: 1.5mm, bottom: 1.5mm),
      )[
        #text(size: 9.5pt, weight: 600, fill: c-sand-dark)[ទិសដៅនវានុវត្តន៍ស្នូល]
        #v(1.2mm)
        #set par(leading: 11pt, justify: false)
        #text(size: 12.2pt, weight: 600, fill: c-teal)[នវានុវត្តន៍នំប្រូតេអុីនបារគ្រាប់ស្វាយចន្ទី]
      ]
      #v(3.5mm)
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.8mm, y: 3mm))[
        #grid(
          columns: (24mm, 1fr),
          column-gutter: 3mm,
          row-gutter: 2mm,
          text(size: 10pt, weight: 600, fill: c-muted)[លេខករណី],
          text(size: 10.5pt, weight: 600, fill: c-teal)[៣.១០ · រដូវកាលទី ១],
          text(size: 10pt, weight: 600, fill: c-muted)[ស្ថាបនិក],
          text(size: 10.5pt, weight: 500, fill: c-charcoal)[លោក សាំង សុខឃៀង],
          text(size: 10pt, weight: 600, fill: c-muted)[វិស័យស្នូល],
          text(size: 10.5pt, fill: c-charcoal)[កែច្នៃស្វាយចន្ទី],
        )
      ]]),
    env-photo("/assets/20SME/8sangSokkhieng.webp"),
  )

  #v(4mm)
  #narrative[ដោយមើលឃើញពីកំណើនតម្រូវការទាំងក្នុងស្រុក និងអន្តរជាតិលើអាហារូបត្ថម្ភដែលមានសុវត្ថិភាព និងងាយស្រួលសម្រាប់ការធ្វើដំណើរ  លោក សាំង សុខឃៀង​ ស្ថាបនិកសិប្បកម្មកែច្នៃចន្ទីអេសអេស ខេអេច​ បានស្វែងរកតម្លៃពាណិជ្ជកម្មថ្មីៗសម្រាប់ទិន្នផលគ្រាប់ស្វាយចន្ទីដ៏សម្បូរបែបរបស់កម្ពុជា តាមរយៈការផ្ដោតការយកចិត្តទុកដាក់លើការកែច្នៃកសិផល ដើម្បីទាក់ទាញទីផ្សារអ្នកប្រើប្រាស់ដែលយកចិត្តទុកដាក់លើសុខភាព។]

  #v(4mm)
  #sub-title("នវានុវត្តន៍នំប្រូតេអុីនបារគ្រាប់ស្វាយចន្ទី", size: 13.5pt)
  #v(2.2mm)
  #narrative[តាមរយៈគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ សិប្បកម្មកែច្នៃចន្ទីអេសអេស ខេអេច កំពុងជំរុញរបត់ផ្លាស់ប្តូរនេះ តាមរយៈនវានុវត្តន៍ និងការអភិវឌ្ឍនំប្រូតេអុីនបារធ្វើពីគ្រាប់ស្វាយចន្ទី។ លោកបានធ្វើនវានុវត្តន៍លើវិស្វកម្មចំណីអាហារឯកទេស ដែលតម្រូវឱ្យមានការបង្វិលសារធាតុចិញ្ចឹមនៃគ្រាប់ស្វាយចន្ទីក្នុងស្រុក ដែលសម្បូរទៅដោយសារធាតុមានប្រយោជន៍ និងប្រូតេអុីនឱ្យទៅជាអាហារសម្រន់ដែលមានតុល្យភាពម៉ាក្រូអាហារូបត្ថម្ភ មានភាពងាយស្រួលយកតាមខ្លួន និងអាចរក្សាទុកបានយូរ។ តាមរយៈការលាយផ្សំឱ្យមានរសជាតិឆ្ងាញ់ និងរក្សាទម្រង់នំឱ្យនៅល្អ និងមិនបាត់បង់វីតាមីន និងសារធាតុចិញ្ចឹមពីធម្មជាតិ គម្រោងមន្ទីរពីសោធន៍នវានុវត្តន៍ និងលោក សាំង សុខឃៀង បង្កើតបាននូវនំប្រូតេអុីនបារចន្ទីសុខភាព ដែលអាចញ៉ាំបានភ្លាមៗ។ ការផ្លាស់ប្តូរជាយុទ្ធសាស្ត្រនេះ គឺជាការជួយឱ្យវិស័យកសិកម្មកាន់តែមានតម្លៃ ដោយបានកែច្នៃកសិផលធម្មតាក្នុងស្រុក ឱ្យទៅជាផលិតផលដែលមានគុណភាពខ្ពស់ និងអាចប្រកួតប្រជែងនៅលើទីផ្សារចំណីអាហារសុខភាពសម័យទំនើបបានយ៉ាងជោគជ័យ។]
]


#page(
  paper: "a4",
  margin: margin-left-page,
  fill: c-paper,
  foreground: join-rule(),
  header: ch3-header("៣ · កម្រងករណីសិក្សា", "៣.១១ · កែច្នៃចំណីអាហារ"),
  footer: ch3-footer("left", "សិប្បកម្ម ស្រេង ហ៊ុន"),
)[
  #section-head("៣.១១", "សិប្បកម្ម ស្រេង ហ៊ុន")
  #v(1.8mm)
  #text(size: 10pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោក លឹម សភា] #h(2.5mm)·#h(2.5mm) វិស័យ៖ កែច្នៃចំណីអាហារ]
  #v(2.5mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(50%))
  #v(3.5mm)

  #grid(
    columns: (84mm, 1fr),
    gutter: 6mm,
    align: center,
    env-photo("/assets/20SME/10limSaphea.webp"),
    hero-side-stack([
      #block(
        width: 100%,
        stroke: (left: 2pt + c-sand-dark),
        inset: (left: 4mm, top: 1.5mm, bottom: 1.5mm),
      )[
        #text(size: 9.5pt, weight: 600, fill: c-sand-dark)[ទិសដៅនវានុវត្តន៍ស្នូល]
        #v(1.2mm)
        #set par(leading: 11pt, justify: false)
        #text(size: 12.2pt, weight: 600, fill: c-teal)[នវានុវត្តន៍អាហារកំប៉ុងប្រពៃណីឆ្អិនស្រាប់]
      ]
      #v(3.5mm)
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.8mm, y: 3mm))[
        #grid(
          columns: (24mm, 1fr),
          column-gutter: 3mm,
          row-gutter: 2mm,
          text(size: 10pt, weight: 600, fill: c-muted)[លេខករណី],
          text(size: 10.5pt, weight: 600, fill: c-teal)[៣.១១ · រដូវកាលទី ១],
          text(size: 10pt, weight: 600, fill: c-muted)[ស្ថាបនិក],
          text(size: 10.5pt, weight: 500, fill: c-charcoal)[លោក លឹម សភា],
          text(size: 10pt, weight: 600, fill: c-muted)[វិស័យស្នូល],
          text(size: 10.5pt, fill: c-charcoal)[កែច្នៃចំណីអាហារ],
        )
      ]]),
  )

  #v(4mm)
  #narrative[លោក លីម សភា បានបន្តវេនគ្រប់គ្រង សិប្បកម្ម ស្រេង ហ៊ុន​ ពីក្រុមគ្រួសារ ដោយលោកបានពង្រីកអាជីវកម្មធ្វើទឹកសៀង ឬសណ្តែកសៀងផ្អាប់ខ្នាតតូចរបស់ឪពុកម្តាយលោក ឱ្យទៅជាប្រតិបត្តិការអាជីវកម្មដែលមានរចនាសម្ព័ន្ធច្បាស់លាស់ និងប្រមូលទិញសណ្តែកសៀងពីកសិករក្នុងស្រុក និងអនុវត្តការកែច្នៃដែលមានការត្រួតពិនិត្យគុណភាពយ៉ាងម៉ត់ចត់។ ខណៈពេលដែលរក្សាបាននូវរសជាតិឆ្ងាញ់ថេរដដែល របត់នៃការវិវត្តន៍ដ៏ឈានមុខគេបំផុតរបស់សិប្បកម្មនេះ គឺការនវានុវត្តន៍កែច្នៃផ្នែកចំណីអាហាររួមមាន ប្រហុកខ្ទិះ ឬឆាសាច់ជ្រូកចិញ្ច្រាំសណ្តែកសៀងបែបកំប៉ុងដែលឆ្អិនស្រាប់ ។ ផលិតផលទាំងពីរនេះត្រូវបានផលិត និងកែច្នៃឡើងអំឡុងការចូលរួមគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំរបស់លោក។]

  #v(4mm)
  #sub-title("នវានុវត្តន៍អាហារកំប៉ុងប្រពៃណីឆ្អិនស្រាប់", size: 13.5pt)
  #v(2.2mm)
  #narrative[ចំណុចពិសេសបំផុត គឺការប្រើបច្ចេកវិទ្យាចម្អិន និងវេចខ្ចប់ថ្មី ដែលបានប្តូរពីមុខម្ហូបខ្មែរប្រពៃណីដែលពិបាកធ្វើ និងចំណាយពេលយូរ ឱ្យទៅជាអាហារកញ្ចប់ងាយស្រួល អាចទុកបានយូរ និងចំណាយពេលកម្តៅត្រឹមតែ ២ ទៅ ៣ នាទីប៉ុណ្ណោះ។ តាមរយៈការរក្សាបាននូវរសជាតិឆ្ងាញ់ពិតៗដូចម្ហូបធ្វើនៅផ្ទះ សម្រាប់អ្នកប្រើប្រាស់សម័យទំនើបដែលមានភាពមមាញឹក នវានុវត្តន៍នេះបានជួយលើកកម្ពស់តម្លៃទិន្នផលសណ្តែកសៀងក្នុងស្រុក និងបានផ្លាស់ប្តូររូបមន្តម្ហូបគ្រួសារបែបបុរាណ ឱ្យទៅជាផលិតផលអាហារងាយស្រួលដែលមានផលចំណេញខ្ពស់។]
  #v(4.5mm)
  #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 4.5mm, y: 3.5mm))[
    #grid(
      columns: (84mm, 1fr),
      gutter: 5mm,
      align: center,
      text(size: 11.5pt, weight: 600, fill: c-teal)[សមិទ្ធផលស្នូល InnoLab],
      [
        #set par(leading: 9.8pt, justify: false)
        #text(size: 11pt, fill: c-charcoal)[សហគ្រាស «សិប្បកម្ម ស្រេង ហ៊ុន» បង្កើតដំណោះស្រាយនវានុវត្តន៍លើ «នវានុវត្តន៍អាហារកំប៉ុងប្រពៃណីឆ្អិនស្រាប់» ក្នុងវិស័យកែច្នៃចំណីអាហារ។]
      ],
    )
  ]
]


#page(
  paper: "a4",
  margin: margin-right-page,
  fill: c-paper,
  foreground: join-rule(right: true),
  header: ch3-header("៣ · កម្រងករណីសិក្សា", "៣.១២ · កសិកម្មទំនើបស្វាយចន្ទី"),
  footer: ch3-footer("right", "សហគមន៍កសិកម្មទំនើបស្វាយចន្ទីទំរឹង"),
)[
  #section-head("៣.១២", "សហគមន៍កសិកម្មទំនើបស្វាយចន្ទីទំរឹង")
  #v(1.8mm)
  #text(size: 10pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោក ថោង កុយ] #h(2.5mm)·#h(2.5mm) វិស័យ៖ កសិកម្មទំនើបស្វាយចន្ទី]
  #v(2.5mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(50%))
  #v(3.5mm)

  #grid(
    columns: (1fr, 84mm),
    gutter: 6mm,
    align: center,
    hero-side-stack([
      #block(
        width: 100%,
        stroke: (left: 2pt + c-sand-dark),
        inset: (left: 4mm, top: 1.5mm, bottom: 1.5mm),
      )[
        #text(size: 9.5pt, weight: 600, fill: c-sand-dark)[ទិសដៅនវានុវត្តន៍ស្នូល]
        #v(1.2mm)
        #set par(leading: 11pt, justify: false)
        #text(size: 12.2pt, weight: 600, fill: c-teal)[នវានុវត្តន៍ធ្យូងជីវសាស្ត្រពីសំណល់ចន្ទី]
      ]
      #v(3.5mm)
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.8mm, y: 3mm))[
        #grid(
          columns: (24mm, 1fr),
          column-gutter: 3mm,
          row-gutter: 2mm,
          text(size: 10pt, weight: 600, fill: c-muted)[លេខករណី],
          text(size: 10.5pt, weight: 600, fill: c-teal)[៣.១២ · រដូវកាលទី ១],
          text(size: 10pt, weight: 600, fill: c-muted)[ស្ថាបនិក],
          text(size: 10.5pt, weight: 500, fill: c-charcoal)[លោក ថោង កុយ],
          text(size: 10pt, weight: 600, fill: c-muted)[វិស័យស្នូល],
          text(size: 10.5pt, fill: c-charcoal)[កសិកម្មទំនើបស្វាយចន្ទី],
        )
      ]]),
    env-photo("/assets/20SME/11thongKuy.webp"),
  )

  #v(4mm)
  #narrative[ដើម្បីការធ្វើការស្រាវជ្រាវកសិកម្មដោយស្វ័យសិក្សា និងផ្តល់អំណាចដល់ប្រជាកសិករនៅតាមជនបទ លោក ថោង កុយ បានកសាងសហគមន៍ដែលមានឈ្មោះថា “សហគមន៍កសិកម្មទំនើបស្វាយចន្ទីទំរឹង”។ លោកបានកសាងបណ្តាញសហករណ៍ដែលមានសមាជិកចំនួន ១២ រូប ដែលរួមគ្នាចែករំលែកនូវឧបករណ៍ ចំណេះដឹង ដែលការណ៍នេះជួយកាត់បន្ថយហានិភ័យប្រតិបត្តិការ និងថ្លៃដើមផលិតកម្មយ៉ាងច្រើនសម្រាប់កសិករដាំដុះគ្រាប់ស្វាយចន្ទី និងដំណាំបន្លែក្នុងស្រុក។]

  #v(4mm)
  #sub-title("នវានុវត្តន៍ធ្យូងជីវសាស្ត្រពីសំណល់ចន្ទី", size: 13.5pt)
  #v(2.2mm)
  #narrative[របកគំហើញដ៏សំខាន់ក្រោមការដឹកនាំរបស់លោក ថោង កុយ គឺនវានុវត្តន៍កសិ-ជីវសាស្ត្របែបវដ្ត ដែលច្នៃបង្វិលកាកសំណល់ប្រមូលផលឱ្យទៅជាធាតុចូលសរីរាង្គ។ ដោយសង្កេតឃើញគំនរមែកស្វាយចន្ទីយ៉ាងច្រើនសន្ធឹកសន្ធាប់ដែលត្រូវបានគេបោះបង់ចោលក្រោយពេលប្រមូលផល លោកបានបង្កើតដំណើរការកែច្នៃកាកសំណល់មែកឈើកសិកម្មទាំងនោះ ឱ្យទៅជាធ្យូងជីវសាស្ត្រ ទាំងទម្រង់ទឹកនិងស្ងួត។ នវានុវត្តន៍លើប្រព័ន្ធវដ្តបិទជិតដែលមានទម្រង់ទ្វេរដងនេះ បានដើរតួជាសារធាតុបំប៉នដីដ៏មានឥទ្ធិពល និងជាភ្នាក់ងារការពារសត្វល្អិតតាមបែបធម្មជាតិ ដោយជួយកាត់បន្ថយការពឹងផ្អែករបស់កសិករលើជីគីមី និងថ្នាំសម្លាប់សត្វល្អិតដែលមានតម្លៃថ្លៃ។ តាមរយៈការផ្លាស់ប្តូរកាកសំណល់កសិដ្ឋានឱ្យទៅជាទ្រព្យសម្បត្តិដែលមានតម្លៃខ្ពស់និងជួយសន្សំសំចៃថ្លៃដើម បានជួយបង្កើនផលិតភាពកសិផល ព្រមទាំងជំរុញឱ្យមានឯករាជ្យភាពផ្នែកហិរញ្ញវត្ថុ និងបរិស្ថានរយៈពេលវែងសម្រាប់សហគមន៍។]
]


#page(
  paper: "a4",
  margin: margin-left-page,
  fill: c-paper,
  foreground: join-rule(),
  header: ch3-header("៣ · កម្រងករណីសិក្សា", "៣.១៣ · កសិកម្មសហគមន៍"),
  footer: ch3-footer("left", "សហគ្រាសសហគមន៍សណ្ដាន់សាមគ្គី"),
)[
  #section-head("៣.១៣", "សហគ្រាសសហគមន៍សណ្ដាន់សាមគ្គី")
  #v(1.8mm)
  #text(size: 10pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោក ញឹប​ សារ៉ុន] #h(2.5mm)·#h(2.5mm) វិស័យ៖ កសិកម្មសហគមន៍]
  #v(2.5mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(50%))
  #v(3.5mm)

  #grid(
    columns: (84mm, 1fr),
    gutter: 6mm,
    align: center,
    env-photo("/assets/20SME/13nhibSarun.webp"),
    hero-side-stack([
      #block(
        width: 100%,
        stroke: (left: 2pt + c-sand-dark),
        inset: (left: 4mm, top: 1.5mm, bottom: 1.5mm),
      )[
        #text(size: 9.5pt, weight: 600, fill: c-sand-dark)[ទិសដៅនវានុវត្តន៍ស្នូល]
        #v(1.2mm)
        #set par(leading: 11pt, justify: false)
        #text(size: 12.2pt, weight: 600, fill: c-teal)[នវានុវត្តន៍ជ្រក់ផ្កាស្ពៃរក្សាទុកបានយូរ]
      ]
      #v(3.5mm)
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.8mm, y: 3mm))[
        #grid(
          columns: (24mm, 1fr),
          column-gutter: 3mm,
          row-gutter: 2mm,
          text(size: 10pt, weight: 600, fill: c-muted)[លេខករណី],
          text(size: 10.5pt, weight: 600, fill: c-teal)[៣.១៣ · រដូវកាលទី ១],
          text(size: 10pt, weight: 600, fill: c-muted)[ស្ថាបនិក],
          text(size: 10.5pt, weight: 500, fill: c-charcoal)[លោក ញឹប​ សារ៉ុន],
          text(size: 10pt, weight: 600, fill: c-muted)[វិស័យស្នូល],
          text(size: 10.5pt, fill: c-charcoal)[កសិកម្មសហគមន៍],
        )
      ]]),
  )

  #v(4mm)
  #narrative[លោក ញឹប សារ៉ុន ដឹកនាំ សហគ្រាសសហគមន៍សណ្ដាន់ សាមគ្គី នៅក្នុងតំបន់ជនបទនៃខេត្តកំពង់ធំ ដែលជាសហគ្រាសផ្តោតលើការដាំដុះស្រូវផ្ការំដួល ការចិញ្ចឹមបក្សី និងការដាំដុះបន្លែដែលផ្តល់ផលចំណេញខ្ពស់។ តាមរយៈការរៀបចំកៀងគរអ្នកភូមិឱ្យចូលជាប្រព័ន្ធសហករណ៍ ដើម្បីចែករំលែកបទពិសោធន៍ ហានិភ័យ និងការទទួលខុសត្រូវរួមគ្នា លោកបានទទួលជោគជ័យក្នុងការធ្វើឱ្យប្រាក់ចំណូលក្នុងស្រុក និងសហគមន៍មានស្ថិរភាព។ ទោះជាយ៉ាងណាក៏ដោយ រដូវប្រមូលផលបាននាំមកនូវបញ្ហាប្រឈមនានាដូចជា សេសសល់នូវកាកសំណល់កសិផលលើសតម្រូវការទីផ្សារ ដែលគំរាមកំហែងដល់ការធ្លាក់ចុះនៃតម្លៃ និងការខូចខាតទិន្នផលដែលលើសទាំងនោះ។]

  #v(4mm)
  #sub-title("នវានុវត្តន៍ជ្រក់ផ្កាស្ពៃរក្សាទុកបានយូរ", size: 13.5pt)
  #v(2.2mm)
  #narrative[ដើម្បីដោះស្រាយបញ្ហានេះ លោក ញឹប សារ៉ុន បាននាំមុខគេក្នុងការបង្កើតនវានុវត្តន៍កែច្នៃចំណីអាហារក្រោយពេលប្រមូលផល តាមរយៈការផលិតជ្រក់ផ្កាស្ពៃ។ នវានុវត្តន៍នេះ លោកបានផ្ដោតសំខាន់លើស្ថិរភាពខ្សែច្រវាក់ផ្គត់ផ្គង់ជាយុទ្ធសាស្ត្រ និងការរក្សាទុក ដែលបានកែច្នៃបង្វិលកសិផលដែលមានចំនួនលើសលប់ឱ្យទៅជាផលិតផលប្រើប្រាស់ដែលមានតម្លៃខ្ពស់ និងអាចរក្សាទុកបានយូរអង្វែង។ តាមរយៈការផ្លាស់ប្តូរបន្លែដែលសេសសល់ ងាយខូច និងមានតម្លៃថោក ឱ្យទៅជាផលិតផលអាហារវេចខ្ចប់ឯកទេសដែលមានអាយុកាលរក្សាទុកបានយូរ គំនិតផ្តួចផ្តើមនេះបានជួយកសិករពីការជន់ជោរកសិផលនៅលើទីផ្សារ។ នវានុវត្តន៍កែច្នៃខ្នាតតូចដ៏ឆ្លាតវៃនេះ បានលុបបំបាត់កាកសំណល់នៅក្នុងកសិដ្ឋានយ៉ាងមានប្រសិទ្ធភាព ធានាបាននូវប្រភពចំណូលដែលស្របតាមការរំពឹងទុកក្នុងអំឡុងពេលរដូវប្រមូលផល និងកសាងភាពធន់ខាងសេដ្ឋកិច្ចរយៈពេលវែងសម្រាប់សហគមន៍ទាំងមូល។]
]


#page(
  paper: "a4",
  margin: margin-right-page,
  fill: c-paper,
  foreground: join-rule(right: true),
  header: ch3-header("៣ · កម្រងករណីសិក្សា", "៣.១៤ · កែច្នៃបន្លែផ្លែឈើ"),
  footer: ch3-footer("right", "សិប្បកម្មកែច្នៃ និងវេចខ្ចប់ផលិតផលកសិកម្មសហគមន៍ តាំង ក្រូច"),
)[
  #section-head("៣.១៤", "សិប្បកម្មកែច្នៃ និងវេចខ្ចប់ផលិតផលកសិកម្មសហគមន៍ តាំង ក្រូច")
  #v(1.8mm)
  #text(size: 10pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោកស្រី សោម ស៊ីថា] #h(2.5mm)·#h(2.5mm) វិស័យ៖ កែច្នៃបន្លែផ្លែឈើ]
  #v(2.5mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(50%))
  #v(3.5mm)

  #grid(
    columns: (1fr, 84mm),
    gutter: 6mm,
    align: center,
    hero-side-stack([
      #block(
        width: 100%,
        stroke: (left: 2pt + c-sand-dark),
        inset: (left: 4mm, top: 1.5mm, bottom: 1.5mm),
      )[
        #text(size: 9.5pt, weight: 600, fill: c-sand-dark)[ទិសដៅនវានុវត្តន៍ស្នូល]
        #v(1.2mm)
        #set par(leading: 11pt, justify: false)
        #text(size: 12.2pt, weight: 600, fill: c-teal)[នវានុវត្តន៍បបរអំបុកឆ្អិនស្រាប់បែបទំនើប]
      ]
      #v(3.5mm)
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.8mm, y: 3mm))[
        #grid(
          columns: (24mm, 1fr),
          column-gutter: 3mm,
          row-gutter: 2mm,
          text(size: 10pt, weight: 600, fill: c-muted)[លេខករណី],
          text(size: 10.5pt, weight: 600, fill: c-teal)[៣.១៤ · រដូវកាលទី ១],
          text(size: 10pt, weight: 600, fill: c-muted)[ស្ថាបនិក],
          text(size: 10.5pt, weight: 500, fill: c-charcoal)[លោកស្រី សោម ស៊ីថា],
          text(size: 10pt, weight: 600, fill: c-muted)[វិស័យស្នូល],
          text(size: 10.5pt, fill: c-charcoal)[កែច្នៃបន្លែផ្លែឈើ],
        )
      ]]),
    env-photo("/assets/20SME/14somSitha.webp"),
  )

  #v(4mm)
  #narrative[លោកស្រី សោម ស៊ីថា បានប្រែក្លាយខ្លួនពីអ្នកលក់បន្លែតាមផ្សារបែបប្រពៃណី មកជាសហគ្រិនដ៏ជំនាញម្នាក់បន្ទាប់ពីបានចូលរួមក្នុងកម្មវិធីគ្រប់គ្រងអាជីវកម្មសម្រាប់ស្ត្រីក្នុងឆ្នាំ២០២០។ នៅត្រឹមឆ្នាំ២០២៣ លោកស្រីបានបង្កើតសិប្បកម្មកែច្នៃដែលមានលក្ខណៈវិជ្ជាជីវៈគ្រប់គ្រាន់ និងរៀបចំឡើងជាប្រព័ន្ធ ដោយផលិតនូវមុខទំនិញក្នុងស្រុកដែលមានតម្រូវការខ្ពស់ រួមមាន ទឹកខ្មេះស្រា ចេកឆាប និងជ្រក់បន្លែ។ រចនាសម្ព័ន្ធប្រតិបត្តិការរបស់លោកស្រី បានផ្សារភ្ជាប់គម្លាតរវាងការធ្វើកសិកម្ម និងការផលិតចំណីអាហារសម័យទំនើប ដើម្បីឆ្ពោះទៅរកកំណើនសេដ្ឋកិច្ចប្រកបដោយចីរភាពនៅក្នុងសហគមន៍របស់លោកស្រី។]

  #v(4mm)
  #sub-title("នវានុវត្តន៍បបរអំបុកឆ្អិនស្រាប់បែបទំនើប", size: 13.5pt)
  #v(2.2mm)
  #narrative[លោកស្រី សោម ស៊ីថា បានធ្វើនវានុវត្តន៍កែច្នៃលើចំណីអាហារដែលហៅថា “បបរអំបុក” ដែលបានផ្លាស់ប្តូរ “អំបុក” ដែលជាអាហារសម្រន់ធ្វើពីស្រូវលីងបែបប្រពៃណី និងនិយមបរិភោគតាមរដូវកាល ឱ្យទៅជាបបរដែលឆ្អិនស្រាប់ និងងាយស្រួលសម្រាប់ការបរិភោគ។ តាមរយៈការកែច្នៃអំបុកទៅជាបបរអំបុក ព្រមទាំងរក្សាបាននូវរសជាតិដើមបែបខ្មែរពិតៗ នវានុវត្តន៍របស់លោកស្រីបានបង្កើតនូវជម្រើសអាហារពេលព្រឹក និងអាហារសម្រន់ដែលមានភាពងាយស្រួលខ្ពស់ អាចរក្សាទុកបានយូរ និងស្របតាមវិធីរស់នៅរបស់ប្រជាជនក្នុងពេលបច្ចុប្បន្ន។ ការវិវត្តន៍ផលិតផលជាយុទ្ធសាស្ត្រនេះ ទទួលបានជោគជ័យក្នុងការលើកកម្ពស់អាហារចម្បងដែលសម្បូរដោយវប្បធម៌មួយនេះ ឱ្យទៅជាទំនិញវេចខ្ចប់សម្រាប់អ្នកប្រើប្រាស់ដែលមានផលចំណេញខ្ពស់ និងផ្តល់នូវគំរូដែលអាចពង្រីកវិសាលភាពបានសម្រាប់ការធ្វើពិពិធកម្មកសិកម្មដែលមានតម្លៃបន្ថែម។]
]


#page(
  paper: "a4",
  margin: margin-left-page,
  fill: c-paper,
  foreground: join-rule(),
  header: ch3-header("៣ · កម្រងករណីសិក្សា", "៣.១៥ · កែច្នៃផលិតផលត្នោត"),
  footer: ch3-footer("left", "Khmer Pantry"),
)[
  #section-head("៣.១៥", "Khmer Pantry")
  #v(1.8mm)
  #text(size: 10pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោកស្រី ចែម ធីតា] #h(2.5mm)·#h(2.5mm) វិស័យ៖ កែច្នៃផលិតផលត្នោត]
  #v(2.5mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(50%))
  #v(3.5mm)

  #grid(
    columns: (84mm, 1fr),
    gutter: 6mm,
    align: center,
    env-photo("/assets/20SME/15chemThida.webp"),
    hero-side-stack([
      #block(
        width: 100%,
        stroke: (left: 2pt + c-sand-dark),
        inset: (left: 4mm, top: 1.5mm, bottom: 1.5mm),
      )[
        #text(size: 9.5pt, weight: 600, fill: c-sand-dark)[ទិសដៅនវានុវត្តន៍ស្នូល]
        #v(1.2mm)
        #set par(leading: 11pt, justify: false)
        #text(size: 12.2pt, weight: 600, fill: c-teal)[នវានុវត្តន៍ម្សៅត្នោតសម្រាប់នំផេនខេក]
      ]
      #v(3.5mm)
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.8mm, y: 3mm))[
        #grid(
          columns: (24mm, 1fr),
          column-gutter: 3mm,
          row-gutter: 2mm,
          text(size: 10pt, weight: 600, fill: c-muted)[លេខករណី],
          text(size: 10.5pt, weight: 600, fill: c-teal)[៣.១៥ · រដូវកាលទី ១],
          text(size: 10pt, weight: 600, fill: c-muted)[ស្ថាបនិក],
          text(size: 10.5pt, weight: 500, fill: c-charcoal)[លោកស្រី ចែម ធីតា],
          text(size: 10pt, weight: 600, fill: c-muted)[វិស័យស្នូល],
          text(size: 10.5pt, fill: c-charcoal)[កែច្នៃផលិតផលត្នោត],
        )
      ]]),
  )

  #v(4mm)
  #narrative[លោកស្រី ចែម ធីតា បានបង្កើតសហគ្រាស Khmer Pantry ឡើង ដើម្បីកែច្នៃផ្លែត្នោតដ៏សម្បូរបែបរបស់កម្ពុជាឱ្យកាន់តែមានតម្លៃ និងមានទីផ្សារទូលំទូលាយ ជំនួសឱ្យការលក់ដូរតាមបែបធម្មតា។ ដោយសារចិត្តស្រឡាញ់ និងចង់ថែរក្សាម្ហូបអាហារខ្មែរ លោកស្រីបានបង្កើតវិធីចម្អិនដ៏ផ្ចិតផ្ចង់មួយ ចាប់តាំងពីការលាងសម្អាត ការសម្ងួត រហូតដល់ការកិនឱ្យម៉ដ្ត។ តាមរយៈការចូលរួមក្នុងគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ លោកស្រី ចែម ធីតា បានផ្លាស់ប្តូរពីការចម្អិននៅផ្ទះ ឱ្យទៅជាការអភិវឌ្ឍផលិតផលលំដាប់អាជីព ដើម្បីតម្រង់ទិសដៅទៅរកក្រុមអ្នកប្រើប្រាស់សម័យទំនើបដែលស្រឡាញ់សុខភាព។]

  #v(4mm)
  #sub-title("នវានុវត្តន៍ម្សៅត្នោតសម្រាប់នំផេនខេក", size: 13.5pt)
  #v(2.2mm)
  #narrative[ចំណុចពិសេសបំផុតរបស់ Khmer Pantry គឺការច្នៃប្រឌិតបច្ចេកវិទ្យាអាហារ ដោយប្តូរពីផ្លែត្នោតស្រស់ ឱ្យទៅជា «ម្សៅត្នោត» សម្រាប់ធ្វើនំផេនខេក ឆ្អិនស្រាប់។ អ្វីដែលជាការលំបាក និងជាជោគជ័យធំគឺបច្ចេកវិទ្យាសម្ងួត និងការច្នៃវាយនភាពម្សៅ ដើម្បីធ្វើធ្វើយ៉ាងណាឱ្យផ្លែត្នោតដែលងាយរលួយ ក្លាយទៅជាម្សៅម៉ដ្តក្រអូប អាចទុកបានយូរ ដោយមិនខ្លោចជាតិស្ករធម្មជាតិ និងមិនបាត់បង់ក្លិនឈ្ងុយរបស់វាឡើយ។ តាមរយៈការយកម្សៅត្នោតដែលមានសារធាតុចិញ្ចឹមច្រើននេះ ទៅលាយផ្សំជាមួយនំផេនខេកបែបបស្ចិមប្រទេស លោកស្រី ចែម ធីតា បានផ្សារភ្ជាប់គ្រឿងផ្សំបែបបុរាណខ្មែរ ទៅនឹងតម្រូវការអាហារពេលព្រឹកបែបសម័យទំនើប។ នំកញ្ចប់សម្រាប់លាយធ្វើភ្លាមៗដ៏ប្លែកអារម្មណ៍នេះ បានជួយលើកតម្លៃផ្លែត្នោតក្នុងស្រុក ឱ្យទៅជាផលិតផលដែលមានតម្លៃខ្ពស់ និងមានការវេចខ្ចប់ត្រឹមត្រូវនៅលើទីផ្សារ។]
]


#page(
  paper: "a4",
  margin: margin-right-page,
  fill: c-paper,
  foreground: join-rule(right: true),
  header: ch3-header("៣ · កម្រងករណីសិក្សា", "៣.១៦ · សិប្បកម្មកែច្នៃស្វាយចន្ទី"),
  footer: ch3-footer("right", "សិប្បកម្មកែច្នៃស្វាយចន្ទីជ័យសំបូរ"),
)[
  #section-head("៣.១៦", "សិប្បកម្មកែច្នៃស្វាយចន្ទីជ័យសំបូរ")
  #v(1.8mm)
  #text(size: 10pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោកស្រី អុិន ឡៃហួត] #h(2.5mm)·#h(2.5mm) វិស័យ៖ សិប្បកម្មកែច្នៃស្វាយចន្ទី]
  #v(2.5mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(50%))
  #v(3.5mm)

  #grid(
    columns: (1fr, 84mm),
    gutter: 6mm,
    align: center,
    hero-side-stack([
      #block(
        width: 100%,
        stroke: (left: 2pt + c-sand-dark),
        inset: (left: 4mm, top: 1.5mm, bottom: 1.5mm),
      )[
        #text(size: 9.5pt, weight: 600, fill: c-sand-dark)[ទិសដៅនវានុវត្តន៍ស្នូល]
        #v(1.2mm)
        #set par(leading: 11pt, justify: false)
        #text(size: 12.2pt, weight: 600, fill: c-teal)[នវានុវត្តន៍នំបារគ្រាប់ស្វាយចន្ទីសុខភាព]
      ]
      #v(3.5mm)
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.8mm, y: 3mm))[
        #grid(
          columns: (24mm, 1fr),
          column-gutter: 3mm,
          row-gutter: 2mm,
          text(size: 10pt, weight: 600, fill: c-muted)[លេខករណី],
          text(size: 10.5pt, weight: 600, fill: c-teal)[៣.១៦ · រដូវកាលទី ១],
          text(size: 10pt, weight: 600, fill: c-muted)[ស្ថាបនិក],
          text(size: 10.5pt, weight: 500, fill: c-charcoal)[លោកស្រី អុិន ឡៃហួត],
          text(size: 10pt, weight: 600, fill: c-muted)[វិស័យស្នូល],
          text(size: 10.5pt, fill: c-charcoal)[សិប្បកម្មកែច្នៃស្វាយចន្ទី],
        )
      ]]),
    env-photo("/assets/20SME/16inLaihout.webp"),
  )

  #v(4mm)
  #narrative[លោកស្រី អុិន ឡៃហួត ស្ថាបនិក សិប្បកម្មគ្រាប់ស្វាយចន្ទី ជ័យសំបូរ បានប្រែក្លាយការរៀបចំ និងហាលគ្រាប់ស្វាយចន្ទី ឱ្យទៅជាអាជីវកម្មមួយដែលមានលក្ខណៈអាជីព និងស្ដង់ដារ។ ដោយសារតែចង់ជួយដល់កសិករដាំស្វាយចន្ទីក្នុងស្រុក និងចង់បង្កើតអាជីវកម្មមួយដ៏រឹងមាំ លោកស្រីបានរៀបចំវិធីធ្វើការនៅក្នុងសិប្បកម្មយ៉ាងហ្មត់ចត់ ដើម្បីធានាបាននូវសុវត្ថិភាព និងការត្រួតពិនិត្យគុណភាព។]

  #v(4mm)
  #sub-title("នវានុវត្តន៍នំបារគ្រាប់ស្វាយចន្ទីសុខភាព", size: 13.5pt)
  #v(2.2mm)
  #narrative[តាមរយៈការចូលរួមក្នុងគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍ លោកស្រី អុិន ឡៃហួត បានបង្កើតគំនិតច្នៃប្រឌិតថ្មីមួយលើផ្នែកចំណីអាហារ ដោយបានវិវត្តគ្រាប់ស្វាយចន្ទីទៅជានំប្រូតេអុីនបារគ្រាប់ស្វាយចន្ទី ដែលមានគុណភាពខ្ពស់សម្រាប់អ្នកស្រឡាញ់សុខភាព។ ចំណុចពិសេសបំផុតនៃនំបារគ្រាប់ស្វាយចន្ទីនេះ គឺការប្រើប្រាស់វិធីសាស្ត្រកម្តៅ និងការលាយផ្សំរូបមន្តកម្រិតខ្ពស់ ដើម្បីកែច្នៃគ្រាប់ស្វាយចន្ទី ឱ្យទៅជាអាហារសម្រន់ ដែលអាចញ៉ាំបានភ្លាមៗ។ តាមរយៈការគ្រប់គ្រងលើរាល់ដំណាក់កាល ចាប់តាំងពីការរៀបចំគ្រឿងផ្សំ ការដាក់ទម្រង់ ការដុតនំ រហូតដល់ការផ្អាប់ឱ្យត្រជាក់តាមកម្រិតសីតុណ្ហភាពត្រឹមត្រូវ ដំណើរការនេះអាចរក្សាសារធាតុចិញ្ចឹមពីធម្មជាតិ និងភាពស្រួយស្រស់របស់គ្រាប់ចន្ទីបានយ៉ាងល្អ ដោយមិនបាច់ប្រើសារធាតុរក្សាទុកឡើយ។ ម្យ៉ាងទៀត ដោយមានការវេចខ្ចប់ជាពិសេសដែលជួយការពារផលិតផលបានល្អ និងមានសោភ័ណភាពទាក់ទាញ នវានុវត្តន៍នេះបានជួយលើកតម្លៃកសិផលប្រមូលផលក្នុងស្រុក ឱ្យទៅជាទំនិញកញ្ចប់ដែលមានតម្លៃខ្ពស់ និងអាចប្រកួតប្រជែងនៅលើទីផ្សារលក់រាយសម័យទំនើបបានយ៉ាងជោគជ័យ។]
]


#page(
  paper: "a4",
  margin: margin-left-page,
  fill: c-paper,
  foreground: join-rule(),
  header: ch3-header("៣ · កម្រងករណីសិក្សា", "៣.១៧ · កែច្នៃគ្រាប់ស្វាយចន្ទី"),
  footer: ch3-footer("left", "សិប្បកម្មសុវណ្ណភូមិ"),
)[
  #section-head("៣.១៧", "សិប្បកម្មសុវណ្ណភូមិ")
  #v(1.8mm)
  #text(size: 10pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោកស្រី ពិន ភិរម្យ] #h(2.5mm)·#h(2.5mm) វិស័យ៖ កែច្នៃគ្រាប់ស្វាយចន្ទី #h(2.5mm)·#h(2.5mm) #text(weight: 600, fill: c-sand-dark)[★ ជ័យលាភីលេខ ២]]
  #v(2.5mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(50%))
  #v(3.5mm)

  #grid(
    columns: (84mm, 1fr),
    gutter: 6mm,
    align: center,
    env-photo("/assets/20SME/17pinPhirom.webp"),
    hero-side-stack([
      #block(
        width: 100%,
        stroke: (left: 2pt + c-sand-dark),
        inset: (left: 4mm, top: 1mm, bottom: 1mm),
      )[
        #set par(leading: 11.5pt, justify: false)
        #text(size: 12pt, weight: 500, fill: c-teal)[«ការលើកកម្ពស់សក្តានុពលគ្រាប់ស្វាយចន្ទីខេត្តកំពង់ធំ តាមរយៈការកែច្នៃប៊ឺស្វាយចន្ទី»]
      ]
      #v(3.5mm)
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.8mm, y: 3mm))[
        #grid(
          columns: (24mm, 1fr),
          column-gutter: 3mm,
          row-gutter: 2mm,
          text(size: 10pt, weight: 600, fill: c-muted)[លេខករណី],
          text(size: 10.5pt, weight: 600, fill: c-teal)[៣.១៧ · រដូវកាលទី ១],
          text(size: 10pt, weight: 600, fill: c-muted)[ស្ថាបនិក],
          text(size: 10.5pt, weight: 500, fill: c-charcoal)[លោកស្រី ពិន ភិរម្យ],
          text(size: 10pt, weight: 600, fill: c-muted)[វិស័យស្នូល],
          text(size: 10.5pt, fill: c-charcoal)[កែច្នៃគ្រាប់ស្វាយចន្ទី],
        )
      ]]),
  )

  #v(4mm)
  #narrative[ដើម្បីដោះស្រាយបញ្ហាខ្វះខាតចំណេះដឹងផ្នែកកែច្នៃ និងទីផ្សារមិនទៀងទាត់ ដែលជាឧបសគ្គសម្រាប់កសិករដាំស្វាយចន្ទីខ្នាតតូចនៅក្នុងសហគមន៍ លោកស្រី ភិន ភិរម្យ បានបង្កើត សិប្បកម្មគ្រាប់ស្វាយចន្ទី សុវណ្ណភូមិ ដើម្បីជួយដល់សហគមន៍។ ជាមួយគ្នានេះដែរ លោកស្រីបានបង្កើតក្រុមការងារដ៏រឹងមាំ និងមានរចនាសម្ព័ន្ធមួយ ដើម្បីផ្សារភ្ជាប់ការធ្វើកសិកម្មបែបធម្មតា ទៅនឹងការផលិតចំណីអាហារតាមបែបសម័យទំនើប ដែលបង្កើតបានជាខ្សែច្រវាក់ផ្គត់ផ្គង់ក្នុងស្រុកដ៏គួរឱ្យទុកចិត្ត មានតម្លៃខ្ពស់ និងជួយបង្កើនប្រាក់ចំណូលដល់កសិករនៅតាមជនបទ។]

  #v(4mm)
  #sub-title("នវានុវត្តន៍ប៊ឺស្វាយចន្ទីធម្មជាតិ", size: 13.5pt)
  #v(2.2mm)
  #narrative[ដោយមានការគាំទ្រពីគម្រោងមន្ទីរពិសោធន៍នវានវុត្តន៍កំពង់ធំ សិប្បកម្មសុវណ្ណភូមិទទួលបានជោគជ័យក្នុងការបង្កើតគំនិតច្នៃប្រឌិតថ្មីលើផ្នែកចំណីអាហារ តាមរយៈការប្រើក្លាយគ្រាប់ចន្ទីរទៅជា  “ប៊ឺស្វាយចន្ទី” ដែលមានគុណភាពខ្ពស់ និងអាចរក្សាទុកបានយូរ។ ចំណុចពិសេសបំផុតនៃប៊ឺនេះ គឺស្ថិតនៅលើបច្ចេកវិទ្យាកិន និងការប្រើប្រាស់កម្តៅ ដើម្បីកិនគ្រាប់ស្វាយចន្ទីឱ្យទៅជាសាច់ប៊ឺដ៏ម៉ដ្តរលោង និងមានគុណភាពថេរ។ លោកស្រី ពិន ភិរម្យ បានរកឃើញវិធីសាស្ត្រដ៏ច្បាស់លាស់មួយក្នុងការគ្រប់គ្រងការ​ប្រេង និងការផ្សំសាច់ប៊ឺឱ្យចូលគ្នា ដោយប្រើប្រាស់តែខ្លាញ់ល្អពីធម្មជាតិរបស់គ្រាប់ស្វាយចន្ទីផ្ទាល់ ពោលគឺមិនបាច់ប្រើប្រាស់សារធាតុខ្លាញ់បំប្លែងបន្ថែមនោះឡើយ ខណៈពេលដែលរក្សាបាននូវរសជាតិឈ្ងុយឆ្ងាញ់បែបប្រពៃណីរបស់គ្រាប់ចន្ទីទាំងស្រុង។ ម្យ៉ាងទៀត ដោយមានការផ្លាស់ប្តូរមកប្រើប្រាស់ការវេចខ្ចប់បិទជិតខ្យល់កម្រិតខ្ពស់ ដែលជួយការពារផលិតផលឱ្យនៅល្អបានយូរ នវានុវត្តន៍នេះបានប្តូរកសិផលតាមរដូវកាលដែលមិនសូវទៀងទាត់ ឱ្យទៅជាផលិតផលលក់រាយដែលមានតម្លៃខ្ពស់ និងអាចប្រកួតប្រជែងនៅលើទីផ្សារទីក្រុងសម័យទំនើបបានយ៉ាងជោគជ័យ។]
]


#page(
  paper: "a4",
  margin: margin-right-page,
  fill: c-paper,
  foreground: join-rule(right: true),
  header: ch3-header("៣ · កម្រងករណីសិក្សា", "៣.១៨ · កែច្នៃវារីវប្បកម្មត្រី"),
  footer: ch3-footer("right", "សិប្បកម្មកែច្នៃត្រី សោភ័ណសុម៉េង"),
)[
  #section-head("៣.១៨", "សិប្បកម្មកែច្នៃត្រី សោភ័ណសុម៉េង")
  #v(1.8mm)
  #text(size: 10pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោក សួង សោភ័ណ] #h(2.5mm)·#h(2.5mm) វិស័យ៖ កែច្នៃវារីវប្បកម្មត្រី]
  #v(2.5mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(50%))
  #v(3.5mm)

  #grid(
    columns: (1fr, 84mm),
    gutter: 6mm,
    align: center,
    hero-side-stack([
      #block(
        width: 100%,
        stroke: (left: 2pt + c-sand-dark),
        inset: (left: 4mm, top: 1.5mm, bottom: 1.5mm),
      )[
        #text(size: 9.5pt, weight: 600, fill: c-sand-dark)[ទិសដៅនវានុវត្តន៍ស្នូល]
        #v(1.2mm)
        #set par(leading: 11pt, justify: false)
        #text(size: 12.2pt, weight: 600, fill: c-teal)[នវានុវត្តន៍ត្រីងៀតជ្រក់គ្រឿងបុក (ទឹកគ្រឿង) ឆ្អិនស្រេច]
      ]
      #v(3.5mm)
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.8mm, y: 3mm))[
        #grid(
          columns: (24mm, 1fr),
          column-gutter: 3mm,
          row-gutter: 2mm,
          text(size: 10pt, weight: 600, fill: c-muted)[លេខករណី],
          text(size: 10.5pt, weight: 600, fill: c-teal)[៣.១៨ · រដូវកាលទី ១],
          text(size: 10pt, weight: 600, fill: c-muted)[ស្ថាបនិក],
          text(size: 10.5pt, weight: 500, fill: c-charcoal)[លោក សួង សោភ័ណ],
          text(size: 10pt, weight: 600, fill: c-muted)[វិស័យស្នូល],
          text(size: 10.5pt, fill: c-charcoal)[កែច្នៃវារីវប្បកម្មត្រី],
        )
      ]]),
    env-photo("/assets/20SME/20suongSophorn.webp"),
  )

  #v(4mm)
  #narrative[លោក សួង សោភ័ណ បានបោះបង់ការងារផ្នែកព័ត៌មានវិទ្យា (IT) ដើម្បីមកបង្កើត «សិប្បកម្មត្រីសុភ័ណ្ឌ សុខម៉េង» ដោយបានកែប្រែវិធីសាស្ត្រធ្វើត្រីឆ្អើរ ឬត្រីងៀតបែបបុរាណរបស់គ្រួសារ ឱ្យទៅជាអាជីវកម្មកសិកម្មមួយដ៏ត្រឹមត្រូវ និងមានស្តង់ដារច្បាស់លាស់។ តាមរយៈការយកចំណេះដឹងតៗគ្នាពីគ្រួសារខាងប្រកៃ និងហាលត្រី មកប្រើប្រាស់ លោកបានពង្រីកការធ្វើនៅផ្ទះឱ្យទៅជាខ្សែច្រវាក់ផលិតកម្មខ្នាតស្តង់ដារ។ ដោយមានការរៀបចំរបៀបធ្វើការយ៉ាងហ្មត់ចត់ ចាប់តាំងពីការរើសត្រីស្រស់ រហូតដល់ការគ្រប់គ្រងសីតុណ្ហភាពពេលប្រកៃ ផ្អាប់ លោកបានបង្កើតសហគ្រាសដ៏រឹងមាំមួយ ដែលផ្អែកលើគុណភាពថេរ និងការប្រមូលទិញត្រីពីក្នុងស្រុក។]

  #v(4mm)
  #sub-title("នវានុវត្តន៍ត្រីងៀតជ្រក់គ្រឿងបុក (ទឹកគ្រឿង) ឆ្អិនស្រេច", size: 13.5pt)
  #v(2.2mm)
  #narrative[ដោយមានការគាំទ្រពីគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ ជោគជ័យដ៏ធំធេងរបស់សហគ្រាសមួយនេះ គឺគំនិតច្នៃប្រឌិតថ្មីលើផ្នែកចំណីអាហារ៖ នោះគឺ «ផលិតផលត្រីងៀតជ្រក់គ្រឿងបុក (ទឹកគ្រឿង)»។ ចំណុចពិសេសបំផុត គឺស្ថិតនៅលើបច្ចេកវិទ្យាបញ្ចូលរសជាតិគ្រឿងបុក និងការគ្រប់គ្រងជាតិទឹក ដើម្បីធ្វើធ្វើយ៉ាងណាឱ្យក្លិនឈ្ងុយ និងរសជាតិដ៏ស្មុគស្មាញនៃគ្រឿងបុកប្រពៃណីខ្មែរ—រួមមាន គល់ស្លឹកគ្រៃ រំដេង រមៀត និងស្លឹកក្រូចសើច—ជ្រាបចូលទៅក្នុងសាច់ត្រីបានយ៉ាងល្អ និងមិនបាត់បង់ទៅវិញ។ តាមរយៈការរក្សាតុល្យភាពជាតិប្រៃយ៉ាងច្បាស់លាស់ ផ្សំជាមួយវិធីសាស្ត្រសម្ងួតច្រើនដំណាក់កាល លោក សុភ័ណ្ឌ បានបង្កើតនូវផលិតផលត្រីងៀតដ៏ឈ្ងុយឆ្ងាញ់ អាចយកទៅចម្អិនញ៉ាំបានភ្លាមៗ និងរក្សាទុកបានយូរ ដោយមិនបាច់ប្រើសារធាតុរក្សាទុកឡើយ។ ការច្នៃប្រឌិតជាយុទ្ធសាស្ត្រនេះ ទទួលបានជោគជ័យក្នុងការលើកតម្លៃត្រីងៀតធម្មតា ឱ្យទៅជាទំនិញកញ្ចប់កម្រិតខ្ពស់ និងមានតម្លៃបន្ថែម សម្រាប់ប្រកួតប្រជែងនៅលើទីផ្សារលក់រាយសម័យទំនើប។]
]


#page(
  paper: "a4",
  margin: margin-left-page,
  fill: c-paper,
  foreground: join-rule(),
  header: ch3-header("៣ · កម្រងករណីសិក្សា", "៣.១៩ · ទេសចរណ៍ និងបដិសណ្ឋារកិច្ច"),
  footer: ch3-footer("left", "សហគមន៍ ទេសចរណ៍សំបូរព្រៃគុក"),
)[
  #section-head("៣.១៩", "សហគមន៍ ទេសចរណ៍សំបូរព្រៃគុក")
  #v(1.8mm)
  #text(size: 10pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោក ឡូន ឆួង] #h(2.5mm)·#h(2.5mm) វិស័យ៖ ទេសចរណ៍ និងបដិសណ្ឋារកិច្ច #h(2.5mm)·#h(2.5mm) #text(weight: 600, fill: c-sand-dark)[★ ពានរង្វាន់ «សហគ្រិនមានប្រជាប្រិយភាព»]]
  #v(2.5mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(50%))
  #v(3.5mm)

  #grid(
    columns: (84mm, 1fr),
    gutter: 6mm,
    align: center,
    env-photo("/assets/20SME/2lonChaung.webp"),
    hero-side-stack([#v(1mm)
      #block(
        width: 100%,
        stroke: (left: 2pt + c-sand-dark),
        inset: (left: 4mm, top: 1mm, bottom: 1mm),
      )[
        #set par(leading: 11.5pt, justify: false)
        #text(size: 12pt, weight: 500, fill: c-teal)[«ការផ្សារភ្ជាប់ទេសចរណ៍វប្បធម៌ និងធម្មជាតិ ទៅនឹងការអភិវឌ្ឍសេដ្ឋកិច្ចសហគមន៍មូលដ្ឋាន»]
      ] #v(2.5mm) #block(width: 100%, stroke: kpi-stroke, inset: (x: 3.5mm, y: 2.5mm))[#text(size: 9.8pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោក ឡូន ឆួង] #h(2.5mm)·#h(2.5mm) វិស័យ៖ ទេសចរណ៍ និងបដិសណ្ឋារកិច្ច #h(2.5mm)·#h(2.5mm) #text(weight: 600, fill: c-sand-dark)[★ ពានរង្វាន់ «សហគ្រិនមានប្រជាប្រិយភាព»]]]]),
  )

  #v(4mm)
  #narrative(size: 11.8pt, leading: 10.2pt)[តំបន់សំបូរព្រៃគុក ក្នុងខេត្តកំពង់ធំ មិនត្រឹមតែជាប្រាសាទបុរាណដ៏មានតម្លៃប៉ុណ្ណោះទេ ប៉ុន្តែក៏ជាផ្ទះសម្បែង និងជាកន្លែងរស់នៅសម្រាប់ក្រុមគ្រួសារក្នុងសហគមន៍មូលដ្ឋាន ដែលជីវភាពរស់នៅរបស់ពួកគាត់ពឹងផ្អែកយ៉ាងខ្លាំងលើវិស័យទេសចរណ៍ និងអាជីវកម្មខ្នាតតូចនៅទីនោះ។ លោក ឡូន ឆួង ដែលធំធាត់ដឹងក្ដីនៅក្បែរប្រាសាទប្រវត្តិសាស្រ្ដមួយនេះ លោកជាអ្នកដឹកនាំសហគមន៍ម្នាក់ ដែលមានការយល់ដឹងយ៉ាងស៊ីជម្រៅអំពីតថភាពសេដ្ឋកិច្ចនៃគ្រួសារដែលរស់នៅនៅក្នុងតំបន់នេះ។ តាមរយៈការចូលរួមយ៉ាងសកម្មនៅក្នុងគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ លោកបានធ្វើការយ៉ាងជិតស្និទ្ធជាមួយសិប្បករ កសិករ និងម្ចាស់ផ្ទះស្នាក់ ដើម្បីបង្កើតក្របខ័ណ្ឌការងារដ៏រឹងមាំមួយសម្រាប់វិស័យទេសចរណ៍សហគមន៍។ តាមរយៈការសម្របសម្រួល និងកិច្ចខិតខំប្រឹងប្រែងនៅថ្នាក់មូលដ្ឋាន មានដូចជាការផលិតសិប្បកម្ម និងការរៀបចំម្ហូបអាហារបែបប្រពៃណី និងការគ្រប់គ្រងផ្ទះស្នាក់ លោក ឡូន ឆួង បានធានាថាប្រជាជនក្នុងស្រុកមានការងារធ្វើ និងទទួលបានអត្ថប្រយោជន៍ពីការទទួលស្វាគមន៍ភ្ញៀវទេសចរ ដែលអញ្ជើញមកទស្សនាប្រាសាទសំបូរព្រៃគុក។ កត្តាទាំងនេះ បានផ្លាស់ប្តូរការអភិរក្សបេតិកភណ្ឌឱ្យទៅជាឱកាសបង្កើតប្រាក់ចំណូល និងការគាំទ្រដល់ការអភិវឌ្ឍសេដ្ឋកិច្ចប្រកបដោយចីរភាព។]

  #v(4mm)
  #sub-title("នវានុវត្តន៍ទេសចរណ៍សហគមន៍", size: 13.5pt)
  #v(2.2mm)
  #narrative(size: 11.8pt, leading: 10.2pt)[លោកបានបង្កើតជាល្បែងកម្សាន្តថ្មី សម្រាប់ភ្ញៀវទេសចរ ដើម្បីឱ្យពួកគេទទួលបានបទពិសោធន៍ថ្មីៗ។ បន្ថែមពីនេះទៀត លោក ឡូង ឆួង បាន និងកំពុងនាំមុខគេក្នុងការបង្កើតកញ្ចប់ល្បែងកម្សាន្ដទេសចរណ៍ ដែលជាល្បែងបែបបំពេញបេសកកម្ម និងសកម្មភាពបែបសិក្សារៀនសូត្រតាមរយៈការដើរទស្សនាប្រាសាទ។ តាមរយៈការធ្វើនវានុវត្តន៍នេះ ភ្ញៀវទេសចរនឹងទស្សនាតំបន់ប្រវត្តិសាស្ត្រសំបូរព្រៃគុកជាមួយនឹងការលេងល្បែងកម្សាន្ដថ្មីៗ តាមរយៈការបំពេញបេសកកម្មនានា ដើម្បីទទួលបានត្រា និងធ្វើដំណើរការទៅកាន់ដំណាក់កាលចុងក្រោយ។ ក្រោយពេលបញ្ចប់ល្បែងកម្សាន្ដនេះហើយ ភ្ញៀវទេសនឹងទទួលបានរង្វាន់ជាវត្ថុធ្វើដោយដៃពីសហគមន៍។ ការផ្លាស់ប្តូរការទស្សនាបែបអកម្ម មកជាការចូលរួមយ៉ាងសកម្មនេះ ត្រូវបានរៀបចំឡើងដើម្បីបង្កើនការចូលរួមរបស់ភ្ញៀវទេសចរឱ្យកាន់តែស៊ីជម្រៅ។]
]


#page(
  paper: "a4",
  margin: margin-right-page,
  fill: c-paper,
  foreground: join-rule(right: true),
  header: ch3-header("៣ · កម្រងករណីសិក្សា", "៣.២០ · សិប្បកម្មកំប្លោកច្នៃប្រឌិត"),
  footer: ch3-footer("right", "សិប្បកម្មផលិតផលកំប្លោក និងអាហារដ្ឋានបណ្ដែតទឹក"),
)[
  #section-head("៣.២០", "សិប្បកម្មផលិតផលកំប្លោក និងអាហារដ្ឋានបណ្ដែតទឹក")
  #v(1.8mm)
  #text(size: 10pt, fill: c-muted)[ស្ថាបនិក៖ #kh-em[លោកស្រី អ៊ួង ចាន់ថន] #h(2.5mm)·#h(2.5mm) វិស័យ៖ សិប្បកម្មកំប្លោកច្នៃប្រឌិត]
  #v(2.5mm)
  #line(length: 100%, stroke: 0.4pt + c-sand-dark.transparentize(50%))
  #v(3.5mm)

  #grid(
    columns: (1fr, 84mm),
    gutter: 6mm,
    align: center,
    hero-side-stack([
      #block(
        width: 100%,
        stroke: (left: 2pt + c-sand-dark),
        inset: (left: 4mm, top: 1mm, bottom: 1mm),
      )[
        #set par(leading: 11.5pt, justify: false)
        #text(size: 12pt, weight: 500, fill: c-teal)[«ការប្តូររុក្ខជាតិរំខានដល់បរិស្ថាន ឱ្យទៅជាផលិតផលសិប្បកម្មប្រណីត និងប្រភពចំណូលបៃតង»]
      ]
      #v(3.5mm)
      #block(width: 100%, stroke: kpi-stroke, radius: 0pt, inset: (x: 3.8mm, y: 3mm))[
        #grid(
          columns: (24mm, 1fr),
          column-gutter: 3mm,
          row-gutter: 2mm,
          text(size: 10pt, weight: 600, fill: c-muted)[លេខករណី],
          text(size: 10.5pt, weight: 600, fill: c-teal)[៣.២០ · រដូវកាលទី ១],
          text(size: 10pt, weight: 600, fill: c-muted)[ស្ថាបនិក],
          text(size: 10.5pt, weight: 500, fill: c-charcoal)[លោកស្រី អ៊ួង ចាន់ថន],
          text(size: 10pt, weight: 600, fill: c-muted)[វិស័យស្នូល],
          text(size: 10.5pt, fill: c-charcoal)[សិប្បកម្មកំប្លោកច្នៃប្រឌិត],
        )
      ]]),
    env-photo("/assets/20SME/18ouongChanThorn.webp"),
  )

  #v(4mm)
  #narrative[លោកស្រី អ៊ួង ចាន់ថន បានបង្កើតសិប្បកម្មផលិតផលកំប្លោក និងអាហារដ្ឋានបណ្ដែតទឹកឡើង ដើម្បីកែច្នៃកំប្លោក—ដែលជាស្មៅទឹកដ៏សម្បូរបែប និងជារឿយៗត្រូវបានគេបោះបង់ចោលជាកាកសំណល់បំផ្លាញបរិស្ថាន—ឱ្យទៅជាផលិតផលសិប្បកម្មកម្រិតខ្ពស់ និងមានតម្លៃខ្លាំង។ ដោយសារតែធំដឹងក្តីនៅក្បែរដងទឹកនៃប្រទេសកម្ពុជា លោកបានបង្វែរការយល់ដឹងស៊ីជម្រៅផ្នែកបរិស្ថាននេះ ទៅជាការបង្កើតអាជីវកម្មសិប្បកម្មប្រកបដោយចីរភាពមួយ។ តាមរយៈការរៀបចំរបៀបផលិតកម្មដ៏ត្រឹមត្រូវ និងមានលក្ខណៈអាជីព ដែលជួយគាំទ្រដល់ការប្រមូលផល និងការកែច្នៃវត្ថុធាតុដើមនៅក្នុងស្រុក លោក ចាន់ថន បានផ្លាស់ប្តូរពីរុក្ខជាតិរំខានដល់បរិស្ថាន ឱ្យទៅជាប្រភពចំណូលបៃតងដ៏គួរឱ្យទុកចិត្តសម្រាប់សហគមន៍របស់លោក។]

  #v(4mm)
  #sub-title("នវានុវត្តន៍កែច្នៃសរសៃកំប្លោកប្រណីតការពារផ្សិត", size: 13.5pt)
  #v(2.2mm)
  #narrative[ដោយមានការគាំទ្រពីគម្រោងមន្ទីរពិសោធន៍នវានវុត្តន៍កំពង់ធំ ជោគជ័យដ៏ធំធេងរបស់សហគ្រាសមួយនេះ គឺស្ថិតនៅលើការច្នៃប្រឌិតបច្ចេកវិទ្យាកែច្នៃវត្ថុធាតុដើម និងការរចនាម៉ូដបែបបរិស្ថាន។ ចំណុចពិសេសបំផុត គឺបច្ចេកវិទ្យាសម្ងួតដោយប្រើកម្តៅ និងការត្បាញកម្រិតខ្ពស់ ដើម្បីប្តូរទងកំប្លោកស្រស់ដែលមានជាតិទឹកច្រើន ឱ្យទៅជាសរសៃសិប្បកម្មដែលមានភាពធន់ ស្វិត និងមិនងាយឡើងដុះផ្សិត។ តាមរយៈគម្រោងនេះ លោក ចាន់ថន បាននាំមុខគេក្នុងការប្រើបច្ចេកទេសលាបពណ៌ការពារបែបធម្មជាតិ និងវិធីសាស្ត្ររចនារចនាសម្ព័ន្ធ ដែលជួយការពារសរសៃធម្មជាតិទាំងនោះមិនឱ្យខូចខាតទៅតាមពេលវេលា ខណៈពេលដែលរក្សាបាននូវរូបរាងទម្រង់នំយ៉ាងស្អាតឥតខ្ចោះ។ តាមរយៈការកែប្រែវិធីសាស្ត្រកែច្នៃទាំងនេះ ព្រមទាំងការដាក់បញ្ចូលនូវម៉ូដកាបូប និងមួកបែបសម័យទំនើប និងទាក់ទាញទីផ្សារ នវានុវត្តន៍នេះបានជួយលើកកម្ពស់សិល្បៈត្បាញបែបប្រពៃណីខ្មែរ ឱ្យទៅជាទំនិញប្រណីតដែលយកចិត្តទុកដាក់លើបរិស្ថាន និងអាចប្រកួតប្រជែងនៅលើទីផ្សាររចនាម៉ូដទាំងក្នុងស្រុក និងអន្តរជាតិបានយ៉ាងជោគជ័យ។]
]
