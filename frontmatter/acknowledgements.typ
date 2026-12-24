#import "frontmatter-design.typ": caption, margin-left, margin-right, paired-rule

#set text(font: "Kantumruy Pro", weight: 400, lang: "km")
#set par(leading: 10.5pt, spacing: 11pt, justify: false)

#let ink = rgb("#0A2B35")
#let teal = rgb("#114554")
#let sand = rgb("#D8B86C")
#let copy = rgb("#F4F5F2")
#let muted = rgb("#D1E0E2")

#let narrative(body) = par(
  justify: true,
  linebreaks: "simple",
  leading: 10.5pt,
  text(size: 12pt, fill: rgb("#2B2D2F"), body),
)
#let section-title(body, size: 20pt) = {
  set par(leading: 11pt)
  text(size: size, weight: 650, fill: teal, body)
}
#let kh-em(body) = text(weight: 500, body)

#let folio(side, number, label-text) = {
  let number-text = text(size: 9.5pt, fill: if side == "left" { sand } else { teal }, number)
  let label-text = text(size: 9pt, fill: if side == "left" { muted } else { rgb("#5A5E63") }, label-text)
  if side == "left" {
    grid(columns: (auto, 1fr), number-text, align(right, label-text))
  } else {
    grid(columns: (1fr, auto), label-text, number-text)
  }
}

#metadata("acknowledgements") <fm-ack>

#page(
  paper: "a4",
  margin: margin-left,
  fill: ink,
  background: [
    #place(top + left)[
      #block(width: 210mm, height: 297mm, clip: true, spacing: 0pt)[
        #place(top + left, dx: -42mm, dy: 0mm)[
          #image("/assets/photos/replace.jpg", width: 445.5mm, height: 297mm, fit: "cover")
        ]
      ]
    ]
    #place(bottom + left)[
      #rect(width: 210mm, height: 112mm, stroke: none, fill: gradient.linear(
        angle: 90deg,
        (ink.transparentize(100%), 0%),
        (ink.transparentize(18%), 45%),
        (ink, 100%),
      ))
    ]
  ],
  foreground: paired-rule(dark: true),
  header: none,
  footer: folio("left", "v", [សេចក្តីថ្លែងអំណរគុណ និងសារស្ថាប័ន]),
)[
  #place(top + left, dy: 210mm)[
    #text(size: 24pt, weight: 650, fill: white)[ឯកឧត្តម វង្សី វិស្សុត]
    #v(2mm)
    #set par(leading: 6.5pt)
    #text(size: 11pt, fill: copy)[ឧបនាយករដ្ឋមន្ត្រីប្រចាំការ\ រដ្ឋមន្ត្រីទទួលបន្ទុកទីស្តីការគណៈរដ្ឋមន្ត្រី]
  ]
]

#page(
  paper: "a4",
  margin: margin-right,
  fill: rgb("#FBFBFA"),
  foreground: paired-rule(right: true),
  header: none,
  footer: folio("right", "vi", [សេចក្តីថ្លែងអំណរគុណ · ស្ថាប័នដៃគូ និងសហគ្រិន]),
)[
  #section-title(size: 27pt)[សេចក្តីថ្លែងអំណរគុណ]
  #v(2.8mm)
  #narrative[តាងនាមក្រុមការងារ ឧទ្យាននវានុវត្តន៍សង្គមអង្គរ មានមោទនភាពដែលបានកំពុងអនុវត្តនូវ គម្រោងមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ (InnoLab Kampong Thom) សូមសម្តែងនូវការដឹងគុណយ៉ាងជ្រាលជ្រៅបំផុតចំពោះ #kh-em[ឯកឧត្តម វង្សី វិស្សុត] ឧបនាយករដ្ឋមន្ត្រីប្រចាំការ រដ្ឋមន្ត្រីទទួលបន្ទុកទីស្តីការគណៈរដ្ឋមន្ត្រី ដែលបានផ្តល់ការគាំទ្រ ណែនាំតម្រង់ទិស និងលើកទឹកចិត្តជាប្រចាំដល់ការកសាងប្រព័ន្ធអេកូឡូស៊ីនវានុវត្តន៍នៅថ្នាក់មូលដ្ឋាន។]

  #v(3.8mm)
  #narrative[ការចង្អុលបង្ហាញដ៏ខ្ពង់ខ្ពស់របស់ឯកឧត្តម បានក្លាយជាត្រីវិស័យដ៏មានតម្លៃក្នុងការជំរុញសក្តានុពលសេដ្ឋកិច្ចមូលដ្ឋាន តាមរយៈការតភ្ជាប់សហគ្រាសធុនតូច និងមធ្យម ទៅកាន់បច្ចេកវិទ្យា និងនវានុវត្តន៍ថ្មីៗ។]

  #v(7mm)
  #section-title[ការដឹងគុណចំពោះថ្នាក់ដឹកនាំ ដៃគូអនុវត្ត និងម្ចាស់សហគ្រាស]
  #v(2.8mm)
  #narrative[យើងខ្ញុំសូមថ្លែងអំណរគុណយ៉ាងស្មោះស្ម័គ្រចំពោះថ្នាក់ដឹកនាំ #kh-em[ឯកឧត្តមបណ្ឌិតសភាចារ្យ ផាន់ ផល្លា] រដ្ឋលេខាធិការក្រសួងសេដ្ឋកិច្ច និងហិរញ្ញវត្ថុ ដែលបានផ្តួចផ្តើមគំនិតនេះឡើងមកសម្រាប់ការអនុវត្តជាយុទ្ធសាស្ត្រក្នុងខេត្តកំពង់ធំ ហើយបន្តរួមជាមួយ #kh-em[មូលនិធិអភិវឌ្ឍន៍ជំនាញ (SDF)], #kh-em[សហគ្រិនខ្មែរ (KE)] និងជាពិសេស #kh-em[រដ្ឋបាលខេត្តកំពង់ធំ] ក្រោមការដឹកនាំរបស់ #kh-em[ឯកឧត្តម នួន ផារ័ត្ន], មន្ទីរ-អង្គភាពជំនាញពាក់ព័ន្ធជុំវិញខេត្ត, វិទ្យាស្ថានពហុបច្ចេកទេសខេត្តកំពង់ធំ, គ្រូបណ្តុះបណ្តាល, អ្នកប្រឹក្សាយោបល់ជំនាញ និងជាពិសេស #kh-em[ម្ចាស់សហគ្រាសធុនតូច និងមធ្យមទាំង ២០ រូប] ដែលបានប្តេជ្ញាចិត្ត ចូលរួម និងផ្លាស់ប្តូរផ្នត់គំនិតដើម្បីអភិវឌ្ឍសេដ្ឋកិច្ចខេត្តកំពង់ធំឱ្យកាន់តែរឹងមាំ និងមានចីរភាព។]

  #v(6mm)
  #image("/assets/frontmatter/cohort-panel.jpg", width: 100%)
  #v(3.2mm)
  #caption[ម្ចាស់សហគ្រាសធុនតូច និងមធ្យមទាំង ២០ រូប និងក្រុមការងារ មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ រដូវកាលទី១។]
]
