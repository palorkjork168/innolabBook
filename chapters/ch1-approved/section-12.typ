// Approved Chapter 1 review integrated on 2026-12-15.
// Source approval: scratch/ch1-section-12-ordered-review/section-12.typ
#set page(header:none,footer:none)
#let teal = rgb("#114554")
#let gold = rgb("#B39246")
#let paper = rgb("#F7F7F3")
#let muted = rgb("#5A5E63")
#set text(font: "Kantumruy Pro", size: 12pt, weight: 400, lang: "km", fill: rgb("#2B2D2F"))
#set par(leading: 10pt, spacing: 0pt, linebreaks: "simple", justify: false)
#let kh-em(body) = text(weight: 500, body)
#let copy(body) = [
 #set par(justify: true, linebreaks: "simple", leading: 10pt)
 #text(size: 12pt)[#body]
]
#let cap(body) = [
 #set par(justify: false, leading: 6.5pt)
 #text(size: 9.5pt, fill: muted)[#body]
]
#let sub(num, body) = grid(columns: (auto, 1fr), gutter: 2.5mm, align: top,
 text(size: 13.5pt, weight: 600, fill: teal)[#num],
 [#set par(leading: 7.2pt)
  #text(size: 13.5pt, weight: 600, fill: teal)[#body]],
)
#let at(x,y,w,body) = place(top+left, dx:x, dy:y)[#block(width:w, spacing:0pt)[#body]]
#let sheet(num, route, body) = page(paper:"a4", margin:0mm, fill:paper,
 background: image(route, width:210mm, height:297mm),
 foreground: [
  #at(22mm,274mm,166mm)[#line(length:166mm,stroke:0.4pt+gold.transparentize(45%))]
  #at(22mm,279mm,166mm)[#grid(columns:(1fr,auto),text(size:9pt,fill:muted)[ជំពូក ០១ · ១.២],text(size:9.5pt,fill:teal)[#num])]
 ], body)

#let icon(name, size: 16mm) = image("/assets/chapter1/approved/section-12/icons/"+name+".svg", width:size, height:size)
#sheet("០៥", "/assets/chapter1/approved/section-12/route-1.svg", [
#at(22mm,25mm,166mm)[#grid(columns:(auto,1fr),gutter:3.5mm,align:top,
 text(size:19pt,weight:650,fill:teal)[១.២],
 [#set par(leading:11pt)
  #text(size:19pt,weight:650,fill:teal)[គុណតម្លៃ និងសារៈសំខាន់យុទ្ធសាស្ត្រទាំង ៥ នៃនវានុវត្តន៍]],
)]
#at(22mm,44mm,166mm)[#text(size:13.5pt,weight:600,fill:teal)[យន្តការផ្លាស់ប្តូរសេដ្ឋកិច្ច] #v(2.8mm) #copy[នវានុវត្តន៍មិនមែនគ្រាន់តែជាការធ្វើឱ្យប្រសើរឡើងនូវបច្ចេកទេសប៉ុណ្ណោះទេ ប៉ុន្តែវាគឺជា #kh-em[យន្តការមូលដ្ឋានដែលចាំបាច់] ក្នុងការធ្វើឱ្យសេដ្ឋកិច្ចខេត្តកំពង់ធំផ្លាស់ប្តូរពីការចិញ្ចឹមជីវិត ទៅជាការចូលរួមក្នុងទីផ្សារដែលមានតម្លៃ#box[ខ្ពស់។]]]
#at(22mm,77mm,166mm)[#text(size:13.5pt,weight:600,fill:teal)[ទិសដៅគុណតម្លៃទាំង ៥] #v(2.8mm) #copy[ការផ្លាស់ប្តូរនេះផ្តោតលើសសរស្តម្ភគុណតម្លៃស្នូលចំនួន ៥ ដែលជួយឱ្យសហគ្រាសធុនតូច និងមធ្យមក្នុងមូលដ្ឋានអាចពង្រឹងផលិតភាព លើកកម្ពស់គុណភាពវេចខ្ចប់ កាត់បន្ថយសំណល់ផលិតកម្ម និងឈានទៅប្រកួតប្រជែងលើទីផ្សារ#box[ជាតិ។]]]
#at(22mm,109mm,166mm)[#text(size:14.5pt,weight:600,fill:gold)[ពីផលិតផលឆៅ → ទំនិញកែច្នៃមានម៉ាកយីហោ និងស្តង់ដារជាតិ]]
#at(22mm,128mm,166mm)[#image("/assets/chapter1/approved/section-12/campus-rectangle.svg",width:166mm)]
#at(22mm,256mm,166mm)[#cap[អគារវិទ្យាស្ថានពហុបច្ចេកទេសភូមិភាគតេជោសែនកំពង់ធំ ដែលជាទីតាំងរៀបចំវគ្គបណ្តុះបណ្តាលមន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ។]]
])
#sheet("០៦", "/assets/chapter1/approved/section-12/route-2.svg", [
#at(22mm,25mm,88mm)[#image("/assets/chapter1/approved/section-12/food-rectangle.svg",width:88mm)]
#at(22mm,110mm,88mm)[#cap[ការកែច្នៃ និងវេចខ្ចប់ផលិតផលចំណីអាហារជាមួយស្តង់ដារអនាម័យ។]]
#at(118mm,27mm,16mm)[#icon("trending-up")]
#at(118mm,55mm,70mm)[#sub("០១",[ការបន្ថែមតម្លៃសេដ្ឋកិច្ច]) #v(2.8mm) #copy[តាមរយៈការផ្លាស់ប្តូរពីការនាំចេញផលិតផលឆៅ ទៅជាទំនិញដែលបានកែច្នៃ និងមានម៉ាកយីហោ អាជីវកម្មអាចរក្សាប្រាក់ចំណេញនៅក្នុងមូលដ្ឋាន និងបង្កើតឱកាសការងារដែលមានគុណភាព#box[ខ្ពស់។]]]
#at(22mm,127mm,166mm)[#sub("០២",[និរន្តរភាពទីផ្សារ]) #v(2.8mm) #copy[នវានុវត្តន៍អនុញ្ញាតឱ្យសហគ្រាសធុនតូច និងមធ្យមបំពេញស្តង់ដារអនាម័យ និងការវេចខ្ចប់ ដែលជាការតភ្ជាប់គម្លាតរវាងការផលិតនៅជនបទ និងតម្រូវការទីផ្សារ#box[ទំនើប។]]]
#at(22mm,155mm,148mm)[#image("/assets/chapter1/approved/section-12/market-rectangle.svg",width:148mm)]
#at(174mm,234mm,14mm)[#icon("bar-chart-3", size:14mm)]
#at(22mm,256mm,166mm)[#cap[វេទិកាផលិតផលកែច្នៃប្រកបដោយស្តង់ដារទាំងអនាម័យ និងទីផ្សារ។]]
])
#sheet("០៧", "/assets/chapter1/approved/section-12/route-3.svg", [
#at(22mm,25mm,88mm)[#image("/assets/chapter1/approved/section-12/resource-rectangle.svg",width:88mm)]
#at(118mm,88mm,20mm)[#icon("recycle", size:20mm)]
#at(118mm,53mm,70mm)[#sub("០៣",[ប្រសិទ្ធភាពធនធានចក្រា]) #v(2.8mm) #copy[កែច្នៃសំណល់ឡើងវិញ កាត់បន្ថយការចំណាយប្រតិបត្តិការ និងបង្កើតប្រភពចំណូល#box[ថ្មី។]]]
#at(22mm,128mm,88mm)[#image("/assets/chapter1/approved/section-12/brand-rectangle.svg",width:88mm)]
#at(118mm,128mm,16mm)[#icon("cpu")]
#at(118mm,148mm,70mm)[#sub("០៤",[ភាពធន់ផ្អែកលើទិន្នន័យ]) #v(2.8mm) #copy[ឧបករណ៍ឌីជីថលជួយឱ្យម្ចាស់អាជីវកម្មសម្រេចចិត្តដោយផ្អែកលើទិន្នន័យ និងមតិ#box[ទីផ្សារ។]]]
#at(22mm,256mm,166mm)[#cap[ភាពជាដៃគូរវាងអាជ្ញាធរខេត្ត ស្ថាប័នថ្នាក់ជាតិ និងសហគ្រាសក្នុងមូលដ្ឋាន។]]
#at(22mm,196mm,88mm)[#image("/assets/chapter1/approved/section-12/partnership-rectangle.svg",width:88mm)]
#at(118mm,213mm,12mm)[#icon("shield-check", size:12mm)]
#at(118mm,236mm,70mm)[#sub("០៥",[និរន្តរភាពស្ថាប័នរយៈពេលវែង]) #v(2.8mm) #copy[នវានុវត្តន៍ជាស្ពានទៅនឹងគោលនយោបាយជាតិ និងសហគ្រាសដែលមានរចនាសម្ព័ន្ធ#box[ត្រឹមត្រូវ។]]]
])
