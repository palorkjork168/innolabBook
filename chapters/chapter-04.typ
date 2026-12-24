#import "../styles.typ": *

// ==============================================================================
// Chapter 4 — Modern Minimal Editorial Redesign Prototype (Folios ៧៥–៩០)
// Designed for effortless 3-second visual scanning + calm negative space
// Strict Kantumruy Pro hierarchy · Pure Khmer labels · 13 Minimal Native Charts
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

#let narrative(fill: c-charcoal, size: 12pt, leading: 10.5pt, content) = par(
  justify: true,
  linebreaks: "simple",
  leading: leading,
  text(size: size, weight: 400, fill: fill, content),
)

#let ch4-header(left-txt, right-txt) = {
  grid(
    columns: (1fr, auto),
    align: (left, right),
    text(size: 9pt, fill: c-muted)[#left-txt],
    text(size: 9pt, fill: c-muted)[#right-txt],
  )
}

#let ch4-footer(side, label, dark: false) = context {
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

// Strict Chapter 1 V3 Heading Hierarchy (hanging indent, matched size & weight)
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

#let sub-head(prefix, title) = {
  set par(leading: 9.5pt, justify: false)
  grid(
    columns: (auto, 1fr),
    gutter: 2.5mm,
    align: top,
    text(size: 13.5pt, weight: 600, fill: c-teal)[#prefix],
    text(size: 13.5pt, weight: 600, fill: c-teal)[#title],
  )
}

#let clean-title(title, size: 13.5pt) = {
  set par(leading: 9.5pt, justify: false)
  text(size: size, weight: 600, fill: c-teal)[#title]
}

// Centered Minimal KPI Strip
#let kpi-strip(items, val-size: 21pt) = {
  grid(
    columns: items.map(_ => 1fr),
    gutter: 6mm,
    ..items.map(it => {
      let accent = it.at("color", default: c-teal)
      block(
        width: 100%,
        stroke: (top: 0.55pt + accent),
        inset: (top: 3.5mm, bottom: 1mm),
      )[
        #align(center)[
          #text(size: val-size, weight: 650, fill: accent)[#it.val]\
          #v(1.2mm)
          #text(size: 10.2pt, weight: 600, fill: c-charcoal)[#it.label]\
          #if "sub" in it and it.sub != none [
            #v(0.6mm)
            #set par(leading: 8pt, justify: false)
            #text(size: 9.2pt, fill: c-muted)[#it.sub]
          ]
        ]
      ]
    })
  )
}

// Minimalist Editorial Takeaway Note (unboxed, fine Warm Gold left rule)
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

// Clean Photo Helpers (Face-First framing)
#let doc-photo(path, h: 64mm) = {
  block(width: 100%, height: h, clip: true, stroke: photo-stroke)[
    #image(path, width: 100%, height: h, fit: "cover")
  ]
}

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
      #image("/assets/photos/12.jpg", width: 210mm, height: 297mm, fit: "cover")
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

// ==============================================================================
// MINIMALIST NATIVE CHART SYSTEM (Clean 2-Tone Visual Grammar, High Whitespace)
// ==============================================================================

#let chart-card(title: none, subtitle: none, fig-num: "១", body) = {
  block(width: 100%, stroke: card-stroke, inset: (x: 6mm, y: 5.5mm))[
    #if title != none [
      #grid(
        columns: (1fr, auto),
        align: horizon,
        text(size: 11pt, weight: 600, fill: c-teal)[#title],
        if subtitle != none { text(size: 9.2pt, fill: c-muted)[#subtitle] } else { [] },
      )
      #v(4.5mm)
    ]
    #body
  ]
  v(2.2mm)
  align(center)[#text(size: 10.8pt, weight: 600, fill: c-teal)[(រូបភាពទី#fig-num)]]
}

#let pre-post-legend(pre-lbl: "មុនចូលរួមគម្រោង", post-lbl: "ក្រោយបញ្ចប់គម្រោង") = {
  stack(
    dir: ltr,
    spacing: 5mm,
    [#box(width: 2.8mm, height: 2.8mm, fill: c-pre) #h(1.5mm) #text(size: 9.2pt, fill: c-muted)[#pre-lbl]],
    [#box(width: 2.8mm, height: 2.8mm, fill: c-teal) #h(1.5mm) #text(size: 9.2pt, weight: 500, fill: c-teal)[#post-lbl]],
  )
}

#let minimal-donut(segments, size: 54mm, r-out: 25.5mm, r-in: 16.5mm, center-num: "២០", center-lbl: "សហគ្រាស") = {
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
        let steps = 32
        let pts = ()
        for i in range(steps + 1) {
          let ang = (a0 + (span * i / steps)) * 1deg
          pts.push((cx + r-out * calc.cos(ang), cy + r-out * calc.sin(ang)))
        }
        for i in range(steps + 1) {
          let ang = (a1 - (span * i / steps)) * 1deg
          pts.push((cx + r-in * calc.cos(ang), cy + r-in * calc.sin(ang)))
        }
        place(top + left, polygon(fill: seg.color, stroke: 1.2pt + white, ..pts))
        cur = a1
      }
    }
    #place(center + horizon)[
      #align(center)[
        #text(size: 19pt, weight: 650, fill: c-teal)[#center-num]\
        #v(-2mm)
        #text(size: 9.2pt, weight: 500, fill: c-muted)[#center-lbl]
      ]
    ]
  ]
}

#let minimal-hbar(rows, label-w: 50mm, bar-h: 5mm, gap: 4.2mm, max-val: 100.0) = {
  stack(
    dir: ttb,
    spacing: gap,
    ..rows.map(r => {
      let pct-w = calc.min(100%, calc.max(1.2%, (r.val / max-val) * 100%))
      let bar-col = r.at("color", default: c-teal)
      grid(
        columns: (label-w, 1fr, 16mm),
        gutter: 3.5mm,
        align: (left + horizon, horizon, right + horizon),
        text(size: 10.2pt, weight: 500, fill: c-charcoal)[#r.label],
        box(width: 100%, height: bar-h, fill: c-track)[
          #if r.val > 0 [
            #place(left + horizon, rect(width: pct-w, height: bar-h, fill: bar-col, stroke: none))
          ]
        ],
        text(size: 10.8pt, weight: 650, fill: if r.val == 0 or bar-col == c-pre { c-muted } else { bar-col })[#r.val-kh],
      )
    })
  )
}

#let minimal-grouped-cols(items, max-val: 70.0, chart-h: 42mm, bar-w: 9.5mm) = {
  pre-post-legend()
  v(4.5mm)
  grid(
    columns: range(items.len()).map(_ => 1fr),
    gutter: 4mm,
    align: bottom,
    ..items.map(it => {
      let h-pre = if it.pre <= 0 { 0.8mm } else { calc.max(1.8mm, (it.pre / max-val) * chart-h) }
      let h-post = if it.post <= 0 { 0.8mm } else { calc.max(1.8mm, (it.post / max-val) * chart-h) }
      align(center)[
        #box(height: chart-h + 7mm)[
          #align(bottom + center)[
            #grid(
              columns: (auto, auto),
              gutter: 2mm,
              align: bottom,
              align(center)[
                #text(size: 9pt, fill: c-muted)[#it.pre-kh]\
                #v(1mm)
                #rect(width: bar-w, height: h-pre, fill: c-pre, stroke: none)
              ],
              align(center)[
                #text(size: 9.2pt, weight: 650, fill: c-teal)[#it.post-kh]\
                #v(1mm)
                #rect(width: bar-w, height: h-post, fill: c-teal, stroke: none)
              ],
            )
          ]
        ]
      ]
    })
  )
  line(length: 100%, stroke: 0.45pt + c-charcoal.transparentize(78%))
  v(2.2mm)
  grid(
    columns: range(items.len()).map(_ => 1fr),
    gutter: 4mm,
    ..items.map(it => align(center)[
      #text(size: 9.8pt, weight: 500, fill: c-charcoal)[#it.label]
    ])
  )
}

#let minimal-paired-hbar(rows, label-w: 24mm, max-val: 100.0) = {
  pre-post-legend()
  v(4mm)
  stack(
    dir: ttb,
    spacing: 3.8mm,
    ..rows.map(r => {
      let w-pre = (r.pre / max-val) * 100%
      let w-post = (r.post / max-val) * 100%
      grid(
        columns: (label-w, 1fr, 34mm),
        gutter: 3mm,
        align: (left + horizon, horizon, right + horizon),
        text(size: 10.2pt, weight: 600, fill: c-charcoal)[#r.label],
        stack(
          dir: ttb,
          spacing: 1.2mm,
          box(width: 100%, height: 2.6mm, fill: c-track)[
            #place(left + horizon, rect(width: w-pre, height: 2.6mm, fill: c-pre, stroke: none))
          ],
          box(width: 100%, height: 3.4mm, fill: c-track)[
            #place(left + horizon, rect(width: w-post, height: 3.4mm, fill: c-teal, stroke: none))
          ],
        ),
        align(right)[
          #text(size: 9.2pt, fill: c-muted)[#r.pre-kh → ]
          #text(size: 10.2pt, weight: 650, fill: c-teal)[#r.post-kh]
        ],
      )
    })
  )
}

#let minimal-stacked-100(segs, h: 8mm) = {
  grid(
    columns: segs.map(s => s.pct * 1fr),
    gutter: 1mm,
    ..segs.map(s => box(width: 100%, height: h, fill: s.color)[
      #if s.pct >= 12.0 [
        #align(center + horizon)[
          #text(
            size: 9.2pt,
            weight: 600,
            fill: if s.color == c-pre { c-charcoal } else { white },
          )[#s.label]
        ]
      ]
    ])
  )
}

// Keep the key word whole at line ends
#show "នវានុវត្តន៍": it => box(it)

#let margin-left-page = (top: 25mm, bottom: 25mm, left: 22mm, right: 28mm)
#let margin-right-page = (top: 25mm, bottom: 25mm, left: 28mm, right: 22mm)

// ==============================================================================
// PAGE 75–76: CHAPTER OPENER & EXECUTIVE OVERVIEW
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
        text(size: 370pt, weight: 650, fill: rgb("#9CB7B9").transparentize(72%), stroke: 1.1pt + rgb("#9CB7B9").transparentize(55%))[៤],
      )
    ]
  ],
  foreground: join-rule(dark: true),
  header: none,
  footer: ch4-footer("left", "ជំពូក ០៤ · ការរកឃើញសំខាន់ៗ និងការវាយតម្លៃផលប៉ះពាល់", dark: true),
)[
  #metadata([ការរកឃើញសំខាន់ៗ និងការវាយតម្លៃផលប៉ះពាល់]) <ch-04>
  #v(20mm)
  #text(size: 16pt, weight: 600, fill: c-sand-light)[ជំពូក ០៤]
  #v(3.2mm)
  #line(length: 26mm, stroke: 1.4pt + c-sand-light)
  #v(5mm)
  #set par(leading: 13.5pt, justify: false)
  #text(size: 36pt, weight: 650, fill: white)[
    ការរកឃើញសំខាន់ៗ\
    និងការវាយតម្លៃផលប៉ះពាល់
  ]
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: rgb("#FBFBFA"),
  foreground: join-rule(right: true),
  header: none,
  footer: ch4-footer("right", "ទិដ្ឋភាពទូទៅនៃទិន្នន័យវិភាគ · ជំពូក ០៤"),
)[
  #v(2mm)
  #clean-title([ទិដ្ឋភាពទូទៅនៃការវាយតម្លៃផលប៉ះពាល់], size: 19pt)
  #v(3.5mm)
  #narrative[
    ជំពូកនេះសង្ខេបលទ្ធផលវិភាគទិន្នន័យបរិមាណ និងគុណភាព ពីការស្ទង់មតិមុន និងក្រោយកម្មវិធីលើសហគ្រាសឆ្នើមទាំង #kh-em[២០ សហគ្រាស] ក្នុងគម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍ខេត្តកំពង់ធំ រដូវកាលទី ១ ដើម្បីឆ្លុះបញ្ចាំងពីការផ្លាស់ប្តូររចនាសម្ព័ន្ធអាជីវកម្ម សមត្ថភាពគ្រប់គ្រង ភាពនវានុវត្តន៍ និងតម្រូវការគាំទ្រសម្រាប់ជំហានបន្ទាប់។
  ]

  #v(7mm)
  #kpi-strip((
    (val: "១០០%", label: "អភិវឌ្ឍផលិតផលថ្មី", sub: "កែលម្អផលិតផល និងការវេចខ្ចប់", color: c-teal),
    (val: "៨៦,៧%", label: "គ្រប់គ្រងមានរចនាសម្ព័ន្ធ", sub: "កើនឡើងពី ៤៦,៧% មុនគម្រោង", color: c-sand-dark),
    (val: "២០,០%", label: "សហគ្រាសខ្នាតមធ្យម", sub: "កើនពី ១៣,៣% ដោយពង្រីកទីផ្សារ", color: c-teal),
  ))

  #v(8mm)
  #focal-photo(
    "/assets/chapter4/ph01_field_survey.jpg",
    h: 92mm,
    y-min: 0.10,
    y-max: 0.84,
    x-center: 0.48,
    y-center: 0.44,
  )
  #photo-caption([ការចុះស្ទង់មតិ ប្រមូលទិន្នន័យ និងវាយតម្លៃវឌ្ឍនភាពផ្ទាល់នៅទីតាំងផលិតកម្មរបស់សហគ្រាសឆ្នើមទាំង ២០ ក្នុងខេត្តកំពង់ធំ។])

  #v(6mm)
  #key-takeaway(
    "វិធីសាស្ត្រវាយតម្លៃ",
    "ការវាយតម្លៃធ្វើឡើងតាមរយៈការប្រៀបធៀបទិន្នន័យមុន និងក្រោយកម្មវិធីលើ ៦ ផ្នែកស្នូល (រូបភាពទី១ ដល់ទី១៣) រួមផ្សំនឹងការចុះពិនិត្យខ្សែច្រវាក់ផលិតកម្មជាក់ស្តែង។",
  )
]

// ==============================================================================
// PAGE 77–78: SECTION 4.1 DEMOGRAPHICS & BUSINESS MATURITY
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: rgb("#FBFBFA"),
  foreground: join-rule(),
  header: ch4-header("ជំពូក ០៤ · ការរកឃើញសំខាន់ៗ", "៤.១ · ទិដ្ឋភាពប្រជាសាស្ត្រ"),
  footer: ch4-footer("left", "វិស័យសេដ្ឋកិច្ចស្នូលទាំង ៤ (រូបភាពទី១)"),
)[
  #section-head("៤.១", [ទិដ្ឋភាពប្រជាសាស្ត្រ និងការបែងចែកវិស័យ])
  #v(4mm)
  #sub-head("ក.", [ការចាត់ថ្នាក់សហគ្រាសតាមវិស័យសេដ្ឋកិច្ចស្នូល])
  #v(2.8mm)
  #narrative[
    សហគ្រាសឆ្នើមទាំង #kh-em[២០ សហគ្រាស] តំណាងឱ្យវិស័យសេដ្ឋកិច្ចស្នូលចំនួន ៤ ក្នុងខេត្តកំពង់ធំ ដោយវិស័យកសិកម្ម និងកសិ-ឧស្សាហកម្មក្តោបក្តាប់ចំណែកធំជាងគេរហូតដល់ #kh-em[៤០,០%] បន្ទាប់មកវិស័យផលិតកម្ម #kh-em[២៦,៧%] សិប្បកម្មកែច្នៃ #kh-em[២០,០%] និងទេសចរណ៍-បដិសណ្ឋារកិច្ច #kh-em[១៣,៣%]។
  ]

  #v(6mm)
  #let sector-data = (
    (label: "កសិកម្ម និងកសិ-ឧស្សាហកម្ម", pct: 40.0, pct-kh: "៤០,០%", note: "ការបង្កើនតម្លៃបន្ថែម ការសម្ងួត និងវេចខ្ចប់ទំនើប", color: c-teal),
    (label: "វិស័យផលិតកម្ម", pct: 26.7, pct-kh: "២៦,៧%", note: "ស្តង់ដារផលិតកម្ម និងការប្តូរពីកម្លាំងដៃមកម៉ាស៊ីន", color: c-sand-dark),
    (label: "សិប្បកម្មកែច្នៃ", pct: 20.0, pct-kh: "២០,០%", note: "ផលិតផលអត្តសញ្ញាណមូលដ្ឋាន និងសេដ្ឋកិច្ចចក្រា", color: c-teal-mid),
    (label: "ទេសចរណ៍ និងបដិសណ្ឋារកិច្ច", pct: 13.3, pct-kh: "១៣,៣%", note: "សេវាកម្មភ្ញៀវទេសចរ និងការផ្សព្វផ្សាយឌីជីថល", color: c-teal-soft),
  )

  #chart-card(title: "រចនាសម្ព័ន្ធសហគ្រាសតាមវិស័យស្នូលទាំង ៤", fig-num: "១")[
    #grid(
      columns: (56mm, 1fr),
      gutter: 7mm,
      align: horizon,
      minimal-donut(sector-data, size: 54mm, center-num: "២០", center-lbl: "សហគ្រាស"),
      stack(
        dir: ttb,
        spacing: 4mm,
        ..sector-data.map(s => grid(
          columns: (3mm, 1fr, auto),
          gutter: 3mm,
          align: (horizon, horizon, horizon),
          rect(width: 3mm, height: 3mm, fill: s.color, stroke: none),
          [
            #text(size: 10.2pt, weight: 600, fill: c-charcoal)[#s.label]\
            #text(size: 9pt, fill: c-muted)[#s.note]
          ],
          text(size: 11.5pt, weight: 650, fill: c-teal)[#s.pct-kh],
        ))
      )
    )
  ]

  #v(6.5mm)
  #kpi-strip((
    (val: "៦៦,៧%", label: "កសិកម្ម និងផលិតកម្មកែច្នៃ", sub: "វិស័យស្នូលដែលត្រូវការបច្ចេកវិទ្យាកែច្នៃខ្ពស់", color: c-teal),
    (val: "៣៣,៣%", label: "សិប្បកម្ម និងទេសចរណ៍", sub: "ផលិតផលអត្តសញ្ញាណ និងសេវាកម្មក្នុងតំបន់", color: c-sand-dark),
  ))

  #v(6.5mm)
  #key-takeaway(
    "ការឆ្លុះបញ្ចាំងពីសក្តានុពលសេដ្ឋកិច្ចខេត្តកំពង់ធំ",
    "មូលហេតុដែលវិស័យកសិកម្ម និងផលិតកម្មរួមគ្នាមានរហូតដល់ ៦៦,៧% គឺឆ្លុះបញ្ចាំងពីតម្រូវការខ្ពស់របស់សហគ្រាសក្នុងស្រុក ក្នុងការទទួលបានបច្ចេកវិទ្យាកែច្នៃ និងស្តង់ដារវេចខ្ចប់ទំនើប។",
  )
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: rgb("#FBFBFA"),
  foreground: join-rule(right: true),
  header: ch4-header("៤.១ · ទិដ្ឋភាពប្រជាសាស្ត្រ", "ភាពចាស់ទុំនៃអាជីវកម្ម"),
  footer: ch4-footer("right", "រយៈពេលប្រតិបត្តិការអាជីវកម្ម (រូបភាពទី២)"),
)[
  #sub-head("ខ.", [រយៈពេលប្រតិបត្តិការអាជីវកម្ម])
  #v(2.8mm)
  #narrative[
    សហគ្រាសដែលចូលរួមភាគច្រើនមានមូលដ្ឋានប្រតិបត្តិការរឹងមាំ ដោយក្រុមអាជីវកម្មអាយុកាល #kh-em[៦–១០ ឆ្នាំ] មានសមាមាត្រខ្ពស់ជាងគេគឺ #kh-em[៣៣,៣%] ខណៈក្រុមអាជីវកម្មថ្មី #kh-em[១–៣ ឆ្នាំ] និងក្រុមចាស់វស្សា #kh-em[១១ ឆ្នាំឡើងទៅ] មានសមាមាត្រស្មើគ្នា #kh-em[២៦,៧%] រៀងៗខ្លួន។
  ]

  #v(5.5mm)
  #chart-card(title: "សមាមាត្រសហគ្រាសតាមរយៈពេលប្រតិបត្តិការ", fig-num: "២")[
    #minimal-hbar(
      (
        (label: "៦ – ១០ ឆ្នាំ", val: 33.3, val-kh: "៣៣,៣%", color: c-teal),
        (label: "១ – ៣ ឆ្នាំ", val: 26.7, val-kh: "២៦,៧%", color: c-teal-mid),
        (label: "១១ ឆ្នាំឡើងទៅ", val: 26.7, val-kh: "២៦,៧%", color: c-teal-mid),
        (label: "៤ – ៦ ឆ្នាំ", val: 13.3, val-kh: "១៣,៣%", color: c-teal-soft),
      ),
      label-w: 36mm,
      bar-h: 5.5mm,
      gap: 4.5mm,
      max-val: 100.0,
    )
  ]

  #v(5.5mm)
  #narrative[
    ការរួមបញ្ចូលគ្នារវាងសហគ្រាសថ្មីដែលមានភាពបត់បែន និងសហគ្រាសចាស់វស្សាដែលមានបទពិសោធន៍ទីផ្សារ បានបង្កើតជាបរិយាកាសចែករំលែកចំណេះដឹងទៅវិញទៅមកយ៉ាងសកម្មក្នុងអំឡុងពេលបណ្តុះបណ្តាល។
  ]

  #v(5.5mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 5mm,
    focal-photo(
      "/assets/chapter4/ph02_experience_sharing.png",
      h: 72mm,
      y-min: 0.1,
      y-max: 1.0,
      x-center: 0.31,
      y-center: 0.55,
    ),
    focal-photo(
      "/assets/chapter4/ph03_partner_network.jpg",
      h: 72mm,
      y-min: 0.24,
      y-max: 0.85,
      x-center: 0.745,
      y-center: 0.45,
    ),
  )
  #photo-caption([ការចែករំលែកបទពិសោធន៍ និងការភ្ជាប់ទំនាក់ទំនងរវាងម្ចាស់សហគ្រាសថ្មី និងម្ចាស់សហគ្រាសចាស់វស្សា។])
]

// ==============================================================================
// PAGE 79–80: SECTION 4.2 PARTNERSHIP NETWORK & OPERATIONAL UPGRADES
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: rgb("#FBFBFA"),
  foreground: join-rule(),
  header: ch4-header("ជំពូក ០៤ · ការរកឃើញសំខាន់ៗ", "៤.២ · បណ្តាញដៃគូយុទ្ធសាស្ត្រ"),
  footer: ch4-footer("left", "ភាពជាដៃគូ មុន និងក្រោយគម្រោង (រូបភាពទី៣)"),
)[
  #section-head("៤.២", [គំរូអាជីវកម្ម បណ្តាញដៃគូ និងទំហំទីផ្សារ])
  #v(4mm)
  #sub-head("ក.", [ការវិវត្តនៃបណ្តាញភាពជាដៃគូយុទ្ធសាស្ត្រ])
  #v(2.8mm)
  #narrative[
    មុនចូលរួមគម្រោង សហគ្រាសភាគច្រើនធ្វើអាជីវកម្មដាច់ដោយឡែកពីគ្នា ដោយមានដៃគូតិចតួច។ ក្រោយបញ្ចប់កម្មវិធី សហគ្រាសដែលមានដៃគូសហការចាប់ពី #kh-em[៧–១០ ដៃគូ] បានកើនឡើងដល់ #kh-em[២៣,១%] ខណៈក្រុមដែលមាន #kh-em[លើសពី ១០ ដៃគូ] បានកើនឡើងទ្វេដងដល់ #kh-em[១៥,៤%]។
  ]

  #v(6mm)
  #chart-card(title: "ចំនួនដៃគូអាជីវកម្មសំខាន់ៗ មុន និងក្រោយគម្រោង", fig-num: "៣")[
    #minimal-grouped-cols(
      (
        (label: "១ – ៣ ដៃគូ", pre: 35.7, post: 30.8, pre-kh: "៣៥,៧%", post-kh: "៣០,៨%"),
        (label: "៤ – ៦ ដៃគូ", pre: 28.6, post: 30.7, pre-kh: "២៨,៦%", post-kh: "៣០,៧%"),
        (label: "៧ – ១០ ដៃគូ", pre: 14.3, post: 23.1, pre-kh: "១៤,៣%", post-kh: "២៣,១%"),
        (label: "លើសពី ១០ ដៃគូ", pre: 7.1, post: 15.4, pre-kh: "៧,១%", post-kh: "១៥,៤%"),
      ),
      max-val: 42.0,
      chart-h: 48mm,
      bar-w: 10mm,
    )
  ]

  #v(6.5mm)
  #kpi-strip((
    (val: "៣៨,៥%", label: "សហគ្រាសមានបណ្តាញធំ (៧+ ដៃគូ)", sub: "កើនឡើងពី ២១,៤% មុនចូលរួមគម្រោង", color: c-teal),
    (val: "២ ដង", label: "កំណើនក្រុមដៃគូលើសពី ១០ ដៃគូ", sub: "ហក់ឡើងពី ៧,១% ដល់ ១៥,៤%", color: c-sand-dark),
  ))

  #v(6.5mm)
  #key-takeaway(
    "ការបើកចំហបណ្តាញធុរកិច្ចក្នុងតំបន់",
    "តាមរយៈវគ្គបណ្តុះបណ្តាលរួមគ្នា និងវេទិកាផ្គូផ្គងធុរកិច្ច ម្ចាស់សហគ្រាសបានភ្ជាប់ទំនាក់ទំនងជាមួយអ្នកផ្គត់ផ្គង់វត្ថុធាតុដើម ដៃគូចែកចាយ និងសហគ្រាសក្នុងវិស័យប្រហាក់ប្រហែលគ្នាកាន់តែទូលំទូលាយ។",
  )
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: rgb("#FBFBFA"),
  foreground: join-rule(right: true),
  header: ch4-header("៤.២ · គំរូអាជីវកម្ម", "ការកែលម្អប្រតិបត្តិការជាក់ស្តែង"),
  footer: ch4-footer("right", "ការផ្លាស់ប្តូរ និងកែលម្អសកម្មភាពអាជីវកម្ម"),
)[
  #sub-head("ខ.", [ការផ្លាស់ប្តូរ និងកែលម្អប្រតិបត្តិការជាក់ស្តែងទាំង ៥ ចំណុច])
  #v(2.8mm)
  #narrative[
    បន្ថែមលើការពង្រីកបណ្តាញដៃគូ សហគ្រាសបានកែទម្រង់ខ្សែច្រវាក់ផលិតកម្ម និងស្តង់ដារប្រតិបត្តិការផ្ទាល់នៅទីតាំងលើចំណុចស្នូលចំនួន ៥ ដូចខាងក្រោម៖
  ]

  #v(4.5mm)
  #let op-upgrades = (
    (no: "០១", title: "ទំនើបកម្មឧបករណ៍ផលិតកម្ម", detail: "ផ្លាស់ប្តូរពីការផលិតដោយដៃបែបបុរាណ មកប្រើប្រាស់ម៉ាស៊ីនដើម្បីបង្កើនផលិតភាព និងគុណភាព។"),
    (no: "០២", title: "ការវេចខ្ចប់ និងស្លាកសញ្ញាទំនើប", detail: "រចនាសំបកវេចខ្ចប់ឱ្យមានសោភ័ណភាព សុវត្ថិភាព និងស្របតាមស្តង់ដារអនាម័យទីផ្សារ។"),
    (no: "០៣", title: "ការរៀបចំប្លង់ទីតាំងផលិតកម្ម", detail: "បែងចែកដាច់ពីគ្នារវាងតំបន់ផលិត និងតំបន់កែច្នៃ ដើម្បីធានាអនាម័យ និងសុវត្ថិភាពខ្ពស់។"),
    (no: "០៤", title: "នីតិវិធីប្រតិបត្តិស្តង់ដារ (SOP)", detail: "ដាក់ឱ្យប្រើប្រាស់ប្រព័ន្ធកត់ត្រា និងត្រួតពិនិត្យគុណភាពផលិតកម្មជាប្រចាំ។"),
    (no: "០៥", title: "ការចុះបញ្ជី និងអនុលោមភាពច្បាប់", detail: "ត្រៀមឯកសារចុះបញ្ជីផលិតផល និងម៉ាកយីហោ ដើម្បីឈានចូលបណ្តាញទីផ្សារផ្លូវការ។"),
  )

  #stack(
    dir: ttb,
    spacing: 3.2mm,
    ..op-upgrades.map(u => block(
      width: 100%,
      stroke: (bottom: hairline),
      inset: (bottom: 3mm),
    )[
      #grid(
        columns: (9mm, 1fr),
        gutter: 3mm,
        align: top,
        text(size: 11.5pt, weight: 650, fill: c-sand-dark)[#u.no],
        [
          #text(size: 11pt, weight: 600, fill: c-teal)[#u.title]\
          #v(0.8mm)
          #text(size: 10.2pt, fill: c-charcoal)[#u.detail]
        ],
      )
    ])
  )

  #v(5.5mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 5mm,
    focal-photo(
      "/assets/chapter4/ph04_factory_layout_audit.jpg",
      h: 100mm,
      y-min: 0.16,
      y-max: 0.95,
      x-center: 0.75,
      y-center: 0.56,
    ),
    focal-photo(
      "/assets/chapter4/ph05_processing_tanks.jpg",
      h: 100mm,
      y-min: 0,
      y-max: 1,
      x-center: 0.42,
      y-center: 0.50,
    ),
  )
  #photo-caption([ការចុះពិនិត្យប្លង់ទីតាំងផលិតកម្ម និងការធ្វើទំនើបកម្មឧបករណ៍កែច្នៃរបស់សហគ្រាស។])
]

// ==============================================================================
// PAGE 81–82: SECTION 4.2 MARKET SCALE & SECTION 4.3 VISIBILITY + HR
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: rgb("#FBFBFA"),
  foreground: join-rule(),
  header: ch4-header("ជំពូក ០៤ · ការរកឃើញសំខាន់ៗ", "៤.២ · ការប្រែប្រួលទំហំទីផ្សារ"),
  footer: ch4-footer("left", "ទំហំទីផ្សារសហគ្រាស (រូបភាពទី៤)"),
)[
  #sub-head("គ.", [ការប្រៀបធៀបទំហំទីផ្សារ មុន និងក្រោយគម្រោង])
  #v(2.8mm)
  #narrative[
    ក្រោយបញ្ចប់គម្រោង សមាមាត្រសហគ្រាសខ្នាតមីក្រូបានថយចុះពី #kh-em[៤៦,៧%] មកត្រឹម #kh-em[៤០,០%] ដោយសារសហគ្រាសមួយចំនួនបានពង្រីកប្រតិបត្តិការ និងទីផ្សារឈានឡើងជាសហគ្រាសខ្នាតមធ្យម ដែលកើនឡើងពី #kh-em[១៣,៣%] ដល់ #kh-em[២០,០%]។
  ]

  #v(6mm)
  #chart-card(title: "រចនាសម្ព័ន្ធទំហំសហគ្រាស មុន និងក្រោយគម្រោង", fig-num: "៤")[
    #text(size: 9.5pt, weight: 500, fill: c-muted)[មុនចូលរួមគម្រោង]
    #v(1.8mm)
    #minimal-stacked-100((
      (pct: 46.7, label: "មីក្រូ ៤៦,៧%", color: c-pre),
      (pct: 40.0, label: "តូច ៤០,០%", color: c-teal-mid),
      (pct: 13.3, label: "១៣,៣%", color: c-teal),
    ), h: 9.5mm)

    #v(4.5mm)
    #text(size: 9.5pt, weight: 600, fill: c-teal)[ក្រោយបញ្ចប់គម្រោង]
    #v(1.8mm)
    #minimal-stacked-100((
      (pct: 40.0, label: "មីក្រូ ៤០,០%", color: c-pre),
      (pct: 40.0, label: "តូច ៤០,០%", color: c-teal-mid),
      (pct: 20.0, label: "មធ្យម ២០,០%", color: c-teal),
    ), h: 9.5mm)
  ]

  #v(7mm)
  #kpi-strip((
    (val: "៤០,០%", label: "សហគ្រាសខ្នាតមីក្រូ", sub: "ថយចុះពី ៤៦,៧% (រីកចម្រើនឡើងកម្រិត)", color: c-muted),
    (val: "៤០,០%", label: "សហគ្រាសខ្នាតតូច", sub: "រក្សាស្ថិរភាពប្រតិបត្តិការក្នុងខេត្ត", color: c-teal),
    (val: "២០,០%", label: "សហគ្រាសខ្នាតមធ្យម", sub: "កើនពី ១៣,៣% (ពង្រីកទៅអន្តរខេត្ត)", color: c-sand-dark),
  ))

  #v(7mm)
  #key-takeaway(
    "ផលជះសេដ្ឋកិច្ចជាក់ស្តែង",
    "កំណើនសហគ្រាសខ្នាតមធ្យមពី ១៣,៣% ដល់ ២០,០% បង្ហាញថាការកែលម្អគុណភាពផលិតផល និងការវេចខ្ចប់ បានជួយឱ្យសហគ្រាសក្នុងខេត្តកំពង់ធំអាចនាំទំនិញចូលទៅកាន់ទីផ្សាររាជធានីភ្នំពេញ និងបណ្តាខេត្តជិតខាង។",
  )
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: rgb("#FBFBFA"),
  foreground: join-rule(right: true),
  header: ch4-header("៤.៣ · ការផ្សព្វផ្សាយ និងធនធានមនុស្ស", "ភាពមើលឃើញទីផ្សារ និង HR"),
  footer: ch4-footer("right", "ការមើលឃើញទីផ្សារ និងធនធានមនុស្ស (រូបភាពទី៥ – ៦)"),
)[
  #section-head("៤.៣", [ទីផ្សារ ធនធានមនុស្ស និងការគ្រប់គ្រង])
  #v(3.5mm)
  #sub-head("ក.", [ការមើលឃើញក្នុងទីផ្សារ មុន និងក្រោយគម្រោង])
  #v(2mm)
  #narrative(size: 11.5pt, leading: 10pt)[
    ក្រោយការកសាងម៉ាកយីហោ សហគ្រាសទាំង #kh-em[១០០%] បានឈានដល់កម្រិតមើលឃើញខ្ពស់ និងខ្ពស់បំផុត (៦០% កម្រិតខ្ពស់ និង ៤០% កម្រិតខ្ពស់បំផុត) ដោយលុបបំបាត់កម្រិតទាបទាំងស្រុង។
  ]

  #v(3.5mm)
  #chart-card(fig-num: "៥")[
    #minimal-grouped-cols(
      (
        (label: "កម្រិត ១ (គ្មាន)", pre: 0.0, post: 0.0, pre-kh: "០%", post-kh: "០%"),
        (label: "កម្រិត ២ (ទាប)", pre: 50.0, post: 0.0, pre-kh: "៥០%", post-kh: "០%"),
        (label: "កម្រិត ៣ (ខ្ពស់)", pre: 50.0, post: 60.0, pre-kh: "៥០%", post-kh: "៦០%"),
        (label: "កម្រិត ៤ (ខ្ពស់បំផុត)", pre: 0.0, post: 40.0, pre-kh: "០%", post-kh: "៤០%"),
      ),
      max-val: 68.0,
      chart-h: 32mm,
      bar-w: 8mm,
    )
  ]

  #v(4mm)
  #sub-head("ខ.", [ប្រសិទ្ធភាពនៃការអភិវឌ្ឍធនធានមនុស្ស])
  #v(2mm)
  #narrative(size: 11.5pt, leading: 10pt)[
    សហគ្រាស #kh-em[៨០,០%] វាយតម្លៃថាការអភិវឌ្ឍធនធានមនុស្សមានប្រសិទ្ធភាពពីកម្រិតមធ្យមដល់ខ្ពស់ ខណៈការបណ្តុះបណ្តាលជំនាញបច្ចេកទេសបុគ្គលិកស៊ីជម្រៅនៅតែជាតម្រូវការបន្ត។
  ]

  #v(3.5mm)
  #chart-card(fig-num: "៦")[
    #minimal-hbar(
      (
        (label: "កម្រិត ៣ (មធ្យម)", val: 60.0, val-kh: "៦០,០%", color: c-teal),
        (label: "កម្រិត ៤ (ខ្ពស់)", val: 20.0, val-kh: "២០,០%", color: c-sand-dark),
        (label: "កម្រិត ២ (ទាប)", val: 20.0, val-kh: "២០,០%", color: c-pre),
        (label: "កម្រិត ១ (គ្មាន)", val: 0.0, val-kh: "០,០%", color: c-pre),
      ),
      label-w: 38mm,
      bar-h: 4.5mm,
      gap: 3.2mm,
      max-val: 100.0,
    )
  ]
]

// ==============================================================================
// PAGE 83–84: SECTION 4.3 MANAGEMENT MATURITY & DIGITAL PLATFORMS
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: rgb("#FBFBFA"),
  foreground: join-rule(),
  header: ch4-header("ជំពូក ០៤ · ការរកឃើញសំខាន់ៗ", "៤.៣ · កម្រិតនៃការគ្រប់គ្រងអាជីវកម្ម"),
  footer: ch4-footer("left", "កម្រិតគ្រប់គ្រងអាជីវកម្ម (រូបភាពទី៧)"),
)[
  #sub-head("គ.", [កម្រិតនៃការគ្រប់គ្រងអាជីវកម្ម មុន និងក្រោយគម្រោង])
  #v(2.8mm)
  #narrative[
    មុនពេលចូលរួម អាជីវកម្មជាងពាក់កណ្តាល (#kh-em[៥៣,៣%]) គ្រប់គ្រងតាមបែបគ្រួសារនៅកម្រិតមូលដ្ឋាន។ ក្រោយបញ្ចប់គម្រោង សហគ្រាស #kh-em[៨០,០%] បានឈានដល់ការគ្រប់គ្រងកម្រិតមធ្យម និង #kh-em[៦,៧%] ឈានដល់កម្រិតជាន់ខ្ពស់។
  ]

  #v(6mm)
  #chart-card(title: "ការផ្លាស់ប្តូរកម្រិតគ្រប់គ្រងអាជីវកម្ម មុន និងក្រោយគម្រោង", fig-num: "៧")[
    #minimal-grouped-cols(
      (
        (label: "កម្រិតមូលដ្ឋាន", pre: 53.3, post: 13.3, pre-kh: "៥៣,៣%", post-kh: "១៣,៣%"),
        (label: "កម្រិតមធ្យម", pre: 46.7, post: 80.0, pre-kh: "៤៦,៧%", post-kh: "៨០,០%"),
        (label: "កម្រិតជាន់ខ្ពស់", pre: 0.0, post: 6.7, pre-kh: "០,០%", post-kh: "៦,៧%"),
      ),
      max-val: 90.0,
      chart-h: 50mm,
      bar-w: 12mm,
    )
  ]

  #v(7mm)
  #kpi-strip((
    (val: "៨០,០%", label: "គ្រប់គ្រងកម្រិតមធ្យម", sub: "កើនឡើងពី ៤៦,៧% មុនគម្រោង", color: c-teal),
    (val: "៦,៧%", label: "គ្រប់គ្រងកម្រិតជាន់ខ្ពស់", sub: "ឈានដល់ការរៀបចំផែនការយុទ្ធសាស្ត្រ", color: c-sand-dark),
    (val: "១៣,៣%", label: "កម្រិតមូលដ្ឋាន", sub: "ថយចុះខ្លាំងពី ៥៣,៣% មុនគម្រោង", color: c-muted),
  ))

  #v(7mm)
  #key-takeaway(
    "ការផ្លាស់ប្តូរពីអាជីវកម្មគ្រួសារមកជាប្រព័ន្ធវិជ្ជាជីវៈ",
    "សរុប ៨៦,៧% នៃសហគ្រាសបានរៀបចំបញ្ជីកត់ត្រា ផែនការហិរញ្ញវត្ថុ និងរចនាសម្ព័ន្ធការងារច្បាស់លាស់ ដែលជាគ្រឹះដ៏សំខាន់សម្រាប់ការពង្រីកអាជីវកម្មរយៈពេលវែង។",
  )
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: rgb("#FBFBFA"),
  foreground: join-rule(right: true),
  header: ch4-header("៤.៣ · ការផ្សព្វផ្សាយ និងការគ្រប់គ្រង", "បណ្តាញសង្គម និងបច្ចេកវិទ្យាទីផ្សារ"),
  footer: ch4-footer("right", "បណ្តាញសង្គម និងទីផ្សារឌីជីថល (រូបភាពទី៨)"),
)[
  #sub-head("ឃ.", [ការប្រើប្រាស់បណ្តាញសង្គម និងវេទិកាឌីជីថល])
  #v(2.8mm)
  #narrative[
    សហគ្រាសបានងាកពីការបង្ហោះទូទៅ មកផ្តោតលើគុណភាពមាតិកា និងវត្តមានវិជ្ជាជីវៈ ដោយ Facebook នៅតែជាបណ្តាញស្នូល (#kh-em[៨០,០%]) ខណៈការប្រើប្រាស់ Instagram (#kh-em[៣៣,៣%]) និង Website (#kh-em[២៦,៧%]) មានការកើនឡើងគួរឱ្យកត់សម្គាល់។
  ]

  #v(5.5mm)
  #chart-card(title: "អត្រាប្រើប្រាស់វេទិកាឌីជីថល មុន និងក្រោយគម្រោង", fig-num: "៨")[
    #minimal-paired-hbar(
      (
        (label: "Facebook", pre: 85.7, post: 80.0, pre-kh: "៨៥,៧%", post-kh: "៨០,០%"),
        (label: "Telegram", pre: 57.1, post: 53.3, pre-kh: "៥៧,១%", post-kh: "៥៣,៣%"),
        (label: "TikTok", pre: 50.0, post: 46.7, pre-kh: "៥០,០%", post-kh: "៤៦,៧%"),
        (label: "Instagram", pre: 28.6, post: 33.3, pre-kh: "២៨,៦%", post-kh: "៣៣,៣%"),
        (label: "Website", pre: 21.4, post: 26.7, pre-kh: "២១,៤%", post-kh: "២៦,៧%"),
      ),
      label-w: 24mm,
      max-val: 100.0,
    )
  ]

  #v(6mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 5mm,
    focal-photo(
      "/assets/chapter4/ph06_packaging_session.jpg",
      h: 76mm,
      y-min: 0.09,
      y-max: 1.0,
      x-center: 0.43,
      y-center: 0.54,
    ),
    focal-photo(
      "/assets/chapter4/ph07_digital_strategy_work.jpg",
      h: 76mm,
      y-min: 0.18,
      y-max: 0.99,
      x-center: 0.335,
      y-center: 0.56,
    ),
  )
  #photo-caption([ការកែលម្អរូបភាពម៉ាកយីហោ និងការប្រឹក្សាយុទ្ធសាស្ត្រទីផ្សារឌីជីថលផ្ទាល់ជាមួយម្ចាស់សហគ្រាស។])
]

// ==============================================================================
// PAGE 85–86: SECTION 4.4 INNOVATIVENESS, QUALITY & AWARENESS
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: rgb("#FBFBFA"),
  foreground: join-rule(),
  header: ch4-header("ជំពូក ០៤ · ការរកឃើញសំខាន់ៗ", "៤.៤ · នវានុវត្តន៍ភាព និងការប្រកួតប្រជែង"),
  footer: ch4-footer("left", "វិស័យនវានុវត្តន៍ជាក់ស្តែង (រូបភាពទី៩)"),
)[
  #section-head("៤.៤", [នវានុវត្តន៍ភាព និងសមត្ថភាពប្រកួតប្រជែង])
  #v(4mm)
  #sub-head("ក.", [វិស័យនវានុវត្តន៍ដែលសហគ្រាសបានអនុវត្តជាក់ស្តែង])
  #v(2.8mm)
  #narrative[
    ការអភិវឌ្ឍផលិតផលឈរនៅលំដាប់ទី ១ ដោយសហគ្រាសទាំង #kh-em[១០០%] បានកែលម្អរូបរាង គុណភាព និងការវេចខ្ចប់ផលិតផលរបស់ខ្លួន បន្ទាប់មកគឺការកែលម្អដំណើរការផលិត (#kh-em[៦៦,៧%]) និងការប្រើប្រាស់បច្ចេកវិទ្យាថ្មី (#kh-em[៥៣,៣%])។
  ]

  #v(6mm)
  #chart-card(title: "អត្រាអនុវត្តនវានុវត្តន៍តាមផ្នែកស្នូលទាំង ៥", fig-num: "៩")[
    #minimal-hbar(
      (
        (label: "ការអភិវឌ្ឍផលិតផល", val: 100.0, val-kh: "១០០,០%", color: c-sand-dark),
        (label: "ការកែលម្អដំណើរការផលិត", val: 66.7, val-kh: "៦៦,៧%", color: c-teal),
        (label: "ការអនុវត្តបច្ចេកវិទ្យាថ្មី", val: 53.3, val-kh: "៥៣,៣%", color: c-teal),
        (label: "បទពិសោធន៍អតិថិជន", val: 46.7, val-kh: "៤៦,៧%", color: c-teal-mid),
        (label: "បណ្តុះបណ្តាលកម្លាំងពលកម្ម", val: 26.7, val-kh: "២៦,៧%", color: c-teal-soft),
      ),
      label-w: 48mm,
      bar-h: 5.5mm,
      gap: 4.5mm,
      max-val: 100.0,
    )
  ]

  #v(7mm)
  #kpi-strip((
    (val: "១០០%", label: "នវានុវត្តន៍ផលិតផល", sub: "រចនាស្លាកសញ្ញា និងវេចខ្ចប់ថ្មី", color: c-sand-dark),
    (val: "៦៦,៧%", label: "នវានុវត្តន៍ដំណើរការ", sub: "បង្កើនប្រសិទ្ធភាពខ្សែច្រវាក់ផលិត", color: c-teal),
    (val: "៥៣,៣%", label: "បច្ចេកវិទ្យាថ្មី", sub: "ទទួលយកគ្រឿងចក្រ និងឧបករណ៍", color: c-teal),
  ))

  #v(7mm)
  #key-takeaway(
    "ផលិតផលគឺជាចំណុចចាប់ផ្តើមដែលបង្កើតលទ្ធផលលឿនបំផុត",
    "ការកែលម្អរូបរាង អនាម័យ និងសំបកវេចខ្ចប់ អនុញ្ញាតឱ្យសហគ្រាសទទួលបានទំនុកចិត្តភ្លាមៗពីអតិថិជន មុននឹងឈានទៅវិនិយោគពង្រីកគ្រឿងចក្រធំៗ។",
  )
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: rgb("#FBFBFA"),
  foreground: join-rule(right: true),
  header: ch4-header("៤.៤ · នវានុវត្តន៍ភាព", "គុណភាព ភាពប្រកួតប្រជែង និងការយល់ដឹង"),
  footer: ch4-footer("right", "គុណភាព ការអនុវត្ត និងការយល់ដឹង (រូបភាពទី១០ – ១១)"),
)[
  #sub-head("ខ.", [គុណភាពផលិតផល ភាពប្រកួតប្រជែង និងការអនុវត្ត])
  #v(2mm)
  #narrative(size: 11.5pt, leading: 10pt)[
    សហគ្រាស #kh-em[៨០,០%] បានកែលម្អគុណភាពផលិតផល និង #kh-em[៧៣,៣%] បង្កើនភាពប្រកួតប្រជែង ខណៈ #kh-em[៧៣,៣%] បានយកចំណេះដឹងទៅអនុវត្តជាក់ស្តែងក្នុងកម្រិតច្រើន និងពេញលេញ។
  ]

  #v(3.5mm)
  #chart-card(fig-num: "១០")[
    #grid(
      columns: (1fr, 1fr, 1fr),
      gutter: 4mm,
      align: center,
      [
        #text(size: 18pt, weight: 650, fill: c-teal)[៨០,០%]\
        #text(size: 9.2pt, weight: 500, fill: c-charcoal)[កែលម្អគុណភាព]
      ],
      [
        #text(size: 18pt, weight: 650, fill: c-sand-dark)[៧៣,៣%]\
        #text(size: 9.2pt, weight: 500, fill: c-charcoal)[កើនភាពប្រកួតប្រជែង]
      ],
      [
        #text(size: 18pt, weight: 650, fill: c-teal)[៧៣,៣%]\
        #text(size: 9.2pt, weight: 500, fill: c-charcoal)[អនុវត្តច្រើន-ពេញលេញ]
      ],
    )
    #v(3.5mm)
    #minimal-stacked-100((
      (pct: 13.3, label: "១៣,៣%", color: c-sand-dark),
      (pct: 60.0, label: "អនុវត្តច្រើន ៦០,០%", color: c-teal),
      (pct: 26.7, label: "មួយផ្នែក ២៦,៧%", color: c-pre),
    ), h: 7mm)
  ]

  #v(4.5mm)
  #sub-head("គ.", [ការផ្លាស់ប្តូរការយល់ដឹងអំពីនវានុវត្តន៍ មុន និងក្រោយ])
  #v(2mm)
  #narrative(size: 11.5pt, leading: 10pt)[
    មុនគម្រោង សហគ្រាស #kh-em[៨០,០%] យល់ដឹងពីនវានុវត្តន៍ក្នុងកម្រិតទាប។ ក្រោយគម្រោង #kh-em[៩៣,៣%] បានយល់ច្បាស់ និងអាចច្នៃប្រឌិតដំណើរការជិតខ្លួនបានដោយខ្លួនឯង។
  ]

  #v(3.5mm)
  #chart-card(fig-num: "១១")[
    #minimal-grouped-cols(
      (
        (label: "កម្រិត ១ (ខ្សោយ)", pre: 20.0, post: 0.0, pre-kh: "២០%", post-kh: "០%"),
        (label: "កម្រិត ២ (ទាប)", pre: 60.0, post: 6.7, pre-kh: "៦០%", post-kh: "៦,៧%"),
        (label: "កម្រិត ៣ (ល្អ)", pre: 20.0, post: 20.0, pre-kh: "២០%", post-kh: "២០%"),
        (label: "កម្រិត ៤ (ល្អខ្លាំង)", pre: 0.0, post: 73.3, pre-kh: "០%", post-kh: "៧៣,៣%"),
      ),
      max-val: 82.0,
      chart-h: 30mm,
      bar-w: 8mm,
    )
  ]

  #v(4.5mm)
  #key-takeaway(
    "ការផ្លាស់ប្តូរផ្នត់គំនិតសហគ្រិន",
    "សហគ្រិន ៩៣,៣% បានយល់ច្បាស់ថានវានុវត្តន៍មិនមែនជារឿងបច្ចេកវិទ្យាស្មុគស្មាញនោះទេ ប៉ុន្តែគឺជាការច្នៃប្រឌិតកែលម្អផលិតផល ការវេចខ្ចប់ និងដំណើរការប្រចាំថ្ងៃជិតខ្លួន។",
  )
]

// ==============================================================================
// PAGE 87–88: SECTION 4.5 CHALLENGES & FUTURE SUPPORT NEEDS
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: rgb("#FBFBFA"),
  foreground: join-rule(),
  header: ch4-header("ជំពូក ០៤ · ការរកឃើញសំខាន់ៗ", "៤.៥ · បញ្ហាប្រឈមស្នូល"),
  footer: ch4-footer("left", "ចំណុចរារាំងនិរន្តរភាព (រូបភាពទី១២)"),
)[
  #section-head("៤.៥", [បញ្ហាប្រឈម និងតម្រូវការគាំទ្រនាពេលអនាគត])
  #v(4mm)
  #sub-head("ក.", [បញ្ហាប្រឈមចម្បងក្នុងការរក្សានិរន្តរភាពនវានុវត្តន៍])
  #v(2.8mm)
  #narrative[
    ទោះបីមានវឌ្ឍនភាពគួរឱ្យកត់សម្គាល់ សហគ្រាសនៅជួបឧបសគ្គចម្បងចំនួនពីរស្មើគ្នាគឺ #kh-em[កង្វះធនធានហិរញ្ញវត្ថុ (៦០,០%)] សម្រាប់ពង្រីកគ្រឿងចក្រ និង #kh-em[កង្វះធនធានមនុស្សជំនាញ (៦០,០%)] បន្ទាប់មកគឺការប្រកួតប្រជែងទីផ្សារ (#kh-em[៤៦,៧%])។
  ]

  #v(6mm)
  #chart-card(title: "លំដាប់ថ្នាក់បញ្ហាប្រឈមរបស់សហគ្រាសទាំង ៥ ផ្នែក", fig-num: "១២")[
    #minimal-hbar(
      (
        (label: "កង្វះធនធានហិរញ្ញវត្ថុ", val: 60.0, val-kh: "៦០,០%", color: c-sand-dark),
        (label: "កង្វះធនធានមនុស្សជំនាញ", val: 60.0, val-kh: "៦០,០%", color: c-sand-dark),
        (label: "ការប្រកួតប្រជែងក្នុងទីផ្សារ", val: 46.7, val-kh: "៤៦,៧%", color: c-teal),
        (label: "ឧបសគ្គផ្នែកបច្ចេកវិទ្យា", val: 26.7, val-kh: "២៦,៧%", color: c-teal-mid),
        (label: "នីតិវិធីច្បាប់ និងបទប្បញ្ញត្តិ", val: 26.7, val-kh: "២៦,៧%", color: c-teal-mid),
      ),
      label-w: 48mm,
      bar-h: 5.5mm,
      gap: 4.5mm,
      max-val: 100.0,
    )
  ]

  #v(7mm)
  #kpi-strip((
    (val: "៦០,០%", label: "ខ្វះទុនវិនិយោគពង្រីកផលិតកម្ម", sub: "ត្រូវការទុនបង្វិល និងបំពាក់ម៉ាស៊ីនទំនើប", color: c-sand-dark),
    (val: "៦០,០%", label: "ខ្វះបុគ្គលិកជំនាញបច្ចេកទេស", sub: "ត្រូវការការបណ្តុះបណ្តាលជំនាញអនុវត្តផ្ទាល់", color: c-sand-dark),
  ))

  #v(7mm)
  #key-takeaway(
    "ទិសដៅដោះស្រាយសម្រាប់ដំណាក់កាលបន្ទាប់",
    "ការគាំទ្រជំហានបន្ទាប់ត្រូវផ្តោតលើការភ្ជាប់សហគ្រាសទៅកាន់ប្រភពទុនសមស្រប រួមជាមួយនឹងការបន្តវគ្គបណ្តុះបណ្តាលជំនាញបច្ចេកទេសដល់បុគ្គលិកប្រតិបត្តិការផ្ទាល់។",
  )
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: rgb("#FBFBFA"),
  foreground: join-rule(right: true),
  header: ch4-header("៤.៥ · បញ្ហាប្រឈម និងតម្រូវការ", "តម្រូវការគាំទ្រអនាគត"),
  footer: ch4-footer("right", "តម្រូវការជំនួយនាពេលអនាគត (រូបភាពទី១៣)"),
)[
  #sub-head("ខ.", [តម្រូវការជំនួយ និងការគាំទ្រនាពេលអនាគត])
  #v(2.8mm)
  #narrative[
    ដើម្បីបន្តនិរន្តរភាព សហគ្រាសបានបង្ហាញតម្រូវការខ្ពស់បំផុតលើ #kh-em[វគ្គបណ្តុះបណ្តាល និងសិក្ខាសាលាបន្ថែម (៨០,០%)] បន្ទាប់មកគឺការបង្កើតបណ្តាញទំនាក់ទំនងទីផ្សារ (#kh-em[៦៦,៧%]) និងការគាំទ្រហិរញ្ញវត្ថុ (#kh-em[៥៣,៣%])។
  ]

  #v(5.5mm)
  #chart-card(title: "អាទិភាពតម្រូវការគាំទ្ររបស់សហគ្រាសទាំង ៥ ផ្នែក", fig-num: "១៣")[
    #minimal-hbar(
      (
        (label: "បណ្តុះបណ្តាល និងសិក្ខាសាលា", val: 80.0, val-kh: "៨០,០%", color: c-teal),
        (label: "បង្កើតបណ្តាញទំនាក់ទំនង", val: 66.7, val-kh: "៦៦,៧%", color: c-teal),
        (label: "ការគាំទ្រផ្នែកហិរញ្ញវត្ថុ", val: 53.3, val-kh: "៥៣,៣%", color: c-teal-mid),
        (label: "ការចូលដល់បច្ចេកវិទ្យាថ្មីៗ", val: 33.3, val-kh: "៣៣,៣%", color: c-teal-soft),
        (label: "ការគាំទ្រផ្នែកគោលនយោបាយ", val: 26.7, val-kh: "២៦,៧%", color: c-teal-soft),
      ),
      label-w: 48mm,
      bar-h: 5.2mm,
      gap: 4mm,
      max-val: 100.0,
    )
  ]

  #v(6mm)
  #focal-photo(
    "/assets/training/fieldVisit/image copy 10.png",
    h: 80mm,
    y-min: 0.10,
    y-max: 0.80,
    x-center: 0.55,
    y-center: 0.45,
  )
  #photo-caption([ការស្តាប់តម្រូវការជាក់ស្តែង និងការប្រឹក្សាយុទ្ធសាស្ត្រអភិវឌ្ឍន៍រវាងក្រុមការងារគម្រោង និងម្ចាស់សហគ្រាស។])
]

// ==============================================================================
// PAGE 89–90: SECTION 4.6 SYNTHESIS MATRIX & BRIDGE TO CHAPTER 5
// ==============================================================================

#page(
  paper: "a4",
  margin: margin-left-page,
  fill: rgb("#FBFBFA"),
  foreground: join-rule(),
  header: ch4-header("ជំពូក ០៤ · ការរកឃើញសំខាន់ៗ", "៤.៦ · ការសំយោគលទ្ធផល"),
  footer: ch4-footer("left", "តារាងសំយោគលទ្ធផល និងសសរស្តម្ភទាំង ៣"),
)[
  #section-head("៤.៦", [ការសំយោគលទ្ធផល និងសេចក្តីសន្និដ្ឋាន])
  #v(3.5mm)
  #narrative[
    ទិន្នន័យវាយតម្លៃរដូវកាលទី ១ បញ្ជាក់យ៉ាងច្បាស់ពីការផ្លាស់ប្តូរជាវិជ្ជមានលើគ្រប់វិមាត្រស្នូល ចាប់តាំងពីការយល់ដឹងអំពីនវានុវត្តន៍ ការរៀបចំប្រព័ន្ធគ្រប់គ្រង រហូតដល់ការពង្រីកបណ្តាញដៃគូ និងទំហំទីផ្សារ។
  ]

  #v(6mm)
  #clean-title([តារាងសំយោគបម្រែបម្រួលសូចនាករស្នូល មុន និងក្រោយគម្រោង], size: 13pt)
  #v(3mm)

  #let sync-row(metric, before, after, delta, is-hdr: false) = block(
    width: 100%,
    stroke: (bottom: if is-hdr { 0.7pt + c-teal } else { hairline }),
    inset: (y: 3.2mm),
  )[
    #grid(
      columns: (1fr, 24mm, 24mm, 24mm),
      gutter: 2.5mm,
      align: (left + horizon, right + horizon, right + horizon, right + horizon),
      text(size: if is-hdr { 9.8pt } else { 10.2pt }, weight: if is-hdr { 600 } else { 500 }, fill: if is-hdr { c-teal } else { c-charcoal })[#metric],
      text(size: if is-hdr { 9.8pt } else { 10.2pt }, weight: if is-hdr { 600 } else { 400 }, fill: c-muted)[#before],
      text(size: if is-hdr { 9.8pt } else { 10.8pt }, weight: 650, fill: c-teal)[#after],
      text(size: if is-hdr { 9.8pt } else { 10.2pt }, weight: 600, fill: if is-hdr { c-teal } else { c-sand-dark })[#delta],
    )
  ]

  #sync-row("សូចនាករវាយតម្លៃ", "មុនគម្រោង", "ក្រោយគម្រោង", "កំណើន", is-hdr: true)
  #sync-row("ការយល់ដឹងនវានុវត្តន៍កម្រិតល្អ–ល្អខ្លាំង", "២០,០%", "៩៣,៣%", "+៧៣,៣%")
  #sync-row("ការមើលឃើញក្នុងទីផ្សារកម្រិតខ្ពស់", "៥០,០%", "១០០,០%", "+៥០,០%")
  #sync-row("ការគ្រប់គ្រងអាជីវកម្មកម្រិតមធ្យម–ខ្ពស់", "៤៦,៧%", "៨៦,៧%", "+៤០,០%")
  #sync-row("បណ្តាញដៃគូសហការចាប់ពី ៧+ ដៃគូ", "២១,៤%", "៣៨,៥%", "+១៧,១%")
  #sync-row("សមាមាត្រសហគ្រាសខ្នាតមធ្យម", "១៣,៣%", "២០,០%", "+៦,៧%")

  #v(7mm)
  #clean-title([សសរស្តម្ភជោគជ័យទាំង ៣ នៃរដូវកាលទី ១], size: 13pt)
  #v(3.5mm)

  #let pillar-row(no, title, desc) = block(
    width: 100%,
    stroke: (bottom: hairline),
    inset: (bottom: 3.2mm),
  )[
    #grid(
      columns: (8.5mm, 1fr),
      gutter: 2.5mm,
      text(size: 11.5pt, weight: 650, fill: c-sand-dark)[#no],
      [
        #text(size: 10.8pt, weight: 600, fill: c-teal)[#title]\
        #v(0.6mm)
        #text(size: 10.2pt, fill: c-charcoal)[#desc]
      ],
    )
  ]

  #stack(
    dir: ttb,
    spacing: 3.2mm,
    pillar-row("០១", "ការពង្រីកទីផ្សារ និងបណ្តាញដៃគូ", "ជំរុញសហគ្រាសខ្នាតមធ្យមដល់ ២០% និងពង្រីកការផ្គត់ផ្គង់ចេញទៅទីផ្សារក្រៅខេត្ត។"),
    pillar-row("០២", "ទំនើបកម្មផលិតផល និងការគ្រប់គ្រង", "១០០% កែលម្អផលិតផល និង ៨៦,៧% រៀបចំប្រព័ន្ធគ្រប់គ្រងអាជីវកម្មមានស្តង់ដារ។"),
    pillar-row("០៣", "មូលដ្ឋានសម្រាប់ដំណាក់កាលបន្ទាប់", "កំណត់ច្បាស់នូវតម្រូវការបណ្តុះបណ្តាលបន្ត (៨០%) និងការភ្ជាប់ប្រភពហិរញ្ញវត្ថុ។"),
  )
]

#page(
  paper: "a4",
  margin: margin-right-page,
  fill: rgb("#FBFBFA"),
  foreground: join-rule(right: true),
  header: ch4-header("៤.៦ · សេចក្តីសន្និដ្ឋាន", "ឆ្ពោះទៅរកផែនការយុទ្ធសាស្ត្រ ២០២៦–២០២៨"),
  footer: ch4-footer("right", "សេចក្តីសន្និដ្ឋាន និងជំហានបន្ទាប់"),
)[
  #clean-title([ការបោះជំហានឆ្ពោះទៅរកផែនការយុទ្ធសាស្ត្រ ២០២៦–២០២៨], size: 16pt)
  #v(4mm)
  #focal-photo(
    "/assets/chapter4/ph08_cohort_completion.jpg",
    h: 106.5mm,
    y-min: 0,
    y-max: 1.0,
    x-center: 0.80,
    y-center: 0.62,
  )
  #photo-caption([សមិទ្ធផល និងការជួបជុំបញ្ចប់វគ្គបណ្តុះបណ្តាលសហគ្រាសឆ្នើមទាំង ២០ នៃមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ រដូវកាលទី ១។])

  #v(5.5mm)
  #narrative[
    លទ្ធផលជាក់ស្តែងនៃរដូវកាលទី ១ បានផ្តល់ជាមូលដ្ឋានទិន្នន័យយ៉ាងរឹងមាំសម្រាប់កសាងផែនទីបង្ហាញផ្លូវអភិវឌ្ឍន៍រយៈពេលមធ្យម។ ដើម្បីធានានិរន្តរភាព និងការលូតលាស់យូរអង្វែង ការគាំទ្រជាបន្តផ្នែកជំនាញបច្ចេកទេស ហិរញ្ញវត្ថុ និងការភ្ជាប់ទីផ្សារ នឹងត្រូវបកស្រាយលម្អិតក្នុងផែនការយុទ្ធសាស្ត្រ #kh-em[ឆ្នាំ២០២៦–២០២៨] នៅជំពូកទី ៥ បន្ទាប់។
  ]

  #v(7mm)
  #kpi-strip(
    (
      (val: "២០ សហគ្រាស", label: "សមិទ្ធផលរដូវកាលទី ១", sub: "បានបញ្ចប់កម្មវិធីនវានុវត្តន៍", color: c-teal),
      (val: "១០០%", label: "អភិវឌ្ឍផលិតផលថ្មី", sub: "ផ្លាស់ប្តូរការវេចខ្ចប់ និងស្តង់ដារ", color: c-sand-dark),
      (val: "១០០ សហគ្រាស", label: "គោលដៅជំពូក ០៥", sub: "ផែនការយុទ្ធសាស្ត្រ ២០២៦–២០២៨", color: c-teal),
    ),
    val-size: 19pt,
  )
]
