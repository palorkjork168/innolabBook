#import "/styles.typ": *
#import "frontmatter-design.typ": margin-left, margin-right

#set text(font: "Kantumruy Pro", weight: 400, lang: "km")
#set par(leading: 10.5pt, spacing: 11pt, justify: false)

// Frontmatter contents spread with bright custom Kampong Thom artwork, unified 18pt headings, and linked folios.

#let c-teal = rgb("#114554")
#let c-teal-dark = rgb("#0A2B35")
#let c-title = rgb("#FFFFFF")
#let c-sand-dark = rgb("#B39246")
#let c-charcoal = rgb("#2B2D2F")
#let c-muted = rgb("#5A5E63")
#let c-sky = rgb("#F3F3EE")

#let photo(panel) = place(top + left, dy: 14mm)[
  #block(width: 210mm, height: 283mm, clip: true)[
    #image(panel, width: 210mm, height: 297mm, fit: "cover")
  ]
]

#let font-display = "Kantumruy Pro"
#let font-body = "Kantumruy Pro"

#let fm-footer(side, section-txt, folio-rom) = {
  if side == "left" {
    grid(
      columns: (auto, 1fr),
      align: horizon,
      text(font: font-display, size: 9.5pt, weight: 600, fill: c-title)[#folio-rom],
      align(right)[#text(font: font-body, size: 9pt, fill: c-title)[#section-txt]],
    )
  } else {
    grid(
      columns: (1fr, auto),
      align: horizon,
      text(font: font-body, size: 9pt, fill: c-title)[#section-txt],
      text(font: font-display, size: 9.5pt, weight: 600, fill: c-title)[#folio-rom],
    )
  }
}

#let format-kh-page(p) = {
  if type(p) == int {
    if p < 10 {
      "០" + to-khmer-num(p)
    } else {
      to-khmer-num(p)
    }
  } else if type(p) == str {
    to-khmer-num(p)
  } else {
    str(p)
  }
}

// Prominent Chapter Block with Dynamic Label Resolution & Generous 4.5mm (~21.8pt baseline) Subitem Rhythm
#let toc-chapter-entry(chapter-no, title-kh, label-id: none, fallback-folio: "", items: ()) = {
  block(width: 100%, below: 0pt, inset: (bottom: 0.8mm))[
    #context {
      let p-str = fallback-folio
      let target-loc = none
      if label-id != none {
        let targets = query(label(label-id))
        if targets.len() > 0 {
          target-loc = targets.first().location()
          p-str = format-kh-page(counter(page).at(target-loc).first())
        }
      }
      let chapter-size = 18pt
      let chapter-marker = if chapter-no == none { "ឧបសម្ព័ន្ធ" } else { "ជំពូក " + chapter-no }
      let header-grid = grid(
        columns: (30mm, 1fr, auto),
        gutter: 3mm,
        align: top,
        text(size: chapter-size, weight: 650, fill: c-teal)[#chapter-marker],
        block(stroke: (left: 0.55pt + c-sand-dark), inset: (left: 3mm), width: 100%)[
          #set par(leading: 6pt, justify: false)
          #text(size: chapter-size, weight: 650, fill: c-teal)[#title-kh]
        ],
        text(size: 10pt, weight: 500, fill: c-muted)[#p-str],
      )
      if target-loc != none {
        link(target-loc)[#header-grid]
      } else {
        header-grid
      }
    }
    #if items.len() > 0 [
      #v(3mm)
      #pad(left: 36mm)[
        #stack(
          dir: ttb,
          spacing: 3.6mm,
          ..items.map(((sub-t, sub-p)) => grid(
            columns: (1fr, auto),
            gutter: 4mm,
            align: horizon,
            text(font: font-body, size: 12pt, fill: c-charcoal)[#sub-t],
            text(font: font-display, size: 9.5pt, fill: c-muted)[#sub-p],
          ))
        )
      ]
    ]
  ]
}

// Frontmatter Row with Optional Dynamic Anchor Link
#let fm-toc-entry(title, folio-str, label-id: none) = {
  block(width: 100%, spacing: 0pt, inset: (bottom: 3.2mm))[
    #context {
      let target-loc = none
      if label-id != none {
        let targets = query(label(label-id))
        if targets.len() > 0 {
          target-loc = targets.first().location()
        }
      }
      let row-content = grid(
        columns: (1fr, auto),
        gutter: 4mm,
        align: horizon,
        text(font: font-body, size: 12pt, fill: c-charcoal)[#title],
        text(font: font-display, size: 9.5pt, fill: c-muted)[#folio-str],
      )
      if target-loc != none {
        link(target-loc)[#row-content]
      } else {
        row-content
      }
    }
  ]
}

#let contents-rule() = line(length: 100%, stroke: 0.55pt + c-sand-dark.transparentize(35%))

#metadata("មាតិកា") <fm-toc>

#page(
  paper: "a4",
  margin: (top: 0mm, bottom: 0mm, left: 0mm, right: 0mm),
  fill: c-sky,
  background: [
    #photo("/assets/frontmatter/contents-clean-1.jpg")
    #place(top + left)[
      #rect(width: 210mm, height: 230mm, stroke: none, fill: gradient.linear(
        angle: 90deg,
        (c-sky, 0%),
        (c-sky.transparentize(4%), 88%),
        (c-sky.transparentize(100%), 100%),
      ))
    ]
    #place(bottom + left)[
      #rect(width: 210mm, height: 26mm, stroke: none, fill: gradient.linear(
        angle: 90deg,
        (c-teal-dark.transparentize(100%), 0%),
        (c-teal-dark.transparentize(30%), 100%),
      ))
    ]
  ],
  header: none,
  footer: none,
)[
  #place(top + left, dx: 22mm, dy: 25mm)[
    #box(width: 160mm)[
      #text(size: 38pt, weight: 650, fill: c-teal)[មាតិកា]
      #v(2.4mm)
      #contents-rule()
      #v(2.6mm)
      #fm-toc-entry("សេចក្តីបញ្ជាក់អំពីវិសាលភាពរបាយការណ៍", "i–ii", label-id: "fm-credits")
      #fm-toc-entry("សេចក្តីថ្លែងអំណរគុណ និងសារស្ថាប័ន", "v–vi", label-id: "fm-ack")
      #fm-toc-entry("សេចក្តីសង្ខេបប្រតិបត្តិ", "vii–viii", label-id: "fm-exec")
      #v(2mm)
      #contents-rule()
      #v(3mm)
      #toc-chapter-entry(
        "០១",
        "ទិដ្ឋភាពទូទៅ និងក្របខ័ណ្ឌយុទ្ធសាស្ត្រគម្រោង",
        label-id: "ch-01",
        fallback-folio: "០១",
        items: (
          ("១.១ បរិបទភូមិសាស្ត្រ និងសេដ្ឋកិច្ចខេត្តកំពង់ធំ", "០៣"),
          ("១.២ គុណតម្លៃ និងសារៈសំខាន់យុទ្ធសាស្ត្រទាំង ៥ នៃនវានុវត្តន៍", "០៥"),
          ("១.៣ គម្រោង InnoLab Kampong Thom និងយុទ្ធសាស្ត្របញ្ចកោណ", "០៨"),
          ("១.៤ បញ្ហាប្រឈមជាប្រព័ន្ធក្នុងមូលដ្ឋាន", "១៣"),
          ("១.៥ គោលបំណង និងនវានុវត្តន៍លើ ៤ វិមាត្រស្នូល", "១៦"),
          ("១.៦ តួនាទីរបស់ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP)", "១៩"),
          ("១.៧ ដំណាក់កាលស្នូលទាំង ៧ នៃការអនុវត្តគម្រោង", "២១"),
        ),
      )

      #v(3.8mm)
      #toc-chapter-entry(
        "០២",
        "យុទ្ធសាស្ត្រ និងដំណាក់កាលនៃគម្រោង",
        label-id: "ch-02",
        fallback-folio: "២៥",
        items: (
          ("២.១ ដំណាក់កាលទី ១៖ ការជ្រើសរើសសហគ្រាសធុនតូច និងមធ្យម", "៣៣"),
          ("២.២ ដំណាក់កាលទី ២៖ សកម្មភាពចុះផ្សព្វផ្សាយផ្ទាល់", "៣៧"),
          ("២.៣ ដំណាក់កាលទី ៣៖ វគ្គបណ្តុះបណ្តាលសមត្ថភាពស្នូល", "៣៨"),
          ("២.៤ ដំណាក់កាលទី ៤៖ ដំណើរទស្សនកិច្ច InnoTour", "៤៣"),
          ("២.៥ ដំណាក់កាលទី ៥៖ សកម្មភាពផលិតវីដេអូឯកសារ", "៤៥"),
          ("២.៦ ដំណាក់កាលទី ៦៖ វគ្គពិសោធន៍នវានុវត្តន៍ និងការប្រឹក្សា", "៤៧"),
          ("២.៧ ដំណាក់កាលទី ៧៖ ថ្ងៃប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ និងប្រគល់រង្វាន់", "៤៩"),
        ),
      )
    ]
  ]

  #place(top + left, dx: 22mm, dy: 274mm)[
    #line(length: 188mm, stroke: 0.55pt + c-sand-dark.transparentize(35%))
  ]
  #place(top + left, dx: 22mm, dy: 280mm)[
    #box(width: 160mm)[
      #fm-footer("left", "មាតិកា · ជំពូក ០១–០២", "iii")
    ]
  ]
]

#page(
  paper: "a4",
  margin: (top: 0mm, bottom: 0mm, left: 0mm, right: 0mm),
  fill: c-sky,
  background: [
    #photo("/assets/frontmatter/contents-clean-2.jpg")
    #place(top + left)[
      #rect(width: 210mm, height: 175mm, stroke: none, fill: gradient.linear(
        angle: 90deg,
        (c-sky, 0%),
        (c-sky.transparentize(10%), 72%),
        (c-sky.transparentize(100%), 100%),
      ))
    ]
    #place(bottom + left)[
      #rect(width: 210mm, height: 26mm, stroke: none, fill: gradient.linear(
        angle: 90deg,
        (c-teal-dark.transparentize(100%), 0%),
        (c-teal-dark.transparentize(30%), 100%),
      ))
    ]
  ],
  header: none,
  footer: none,
)[
  #place(top + left, dx: 28mm, dy: 25mm)[
    #box(width: 160mm)[
      #grid(
        columns: (1fr, auto),
        align: horizon,
        text(size: 10.5pt, weight: 600, fill: c-teal)[ករណីសិក្សា និងការវាយតម្លៃ],
        text(size: 10.5pt, weight: 600, fill: c-teal)[ទំព័រ],
      )
      #v(2.8mm)
      #contents-rule()
      #v(4mm)

      #toc-chapter-entry(
        "០៣",
        "កម្រងករណីសិក្សាសហគ្រាសឆ្នើមទាំង ២០",
        label-id: "ch-03",
        fallback-folio: "៥៣",
        items: (),
      )

      #v(7mm)
      #toc-chapter-entry(
        "០៤",
        "ការរកឃើញសំខាន់ៗ និងការវាយតម្លៃផលប៉ះពាល់",
        label-id: "ch-04",
        fallback-folio: "៧៥",
        items: (
          ("៤.១ ទិដ្ឋភាពប្រជាសាស្ត្រ និងការបែងចែកវិស័យសេដ្ឋកិច្ច", "៧៧"),
          ("៤.២ គំរូអាជីវកម្ម ការពង្រីកបណ្តាញ និងទំហំទីផ្សារ", "៧៩"),
          ("៤.៣ ការផ្សព្វផ្សាយ ធនធានមនុស្ស និងការគ្រប់គ្រង", "៨២"),
          ("៤.៤ នវានុវត្តន៍ភាព និងសមត្ថភាពប្រកួតប្រជែង", "៨៥"),
          ("៤.៥ បញ្ហាប្រឈម និងតម្រូវការគាំទ្រសម្រាប់អនាគត", "៨៧"),
          ("៤.៦ ការសំយោគលទ្ធផល និងសេចក្តីសន្និដ្ឋាន", "៨៩"),
        ),
      )

      #v(7mm)
      #toc-chapter-entry(
        "០៥",
        "ផែនការ និងទិសដៅយុទ្ធសាស្ត្រ ២០២៦–២០២៨",
        label-id: "ch-05",
        fallback-folio: "៩១",
        items: (),
      )

      #context if query(<appendix-start>).len() > 0 [
      #v(6mm)
      #toc-chapter-entry(
        none,
        "សូចនាករគន្លឹះ និងកំណត់ត្រារដ្ឋបាល",
        label-id: "appendix-start",
        fallback-folio: "៩៦",
        items: (),
      )
      ]
    ]
  ]

  #place(top + left, dx: 0mm, dy: 274mm)[
    #line(length: 188mm, stroke: 0.55pt + c-sand-dark.transparentize(35%))
  ]
  #place(top + left, dx: 28mm, dy: 280mm)[
    #box(width: 160mm)[
      #fm-footer("right", "មាតិកា · ជំពូក ០៣–០៥", "iv")
    ]
  ]
]
