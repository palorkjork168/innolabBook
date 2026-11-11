#metadata((
  "មាតិកា (TABLE OF CONTENTS)",
  "សេចក្តីសង្ខេបប្រតិបត្តិ (Executive Summary)",
  "សេចក្តីសង្ខេបប្រតិបត្តិ (EXECUTIVE SUMMARY)",
)) <docx-verbatim-toc>
#import "../styles.typ": *
#import "../components/catalogue.typ": *

// ==============================================================================
// TABLE OF CONTENTS · 2-PAGE SPREAD (មាតិកា ២ ទំព័រ ជាភាសាខ្មែរ ១០០%)
// MATCHING THE CANONICAL SOURCE DOCUMENT 100%
// ==============================================================================

#let bg-color = c-teal
#let text-primary = c-white
#let text-accent = c-sand
#let text-muted = c-white.transparentize(35%)
#let line-color = c-white.transparentize(80%)
#let line-accent = c-sand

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

// Helper for Chapter Header Row
#let toc-chapter-header(badge, title, fallback-page: "", label-id: none) = {
  let page-val = context {
    if label-id != none {
      let targets = query(label(label-id))
      if targets.len() > 0 {
        let p = counter(page).at(targets.first().location()).first()
        format-kh-page(p)
      } else {
        fallback-page
      }
    } else {
      fallback-page
    }
  }

  let row = block(
    width: 100%,
    inset: (top: 1.8mm, bottom: 1.2mm),
    stroke: (bottom: 0.8pt + line-accent),
  )[
    #grid(
      columns: (if badge != none { auto } else { 0pt }, 1fr, auto),
      gutter: if badge != none { 2.5mm } else { 0mm },
      align: horizon,
      if badge != none [
        #rect(fill: c-sand, radius: 2.5pt, inset: (x: 2.5mm, y: 1.1mm))[
          #text(font: font-khmer-display, size: 9pt, weight: "bold", fill: c-teal)[#badge]
        ]
      ] else [ #none ],
      [
        #text(font: font-khmer-display, size: 8.5pt, weight: "bold", fill: text-accent)[#title]
      ],
      [
        #text(font: font-khmer-display, size: 9pt, weight: "bold", fill: text-accent)[#page-val]
      ]
    )
  ]

  context {
    if label-id != none {
      let targets = query(label(label-id))
      if targets.len() > 0 {
        link(targets.first().location())[#row]
      } else {
        row
      }
    } else {
      row
    }
  }
}

// Helper for Subsection Row
#let toc-sub-item(title, fallback-page: "", label-id: none, is-frontmatter: false) = {
  let page-val = context {
    if is-frontmatter {
      fallback-page
    } else if label-id != none {
      let targets = query(label(label-id))
      if targets.len() > 0 {
        let p = counter(page).at(targets.first().location()).first()
        format-khmer-page(p)
      } else {
        fallback-page
      }
    } else {
      fallback-page
    }
  }

  let row = block(
    width: 100%,
    inset: (y: 0.85mm),
    stroke: (bottom: 0.25pt + line-color),
  )[
    #grid(
      columns: (1fr, auto),
      gutter: 2.5mm,
      align: horizon,
      [
        #text(font: font-khmer-display, size: 7.5pt, fill: text-primary)[#title]
      ],
      [
        #text(font: font-khmer-display, size: 8pt, weight: "bold", fill: text-accent.lighten(15%))[#page-val]
      ]
    )
  ]

  context {
    if label-id != none {
      let targets = query(label(label-id))
      if targets.len() > 0 {
        link(targets.first().location())[#row]
      } else {
        row
      }
    } else {
      row
    }
  }
}

// ==============================================================================
// PAGE 1: LEFT PAGE OF SPREAD (FRONT MATTER, CHAPTER 1, CHAPTER 2)
// ==============================================================================
#set page(
  paper: "a4",
  margin: (top: 18mm, bottom: 16mm, left: 20mm, right: 18mm),
  fill: bg-color,
  header: none,
  footer: none,
)

// Header Meta
#metadata("មាតិកា ")
#metadata("សេចក្តីសង្ខេបប្រតិបត្តិ")
#grid(
  columns: (1fr, auto),
  text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: text-accent)[ទំព័រ ii · រចនាសម្ព័ន្ធមាតិកា],
  text(font: font-khmer-display, size: 7.5pt, fill: text-muted)[មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ],
)

#v(3mm)

// Title Block
#grid(
  columns: (auto, 1fr),
  gutter: 4mm,
  align: bottom,
  [
    #text(font: font-khmer-display, size: 28pt, weight: "bold", fill: text-accent)[មាតិកា]
  ],
  [
    #text(font: font-khmer-display, size: 9pt, fill: text-muted)[]
  ]
)

#v(1mm)
#line(length: 100%, stroke: 1.2pt + line-accent)
#v(1.5mm)

// FRONT MATTER
#toc-sub-item("សេចក្តីថ្លែងអំណរគុណ និងសារស្ថាប័ន", fallback-page: "iv", label-id: "fm-ack", is-frontmatter: true)
#toc-sub-item("សេចក្តីសង្ខេបប្រតិបត្តិ", fallback-page: "v", label-id: "fm-exec", is-frontmatter: true)

#v(1mm)

// CHAPTER 1
#toc-chapter-header("ជំពូក ០១", "ទិដ្ឋភាពទូទៅ និងក្របខ័ណ្ឌយុទ្ធសាស្ត្រគម្រោង", fallback-page: "០១", label-id: "ch-01")
#toc-sub-item("១.១ បរិបទភូមិសាស្ត្រ និងសេដ្ឋកិច្ចខេត្តកំពង់ធំ", fallback-page: "០១")
#toc-sub-item("១.២ គុណតម្លៃ និងសារៈសំខាន់យុទ្ធសាស្ត្រទាំង ៥ នៃនវានុវត្តន៍", fallback-page: "០២")
#toc-sub-item("១.៣ គម្រោង InnoLab Kampong Thom និងការផ្សារភ្ជាប់យុទ្ធសាស្ត្របញ្ចកោណ", fallback-page: "០៣")
#toc-sub-item("១.៤ បញ្ហាប្រឈមជាប្រព័ន្ធក្នុងមូលដ្ឋាន", fallback-page: "០៤")
#toc-sub-item("១.៥ គោលបំណង និងនវានុវត្តន៍លើ ៤ វិមាត្រស្នូល", fallback-page: "០៥")
#toc-sub-item("១.៦ តួនាទីរបស់ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ (ASIP)", fallback-page: "០៦")
#toc-sub-item("១.៧ ដំណាក់កាលស្នូលទាំង ៧ នៃការអនុវត្តគម្រោង", fallback-page: "០៧")

#v(1mm)

// CHAPTER 2
#toc-chapter-header("ជំពូក ០២", "យុទ្ធសាស្ត្រ និងដំណាក់កាលនៃគម្រោង", fallback-page: "១០", label-id: "ch-02")
#toc-sub-item("២.១ ដំណាក់កាលទី ១៖ ដំណើរការជ្រើសរើសសហគ្រាសធុនតូច និងមធ្យម (SMEs)", fallback-page: "១៦")
#toc-sub-item("២.២ ដំណាក់កាលទី ២៖ សកម្មភាពចុះផ្សព្វផ្សាយផ្ទាល់", fallback-page: "១៧")
#toc-sub-item("២.៣ ដំណាក់កាលទី ៣៖ វគ្គបណ្តុះបណ្តាលសមត្ថភាពស្នូល", fallback-page: "១៨")
#toc-sub-item("២.៤ ដំណាក់កាលទី ៤៖ ដំណើរទស្សនកិច្ច InnoTour", fallback-page: "២២")
#toc-sub-item("២.៥ ដំណាក់កាលទី ៥៖ សកម្មភាពផលិតវីដេអូឯកសារ", fallback-page: "២៤")
#toc-sub-item("២.៦ ដំណាក់កាលទី ៦៖ វគ្គពិសោធន៍នវានុវត្តន៍ ការផ្តល់ការប្រឹក្សា និងការណែនាំ", fallback-page: "២៦")
#toc-sub-item("២.៧ ដំណាក់កាលទី ៧៖ ថ្ងៃប្រកួតប្រជែងផ្តាច់ព្រ័ត្រ និងពិធីប្រគល់រង្វាន់", fallback-page: "៣៦")
#v(3mm)
#grid(
  columns: (1fr, auto),
  align: horizon,
  text(font: font-khmer-display, size: 7pt, fill: text-muted)[មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · របាយការណ៍សមិទ្ធផល],
  text(font: font-khmer-display, size: 7.5pt, fill: text-muted)[ii],
)

#pagebreak()

// ==============================================================================
// PAGE 2: RIGHT PAGE OF SPREAD (CHAPTER 3, CHAPTER 4, CHAPTER 5, APPENDIX)
// ==============================================================================
#set page(
  margin: (top: 18mm, bottom: 16mm, left: 18mm, right: 20mm),
)

// Header Meta
#metadata("មាតិកា ")
#metadata("សេចក្តីសង្ខេបប្រតិបត្តិ")
#grid(
  columns: (1fr, auto),
  text(font: font-khmer-display, size: 7.5pt, weight: "bold", fill: text-accent)[ទំព័រ iii · បញ្ជីមាតិកាលម្អិត],
  text(font: font-khmer-display, size: 7.5pt, fill: text-muted)[រដូវកាលទី១ · ២០២៥–២០២៦],
)

#v(3mm)

// CHAPTER 3
#toc-chapter-header("ជំពូក ០៣", "កម្រងករណីសិក្សាសហគ្រាសឆ្នើមទាំង ២០", fallback-page: "២៦", label-id: "ch-03")
#toc-sub-item("ផ្នែកទី ១៖ កសិកម្មទំនើប និងធាតុចូលកសិកម្ម", fallback-page: "៣៦")
#toc-sub-item("ផ្នែកទី ២៖ ការកែច្នៃចំណីអាហារ និងភេសជ្ជៈ", fallback-page: "៣៨")
#toc-sub-item("ផ្នែកទី ៣៖ ទេសចរណ៍ និងបដិសណ្ឋារកិច្ចសហគមន៍", fallback-page: "៤៥")
#toc-sub-item("ផ្នែកទី ៤៖ សិប្បកម្មកែច្នៃ និងសេដ្ឋកិច្ចចក្រា", fallback-page: "៤៥")

#v(1.5mm)

// CHAPTER 4
#toc-chapter-header("ជំពូក ០៤", "ការរកឃើញសំខាន់ៗ និងការវាយតម្លៃផលប៉ះពាល់", fallback-page: "៤៨", label-id: "ch-04")
#toc-sub-item("៤.១ ការវិភាគលក្ខណៈទូទៅនៃសហគ្រាស", fallback-page: "៤៩")
#toc-sub-item("៤.២ បរិវត្តកម្មគំរូអាជីវកម្ម និងដៃគូយុទ្ធសាស្ត្រ", fallback-page: "៥០")
#toc-sub-item("៤.៣ ការអភិវឌ្ឍសមត្ថភាពគ្រប់គ្រង និងធនធានមនុស្ស", fallback-page: "៥៣")
#toc-sub-item("៤.៤ ការស្ទង់មតិលើកម្រិតនវានុវត្តន៍ និងសមត្ថភាពប្រកួតប្រជែង", fallback-page: "៥៥")
#toc-sub-item("៤.៥ បញ្ហាប្រឈម និងតម្រូវការគាំទ្រជាបន្ត", fallback-page: "៥៨")
#toc-sub-item("៤.៦ ការសំយោគលទ្ធផល និងសេចក្តីសន្និដ្ឋាន", fallback-page: "៦០")

#v(1.5mm)

// CHAPTER 5
#toc-chapter-header("ជំពូក ០៥", "ផែនការ និងយុទ្ធសាស្ត្របន្ទាប់ (Strategy 2026–2028)", fallback-page: "៦៤", label-id: "ch-05")
#toc-sub-item("៥.១ ចក្ខុវិស័យឆ្ពោះទៅឆ្នាំ២០២៨", fallback-page: "៦៥")
#toc-sub-item("៥.២ សភាពការណ៍ និងវឌ្ឍនភាពនៃការរៀបចំរដូវកាលទី ២", fallback-page: "៦៥")
#toc-sub-item("៥.៣ សកម្មភាពផ្សព្វផ្សាយ និងការពង្រីកកិច្ចសហការបន្ត", fallback-page: "៦៥")
#toc-sub-item("៥.៤ សក្តានុពល និងយុទ្ធសាស្ត្រនៃការការពង្រីកវិសាលភាពទៅកាន់ ២៥ រាជធានី-ខេត្ត", fallback-page: "៦៦")

#v(1.5mm)

// APPENDIX
#toc-chapter-header("ឧបសម្ព័ន្ធ", "ឧបសម្ព័ន្ធ៖ សូចនាករគន្លឹះ និងកំណត់ត្រារដ្ឋបាល", fallback-page: "៧០", label-id: "appendix-start")
#toc-sub-item("KPI 1: ចំនួនសហគ្រាសធុនតូច និងមធ្យមដែលទទួលបានការជ្រើសរើសនិងបណ្តុះបណ្តាល", fallback-page: "៧០")
#toc-sub-item("KPI 2-5: សូចនាករបណ្តុះបណ្តាល ផលិតផលគំរូ និង Pitch Day", fallback-page: "៧០")
#toc-sub-item("កំណត់ត្រារដ្ឋបាល និងស្ថាប័នដៃគូគាំទ្រ (ASIP, SDF, KE, រដ្ឋបាលខេត្ត)", fallback-page: "៧១")

#v(3mm)
#grid(
  columns: (1fr, auto),
  align: horizon,
  text(font: font-khmer-display, size: 7pt, fill: text-muted)[របាយការណ៍សមិទ្ធផលផ្លូវការ · រដូវកាលទី១],
  text(font: font-khmer-display, size: 7.5pt, fill: text-muted)[iii],
)
