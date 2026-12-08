#import "../styles.typ": *

// ==============================================================================
// Chapter 4 editorial redesign · Folios ៧៥–៩០
// 100% Native Editable Typst Data & Charts · Zero Static Diagram SVG/PNG Images
// Strict Kantumruy Pro 12pt Narrative · Khmer-Only Identity · Balanced Spreads
// ==============================================================================

#let c-teal = rgb("#114554")
#let c-teal-mid = rgb("#50767A")
#let c-teal-dark = rgb("#0A2B35")
#let c-sand = rgb("#B39246")
#let c-sand-dark = rgb("#B39246")
#let c-sand-light = rgb("#D8B86C")
#let c-paper = rgb("#F7F7F3")
#let c-track = rgb("#ECECE6")
#let c-pre = rgb("#BFC7C6")
#let c-charcoal = rgb("#2B2D2F")
#let c-muted = rgb("#5A5E63")
#let c-white = rgb("#FFFFFF")
#let kpi-stroke = none
#let photo-stroke = 0.4pt + c-charcoal.transparentize(82%)
#let rule-gold = 0.55pt + c-sand-dark.transparentize(45%)

#let font-display = "Kantumruy Pro"
#let font-body = "Kantumruy Pro"

#set text(font: "Kantumruy Pro", size: 12pt, weight: 400, fill: c-charcoal, lang: "km")
#set par(leading: 10.5pt, spacing: 10.5pt, justify: false)

#let body-leading = 10.5pt
#let compact-leading = 9.5pt
#let section-leading = 11pt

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

#let ch4-header(left-txt, right-txt) = {
  grid(
    columns: (1fr, auto),
    align: horizon,
    text(font: font-display, size: 9.0pt, fill: c-muted)[#left-txt],
    text(font: font-body, size: 9.0pt, fill: c-muted)[#right-txt],
  )
}

#let ch4-footer(side, section-txt, dark: false) = {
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

// Confirmed Ch1/Ch2/Ch3 Primary Title Rule: 19pt, c-teal, weight 650, hanging indent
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

// Confirmed Ch1/Ch2/Ch3 Subtitle Rule: 13.5pt, weight 600, c-teal
#let sub-title(title, size: 13.5pt, color: c-teal) = {
  set par(leading: 7.5pt, justify: false)
  text(font: font-display, size: size, weight: 600, fill: color)[#title]
}

// Documentary Photo Card (preserves faces & exact aspect ratio cleanly via width + height)
#let doc-photo(img-path, w: 100%, h: 52mm) = {
  block(width: w, height: h, fill: white, stroke: photo-stroke, clip: true, below: 0pt)[
    #place(top + center)[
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
    #text(font: font-body, size: 9.2pt, fill: c-muted)[#cap]
  ]
}

#let placeholder-slot(num, current-img, issue-tag, needed-desc, box-w: 100%, box-h: 52mm) = {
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
      #text(size: 7.5pt, fill: c-charcoal)[#needed-desc]
    ]
    #v(1fr)
  ]
}

// Unified Opener Atmospheric Dim + Lower Teal Fade
#let opening-crop() = {
  place(top + left)[
    #block(width: 210mm, height: 297mm, clip: true)[
      #image("/assets/photos/12.jpg", width: 210mm, height: 297mm, fit: "cover")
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

// ==============================================================================
// 100% NATIVE EDITABLE TYPST CHART HELPERS (Edit numbers/labels directly here!)
// ==============================================================================

#let native-donut(segments, size: 54mm, r-out: 25.5mm, r-in: 16mm, center-num: "៤ វិស័យ", center-lbl: "២០ សហគ្រាស") = {
  let cx = size / 2
  let cy = size / 2
  let total = segments.map(s => s.pct).sum()
  box(width: size, height: size)[
    #{
      let cur = -90.0
      for seg in segments {
        let span = (seg.pct / total) * 360.0
        let a0 = cur
        let a1 = cur + span
        let steps = 28
        let pts = ()
        for i in range(steps + 1) {
          let ang = (a0 + (span * i / steps)) * 1deg
          pts.push((cx + r-out * calc.cos(ang), cy + r-out * calc.sin(ang)))
        }
        for i in range(steps + 1) {
          let ang = (a1 - (span * i / steps)) * 1deg
          pts.push((cx + r-in * calc.cos(ang), cy + r-in * calc.sin(ang)))
        }
        place(top + left, polygon(fill: seg.color, stroke: 1.0pt + white, ..pts))
        cur = a1
      }
    }
    #place(center + horizon)[
      #align(center)[
        #text(size: 18pt, weight: 650, fill: c-teal)[#center-num]\
        #v(-2mm)
        #text(size: 9.2pt, weight: 500, fill: c-muted)[#center-lbl]
      ]
    ]
  ]
}

#let native-hbar(rows, label-w: 50mm, bar-h: 5.5mm, gap: 3.8mm, max-val: 100.0) = {
  stack(
    dir: ttb,
    spacing: gap,
    ..rows.map(r => {
      let pct-w = calc.min(100%, (r.val / max-val) * 100%)
      grid(
        columns: (label-w, 1fr, 16mm),
        gutter: 3mm,
        align: (left + horizon, horizon, right + horizon),
        [
          #text(size: 10.5pt, weight: 500, fill: c-charcoal)[#r.label]
          #if "sub" in r and r.sub != none [
            \ #text(size: 9.2pt, fill: c-muted)[#r.sub]
          ]
        ],
        box(width: 100%, height: bar-h, fill: c-track)[
          #place(left + horizon, rect(width: pct-w, height: bar-h, fill: r.color, stroke: none))
        ],
        text(size: 11pt, weight: 650, fill: c-teal)[#r.val-kh],
      )
    })
  )
}

#let native-grouped-cols(items, max-val: 65.0, chart-h: 40mm, bar-w: 8.5mm) = {
  block(width: 100%, inset: (top: 1.5mm, bottom: 1.5mm))[
    #grid(
      columns: (auto, 1fr),
      align: horizon,
      stack(
        dir: ltr,
        spacing: 3.5mm,
        [#box(width: 3mm, height: 3mm, fill: c-pre) #h(1.2mm) #text(size: 9.2pt, fill: c-muted)[មុនចូលរួមគម្រោង]],
        [#box(width: 3mm, height: 3mm, fill: c-teal) #h(1.2mm) #text(size: 9.2pt, fill: c-charcoal)[ក្រោយចូលរួមគម្រោង]],
        [#box(width: 3mm, height: 3mm, fill: c-sand-dark) #h(1.2mm) #text(size: 9.2pt, weight: 500, fill: c-sand-dark)[កំណើនលេចធ្លោ]],
      ),
      [],
    )
    #v(3.5mm)
    #grid(
      columns: range(items.len()).map(_ => 1fr),
      gutter: 3.5mm,
      align: bottom,
      ..items.map(it => {
        let h-pre = calc.max(1.5mm, (it.pre / max-val) * chart-h)
        let h-post = calc.max(1.5mm, (it.post / max-val) * chart-h)
        let col-post = if it.at("accent", default: false) { c-sand-dark } else { c-teal }
        align(center)[
          #box(height: chart-h + 7.5mm)[
            #align(bottom + center)[
              #grid(
                columns: (auto, auto),
                gutter: 1.8mm,
                align: bottom,
                [
                  #align(center)[
                    #text(size: 9.2pt, weight: 500, fill: c-muted)[#it.pre-kh]\
                    #v(0.8mm)
                    #rect(width: bar-w, height: h-pre, fill: c-pre, stroke: none)
                  ]
                ],
                [
                  #align(center)[
                    #text(size: 9.2pt, weight: 650, fill: col-post)[#it.post-kh]\
                    #v(0.8mm)
                    #rect(width: bar-w, height: h-post, fill: col-post, stroke: none)
                  ]
                ],
              )
            ]
          ]
          #line(length: 100%, stroke: 0.35pt + c-charcoal.transparentize(76%))
          #v(1.4mm)
          #text(size: 10pt, weight: 600, fill: c-charcoal)[#it.label]\
          #text(size: 9.2pt, weight: 600, fill: if it.at("accent", default: false) { c-sand-dark } else { c-teal })[#it.delta]
        ]
      })
    )
  ]
}

#let native-paired-hbar(rows, label-w: 25mm, max-val: 100.0) = {
  stack(
    dir: ttb,
    spacing: 3mm,
    ..rows.map(r => {
      let w-pre = (r.pre / max-val) * 100%
      let w-post = (r.post / max-val) * 100%
      let post-col = if r.at("up", default: false) { c-sand-dark } else { c-teal }
      grid(
        columns: (label-w, 1fr, 34mm),
        gutter: 2.5mm,
        align: (left + horizon, horizon, right + horizon),
        text(size: 10.5pt, weight: 600, fill: c-charcoal)[#r.label],
        stack(
          dir: ttb,
          spacing: 1.2mm,
          box(width: 100%, height: 2.8mm, fill: c-track)[
            #place(left + horizon, rect(width: w-pre, height: 2.8mm, fill: c-pre, stroke: none))
          ],
          box(width: 100%, height: 3.4mm, fill: c-track)[
            #place(left + horizon, rect(width: w-post, height: 3.4mm, fill: post-col, stroke: none))
          ],
        ),
        align(right)[
          #text(size: 9.2pt, fill: c-muted)[#r.pre-kh]
          #text(size: 9.2pt, fill: c-muted)[ → ]
          #text(size: 10pt, weight: 650, fill: post-col)[#r.post-kh]
        ],
      )
    })
  )
}

#let native-stacked-100(segs, h: 7.5mm) = {
  grid(
    columns: segs.map(s => s.pct * 1fr),
    gutter: 0.8mm,
    ..segs.map(s => box(width: 100%, height: h, fill: s.color)[
      #if s.pct >= 12.0 [
        #align(center + horizon)[#text(
          size: 9.2pt,
          weight: 600,
          fill: if s.color == c-pre or s.color == c-sand-dark { c-charcoal } else { white },
        )[#s.pct-kh]]
      ]
    ])
  )
}

#let margin-left-page = (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm)
#let margin-right-page = (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm)

// ==============================================================================
// SPREAD 01 — FOLIOS ៧៥–៧៦: MONUMENTAL OPENER + ANALYTICAL OVERVIEW & INDEX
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
        text(size: 400pt, weight: 400, fill: rgb("#9CB7B9"))[៤],
      )
    ]
  ],
  foreground: join-rule(dark: true),
  header: none,
  footer: ch4-footer("left", "ជំពូក ០៤ · ការរកឃើញសំខាន់ៗ និងការវាយតម្លៃផលប៉ះពាល់", dark: true),
)[
  #metadata([ការរកឃើញសំខាន់ៗ និងការវាយតម្លៃផលប៉ះពាល់]) <ch-04>
  #v(26mm)
  #let opener-size = 40pt
  #text(size: opener-size, weight: 650, fill: white)[ជំពូក ០៤]
  #v(5mm)
  #set par(leading: 13.5pt, justify: false)
  #text(size: opener-size, weight: 650, fill: white)[
    ការរកឃើញសំខាន់ៗ\
    និងការវាយតម្លៃផលប៉ះពាល់
  ]
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: white,
  foreground: join-rule(right: true),
  header: none,
  footer: ch4-footer("right", "ទិដ្ឋភាពទូទៅនៃទិន្នន័យវិភាគ · ជំពូក ០៤"),
)[
  #v(2mm)
  #narrative[
    ជំពូកនេះធ្វើការវិភាគយ៉ាងស៊ីជម្រៅលើទិន្នន័យទាំងផ្នែកបរិមាណ និងគុណភាព ដែលប្រមូលបានពីការស្ទង់មតិ និងការវាយតម្លៃលើសហគ្រាសធុនតូច និងមធ្យម (SMEs) ទាំងអស់ដែលបានចូលរួមក្នុងគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍ខេត្តកំពង់ធំ រដូវកាលទី ១។ ការវិភាគនេះត្រូវបានរៀបចំឡើងដើម្បីឆ្លុះបញ្ចាំងពីការវិវត្តនៃរចនាសម្ព័ន្ធអាជីវកម្ម កម្រិតនៃការរីកចម្រើន ភាពនវានុវត្តន៍ ព្រមទាំងបញ្ហាប្រឈម និងតម្រូវការចាំបាច់សម្រាប់ជំហានបន្ទាប់។
  ]

  #v(5.5mm)
  #sub-title([មាតិកាផ្នែកវិភាគទាំង ៦ (រូបភាពទិន្នន័យទី ១ ដល់ទី ២២)])
  #v(3mm)

  #let idx-ch4(code, title, fig-range, pg) = block(
    width: 100%,
    inset: (y: 2.5mm),
    stroke: (bottom: 0.4pt + c-charcoal.transparentize(82%)),
  )[
    #grid(
      columns: (11mm, 1fr, 34mm, auto),
      gutter: 2mm,
      align: horizon,
      text(size: 10.5pt, weight: 600, fill: c-sand-dark)[#code],
      text(size: 10.8pt, weight: 500, fill: c-charcoal)[#title],
      align(right)[#text(size: 9pt, fill: c-muted)[#fig-range]],
      align(right)[#text(size: 10.8pt, weight: 600, fill: c-teal)[#pg]],
    )
  ]

  #idx-ch4("៤.១", "ទិដ្ឋភាពប្រជាសាស្ត្រ និងការបែងចែកវិស័យសេដ្ឋកិច្ច", "រូបភាព ១ – ២", "៧៧")
  #idx-ch4("៤.២", "គំរូអាជីវកម្ម បណ្តាញដៃគូ និងទំហំទីផ្សារ", "រូបភាព ៣ – ៧", "៧៩")
  #idx-ch4("៤.៣", "ការផ្សព្វផ្សាយ ធនធានមនុស្ស និងការគ្រប់គ្រង", "រូបភាព ៨ – ១៤", "៨២")
  #idx-ch4("៤.៤", "នវានុវត្តន៍ភាព និងសមត្ថភាពប្រកួតប្រជែង", "រូបភាព ១៥ – ២០", "៨៥")
  #idx-ch4("៤.៥", "បញ្ហាប្រឈម និងតម្រូវការគាំទ្រសម្រាប់អនាគត", "រូបភាព ២១ – ២២", "៨៧")
  #idx-ch4("៤.៦", "ការសំយោគលទ្ធផល និងសេចក្តីសន្និដ្ឋាន", "សរុបផលជះ", "៨៩")

  #v(6mm)
  #sub-title([សូចនាករស្នូលនៃផលប៉ះពាល់ជាក់ស្តែង (Key Impact Highlights)])
  #v(3.5mm)

  #let kpi-col(val, lbl, sub, accent) = block(
    width: 100%,
    stroke: (top: 0.6pt + accent),
    inset: (top: 3mm, bottom: 2mm),
  )[
    #text(size: 21pt, weight: 650, fill: accent)[#val]\
    #v(1mm)
    #text(size: 10.2pt, weight: 600, fill: c-charcoal)[#lbl]\
    #v(0.5mm)
    #set par(leading: 8pt, justify: false)
    #text(size: 9.2pt, fill: c-muted)[#sub]
  ]

  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 5mm,
    kpi-col("១០០%", "ការអភិវឌ្ឍផលិតផល", "សហគ្រាសទាំងអស់បានកែលម្អផលិតផល និងការវេចខ្ចប់", c-teal),
    kpi-col("៨០,០%", "គ្រប់គ្រងកម្រិតមធ្យម", "កើនពី ៤៦,៧% ដល់ ៨០% ក្រោយវគ្គបណ្តុះបណ្តាល", c-sand-dark),
    kpi-col("២០,០%", "សហគ្រាសខ្នាតមធ្យម", "កើនពី ១៣,៣% ដល់ ២០% ដោយពង្រីកទីផ្សារថ្មី", c-teal),
  )

  #v(6mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 5mm,
    focal-photo(
      "/assets/chapter4/ph01_field_survey.jpg",
      h: 49mm,
      y-min: 0.12,
      y-max: 0.79,
      x-center: 0.46,
      y-center: 0.44,
    ),
    block(width: 100%, stroke: (left: 0.8pt + c-sand-dark), inset: (left: 3.5mm, y: 1.5mm))[
      #sub-title([វិធីសាស្ត្រស្រាវជ្រាវ និងវាយតម្លៃ], size: 11.5pt)
      #v(1.5mm)
      #narrative(size: 10.2pt, leading: 8.8pt, fill: c-muted)[
        ការវាយតម្លៃធ្វើឡើងតាមរយៈការប្រៀបធៀបមុន និងក្រោយកម្មវិធីលើសហគ្រាសឆ្នើមចំនួន ២០ ក្នុង ៤ វិស័យសេដ្ឋកិច្ចស្នូល តាមរយៈកម្រងសំណួរស្ទង់មតិ និងការចុះត្រួតពិនិត្យផ្ទាល់នៅទីតាំងផលិតកម្ម។
      ]
    ],
  )
]

// ==============================================================================
// SPREAD 02 — FOLIOS ៧៧–៧៨: SECTION ៤.១ DEMOGRAPHICS & BUSINESS MATURITY
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: white,
  foreground: join-rule(),
  header: ch4-header("ជំពូក ០៤ · ការរកឃើញសំខាន់ៗ", "៤.១ · ទិដ្ឋភាពប្រជាសាស្ត្រ"),
  footer: ch4-footer("left", "វិស័យសេដ្ឋកិច្ចស្នូលទាំង ៤ (រូបភាពទី ១)"),
)[
  #section-head("៤.១", [ទិដ្ឋភាពប្រជាសាស្ត្រ និងការបែងចែកវិស័យសេដ្ឋកិច្ច])
  #v(3.5mm)
  #sub-title([ក. ការចាត់ថ្នាក់តាមវិស័យអាជីវកម្ម (រូបភាពទី ១)])
  #v(2.5mm)
  #narrative[
    គម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ រដូវកាលទី ១ បានកៀរគរសហគ្រាសឆ្នើមសរុបចំនួន #kh-em[២០ សហគ្រាស] តំណាងឱ្យ ៤ វិស័យសេដ្ឋកិច្ចស្នូលក្នុងខេត្តកំពង់ធំ ដែលការស្ទង់មតិលើលក្ខណៈទូទៅនេះជាទិន្នន័យគ្រឹះសម្រាប់តម្រង់ទិសដៅអភិវឌ្ឍន៍ឱ្យចំគោលដៅ។ ផ្អែកលើការបែងចែកតាមវិស័យ វិស័យកសិកម្ម និងកសិ-ឧស្សាហកម្មក្តោបក្តាប់ចំណែកធំជាងគេរហូតដល់ #kh-em[៤០%] នៃទំហំសរុប ដែលបង្ហាញយ៉ាងច្បាស់ពីសក្តានុពលធនធានធម្មជាតិនៃខេត្តកំពង់ធំក្នុងនាមជាជង្រុកកសិកម្ម។
  ]

  #v(4.5mm)
  #let sector-data = (
    (label: "កសិកម្ម និងកសិ-ឧស្សាហកម្ម", pct: 40.0, pct-kh: "៤០,០%", note: "សក្តានុពលជង្រុកកសិកម្ម និងតម្រូវការខ្សែច្រវាក់កែច្នៃ", color: c-teal),
    (label: "វិស័យផលិតកម្ម", pct: 26.7, pct-kh: "២៦,៧%", note: "ការហក់ឡើងនៃសិប្បកម្មកែច្នៃ និងស្តង់ដារផលិត", color: c-sand-dark),
    (label: "សិប្បកម្មកែច្នៃ", pct: 20.0, pct-kh: "២០,០%", note: "ផលិតផលអត្តសញ្ញាណវប្បធម៌ និងសេដ្ឋកិច្ចចក្រា", color: c-teal-mid),
    (label: "ទេសចរណ៍-បដិសណ្ឋារកិច្ច", pct: 13.3, pct-kh: "១៣,៣%", note: "កម្លាំងចលករជំរុញសេដ្ឋកិច្ចមូលដ្ឋាន និងទីផ្សារ", color: c-sand-light),
  )

  #block(width: 100%, stroke: kpi-stroke, inset: 4.5mm)[
    #grid(
      columns: (54mm, 1fr),
      gutter: 5mm,
      align: horizon,
      native-donut(sector-data, size: 52mm, r-out: 25mm, r-in: 15.5mm, center-num: "៤ វិស័យ", center-lbl: "២០ សហគ្រាស"),
      stack(
        dir: ttb,
        spacing: 3.2mm,
        ..sector-data.map(s => grid(
          columns: (3.5mm, 1fr, auto),
          gutter: 2.5mm,
          align: (top, top, top),
          block(width: 3.5mm, height: 3.5mm, fill: s.color),
          [
            #text(size: 10.5pt, weight: 600, fill: c-charcoal)[#s.label]\
            #text(size: 9.2pt, fill: c-muted)[#s.note]
          ],
          text(size: 12pt, weight: 650, fill: s.color)[#s.pct-kh],
        ))
      )
    )
  ]

  #v(4.5mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 6mm,
    [
      #sub-title([តម្រូវការខ្សែច្រវាក់កែច្នៃ], size: 11.8pt)
      #v(1.5mm)
      #narrative(size: 11.2pt, leading: 9.8pt)[
        ដោយសារអាជីវកម្មភាគច្រើនប្រឈមនឹងកង្វះខាតខ្សែច្រវាក់កែច្នៃ និងបច្ចេកវិទ្យាទំនើប ម្ចាស់សហគ្រាសក្នុងវិស័យកសិកម្មមានតម្រូវការខ្ពស់បំផុតក្នុងការទទួលបានការគាំទ្រពីគម្រោង ដើម្បីបង្កើតតម្លៃបន្ថែមលើកសិផលក្នុងស្រុក។
      ]
    ],
    [
      #sub-title([ផលិតកម្ម និងទេសចរណ៍], size: 11.8pt)
      #v(1.5mm)
      #narrative(size: 11.2pt, leading: 9.8pt)[
        វិស័យផលិតកម្មឈរនៅលំដាប់ទីពីរក្នុងសមាមាត្រ ២៦,៧% ខណៈសិប្បកម្មកែច្នៃក្តោបក្តាប់ ២០% និងទេសចរណ៍-បដិសណ្ឋារកិច្ច ១៣,៣% ដែលជាកម្លាំងចលករជំរុញសេដ្ឋកិច្ចមូលដ្ឋាន និងទីផ្សារ។
      ]
    ],
  )

  #v(5mm)
  #block(width: 100%, stroke: (top: 0.6pt + c-teal), inset: (top: 3mm))[
    #text(size: 10.2pt, weight: 600, fill: c-teal)[ទិសដៅអន្តរាគមន៍តាមវិស័យស្នូលទាំង ៤ (Sectoral Intervention Focus)]
    #v(2.2mm)
    #grid(
      columns: (1fr, 1fr),
      gutter: 5mm,
      [
        #text(size: 9.5pt, weight: 600, fill: c-teal)[១. កសិកម្ម & កែច្នៃ (៤០,០%)]\
        #text(size: 9pt, fill: c-muted)[ការបង្កើនតម្លៃបន្ថែម ការសម្ងួត និងបច្ចេកវិទ្យាវេចខ្ចប់ទំនើប]
      ],
      [
        #text(size: 9.5pt, weight: 600, fill: c-sand-dark)[២. ផលិតកម្ម & សិប្បកម្ម (៤៦,៧%)]\
        #text(size: 9pt, fill: c-muted)[ស្តង់ដារ SOP ការផ្លាស់ប្តូរពីដៃមកម៉ាស៊ីន និងការរចនាផលិតផល]
      ],
    )
    #v(2.5mm)
    #grid(
      columns: (1fr, 1fr),
      gutter: 5mm,
      [
        #text(size: 9.5pt, weight: 600, fill: c-teal-mid)[៣. សិប្បកម្មអត្តសញ្ញាណ (២០,០%)]\
        #text(size: 9pt, fill: c-muted)[ការអភិរក្សស្នាដៃមូលដ្ឋានផ្សារភ្ជាប់នឹងនិន្នាការសេដ្ឋកិច្ចចក្រា]
      ],
      [
        #text(size: 9.5pt, weight: 600, fill: c-charcoal)[៤. ទេសចរណ៍-បដិសណ្ឋារកិច្ច (១៣,៣%)]\
        #text(size: 9pt, fill: c-muted)[បទពិសោធន៍ភ្ញៀវទេសចរ ការផ្សព្វផ្សាយឌីជីថល និងបណ្តាញលក់]
      ],
    )
  ]
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: white,
  foreground: join-rule(right: true),
  header: ch4-header("៤.១ · ទិដ្ឋភាពប្រជាសាស្ត្រ", "ភាពចាស់ទុំនៃអាជីវកម្ម"),
  footer: ch4-footer("right", "រយៈពេលប្រតិបត្តិការអាជីវកម្ម (រូបភាពទី ២)"),
)[
  #sub-title([ខ. រយៈពេលប្រតិបត្តិការអាជីវកម្ម (រូបភាពទី ២)])
  #v(2.5mm)
  #narrative[
    ទិន្នន័យបានបង្ហាញថា សហគ្រាសដែលចូលរួមភាគច្រើនជាអាជីវកម្មដែលមានបទពិសោធន៍ និងដំណើរការយូរល្មមក្នុងទីផ្សារ ដោយក្នុងនោះសហគ្រាសដែលមានរយៈពេលប្រតិបត្តិការ #kh-em[៦–១០ ឆ្នាំ] មានចំនួនច្រើនជាងគេគឺ #kh-em[៣៣,៣%] ខណៈក្រុមអាយុកាលថ្មី #kh-em[១–៣ ឆ្នាំ] និងក្រុមចាស់វស្សា #kh-em[១១ ឆ្នាំឡើង] មានសមាមាត្រស្មើគ្នាគឺ #kh-em[២៦,៧%] រៀងៗខ្លួន និងក្រុម #kh-em[៤–៦ ឆ្នាំ] មាន #kh-em[១៣,៣%]។
  ]

  #v(4.5mm)
  #block(width: 100%, stroke: kpi-stroke, inset: 4.5mm)[
    #text(size: 10.8pt, weight: 600, fill: c-teal)[សមាមាត្រតាមរយៈពេលប្រតិបត្តិការអាជីវកម្ម (រូបភាពទី ២)]
    #v(3.5mm)
    #native-hbar(
      (
        (label: "៦ – ១០ ឆ្នាំ", sub: "កម្លាំងស្នូលមានស្ថិរភាពទីផ្សារ", val: 33.3, val-kh: "៣៣,៣%", color: c-teal),
        (label: "១ – ៣ ឆ្នាំ", sub: "អាជីវកម្មថ្មីមានភាពបត់បែនខ្ពស់", val: 26.7, val-kh: "២៦,៧%", color: c-teal),
        (label: "១១ ឆ្នាំឡើងទៅ", sub: "ចាស់វស្សាមានមូលដ្ឋានគ្រឹះរឹងមាំ", val: 26.7, val-kh: "២៦,៧%", color: c-teal),
        (label: "៤ – ៦ ឆ្នាំ", sub: "ដំណាក់កាលលូតលាស់ និងស្វែងរកទីផ្សារ", val: 13.3, val-kh: "១៣,៣%", color: c-teal),
      ),
      label-w: 50mm,
      bar-h: 5mm,
      gap: 3.5mm,
      max-val: 40.0,
    )
  ]

  #v(4.5mm)
  #narrative(size: 11.5pt, leading: 10pt)[
    ការចម្រុះគ្នារវាងអាជីវកម្មថ្មី និងអាជីវកម្មបទពិសោធន៍ខ្ពស់ បានបង្កើតជាបរិយាកាសអំណោយផលសម្រាប់ការផ្លាស់ប្តូរបទពិសោធន៍ និងការកសាងបណ្តាញទំនាក់ទំនងទៅវិញទៅមក ដើម្បីរុញច្រានអាជីវកម្មដែលជួបភាពទ្រឹងឱ្យឈានដល់កម្រិតថ្មី។
  ]

  #v(4.5mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 5mm,
    focal-photo(
      "/assets/chapter4/ph02_experience_sharing.png",
      h: 52mm,
      y-min: 0.03,
      y-max: 0.96,
      x-center: 0.50,
      y-center: 0.40,
    ),
    focal-photo(
      "/assets/chapter4/ph03_partner_network.jpg",
      h: 52mm,
      y-min: 0.12,
      y-max: 0.795,
      x-center: 0.50,
      y-center: 0.43,
    ),
  )
  #v(3.2mm)
  #text(size: 9pt, fill: c-muted)[ការផ្លាស់ប្តូរបទពិសោធន៍រវាងម្ចាស់សហគ្រាសថ្មី និងអាជីវកម្មចាស់វស្សា ក្នុងវគ្គប្រឹក្សា និងដំណើរទស្សនកិច្ចសិក្សា។]
]

// ==============================================================================
// SPREAD 03 — FOLIOS ៧៩–៨០: SECTION ៤.២ PARTNERS NETWORK & PRACTICAL UPGRADES
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: white,
  foreground: join-rule(),
  header: ch4-header("ជំពូក ០៤ · ការរកឃើញសំខាន់ៗ", "៤.២ · បណ្តាញដៃគូយុទ្ធសាស្ត្រ"),
  footer: ch4-footer("left", "ភាពជាដៃគូ មុន និងក្រោយគម្រោង (រូបភាពទី ៣ – ៤)"),
)[
  #section-head("៤.២", [គំរូអាជីវកម្ម ការពង្រីកបណ្តាញ និងទំហំទីផ្សារ])
  #v(3.5mm)
  #sub-title([ក. ការវិវត្តនៃបណ្តាញភាពជាដៃគូយុទ្ធសាស្ត្រ (រូបភាពទី ៣ និង ៤)])
  #v(2mm)
  #narrative[
    ការចូលរួមក្នុងគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍ខេត្តកំពង់ធំ បានបង្កើតជាកាតាលីករដ៏មានឥទ្ធិពលក្នុងការពង្រីកបណ្តាញទំនាក់ទំនងធុរកិច្ច។ មុនពេលចូលរួម សហគ្រាសរហូតដល់ #kh-em[៣៥,៧%] មានដៃគូត្រឹម ១–៣ ដៃគូប៉ុណ្ណោះ ប៉ុន្តែក្រោយគម្រោង ក្រុមដែលមានដៃគូ #kh-em[៧–១០ ដៃគូ] បានកើនឡើងយ៉ាងគំហុកដល់ #kh-em[២៣,១%] និងក្រុម #kh-em[លើសពី ១០ ដៃគូ] កើនឡើងទ្វេដងដល់ #kh-em[១៥,៤%]។
  ]

  #v(4.5mm)
  #block(width: 100%, stroke: kpi-stroke, inset: 4.5mm)[
    #text(size: 10.8pt, weight: 600, fill: c-teal)[ចំនួនដៃគូអាជីវកម្មសំខាន់ៗ មុន និងក្រោយកម្មវិធី (រូបភាពទី ៣ – ៤)]
    #v(3mm)
    #native-grouped-cols(
      (
        (label: "១ – ៣ ដៃគូ", pre: 35.7, post: 30.8, pre-kh: "៣៥,៧%", post-kh: "៣០,៨%", delta: "ថយចុះ -៤,៩%", accent: false),
        (label: "៤ – ៦ ដៃគូ", pre: 28.6, post: 30.7, pre-kh: "២៨,៦%", post-kh: "៣០,៧%", delta: "កើន +២,១%", accent: false),
        (label: "៧ – ១០ ដៃគូ", pre: 14.3, post: 23.1, pre-kh: "១៤,៣%", post-kh: "២៣,១%", delta: "ហក់ +៨,៨%", accent: true),
        (label: "លើសពី ១០ ដៃគូ", pre: 7.1, post: 15.4, pre-kh: "៧,១%", post-kh: "១៥,៤%", delta: "ទ្វេដង +៨,៣%", accent: true),
      ),
      max-val: 40.0,
      chart-h: 44mm,
    )
  ]

  #v(4.5mm)
  #narrative(size: 11.2pt, leading: 9.8pt)[
    មុនពេលចូលរួម អាជីវកម្មភាគច្រើនមានបណ្តាញចង្អៀត ព្រោះធ្វើអាជីវកម្មបែបឯកតោ ប៉ុន្តែតាមរយៈកម្មវិធីបណ្តុះបណ្តាល និងវេទិកាតភ្ជាប់បណ្តាញ វាបានបើកឱកាសឱ្យម្ចាស់អាជីវកម្មស្គាល់អ្នកផ្គត់ផ្គង់ថ្មីៗ និងដៃគូសហការកាន់តែច្រើន។
  ]

  #v(4mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 6mm,
    block(width: 100%, stroke: (top: 0.6pt + c-teal), inset: (top: 2.5mm))[
      #text(size: 10.5pt, weight: 600, fill: c-teal)[កំណើនបណ្តាញដៃគូ ៧+ ដៃគូ]\
      #text(size: 17pt, weight: 650, fill: c-teal)[២១,៤% → ៣៨,៥%]\
      #text(size: 9pt, fill: c-muted)[ការកើនឡើង +១៧,១% នៃសហគ្រាសមានបណ្តាញធំ]
    ],
    block(width: 100%, stroke: (top: 0.6pt + c-sand-dark), inset: (top: 2.5mm))[
      #text(size: 10.5pt, weight: 600, fill: c-sand-dark)[កំណើនដៃគូលើសពី ១០ ដៃគូ]\
      #text(size: 17pt, weight: 650, fill: c-sand-dark)[៧,១% → ១៥,៤%]\
      #text(size: 9pt, fill: c-muted)[កើនឡើងលើសទ្វេដងក្រោយបញ្ចប់គម្រោង]
    ],
  )
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: white,
  foreground: join-rule(right: true),
  header: ch4-header("៤.២ · គំរូអាជីវកម្ម", "ការកែលម្អប្រតិបត្តិការជាក់ស្តែង"),
  footer: ch4-footer("right", "ការផ្លាស់ប្តូរ និងកែលម្អអាជីវកម្ម (រូបភាពទី ៥)"),
)[
  #sub-title([ខ. ការផ្លាស់ប្តូរ និងកែលម្អសកម្មភាពអាជីវកម្មជាក់ស្តែង (រូបភាពទី ៥)])
  #v(2.5mm)
  #narrative[
    តាមរយៈការឆ្លើយតប និងការចុះអនុវត្តជាក់ស្តែង សហគ្រាសបានធ្វើការកែទម្រង់ដំណើរការផលិតកម្ម និងប្រព័ន្ធប្រតិបត្តិការរបស់ខ្លួនលើចំណុចស្នូលចំនួន ៥ យ៉ាងជាក់លាក់ដូចខាងក្រោម៖
  ]

  #v(4mm)
  #let op-upgrades = (
    (no: "០១", title: "ការធ្វើទំនើបកម្មឧបករណ៍ផលិតកម្ម", detail: "ផ្លាស់ប្តូរដំណើរការពីការប្រើប្រាស់កម្លាំងដៃបែបបុរាណ មកជាការប្រើប្រាស់ម៉ាស៊ីន (Hand to Machine) ដើម្បីបង្កើនផលិតភាព និងឯកភាពគុណភាព។"),
    (no: "០២", title: "ការកែលម្អការវេចខ្ចប់ និងស្លាកសញ្ញា", detail: "រចនាការវេចខ្ចប់ផលិតផលឱ្យមានភាពប្រណីត ទាក់ទាញ សុវត្ថិភាព និងស្របតាមស្តង់ដារអនាម័យទីផ្សារទំនើប។"),
    (no: "០៣", title: "ការរៀបចំប្លង់ទីតាំង និងការបែងចែក", detail: "រៀបចំប្លង់ទីតាំងផលិតកម្មឡើងវិញ ដោយបែងចែកដាច់ពីគ្នារវាងកន្លែងផលិតទឹក និងកន្លែងកែច្នៃផ្សេងៗ ដើម្បីធានាសុវត្ថិភាពខ្ពស់។"),
    (no: "០៤", title: "នីតិវិធីប្រតិបត្តិស្តង់ដារ (SOP)", detail: "ដាក់ឱ្យអនុវត្តប្រព័ន្ធនីតិវិធីប្រតិបត្តិស្តង់ដារ (SOP) និងការកត់ត្រាផលិតកម្មជាប្រព័ន្ធសម្រាប់ត្រួតពិនិត្យគុណភាព។"),
    (no: "០៥", title: "នីតិវិធីចុះបញ្ជី និងស្តង់ដារផ្លូវច្បាប់", detail: "ត្រៀមលក្ខណៈចុះបញ្ជីផលិតផល ស្លាកយីហោ និងបំពេញលក្ខខណ្ឌគតិយុត្តដើម្បីឈានចូលបណ្តាញទីផ្សារផ្លូវការ។"),
  )

  #stack(
    dir: ttb,
    spacing: 3.4mm,
    ..op-upgrades.map(u => block(
      width: 100%,
      stroke: (bottom: 0.4pt + c-charcoal.transparentize(80%)),
      inset: (bottom: 3.2mm),
    )[
      #grid(
        columns: (9.5mm, 1fr),
        gutter: 2.5mm,
        align: top,
        text(size: 12pt, weight: 650, fill: c-teal)[#u.no],
        [
          #text(size: 11pt, weight: 600, fill: c-teal)[#u.title]\
          #v(0.8mm)
          #set par(leading: 9.5pt, justify: false, linebreaks: "simple")
          #text(size: 10.2pt, fill: c-charcoal)[#u.detail]
        ],
      )
    ])
  )

  #v(4.5mm)
  #block(width: 100%, stroke: (left: 0.8pt + c-sand-dark), inset: (left: 3.5mm, y: 1.5mm))[
    #narrative(size: 10.8pt, leading: 9.2pt, fill: c-muted)[
      ការផ្លាស់ប្តូរទាំង ៥ ចំណុចនេះ បានជួយសហគ្រាសប្តូរពីរបៀបផលិតតាមទម្លាប់ មកជាខ្សែច្រវាក់ផលិតកម្មដែលមានអនាម័យ សុវត្ថិភាព និងអាចផ្គត់ផ្គង់ដល់ទីផ្សារទំនើបបាន។
    ]
  ]

  #v(4.5mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 5mm,
    focal-photo(
      "/assets/chapter4/ph04_factory_layout_audit.jpg",
      h: 52mm,
      y-min: 0.25,
      y-max: 0.88,
      x-center: 0.55,
      y-center: 0.56,
    ),
    focal-photo(
      "/assets/chapter4/ph05_processing_tanks.jpg",
      h: 52mm,
      y-min: 0.02,
      y-max: 0.96,
      x-center: 0.50,
      y-center: 0.44,
    ),
  )
  #v(3.2mm)
  #text(size: 9pt, fill: c-muted)[ការចុះពិនិត្យប្លង់ទីតាំងផលិតកម្ម ការធ្វើទំនើបកម្មឧបករណ៍ និងការអនុវត្តស្តង់ដារអនាម័យផ្ទាល់នៅទីតាំងសហគ្រាស។]
]

// ==============================================================================
// SPREAD 04 — FOLIOS ៨១–៨២: MARKET SIZE SPECTRUM + SECTION ៤.៣ VISIBILITY & HR
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: white,
  foreground: join-rule(),
  header: ch4-header("ជំពូក ០៤ · ការរកឃើញសំខាន់ៗ", "៤.២ · ការប្រែប្រួលទំហំទីផ្សារ"),
  footer: ch4-footer("left", "ទំហំទីផ្សារសហគ្រាស (រូបភាពទី ៦ – ៧)"),
)[
  #sub-title([គ. ការប្រៀបធៀបទំហំទីផ្សាររបស់សហគ្រាស មុន និងក្រោយ (រូបភាពទី ៦ – ៧)])
  #v(2.5mm)
  #narrative[
    មុនពេលចូលរួម សហគ្រាសខ្នាតមីក្រូមានចំនួនរហូតដល់ #kh-em[៤៦,៧%] ខ្នាតតូច #kh-em[៤០,០%] និងខ្នាតមធ្យមមានត្រឹមតែ #kh-em[១៣,៣%] ប៉ុណ្ណោះ។ ក្រោយពេលបញ្ចប់គម្រោង សមាមាត្រខ្នាតមីក្រូបានថយចុះមកត្រឹម #kh-em[៤០,០%] ខណៈសហគ្រាសខ្នាតមធ្យមបានកើនឡើងដល់ #kh-em[២០,០%] រីឯខ្នាតតូចរក្សាស្ថិរភាពនៅ #kh-em[៤០,០%]។
  ]

  #v(4.5mm)
  #block(width: 100%, stroke: kpi-stroke, inset: 4.5mm)[
    #text(size: 10.8pt, weight: 600, fill: c-teal)[វិសាលភាពរចនាសម្ព័ន្ធទំហំទីផ្សារ ១០០% មុន និងក្រោយគម្រោង (រូបភាពទី ៦ – ៧)]
    #v(3.5mm)
    #text(size: 9.5pt, weight: 600, fill: c-muted)[មុនចូលរួមកម្មវិធី InnoLab (រូបភាពទី ៦)]
    #v(1.2mm)
    #native-stacked-100((
      (pct: 46.7, pct-kh: "មីក្រូ ៤៦,៧%", color: c-pre),
      (pct: 40.0, pct-kh: "តូច ៤០,០%", color: c-teal),
      (pct: 13.3, pct-kh: "១៣,៣%", color: c-sand-dark),
    ), h: 9mm)
    #v(4mm)
    #text(size: 9.5pt, weight: 600, fill: c-teal)[ក្រោយបញ្ចប់កម្មវិធី InnoLab (រូបភាពទី ៧)]
    #v(1.2mm)
    #native-stacked-100((
      (pct: 40.0, pct-kh: "មីក្រូ ៤០,០%", color: c-pre),
      (pct: 40.0, pct-kh: "តូច ៤០,០%", color: c-teal),
      (pct: 20.0, pct-kh: "មធ្យម ២០,០%", color: c-sand-dark),
    ), h: 9mm)

    #v(5mm)
    #line(length: 100%, stroke: 0.45pt + c-charcoal.transparentize(80%))
    #v(3.5mm)

    #grid(
      columns: (1fr, 1fr, 1fr),
      gutter: 4mm,
      [
        #text(size: 10pt, weight: 600, fill: c-muted)[ខ្នាតមីក្រូ (Micro)]\
        #text(size: 15pt, weight: 650, fill: c-charcoal)[៤៦,៧% → ៤០,០%]\
        #text(size: 9pt, weight: 600, fill: c-teal)[ថយ -៦,៧% (រីកចម្រើនឡើងកម្រិត)]
      ],
      [
        #text(size: 10pt, weight: 600, fill: c-teal)[ខ្នាតតូច (Small)]\
        #text(size: 15pt, weight: 650, fill: c-teal)[៤០,០% → ៤០,០%]\
        #text(size: 9pt, weight: 500, fill: c-muted)[រក្សាស្ថិរភាពប្រតិបត្តិការ]
      ],
      [
        #text(size: 10pt, weight: 600, fill: c-sand-dark)[ខ្នាតមធ្យម (Medium)]\
        #text(size: 15pt, weight: 650, fill: c-sand-dark)[១៣,៣% → ២០,០%]\
        #text(size: 9pt, weight: 600, fill: c-sand-dark)[កើន +៦,៧% (ពង្រីកអន្តរខេត្ត)]
      ],
    )
  ]

  #v(5mm)
  #sub-title([ផលជះសេដ្ឋកិច្ចពិតប្រាកដ (Economic Impact)], size: 12.5pt)
  #v(2mm)
  #narrative[
    ការផ្លាស់ប្តូរភាគរយនេះ គឺជាភស្តុតាងដ៏មានឥទ្ធិពលបំផុតដែលបង្ហាញថា គម្រោងនេះមិនត្រឹមតែផ្តល់ទ្រឹស្តីទេ ប៉ុន្តែបង្កើតជា «ផលជះសេដ្ឋកិច្ចពិតប្រាកដ»។ ការដែលភាគរយខ្នាតមីក្រូធ្លាក់ចុះ ហើយខ្នាតមធ្យមកើនឡើង គឺដោយសារសហគ្រាសមួយចំនួនបានពង្រីកទំហំប្រតិបត្តិការ បង្កើនផលិតភាព និងពង្រីកទីផ្សារចេញពីក្នុងស្រុកទៅកាន់កម្រិតអន្តរខេត្ត ឬទូទាំងប្រទេស ដែលធ្វើឱ្យចំណាត់ថ្នាក់អាជីវកម្មរបស់ពួកគេត្រូវបានលើកកម្ពស់។
  ]
  #v(3mm)
  #block(width: 100%, stroke: (left: 0.8pt + c-teal), inset: (left: 4mm, y: 1.5mm))[
    #narrative(size: 11pt, leading: 9.5pt, fill: c-muted)[
      កំណើនពី ១៣,៣% ដល់ ២០,០% នៅក្នុងចង្កោមខ្នាតមធ្យម បង្ហាញពីសន្ទុះកំណើនស្មើនឹង +៥០,៤% ធៀបនឹងចំនួនដើមមុនពេលអនុវត្តគម្រោង។
    ]
  ]

  #v(4.5mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 6mm,
    block(width: 100%, stroke: (top: 0.6pt + c-teal), inset: (top: 2.5mm))[
      #text(size: 10.2pt, weight: 600, fill: c-teal)[ទីផ្សារក្នុងស្រុក និងថ្នាក់ខេត្ត]\
      #text(size: 9.5pt, fill: c-muted)[សហគ្រាសខ្នាតមីក្រូ និងខ្នាតតូច បានពង្រឹងមូលដ្ឋានផ្គត់ផ្គង់ទំនិញស្តង់ដារជូនអ្នកប្រើប្រាស់ក្នុងខេត្តកំពង់ធំ។]
    ],
    block(width: 100%, stroke: (top: 0.6pt + c-sand-dark), inset: (top: 2.5mm))[
      #text(size: 10.2pt, weight: 600, fill: c-sand-dark)[ការពង្រីកទៅអន្តរខេត្ត និងថ្នាក់ជាតិ]\
      #text(size: 9.5pt, fill: c-muted)[សហគ្រាសដែលឈានឡើងខ្នាតមធ្យម (២០%) ចាប់ផ្តើមនាំផលិតផលទៅទីផ្សាររាជធានីភ្នំពេញ និងខេត្តជិតខាង។]
    ],
  )
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: white,
  foreground: join-rule(right: true),
  header: ch4-header("៤.៣ · ការផ្សព្វផ្សាយ និងធនធានមនុស្ស", "ភាពមើលឃើញទីផ្សារ និង HR"),
  footer: ch4-footer("right", "ការមើលឃើញក្នុងទីផ្សារ និងធនធានមនុស្ស (រូបភាពទី ៨ – ១០)"),
)[
  #section-head("៤.៣", [ការផ្សព្វផ្សាយទីផ្សារ ធនធានមនុស្ស និងការគ្រប់គ្រង])
  #v(3mm)
  #sub-title([ក. ការមើលឃើញក្នុងទីផ្សារ មុន និងក្រោយគម្រោង (រូបភាពទី ៨ – ៩)])
  #v(2mm)
  #narrative(size: 11.5pt, leading: 10pt)[
    មុនពេលចូលរួម សហគ្រាស ៥០% វាយតម្លៃការផ្សព្វផ្សាយខ្លួនថាកម្រិតទាប (កម្រិត ២) និង ៥០% នៅកម្រិតខ្ពស់ (កម្រិត ៣)។ ក្រោយបញ្ចប់គម្រោង #kh-em[៦០%] បានឈានដល់កម្រិតខ្ពស់ (កម្រិត ៣) និង #kh-em[៤០%] ឈានដល់កម្រិតខ្ពស់បំផុត (កម្រិត ៤) — សរុប #kh-em[១០០%] ស្ថិតក្នុងកម្រិតខ្ពស់ បង្ហាញពីប្រសិទ្ធភាពនៃការកសាងម៉ាកយីហោ (Branding)។
  ]

  #v(3.5mm)
  #block(width: 100%, stroke: kpi-stroke, inset: 4mm)[
    #native-grouped-cols(
      (
        (label: "កម្រិត ១ (គ្មាន)", pre: 0.0, post: 0.0, pre-kh: "០%", post-kh: "០%", delta: "ថេរ ០%", accent: false),
        (label: "កម្រិត ២ (ទាប)", pre: 50.0, post: 0.0, pre-kh: "៥០%", post-kh: "០%", delta: "ថយ -៥០%", accent: false),
        (label: "កម្រិត ៣ (ខ្ពស់)", pre: 50.0, post: 60.0, pre-kh: "៥០%", post-kh: "៦០%", delta: "កើន +១០%", accent: false),
        (label: "កម្រិត ៤ (ខ្ពស់បំផុត)", pre: 0.0, post: 40.0, pre-kh: "០%", post-kh: "៤០%", delta: "ថ្មី +៤០%", accent: true),
      ),
      max-val: 70.0,
      chart-h: 35mm,
      bar-w: 7.5mm,
    )
  ]

  #v(4mm)
  #sub-title([ខ. ប្រសិទ្ធភាពនៃការអភិវឌ្ឍសមត្ថភាពធនធានមនុស្ស (រូបភាពទី ១០)])
  #v(2mm)
  #narrative(size: 11.5pt, leading: 10pt)[
    ភាគរយភាគច្រើនគឺ #kh-em[៦០%] បានវាយតម្លៃថាគម្រោងមានប្រសិទ្ធភាពក្នុងកម្រិតមធ្យម (កម្រិត ៣) ខណៈ #kh-em[២០%] មានប្រសិទ្ធភាពខ្ពស់ (កម្រិត ៤) និង #kh-em[២០%] មានប្រសិទ្ធភាពទាប (កម្រិត ២) បង្ហាញថាទោះមានការជួយជ្រោមជ្រែងក៏ដោយ ក៏នៅមានតម្រូវការក្នុងការបន្តបណ្តុះបណ្តាលជំនាញបច្ចេកទេស និងការគ្រប់គ្រងបុគ្គលិកស៊ីជម្រៅបន្ថែមទៀត។
  ]

  #v(3mm)
  #block(width: 100%, stroke: kpi-stroke, inset: 4mm)[
    #native-hbar(
      (
        (label: "កម្រិត ៤ (ខ្ពស់)", val: 20.0, val-kh: "២០,០%", color: c-sand-dark),
        (label: "កម្រិត ៣ (មធ្យម)", val: 60.0, val-kh: "៦០,០%", color: c-teal),
        (label: "កម្រិត ២ (ទាប)", val: 20.0, val-kh: "២០,០%", color: c-pre),
        (label: "កម្រិត ១ (គ្មានប្រសិទ្ធភាព)", val: 0.0, val-kh: "០,០%", color: c-track),
      ),
      label-w: 46mm,
      bar-h: 4.5mm,
      gap: 2.8mm,
      max-val: 70.0,
    )
  ]
]

// ==============================================================================
// SPREAD 05 — FOLIOS ៨៣–៨៤: SECTION ៤.៣ MANAGEMENT MATURITY & DIGITAL PLATFORMS
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: white,
  foreground: join-rule(),
  header: ch4-header("ជំពូក ០៤ · ការរកឃើញសំខាន់ៗ", "៤.៣ · កម្រិតនៃការគ្រប់គ្រងអាជីវកម្ម"),
  footer: ch4-footer("left", "កម្រិតគ្រប់គ្រងអាជីវកម្ម (រូបភាពទី ១១ – ១២)"),
)[
  #sub-title([គ. កម្រិតនៃការគ្រប់គ្រងអាជីវកម្ម មុន និងក្រោយគម្រោង (រូបភាពទី ១១ – ១២)])
  #v(2.5mm)
  #narrative[
    មុនពេលចូលរួមគម្រោង សហគ្រាសភាគច្រើនគ្រប់គ្រងតាមបែបគ្រួសារ ឬកម្រិតមូលដ្ឋាន (Lower-level management) រហូតដល់ #kh-em[៥៣,៣%] កម្រិតមធ្យម #kh-em[៤៦,៧%] និងគ្មានកម្រិតជាន់ខ្ពស់ (០%) ឡើយ។ ក្រោយពេលបញ្ចប់គម្រោង ស្ថានភាពបានផ្លាស់ប្តូរគួរឱ្យកត់សម្គាល់ ដោយ #kh-em[៨០,០%] បានអភិវឌ្ឍដល់កម្រិតមធ្យម #kh-em[៦,៧%] ឈានដល់កម្រិតជាន់ខ្ពស់ និងនៅសល់តែ #kh-em[១៣,៣%] ប៉ុណ្ណោះនៅកម្រិតមូលដ្ឋាន។
  ]

  #v(4.5mm)
  #block(width: 100%, stroke: kpi-stroke, inset: 4.5mm)[
    #text(size: 10.8pt, weight: 600, fill: c-teal)[ការផ្លាស់ប្តូរកម្រិតគ្រប់គ្រងអាជីវកម្ម មុន និងក្រោយ (រូបភាពទី ១១ – ១២)]
    #v(3mm)
    #native-grouped-cols(
      (
        (label: "កម្រិតមូលដ្ឋាន (Lower)", pre: 53.3, post: 13.3, pre-kh: "៥៣,៣%", post-kh: "១៣,៣%", delta: "ថយ -៤០,០%", accent: false),
        (label: "កម្រិតមធ្យម (Middle)", pre: 46.7, post: 80.0, pre-kh: "៤៦,៧%", post-kh: "៨០,០%", delta: "ហក់ +៣៣,៣%", accent: true),
        (label: "កម្រិតជាន់ខ្ពស់ (Top)", pre: 0.0, post: 6.7, pre-kh: "០,០%", post-kh: "៦,៧%", delta: "ថ្មី +៦,៧%", accent: true),
      ),
      max-val: 90.0,
      chart-h: 46mm,
      bar-w: 11mm,
    )
  ]

  #v(4.5mm)
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 4.5mm,
    block(width: 100%, stroke: (top: 0.6pt + c-teal), inset: (top: 2mm))[
      #text(size: 21pt, weight: 650, fill: c-teal)[៨០,០%]\
      #text(size: 10pt, weight: 600, fill: c-charcoal)[គ្រប់គ្រងកម្រិតមធ្យម]\
      #text(size: 9.2pt, fill: c-muted)[កើនពី ៤៦,៧% មុនគម្រោង]
    ],
    block(width: 100%, stroke: (top: 0.6pt + c-sand-dark), inset: (top: 2mm))[
      #text(size: 21pt, weight: 650, fill: c-sand-dark)[៦,៧%]\
      #text(size: 10pt, weight: 600, fill: c-charcoal)[គ្រប់គ្រងកម្រិតខ្ពស់]\
      #text(size: 9.2pt, fill: c-muted)[ពី ០% ឈានដល់កម្រិតយុទ្ធសាស្ត្រ]
    ],
    block(width: 100%, stroke: (top: 0.6pt + c-pre), inset: (top: 2mm))[
      #text(size: 21pt, weight: 650, fill: c-muted)[១៣,៣%]\
      #text(size: 10pt, weight: 600, fill: c-charcoal)[កម្រិតមូលដ្ឋាន]\
      #text(size: 9.2pt, fill: c-muted)[ថយចុះពី ៥៣,៣% មុនគម្រោង]
    ],
  )
  #v(4mm)
  #narrative(size: 11.2pt, leading: 9.8pt)[
    មុនពេលចូលរួម អាជីវកម្មជាងពាក់កណ្តាល (៥៣,៣%) គ្រប់គ្រងតាមបែបគ្រួសារដោយខ្វះខាតការរៀបចំផែនការច្បាស់លាស់ ប៉ុន្តែក្រោយការប្រឹក្សា និងបណ្តុះបណ្តាល ម្ចាស់អាជីវកម្មបានផ្លាស់ប្តូរផ្នត់គំនិត និងប្រព័ន្ធគ្រប់គ្រង ធ្វើឱ្យ ៨៦,៧% សម្រេចបានកម្រិតមធ្យមដល់ខ្ពស់។
  ]
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: white,
  foreground: join-rule(right: true),
  header: ch4-header("៤.៣ · ការផ្សព្វផ្សាយ និងការគ្រប់គ្រង", "បណ្តាញសង្គម និងបច្ចេកវិទ្យាទីផ្សារ"),
  footer: ch4-footer("right", "បណ្តាញសង្គម និងទីផ្សារឌីជីថល (រូបភាពទី ១៣ – ១៤)"),
)[
  #sub-title([ឃ. ការប្រើប្រាស់បណ្តាញសង្គម និងបច្ចេកវិទ្យាទីផ្សារ (រូបភាពទី ១៣ – ១៤)])
  #v(2.5mm)
  #narrative[
    ទោះបីជាកម្រិតគ្រប់គ្រងមានការរីកចម្រើនក៏ដោយ ការប្រើប្រាស់វេទិកាបណ្តាញសង្គមមុន និងក្រោយពេលចូលរួមមិនមានការផ្លាស់ប្តូរលំដាប់ថ្នាក់ធំដុំនោះទេ ប៉ុន្តែអាជីវកម្មបានងាកមកផ្តោតលើ #kh-em[គុណភាពនៃការបង្ហោះ] និងវត្តមានវិជ្ជាជីវៈលើគេហទំព័រ (Instagram និង Website កើនឡើង) ជំនួសវិញ។
  ]

  #v(4mm)
  #block(width: 100%, stroke: kpi-stroke, inset: 4.2mm)[
    #grid(
      columns: (1fr, auto),
      align: horizon,
      text(size: 10.5pt, weight: 600, fill: c-teal)[អត្រាប្រើប្រាស់វេទិកាឌីជីថល មុន និងក្រោយ (រូបភាពទី ១៣ – ១៤)],
      stack(dir: ltr, spacing: 3.5mm,
        [#box(width: 2.8mm, height: 2.8mm, fill: c-pre) #h(1mm) #text(size: 9pt, fill: c-muted)[មុន]],
        [#box(width: 2.8mm, height: 2.8mm, fill: c-teal) #h(1mm) #text(size: 9pt, fill: c-teal)[ថេរ/ស្នូល]],
        [#box(width: 2.8mm, height: 2.8mm, fill: c-sand-dark) #h(1mm) #text(size: 9pt, fill: c-sand-dark)[កើនឡើង]],
      ),
    )
    #v(3.5mm)
    #native-paired-hbar(
      (
        (label: "Facebook", pre: 85.7, post: 80.0, pre-kh: "៨៥,៧%", post-kh: "៨០,០%", up: false),
        (label: "Telegram", pre: 57.1, post: 53.3, pre-kh: "៥៧,១%", post-kh: "៥៣,៣%", up: false),
        (label: "TikTok", pre: 50.0, post: 46.7, pre-kh: "៥០,០%", post-kh: "៤៦,៧%", up: false),
        (label: "Instagram", pre: 28.6, post: 33.3, pre-kh: "២៨,៦%", post-kh: "៣៣,៣%", up: true),
        (label: "Website", pre: 21.4, post: 26.7, pre-kh: "២១,៤%", post-kh: "២៦,៧%", up: true),
      ),
      label-w: 24mm,
      max-val: 100.0,
    )
  ]

  #v(4mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 6mm,
    [
      #sub-title([វេទិកាស្នូលសម្រាប់ទីផ្សារប្រចាំថ្ងៃ], size: 11.2pt)
      #v(1mm)
      #narrative(size: 10.8pt, leading: 9.2pt)[
        Facebook (៨០,០%) Telegram (៥៣,៣%) និង TikTok (៤៦,៧%) នៅតែជាបណ្តាញចម្បងក្នុងការផ្សព្វផ្សាយ និងទទួលការបញ្ជាទិញ។
      ]
    ],
    [
      #sub-title([វត្តមានវិជ្ជាជីវៈ (IG & Web)], size: 11.2pt)
      #v(1mm)
      #narrative(size: 10.8pt, leading: 9.2pt)[
        Instagram (+៤,៧%) និង Website (+៥,៣%) កើនឡើងយ៉ាងច្បាស់ បង្ហាញពីការកសាងម៉ាកយីហោឱ្យមានទំនុកចិត្តខ្ពស់។
      ]
    ],
  )

  #v(4mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 5mm,
    focal-photo(
      "/assets/chapter4/ph06_packaging_session.jpg",
      h: 52mm,
      y-min: 0.16,
      y-max: 0.96,
      x-center: 0.46,
      y-center: 0.54,
    ),
    focal-photo(
      "/assets/chapter4/ph07_digital_strategy_work.jpg",
      h: 52mm,
      y-min: 0.18,
      y-max: 0.99,
      x-center: 0.50,
      y-center: 0.56,
    ),
  )
  #v(3.2mm)
  #text(size: 9pt, fill: c-muted)[ការបង្ហាញផលិតផល ការកែលម្អរូបភាពម៉ាកយីហោ និងការប្រឹក្សាយុទ្ធសាស្ត្រទីផ្សារឌីជីថលផ្ទាល់នៅទីតាំង។]
]

// ==============================================================================
// SPREAD 06 — FOLIOS ៨៥–៨៦: SECTION ៤.៤ INNOVATIVENESS, QUALITY & AWARENESS
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: white,
  foreground: join-rule(),
  header: ch4-header("ជំពូក ០៤ · ការរកឃើញសំខាន់ៗ", "៤.៤ · នវានុវត្តន៍ភាព និងការប្រកួតប្រជែង"),
  footer: ch4-footer("left", "វិស័យនវានុវត្តន៍ជាក់ស្តែង (រូបភាពទី ១៥)"),
)[
  #section-head("៤.៤", [នវានុវត្តន៍ភាព និងការកើនឡើងសមត្ថភាពប្រកួតប្រជែង])
  #v(3mm)
  #sub-title([ក. វិស័យនវានុវត្តន៍ដែលសហគ្រាសបានអនុវត្តជាក់ស្តែង (រូបភាពទី ១៥)])
  #v(2.5mm)
  #narrative[
    ទាក់ទងនឹងវិស័យនវានុវត្តន៍ដែលបានអនុវត្តផ្ទាល់ ការអភិវឌ្ឍផលិតផល (Product Development) ឈរនៅលំដាប់ថ្នាក់លេខ ១ ដោយមានសហគ្រាសរហូតដល់ #kh-em[១០០%] បានអនុវត្ត បន្ទាប់មកការកែលម្អដំណើរការផលិត #kh-em[៦៦,៧%] បច្ចេកវិទ្យាថ្មី #kh-em[៥៣,៣%] បទពិសោធន៍អតិថិជន #kh-em[៤៦,៧%] និងការបណ្តុះបណ្តាលពលកម្ម #kh-em[២៦,៧%]។
  ]

  #v(4.5mm)
  #block(width: 100%, stroke: kpi-stroke, inset: 4.5mm)[
    #text(size: 10.8pt, weight: 600, fill: c-teal)[អត្រាអនុវត្តនវានុវត្តន៍តាមវិស័យទាំង ៥ នៅក្នុងសហគ្រាស (រូបភាពទី ១៥)]
    #v(4mm)
    #native-hbar(
      (
        (label: "ការអភិវឌ្ឍផលិតផល", sub: "រចនារូបរាង សោភ័ណភាព និងម៉ាកយីហោ", val: 100.0, val-kh: "១០០,០%", color: c-sand-dark),
        (label: "ការកែលម្អដំណើរការផលិត", sub: "រៀបចំខ្សែច្រវាក់ផលិតកម្ម និងកាត់បន្ថយកំហុស", val: 66.7, val-kh: "៦៦,៧%", color: c-teal),
        (label: "ការអនុវត្តបច្ចេកវិទ្យាថ្មី", sub: "ប្រើប្រាស់ម៉ាស៊ីន និងឧបករណ៍កែច្នៃទំនើប", val: 53.3, val-kh: "៥៣,៣%", color: c-teal),
        (label: "បទពិសោធន៍អតិថិជន", sub: "ពង្រឹងសេវាកម្ម និងការទំនាក់ទំនងអតិថិជន", val: 46.7, val-kh: "៤៦,៧%", color: c-teal),
        (label: "បណ្តុះបណ្តាលកម្លាំងពលកម្ម", sub: "ផ្ទេរជំនាញបច្ចេកទេសដល់បុគ្គលិក", val: 26.7, val-kh: "២៦,៧%", color: c-teal),
      ),
      label-w: 52mm,
      bar-h: 5.8mm,
      gap: 4mm,
      max-val: 105.0,
    )
  ]

  #v(5mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 6mm,
    [
      #sub-title([ផលិតផលជាចំណុចចាប់ផ្តើមលឿនបំផុត], size: 11.5pt)
      #v(1.5mm)
      #narrative(size: 11.2pt, leading: 9.8pt)[
        មូលហេតុដែលការអភិវឌ្ឍផលិតផលឡើងដល់ ១០០% គឺដោយសារចំណុចដំបូងដែលត្រូវកែលម្អឱ្យបានលឿនបំផុត គឺ «ផលិតផលរបស់ខ្លួន» ឱ្យមើលទៅស្អាត មានអនាម័យ និងត្រូវចិត្តអតិថិជន។
      ]
    ],
    [
      #sub-title([ការកែលម្អខ្សែច្រវាក់ត្រូវការទុន], size: 11.5pt)
      #v(1.5mm)
      #narrative(size: 11.2pt, leading: 9.8pt)[
        ចំណែកឯការកែលម្អដំណើរការផលិតដែលមាន ៦៦,៧% គឺទាមទារទុន និងពេលវេលាច្រើនជាង ប៉ុន្តែវានៅតែជាភាគរយខ្ពស់ដែលបង្ហាញពីការប្តេជ្ញាចិត្តខ្ពស់របស់សហគ្រាស។
      ]
    ],
  )

  #v(5mm)
  #block(width: 100%, stroke: (top: 0.6pt + c-teal), inset: (top: 3.5mm))[
    #grid(
      columns: (1fr, 1fr, 1fr),
      gutter: 5mm,
      [
        #text(size: 18pt, weight: 650, fill: c-teal)[១០០%]\
        #text(size: 9.5pt, weight: 600, fill: c-charcoal)[នវានុវត្តន៍ផលិតផល]\
        #text(size: 9.2pt, fill: c-muted)[រចនាស្លាកសញ្ញា និងវេចខ្ចប់ថ្មី]
      ],
      [
        #text(size: 18pt, weight: 650, fill: c-sand-dark)[៦៦,៧%]\
        #text(size: 9.5pt, weight: 600, fill: c-charcoal)[នវានុវត្តន៍ដំណើរការ]\
        #text(size: 9.2pt, fill: c-muted)[បង្កើនប្រសិទ្ធភាពខ្សែច្រវាក់ផលិត]
      ],
      [
        #text(size: 18pt, weight: 650, fill: c-teal-mid)[៥៣,៣%]\
        #text(size: 9.5pt, weight: 600, fill: c-charcoal)[បច្ចេកវិទ្យាថ្មី]\
        #text(size: 9.2pt, fill: c-muted)[ទទួលយកគ្រឿងចក្រ និងឧបករណ៍]
      ],
    )
  ]
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: white,
  foreground: join-rule(right: true),
  header: ch4-header("៤.៤ · នវានុវត្តន៍ភាព", "គុណភាព ភាពប្រកួតប្រជែង និងការយល់ដឹង"),
  footer: ch4-footer("right", "គុណភាព ការអនុវត្ត និងការយល់ដឹង (រូបភាពទី ១៦ – ២០)"),
)[
  #sub-title([ខ. គុណភាពផលិតផល ភាពប្រកួតប្រជែង និងការអនុវត្ត (រូបភាពទី ១៦ – ១៨)])
  #v(2mm)
  #narrative(size: 11.4pt, leading: 9.8pt)[
    គុណភាពផលិតផល និងសេវាកម្មត្រូវបានកែលម្អ #kh-em[៨០%] (៦០% កម្រិតមធ្យម និង ២០% កម្រិតខ្ពស់) ខណៈភាពប្រកួតប្រជែងក្នុងឧស្សាហកម្មកើនឡើង #kh-em[៧៣,៣%]។ ចំពោះការបម្លែងចំណេះដឹងមកជាការអនុវត្តជាក់ស្តែង សហគ្រាស #kh-em[៦០%] អនុវត្តច្រើន #kh-em[១៣,៣%] ពេញលេញ និង #kh-em[២៦,៧%] មួយផ្នែក។
  ]

  #v(3.5mm)
  #block(width: 100%, stroke: kpi-stroke, inset: 4mm)[
    #grid(
      columns: (1fr, 1fr, 1fr),
      gutter: 3.5mm,
      [
        #text(size: 9pt, weight: 600, fill: c-muted)[១. គុណភាពផលិតផល (រូប ១៦)]\
        #text(size: 19pt, weight: 650, fill: c-teal)[៨០,០%]\
        #text(size: 9.2pt, fill: c-charcoal)[៦០% មធ្យម + ២០% ខ្ពស់]
      ],
      [
        #text(size: 9pt, weight: 600, fill: c-muted)[២. ភាពប្រកួតប្រជែង (រូប ១៧)]\
        #text(size: 19pt, weight: 650, fill: c-sand-dark)[៧៣,៣%]\
        #text(size: 9.2pt, fill: c-charcoal)[លើកកម្ពស់កម្រិតមធ្យម]
      ],
      [
        #text(size: 9pt, weight: 600, fill: c-muted)[៣. ការអនុវត្តជាក់ស្តែង (រូប ១៨)]\
        #text(size: 19pt, weight: 650, fill: c-teal)[៧៣,៣%]\
        #text(size: 9.2pt, fill: c-charcoal)[៦០% ច្រើន + ១៣,៣% ពេញលេញ]
      ],
    )
    #v(2.5mm)
    #native-stacked-100((
      (pct: 13.3, pct-kh: "១៣,៣%", color: c-sand-dark),
      (pct: 60.0, pct-kh: "អនុវត្តច្រើន ៦០,០%", color: c-teal),
      (pct: 26.7, pct-kh: "មួយផ្នែក ២៦,៧%", color: c-pre),
    ), h: 6mm)
  ]

  #v(4mm)
  #sub-title([គ. ការផ្លាស់ប្តូរការយល់ដឹងអំពីនវានុវត្តន៍ មុន និងក្រោយ (រូបភាពទី ១៩ – ២០)])
  #v(2mm)
  #narrative(size: 11.4pt, leading: 9.8pt)[
    ដំបូងឡើយ អាជីវកម្មយល់ថា «នវានុវត្តន៍» ជារឿងបច្ចេកវិទ្យាខ្ពស់ពិបាកអនុវត្ត (#kh-em[៦០%] យល់ដឹងកម្រិតទាប)។ ក្រោយគម្រោង ភាគរយដ៏ច្រើនកុះករ #kh-em[៧៣,៣%] (កម្រិត ៤) និង #kh-em[២០%] (កម្រិត ៣) បានយល់ច្បាស់ថានវានុវត្តន៍គឺការកែលម្អវេចខ្ចប់ ម៉ាស៊ីន និងដំណើរការជិតខ្លួន។
  ]

  #v(3mm)
  #block(width: 100%, stroke: kpi-stroke, inset: 4mm)[
    #native-grouped-cols(
      (
        (label: "កម្រិត ១ (ខ្សោយ)", pre: 20.0, post: 0.0, pre-kh: "២០%", post-kh: "០%", delta: "ថយ -២០%", accent: false),
        (label: "កម្រិត ២ (ទាប)", pre: 60.0, post: 6.7, pre-kh: "៦០%", post-kh: "៦,៧%", delta: "ថយ -៥៣,៣%", accent: false),
        (label: "កម្រិត ៣ (ល្អ)", pre: 20.0, post: 20.0, pre-kh: "២០%", post-kh: "២០%", delta: "ថេរ ២០%", accent: false),
        (label: "កម្រិត ៤ (ល្អខ្លាំង)", pre: 0.0, post: 73.3, pre-kh: "០%", post-kh: "៧៣,៣%", delta: "ហក់ +៧៣,៣%", accent: true),
      ),
      max-val: 82.0,
      chart-h: 35mm,
      bar-w: 7mm,
    )
  ]

  #v(4mm)
  #block(width: 100%, stroke: (left: 0.8pt + c-sand-dark), inset: (left: 3.5mm, y: 1.5mm))[
    #narrative(size: 11pt, leading: 9.5pt, fill: c-muted)[
      ភាគរយនេះបញ្ជាក់ពីភាពជោគជ័យនៃការបង្កើតការយល់ដឹង (Awareness Creation)៖ មុនគម្រោង មាន ៨០% ស្ថិតក្នុងកម្រិតខ្សោយ-ទាប ប៉ុន្តែក្រោយគម្រោង សហគ្រាស ៩៣,៣% ឈានដល់កម្រិតល្អដល់ល្អប្រសើរខ្លាំង។
    ]
  ]
]

// ==============================================================================
// SPREAD 07 — FOLIOS ៨៧–៨៨: SECTION ៤.៥ BOTTLENECKS & FUTURE SUPPORT
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: white,
  foreground: join-rule(),
  header: ch4-header("ជំពូក ០៤ · ការរកឃើញសំខាន់ៗ", "៤.៥ · បញ្ហាប្រឈមស្នូល"),
  footer: ch4-footer("left", "ចំណុចរារាំងនិរន្តរភាព (រូបភាពទី ២១)"),
)[
  #section-head("៤.៥", [បញ្ហាប្រឈម និងតម្រូវការគាំទ្រសម្រាប់អនាគត])
  #v(3.5mm)
  #sub-title([ក. បញ្ហាប្រឈមចម្បងក្នុងការរក្សានិរន្តរភាពនវានុវត្តន៍ (រូបភាពទី ២១)])
  #v(2.5mm)
  #narrative[
    ទោះបីជាគម្រោងទទួលបានជោគជ័យ និងបង្កើតផលវិជ្ជមានច្រើនក៏ដោយ ប៉ុន្តែសហគ្រាសនៅតែជួបប្រទះ «ចំណុចគន្លឹះរារាំង (Bottlenecks)» ចម្បងចំនួន ២ ស្មើគ្នាគឺ #kh-em[កង្វះធនធានហិរញ្ញវត្ថុ (៦០%)] និង #kh-em[កង្វះធនធានមនុស្សមានជំនាញ (៦០%)] បន្ទាប់មកការប្រកួតប្រជែងទីផ្សារ #kh-em[៤៦,៧%] បច្ចេកវិទ្យា #kh-em[២៦,៧%] និងច្បាប់-បទប្បញ្ញត្តិ #kh-em[២៦,៧%]។
  ]

  #v(4.5mm)
  #block(width: 100%, stroke: kpi-stroke, inset: 4.5mm)[
    #text(size: 10.8pt, weight: 600, fill: c-teal)[លំដាប់ថ្នាក់បញ្ហាប្រឈមរបស់សហគ្រាសទាំង ៥ ផ្នែក (រូបភាពទី ២១)]
    #v(4mm)
    #native-hbar(
      (
        (label: "កង្វះធនធានហិរញ្ញវត្ថុ", sub: "ចំណុចរារាំង #១ · ខ្វះទុនវិនិយោគម៉ាស៊ីន", val: 60.0, val-kh: "៦០,០%", color: c-sand-dark),
        (label: "កង្វះធនធានមនុស្សជំនាញ", sub: "ចំណុចរារាំង #១ · ខ្វះបុគ្គលិកប្រើប្រាស់បច្ចេកទេស", val: 60.0, val-kh: "៦០,០%", color: c-sand-dark),
        (label: "ការប្រកួតប្រជែងក្នុងទីផ្សារ", sub: "ការប្រកួតតម្លៃ និងទំនិញនាំចូល", val: 46.7, val-kh: "៤៦,៧%", color: c-teal),
        (label: "ឧបសគ្គផ្នែកបច្ចេកវិទ្យា", sub: "ការចូលដល់ឧបករណ៍ និងការថែទាំ", val: 26.7, val-kh: "២៦,៧%", color: c-teal),
        (label: "បញ្ហាផ្លូវច្បាប់ និងបទប្បញ្ញត្តិ", sub: "នីតិវិធីចុះបញ្ជី និងស្តង់ដារផ្លូវការ", val: 26.7, val-kh: "២៦,៧%", color: c-teal),
      ),
      label-w: 52mm,
      bar-h: 5.8mm,
      gap: 4mm,
      max-val: 70.0,
    )
  ]

  #v(5mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 6mm,
    [
      #sub-title([១. ឧបសគ្គទុនវិនិយោគ (៦០%)], size: 11.5pt)
      #v(1.5mm)
      #narrative(size: 11.2pt, leading: 9.8pt)[
        ទោះបីជាសហគ្រាសចង់បង្កើតថ្មី ចង់ទិញម៉ាស៊ីនទំនើប ឬពង្រីកទីផ្សារយ៉ាងណាក៏ដោយ ក៏ពួកគេនៅខ្វះទុនបង្វិល និងទុនវិនិយោគសម្រាប់ពង្រីកខ្សែច្រវាក់នៃការផលិត។
      ]
    ],
    [
      #sub-title([២. គម្លាតបុគ្គលិកជំនាញ (៦០%)], size: 11.5pt)
      #v(1.5mm)
      #narrative(size: 11.2pt, leading: 9.8pt)[
        ការខ្វះបុគ្គលិកដែលមានជំនាញបច្ចេកទេសច្បាស់លាស់ដើម្បីដំណើរការម៉ាស៊ីនថ្មី ទាមទារឱ្យមានកម្មវិធីបណ្តុះបណ្តាលជំនាញបន្ថែមជាបន្តបន្ទាប់។
      ]
    ],
  )

  #v(5mm)
  #block(width: 100%, stroke: (top: 0.6pt + c-sand-dark), inset: (top: 3mm))[
    #text(size: 10.5pt, weight: 600, fill: c-teal)[ឥទ្ធិពលរួមនៃចំណុចរារាំងទាំង ២ និងផ្នែកបន្ទាប់បន្សំ]\
    #v(1.5mm)
    #narrative(size: 10.8pt, leading: 9.2pt, fill: c-muted)[
      បន្ថែមលើបញ្ហាហិរញ្ញវត្ថុ និងជំនាញ (៦០% + ៦០%) ការប្រកួតប្រជែងទីផ្សារ (៤៦,៧%) រួមជាមួយបញ្ហាបច្ចេកវិទ្យា និងបទប្បញ្ញត្តិ (២៦,៧%) បង្ហាញថាការគាំទ្រជំហានបន្ទាប់ត្រូវផ្តោតលើការភ្ជាប់ប្រភពទុន និងការបណ្តុះបណ្តាលជំនាញអនុវត្តផ្ទាល់។
    ]
  ]
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: white,
  foreground: join-rule(right: true),
  header: ch4-header("៤.៥ · បញ្ហាប្រឈម និងតម្រូវការ", "តម្រូវការគាំទ្រអនាគត"),
  footer: ch4-footer("right", "តម្រូវការជំនួយនាពេលអនាគត (រូបភាពទី ២២)"),
)[
  #sub-title([ខ. តម្រូវការជំនួយ និងការគាំទ្រនាពេលអនាគត (រូបភាពទី ២២)])
  #v(2.5mm)
  #narrative[
    ដើម្បីបន្តនិរន្តរភាព និងពង្រីកលទ្ធផល សហគ្រាសបានបង្ហាញពីតម្រូវការខ្លាំងបំផុតលើ #kh-em[វគ្គបណ្តុះបណ្តាល និងសិក្ខាសាលាបន្ថែម (៨០%)] ឱកាសបង្កើតបណ្តាញទំនាក់ទំនង #kh-em[៦៦,៧%] និងការគាំទ្រផ្នែកហិរញ្ញវត្ថុ #kh-em[៥៣,៣%]។
  ]

  #v(4mm)
  #block(width: 100%, stroke: kpi-stroke, inset: 4.5mm)[
    #text(size: 10.8pt, weight: 600, fill: c-teal)[អាទិភាពតម្រូវការគាំទ្ររបស់សហគ្រាស ទាំង ៥ ផ្នែក (រូបភាពទី ២២)]
    #v(3.5mm)
    #native-hbar(
      (
        (label: "បណ្តុះបណ្តាល និងសិក្ខាសាលា", val: 80.0, val-kh: "៨០,០%", color: c-teal),
        (label: "បង្កើតបណ្តាញទំនាក់ទំនង", val: 66.7, val-kh: "៦៦,៧%", color: c-teal),
        (label: "ការគាំទ្រផ្នែកហិរញ្ញវត្ថុ", val: 53.3, val-kh: "៥៣,៣%", color: c-teal),
        (label: "ការចូលដល់បច្ចេកវិទ្យាថ្មីៗ", val: 33.3, val-kh: "៣៣,៣%", color: c-teal),
        (label: "ការគាំទ្រផ្នែកគោលនយោបាយ", val: 26.7, val-kh: "២៦,៧%", color: c-teal),
      ),
      label-w: 50mm,
      bar-h: 5mm,
      gap: 3mm,
      max-val: 90.0,
    )
  ]

  #v(4.5mm)
  #doc-photo("/assets/training/fieldVisit/image copy 10.png", h: 90mm)
  #v(3.2mm)
  #text(size: 9pt, fill: c-muted)[វគ្គប្រមូលទិន្នន័យ ការស្តាប់តម្រូវការជាក់ស្តែង និងការប្រឹក្សាយុទ្ធសាស្ត្រអភិវឌ្ឍន៍រវាងក្រុមការងារ និងម្ចាស់សហគ្រាស។]
]

// ==============================================================================
// SPREAD 08 — FOLIOS ៨៩–៩០: SECTION ៤.៦ SYNTHESIS MATRIX & BRIDGE TO CHAPTER 5
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: white,
  foreground: join-rule(),
  header: ch4-header("ជំពូក ០៤ · ការរកឃើញសំខាន់ៗ", "៤.៦ · ការសំយោគលទ្ធផល"),
  footer: ch4-footer("left", "តារាងសំយោគលទ្ធផល និងសសរស្តម្ភទាំង ៣"),
)[
  #section-head("៤.៦", [ការសំយោគលទ្ធផល និងសេចក្តីសន្និដ្ឋាន])
  #v(3mm)
  #narrative[
    គម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ រដូវកាលទី ១ ទទួលបានជោគជ័យយ៉ាងត្រចះត្រចង់ក្នុងការបណ្តុះផ្នត់គំនិតនវានុវត្តន៍ និងការកសាងសមត្ថភាពសហគ្រាសធុនតូច និងមធ្យមនៅថ្នាក់មូលដ្ឋាន។ ទិន្នន័យបង្ហាញពីការផ្លាស់ប្តូរជាវិជ្ជមានលើគ្រប់វិមាត្រ៖ ការពង្រីកបណ្តាញដៃគូ ការធ្វើទំនើបកម្មខ្សែច្រវាក់ផលិតកម្ម និងការកសាងកម្រិតគ្រប់គ្រងដែលមានរចនាសម្ព័ន្ធ។
  ]

  #v(4.5mm)
  #sub-title([តារាងសំយោគការផ្លាស់ប្តូរស្នូល មុន និងក្រោយគម្រោង], size: 12.5pt)
  #v(2.5mm)

  #let sync-row(metric, before, after, delta, is-hdr: false) = block(
    width: 100%,
    stroke: (bottom: if is-hdr { 0.8pt + c-teal } else { 0.4pt + c-charcoal.transparentize(82%) }),
    inset: (y: 2.8mm),
  )[
    #grid(
      columns: (1fr, 24mm, 24mm, 24mm),
      gutter: 2mm,
      align: (left + horizon, right + horizon, right + horizon, right + horizon),
      text(size: if is-hdr { 9.8pt } else { 10.2pt }, weight: if is-hdr { 600 } else { 500 }, fill: if is-hdr { c-teal } else { c-charcoal })[#metric],
      text(size: if is-hdr { 9.8pt } else { 10.2pt }, weight: if is-hdr { 600 } else { 400 }, fill: c-muted)[#before],
      text(size: if is-hdr { 9.8pt } else { 10.8pt }, weight: 650, fill: c-teal)[#after],
      text(size: if is-hdr { 9.8pt } else { 10.2pt }, weight: 600, fill: if is-hdr { c-teal } else { c-sand-dark })[#delta],
    )
  ]

  #sync-row("វិមាត្រវាយតម្លៃគម្រោង", "មុនចូលរួម", "ក្រោយគម្រោង", "បម្រែបម្រួល", is-hdr: true)
  #sync-row("សហគ្រាសខ្នាតមធ្យម", "១៣,៣%", "២០,០%", "+៦,៧%")
  #sync-row("បណ្តាញដៃគូចាប់ពី ៧+ ដៃគូ", "២១,៤%", "៣៨,៥%", "+១៧,១%")
  #sync-row("ការគ្រប់គ្រងកម្រិតមធ្យម-ខ្ពស់", "៤៦,៧%", "៨៦,៧%", "+៤០,០%")
  #sync-row("ការមើលឃើញទីផ្សារខ្ពស់-ខ្ពស់បំផុត", "៥០,០%", "១០០,០%", "+៥០,០%")
  #sync-row("ការយល់ដឹងនវានុវត្តន៍ (កម្រិត ៣–៤)", "២០,០%", "៩៣,៣%", "+៧៣,៣%")

  #v(5mm)
  #sub-title([សសរស្តម្ភយុទ្ធសាស្ត្រទាំង ៣ ដែលទទួលបានពីការអនុវត្ត], size: 12.5pt)
  #v(2.5mm)
  #let pillar(no, title, body) = [
    #text(size: 11pt, weight: 650, fill: c-teal)[#no]
    #h(2mm)
    #text(size: 11pt, weight: 600, fill: c-teal)[#title]\
    #narrative(size: 11pt, leading: 9.5pt)[#body]
  ]
  #pillar("១.", "ការពង្រីកទំហំទីផ្សារ និងភាពជាដៃគូ", "ការលូតលាស់សហគ្រាសខ្នាតមធ្យម (ពី ១៣,៣% ទៅ ២០%) និងដៃគូយុទ្ធសាស្ត្រ ៧+ ដៃគូ បញ្ជាក់ពីការពង្រីកសក្តានុពលចូលទីផ្សារក្រៅខេត្ត។")
  #v(3mm)
  #pillar("២.", "ទំនើបកម្ម និងការគ្រប់គ្រងវិជ្ជាជីវៈ", "អត្រា ១០០% នៃការអភិវឌ្ឍផលិតផល រួមជាមួយ ៨៦,៧% នៃការគ្រប់គ្រងមានរចនាសម្ព័ន្ធ ប្តូរពីអាជីវកម្មគ្រួសារមកប្រព័ន្ធប្រតិបត្តិការស្តង់ដារ។")
  #v(3mm)
  #pillar("៣.", "ការដោះស្រាយធនធានហិរញ្ញវត្ថុ និងជំនាញ", "កង្វះទុន (៦០%) និងធនធានមនុស្សជំនាញ (៦០%) គឺជាទិសដៅអាទិភាពតាមរយៈការបណ្តុះបណ្តាលបន្ត (៨០%) និងបណ្តាញទីផ្សារ។")
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: white,
  foreground: join-rule(right: true),
  header: ch4-header("៤.៦ · សេចក្តីសន្និដ្ឋាន", "ឆ្ពោះទៅរកផែនការយុទ្ធសាស្ត្រ ២០២៦–២០២៨"),
  footer: ch4-footer("right", "សេចក្តីសន្និដ្ឋាន និងដំណាក់កាលបន្ទាប់"),
)[
  #sub-title([ការបោះជំហានឆ្ពោះទៅរកចក្ខុវិស័យ និងទិសដៅយុទ្ធសាស្ត្រ ២០២៦–២០២៨])
  #v(3.5mm)
  #focal-photo(
    "/assets/chapter4/ph08_cohort_completion.jpg",
    w: 100%,
    h: 106mm,
    y-min: 0.02,
    y-max: 0.98,
    x-center: 0.50,
    y-center: 0.50,
  )
  #v(3.2mm)
  #text(size: 9.2pt, fill: c-muted)[រូបភាពសមិទ្ធផល និងការជួបជុំបញ្ចប់វគ្គសិក្សាសហគ្រាសទាំង ២០ រូប នៃមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ រដូវកាលទី ១។]

  #v(5mm)
  #narrative[
    លទ្ធផលជាក់ស្តែងនៃការស្ទង់មតិរដូវកាលទី ១ មិនត្រឹមតែឆ្លុះបញ្ចាំងពីភាពជោគជ័យនៃការផ្លាស់ប្តូរផ្នត់គំនិត និងសមត្ថភាពអាជីវកម្មប៉ុណ្ណោះទេ ប៉ុន្តែបានផ្តល់ជាមូលដ្ឋានទិន្នន័យយ៉ាងរឹងមាំសម្រាប់កសាងផែនទីបង្ហាញផ្លូវអភិវឌ្ឍន៍រយៈពេលមធ្យម។
  ]
  #v(3mm)
  #narrative[
    ទោះជាយ៉ាងណា ដើម្បីធានានិរន្តរភាព និងការលូតលាស់យូរអង្វែងនៃសហគ្រាសទាំងនេះ ការគាំទ្រជាបន្តផ្នែកហិរញ្ញវត្ថុ ជំនាញបច្ចេកវិទ្យា និងការភ្ជាប់ទីផ្សារ គឺជាកត្តាចាំបាច់ដែលមិនអាចខ្វះបាន ដែលនឹងត្រូវបានបកស្រាយលម្អិតក្នុងផែនការយុទ្ធសាស្ត្រ #kh-em[ឆ្នាំ២០២៦–២០២៨] នៅជំពូកទី ៥ បន្ទាប់។
  ]

  #v(6mm)
  #block(width: 100%, stroke: (top: 0.6pt + c-teal), inset: (top: 4mm))[
    #grid(
      columns: (1fr, 1fr, 1fr),
      gutter: 5mm,
      [
        #text(size: 9pt, weight: 600, fill: c-muted)[សមិទ្ធផលរដូវកាលទី ១]\
        #text(size: 17pt, weight: 650, fill: c-teal)[២០ សហគ្រាស]\
        #text(size: 9.2pt, fill: c-charcoal)[បានបញ្ចប់កម្មវិធីនវានុវត្តន៍]
      ],
      [
        #text(size: 9pt, weight: 600, fill: c-muted)[ការអនុវត្តជាក់ស្តែង]\
        #text(size: 17pt, weight: 650, fill: c-sand-dark)[១០០% ផលិតផល]\
        #text(size: 9.2pt, fill: c-charcoal)[ផ្លាស់ប្តូរការវេចខ្ចប់ និងស្តង់ដារ]
      ],
      [
        #text(size: 9pt, weight: 600, fill: c-muted)[ជំហានបន្ទាប់ (ជំពូក ០៥)]\
        #text(size: 17pt, weight: 650, fill: c-teal)[១០០ សហគ្រាស]\
        #text(size: 9.2pt, fill: c-charcoal)[គោលដៅយុទ្ធសាស្ត្រ ២០២៦–២០២៨]
      ],
    )
  ]
]
