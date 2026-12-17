// Approved Chapter 1 review integrated on 2026-12-15.
// Source approval: scratch/ch1-page-09-visual-pairs-review/page-09.typ
#set page(header:none,footer:none)
#let teal=rgb("#114554")
#let muted=rgb("#5A5E63")
#set text(font:"Kantumruy Pro",lang:"km",size:12pt,weight:400,fill:rgb("#2B2D2F"))
#set par(leading:10pt,spacing:0pt,justify:false,linebreaks:"simple")
#let at(x,y,w,body)=place(top+left,dx:x,dy:y)[#block(width:w,spacing:0pt)[#body]]
#let sub(num,body)=grid(columns:(auto,1fr),gutter:2.5mm,align:top,
 text(size:13.5pt,weight:600,fill:teal)[#num],
 [#set par(leading:7.2pt)
  #text(size:13.5pt,weight:600,fill:teal)[#body]],
)
#let copy(body)=[
 #set par(leading:10pt,justify:true,linebreaks:"simple")
 #text(size:12pt)[#body]
]
#let photo(path,w,h)=block(width:w,height:h,clip:true)[#place(top+left)[#image(path,width:w,height:w*2/3,fit:"cover")]]
#page(paper:"a4",margin:0mm,fill:white,background:image("/assets/chapter1/approved/page-09/composition.svg",width:210mm,height:297mm))[
#at(28mm,25mm,124mm)[#set par(leading:11pt)
#text(size:19pt,weight:650,fill:teal)[ការបម្រើដល់សសរស្តម្ភទាំង ៥ #box[នៃយុទ្ធសាស្ត្របញ្ចកោណ]]]
#at(28mm,50mm,160mm)[#text(size:10.5pt,fill:muted)[ស្នូលផ្សារភ្ជាប់យុទ្ធសាស្ត្របញ្ចកោណ]]
#at(112mm,64mm,76mm)[#photo("/assets/training/training1/kimhak_98.jpg",76mm,35mm)]
#at(28mm,66mm,76mm)[#sub("០១",[ការអភិវឌ្ឍធនធានមនុស្ស]) #v(2.8mm) #copy[បំពាក់បំប៉នជំនាញ​សតវត្សរ៍ទី២១ ដល់​ម្ចាស់អាជីវកម្ម និងបុគ្គលិក​មូលដ្ឋាន ដើម្បីបង្កើន​ផលិតភាព និង#box[ភាពច្នៃប្រឌិត។]]]
#at(28mm,105mm,76mm)[#photo("/assets/photos/13.jpg",76mm,35mm)]
#at(112mm,107mm,76mm)[#sub("០២",[ពិពិធកម្មសេដ្ឋកិច្ច #box[និងភាពប្រកួតប្រជែង]]) #v(2.8mm) #copy[លើកកម្ពស់ផលិតផលក្នុងស្រុកឱ្យប្រកួតប្រជែងជាមួយទំនិញ#box[នាំចូល។]]]
#at(112mm,146mm,76mm)[#photo("/assets/photos/14.jpg",76mm,35mm)]
#at(28mm,151mm,76mm)[#sub("០៣",[វិស័យឯកជន និងការងារ]) #v(2.8mm) #copy[ពង្រឹងភាពរឹងមាំរបស់សហគ្រាសធុនតូច និងមធ្យម ដើម្បីបង្កើតការងារប្រកបដោយគុណភាព។]]
#at(28mm,187mm,76mm)[#photo("/assets/photos/08.jpg",76mm,35mm)]
#at(112mm,192mm,76mm)[#sub("០៤",[ការអភិវឌ្ឍប្រកបដោយចីរភាព]) #v(2.8mm) #copy[លើកទឹកចិត្តដល់ការប្រើប្រាស់បច្ចេកវិទ្យាបៃតង និងការការពារ#box[បរិស្ថាន។]]]
#at(112mm,228mm,76mm)[#photo("/assets/training/training4/DSCF0230.jpg",76mm,35mm)]
#at(28mm,234mm,76mm)[#sub("០៥",[សេដ្ឋកិច្ច និងសង្គមឌីជីថល]) #v(2.8mm) #copy[ជំរុញការប្រើប្រាស់ឧបករណ៍ឌីជីថលក្នុងការគ្រប់គ្រង និង#box[ទីផ្សារ។]]]
#at(28mm,279mm,160mm)[#grid(columns:(1fr,auto),text(size:9pt,fill:muted)[ជំពូក ០១ · ១.៣],text(size:9.5pt,fill:teal)[០៩])]
]
