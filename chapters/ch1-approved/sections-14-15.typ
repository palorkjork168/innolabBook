// Approved Chapter 1 review integrated on 2026-12-15.
// Source approval: scratch/ch1-pages-13-16-magazine-review/review.typ
#set page(header:none,footer:none)
#import "base.typ": *
#set text(font:"Kantumruy Pro",weight:400,lang:"km",fill:black)
#set par(justify:false,linebreaks:"optimized",leading:body-leading,spacing:11pt)

#let at(x,y,w,body)=place(top+left,dx:x,dy:y)[#block(width:w,spacing:0pt)[#body]]
#let sub(n,t)=grid(columns:(auto,1fr),gutter:2.5mm,align:top,text(size:13.5pt,weight:600,fill:c-teal)[#n],[#set par(leading:7.2pt,justify:false)
#text(size:13.5pt,weight:600,fill:c-teal)[#t]])
#let mainhead(n,t)=grid(columns:(auto,1fr),gutter:3.5mm,align:top,text(size:19pt,weight:650,fill:c-teal)[#n],[#set par(leading:11pt,justify:false)
#text(size:19pt,weight:650,fill:c-teal)[#t]])
#let copy(b)=[#set par(leading:10pt,justify:true,linebreaks:"simple",spacing:0pt)
#text(size:12pt,weight:400)[#b]]
#let cap(b)=[#set par(leading:6.5pt,justify:false,spacing:0pt)
#text(size:9.5pt,fill:c-muted)[#b]]
#let photo(p,w,h)=block(width:w,height:h,clip:true)[#image(p,width:w,height:h,fit:"cover")]
#let base(f,x,head,body)=page(paper:"a4",margin:0mm,fill:c-paper)[
#set par(leading:10pt,spacing:0pt,justify:false,linebreaks:"simple")
#at(x,15mm,160mm)[#grid(columns:(1fr,auto),text(size:9pt,fill:c-muted)[មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ · ជំពូក ០១],text(size:9pt,fill:c-muted)[#head])]
#spread-rule(right:x==28mm)
#at(x,279.5mm,160mm)[#ch-footer(if x==22mm {"left"} else {"right"},"ជំពូក ០១ · "+head,f)]
#body]
#base("១៣",22mm,"បញ្ហាប្រឈមជាប្រព័ន្ធ")[
#at(22mm,25mm,160mm)[#mainhead("១.៤",[បញ្ហាប្រឈមជាប្រព័ន្ធក្នុងមូលដ្ឋាន])]
#at(22mm,41mm,160mm)[#copy[
    សហគ្រាសក្នុងខេត្តកំពង់ធំបានកំពុងជួបប្រទះបញ្ហាកកស្ទះជាច្រើន ដែលរារាំងដល់ភាពប្រកួតប្រជែងរបស់ពួកគេទាំងនៅលើទីផ្សារក្នុងស្រុក និងអន្តរជាតិ៖
  ]]
#at(22mm,64mm,188mm)[#block(width:188mm,height:108mm,clip:true)[#place(top+left)[#image("/assets/chapter1/ch1_ph03.jpg",width:248mm,height:108mm,fit:"cover")]]]
#at(22mm,175mm,160mm)[#cap[ការចុះត្រួតពិនិត្យស្ថានភាពហេដ្ឋារចនាសម្ព័ន្ធផលិតកម្ម និងតម្រូវការសម្ភារៈកែច្នៃរបស់សហគ្រាសក្នុងមូលដ្ឋាន។]]
#at(22mm,190mm,160mm)[#sub("០១",[តម្លៃផលិតផលកសិកម្មទាប]) #v(4.2mm) #copy[
        គ្រាប់ស្វាយចន្ទី ស្រូវ និងផលិតផលត្នោត ត្រូវបាននាំចេញក្នុងស្ថានភាពមិនទាន់កែច្នៃ ធ្វើឱ្យខេត្តបាត់បង់ឱកាសការងារ និងប្រាក់ចំណេញ។
      ]]
#at(22mm,217mm,160mm)[#sub("០២",[ភស្តុភារ និងហេដ្ឋារចនាសម្ព័ន្ធ]) #v(4.2mm) #copy[
        ចំណាយខ្ពស់លើភស្តុភារ វត្ថុធាតុដើមមិនទៀងទាត់ និងកង្វះឃ្លាំងស្វ័យប្រវត្តិ ឬខ្សែច្រវាក់ត្រជាក់ (Cold-chain) តភ្ជាប់#box[ទៅភ្នំពេញ។]
      ]]
#at(22mm,244mm,160mm)[#sub("០៣",[គម្លាតឌីជីថល]) #v(4.2mm) #copy[
        ម្ចាស់សហគ្រាសនៅមានកម្រិតចំណេះដឹងឌីជីថល ដែលដាក់កំហិតដល់ពាណិជ្ជកម្មអេឡិចត្រូនិក និងការគ្រប់គ្រងផ្អែកលើទិន្នន័យ។
      ]]
]
#base("១៤",28mm,"បញ្ហាប្រឈមជាប្រព័ន្ធ")[
#at(28mm,25mm,160mm)[#sub("០១",[ផ្នត់គំនិតប្រពៃណីដែលចាក់គ្រឹះយ៉ាងជ្រៅ]) #v(4.2mm) #copy[ម្ចាស់អាជីវកម្មជាច្រើនដំណើរការ​អាជីវកម្មដោយផ្អែកលើទម្លាប់តាមបែប​វិចារណញាណ​ដែលបានបន្ត​ពីមួយជំនាន់ទៅមួយជំនាន់ ដែលបង្កើតឱ្យមានការប្រឆាំងនឹងការទទួលយក​វិធីសាស្ត្រ​ដោះស្រាយបញ្ហា​ដែលមាន​រចនាសម្ព័ន្ធ​ដូចជា Design~Thinking។]]
#at(0mm,64mm,60mm)[#block(width:60mm,height:108mm,clip:true)[#place(top+left,dx:-188mm)[#image("/assets/chapter1/ch1_ph03.jpg",width:248mm,height:108mm,fit:"cover")]]]
#at(66mm,64mm,122mm)[#block(width:122mm,height:108mm,clip:true)[#place(top+left,dx:0mm)[#image("/assets/training/training1/kimhak_33.jpg",width:162mm,height:108mm)]]]
#at(28mm,175mm,160mm)[#cap[ម្ចាស់សហគ្រាសកំពុងរៀនសូត្រគ្រប់គ្រង និងការដោះស្រាយបញ្ហាបែបទំនើប]]
#at(28mm,187mm,160mm)[#sub("០២",[កង្វះខាតធនធានសម្រាប់បង្កើតគំរូសាកល្បង]) #v(4.2mm) #copy[សហគ្រាស​តូចៗខ្វះកញ្ចប់ថវិកាបម្រុងដែលចាំបាច់ដើម្បីធ្វើតេស្តសាកល្បងលើការផ្លាស់ប្តូរ​ផលិតផលថ្មីៗ ដែលនាំឱ្យពួកគេមានការភ័យខ្លាចក្នុងការ​ពិសោធន៍ និងការបរាជ័យ។]]
#at(28mm,213mm,160mm)[#photo("/assets/training/fieldVisit/DSC_8583.jpg",160mm,48mm)]
#at(28mm,263.5mm,160mm)[#cap[ខ្សែច្រវាក់ផលិតកម្មខ្នាតតូចដែលត្រូវការធនធានគាំទ្រសម្រាប់ការពិសោធន៍ផលិតផលថ្មីៗ។]]
]
#base("១៥",22mm,"បញ្ហាប្រឈមជាប្រព័ន្ធ")[
#at(22mm,25mm,160mm)[#sub("០៣",[កង្វះខាតហេដ្ឋារចនាសម្ព័ន្ធកែច្នៃ]) #v(4.2mm) #copy[ការខ្វះខាត​កន្លែងកែច្នៃ​ដែលមាន​ស្វ័យប្រវត្តិកម្ម​ និងការខ្វះប្រព័ន្ធរក្សាទុកត្រជាក់​ (Cold-chain) ដែលមាន​ស្ថិរភាព​ បានធ្វើឱ្យ​ពិបាកខាងបច្ចេកទេស​ក្នុងការ​ធ្វើឱ្យនវានុវត្តន៍ផ្នែកសុវត្ថិភាពចំណីអាហារ​មានភាពទូលំទូលាយ។]]
#at(22mm,57mm,160mm)[#photo("/assets/photos/14.jpg",160mm,100mm)]
#at(22mm,160mm,160mm)[#cap[ការចុះសម្ភាសន៍ និងពិនិត្យតម្រូវការបំពាក់ឧបករណ៍កែច្នៃទំនើបនៅទីតាំងរោងចក្រក្នុងស្រុក។]]
#at(22mm,172mm,160mm)[#sub("០៤",[ភាពឯកោនៃខ្សែច្រវាក់ផ្គត់ផ្គង់]) #v(4.2mm) #copy[ដោយសារ​ខ្សែច្រវាក់​ផ្គត់ផ្គង់មានភាពបែកខ្ញែក និងប្រព័ន្ធភស្តុភារផ្តោតទៅលើការធ្វើពាណិជ្ជកម្ម​តាមព្រំដែនជាងទីក្រុងធំៗ ធ្វើឱ្យអាជីវកម្មពិបាកក្នុងការ​ស្វែងរកវត្ថុធាតុដើមដែលចាំបាច់ ដើម្បីធ្វើការសាកល្បងការអនុវត្តសេដ្ឋកិច្ចចក្រា (Circular Economy)។]]
#at(22mm,203mm,160mm)[#photo("/assets/chapter1/ch1_ph04.jpg",160mm,56mm)]
#at(22mm,261.5mm,160mm)[#cap[ឃ្លាំងស្តុកទុក និងភស្តុភារកសិផល]]
]
#base("១៦",28mm,"គោលបំណង និងសារៈសំខាន់")[
#at(28mm,25mm,160mm)[#mainhead("១.៥",[ដំណោះស្រាយ គោលបំណង និងសារៈសំខាន់])]
#at(28mm,38mm,160mm)[#photo("/assets/photos/12.jpg",160mm,104mm)]
#at(28mm,146mm,160mm)[#cap[សិក្ខាកាមសហគ្រិនកំពុងពិភាក្សា និងគូសវាសគំរូអាជីវកម្មប្រកបដោយនវានុវត្តន៍ជាក្រុមក្នុងវគ្គ#box[បណ្តុះបណ្តាល។]]]
#at(28mm,157mm,160mm)[#copy[#kh-em[មន្ទីរពិសោធន៍នវានុវត្តន៍កំពង់ធំ] មានចក្ខុវិស័យក្លាយជាគំរូនៃប្រព័ន្ធអេកូឡូស៊ីនវានុវត្តន៍មួយ ដែលជាទីតាំងសម្រាប់សហគ្រិន អ្នកច្នៃប្រឌិត អ្នកស្រាវជ្រាវ និងមន្ត្រីចាប់ពីថ្នាក់មូលដ្ឋាន ក្នុងការបញ្ចូលនវានុវត្តន៍ភាពទៅក្នុងប្រព័ន្ធទីផ្សារ និងប្រព័ន្ធអភិបាលកិច្ចសម្រាប់អនាគតកម្ពុជា។]]
#at(28mm,184mm,160mm)[#text(size:13.5pt,weight:600,fill:c-teal)[គម្រោងនេះមានគោលបំណងចម្បងទាំង ៣]]
#at(28mm,195mm,160mm)[#grid(columns:(58mm,1fr),column-gutter:5mm,row-gutter:7mm,align:top,
[ #sub("០១",[បង្ហាញសក្តានុពលក្នុងស្រុក]) ],[ #copy[អនុញ្ញាតឱ្យសហគមន៍ចូលរួមចំណែកក្នុងការសម្រេចបាននូវវឌ្ឍនភាពប្រកបដោយនវានុវត្តន៍ ចីរភាព និងនិរន្តរភាព ក្រោមយុទ្ធសាស្ត្របញ្ចកោណ។] ],
[ #sub("០២",[ផ្តល់ឱកាសដល់ \ ២០ សហគ្រាស]) ],[ #copy[ផ្តល់ឱកាសឱ្យសិក្ខាកាមទាំង ២០ រូបបញ្ចូលគំនិតនវានុវត្តន៍ក្នុងអាជីវកម្ម ដើម្បីទាក់ទាញវិនិយោគ និងពង្រឹងសហគ្រិនភាពខេត្ត។] ],
[ #sub("០៣",[ស្វែងរកម្ចាស់ជ័យលាភី \ ៣ រូប]) ],[ #copy[ស្វែងរកម្ចាស់ជ័យលាភីកំពូលទាំង ៣ រូប ដែលមានភាពនវានុវត្តន៍ខ្ពស់ជាងគេ ព្រមទាំងទទួលរង្វាន់ទឹកប្រាក់សរុប ៤៨,០០០,០០០ រៀល។] ],
)]
]
