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
 #set par(leading:10pt,justify:false,linebreaks:"simple")
 #text(size:12pt)[#body]
]
// 3:2 sources in 76 x 47 mm plates keep about 93% of every frame. fy sets the vertical focus (0 = top, 1 = bottom).
#let plate-w = 76mm
#let plate-h = 47mm
#let photo(path,fy:0.5)=block(width:plate-w,height:plate-h,clip:true)[
 #place(top+left,dy:(plate-h - plate-w*2/3)*fy)[#image(path,width:plate-w,height:plate-w*2/3,fit:"cover")]]
#let teal-line = 0.28mm + teal
#let gold=rgb("#B39246")
// Photographs and copy alternate around the spine; each node marks the centre of its plate.
#let pillar(i,num,title,body,img,fy:0.5)={
 let cy=83.5mm+40mm*i
 let photo-right=calc.even(i)
 at(if photo-right {106mm} else {22mm},cy - plate-h/2,plate-w)[#photo(img,fy:fy)]
 place(top+left,dx:if photo-right {102mm} else {98mm},dy:cy)[#line(length:4mm,stroke:teal-line)]
 place(top+left,dx:101mm,dy:cy - 1mm)[#rect(width:2mm,height:2mm,fill:gold,stroke:none)]
 place(top+left,dx:if photo-right {22mm} else {106mm},dy:cy - 14mm)[
  #block(width:plate-w,height:28mm)[#align(horizon)[#sub(num,title) #v(4mm) #copy(body)]]]
}
#page(paper:"a4",margin:0mm,fill:rgb("#FBFBFA"))[
#place(top+left,dx:172mm,dy:24mm)[#line(length:10mm,stroke:0.6mm+gold)]
#place(top+left,dx:182mm,dy:23.7mm)[#line(length:10.3mm,angle:90deg,stroke:0.6mm+gold)]
#place(top+left,dx:22mm,dy:55mm)[#line(length:160mm,stroke:0.25mm+gold)]
#place(top+left,dx:102mm,dy:60mm)[#line(length:207mm,angle:90deg,stroke:teal-line)]
#place(top+left,dx:22mm,dy:274mm)[#line(length:188mm,stroke:0.55pt+gold.transparentize(40%))]
#at(22mm,15mm,160mm)[#grid(columns:(1fr,auto),text(size:9pt,fill:muted)[មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១],text(size:9pt,fill:muted)[យុទ្ធសាស្ត្របញ្ចកោណ])]
#at(22mm,25mm,124mm)[#set par(leading:11pt)
#text(size:19pt,weight:650,fill:teal)[ការបម្រើដល់សសរស្តម្ភទាំង ៥ #box[នៃយុទ្ធសាស្ត្របញ្ចកោណ]]]
#at(22mm,48mm,160mm)[#text(size:10.5pt,fill:muted)[ស្នូលផ្សារភ្ជាប់យុទ្ធសាស្ត្របញ្ចកោណ]]
#pillar(0,"០១",[ការអភិវឌ្ឍធនធានមនុស្ស],[បំពាក់បំប៉នជំនាញ​សតវត្សរ៍ទី២១ ដល់​ម្ចាស់អាជីវកម្ម និងបុគ្គលិក​មូលដ្ឋាន ដើម្បីបង្កើន​ផលិតភាព និង#box[ភាពច្នៃប្រឌិត។]],"/assets/chapter1/ការបម្រើដល់សសរស្តម្ភទាំង ៥ pic 1.jpg",fy:0.6)
#pillar(1,"០២",[ពិពិធកម្មសេដ្ឋកិច្ច និងភាពប្រកួតប្រជែង],[លើកកម្ពស់ផលិតផលក្នុងស្រុកឱ្យប្រកួតប្រជែងជាមួយទំនិញ#box[នាំចូល។]],"/assets/chapter1/ការបម្រើដល់សសរស្តម្ភទាំង ៥ pic 2.jpg",fy:0.3)
#pillar(2,"០៣",[វិស័យឯកជន និងការងារ],[ពង្រឹងភាពរឹងមាំរបស់សហគ្រាសធុនតូច និងមធ្យម ដើម្បីបង្កើតការងារប្រកបដោយគុណភាព។],"/assets/chapter1/ការបម្រើដល់សសរស្តម្ភទាំង ៥ pic 3.jpg",fy:0.2)
#pillar(3,"០៤",[ការអភិវឌ្ឍប្រកបដោយចីរភាព],[លើកទឹកចិត្តដល់ការប្រើប្រាស់បច្ចេកវិទ្យាបៃតង និងការការពារ#box[បរិស្ថាន។]],"/assets/chapters/ch02/ph21_greenhouse.jpg",fy:0.5)
#pillar(4,"០៥",[សេដ្ឋកិច្ច និងសង្គមឌីជីថល],[ជំរុញការប្រើប្រាស់ឧបករណ៍ឌីជីថលក្នុងការគ្រប់គ្រង និង#box[ទីផ្សារ។]],"/assets/training/training4/DSCF0230.jpg",fy:0.4)
#at(22mm,279.5mm,160mm)[#grid(columns:(auto,1fr),text(size:9.5pt,fill:teal)[០៩],align(right)[#text(size:9pt,fill:muted)[ជំពូក ០១ · ១.៣]])]
]
