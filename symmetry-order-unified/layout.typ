/* Shared style for the Chinese and English papers. Typst 0.14.2. */
#let ink = rgb("#152f42")
#let teal = rgb("#006c63")
#let pale = rgb("#edf6f4")
#let steel = rgb("#486477")
#let rule = rgb("#b6c9cb")
#let uiSans = ("Arial", "Microsoft YaHei")
#let serif = ("Libertinus Serif", "SimSun")
#let mono = "DejaVu Sans Mono"
#let repo = "https://github.com/beiyu252/papers/tree/main/symmetry-order-unified"
#let labeltext(body) = text(size: 8.6pt, font: uiSans, fill: teal, weight: "bold", body)
#let frame(zh, title, shorttitle, body) = {
  set document(title: title, keywords: if zh {("称序守恒", "量子相对熵", "谱不变量", "量子场", "引力", "Lean 4")} else {("symmetry–order conservation", "quantum relative entropy", "spectrum", "quantum fields", "gravity", "Lean 4")})
  set page(paper:"iso-b5", margin:(top:20mm,bottom:20mm,x:19mm), 
    header: context {
      set text(size:8.3pt, font:uiSans, fill:steel)
      if counter(page).get().first()>1 {
        shorttitle
        h(1fr)
        if zh [量子信息　/　场与引力] else [Quantum information  /  Fields and gravity]
        v(4pt)
        line(length:100%,stroke:0.48pt+rule)
      }
    },
    footer:context [
      #set text(size:8.4pt, font:uiSans, fill:steel)
      #line(length:100%,stroke:0.48pt+rule)
      #v(4pt)
      #link(repo)[#if zh [预印本 1.6　·　2027 年 1 月 1 日] else [Preprint 1.6  ·  1 January 2027]]
      #h(1fr)
      #text(fill:teal,weight:"bold")[#counter(page).display("1")#h(4pt)/#h(4pt)#counter(page).final().first()]
    ])
  set text(font:serif, size: if zh {12.25pt} else {12.1pt}, lang:if zh {"zh"} else {"en"}, fill:ink)
  show strong: set text(font:uiSans)
  set par(justify:true,leading:if zh {1.01em} else {0.73em},spacing:1.34em)
  show math.equation: set text(font:"New Computer Modern Math")
  show math.equation.where(block:true): set block(above:8pt,below:8pt)
  show heading: it => {
    set par(justify:false,leading:0.44em)
    set text(font:uiSans,fill:ink,weight:"bold",size:if zh {16.8pt} else {15.7pt})
    block(width:100%,above:0pt,below:14pt,it.body)
  }
  body
}
#let opener(zh,title,subtitle) = {
  set par(justify:false, leading:0.52em)
  labeltext(if zh [预印本　/　未经同行评议] else [PREPRINT  /  NOT PEER REVIEWED])
  h(1fr)
  link(repo,labeltext[LEAN 4.24.0])
  v(10pt)
  line(length:100%,stroke:1.7pt+teal)
  v(13pt)
  block(width:100%, text(size:if zh {22pt} else {22pt},font:if zh {uiSans} else {serif},weight:"bold",title))
  v(3pt)
  text(font:uiSans,size:if zh {14pt} else {13pt},fill:teal,subtitle)
  v(17pt)
}
#let head(n,body) = {
  heading(level:if n.contains("."){2}else{1},numbering:none,bookmarked:true,outlined:true)[#if n!="" [#text(fill:teal)[#n]#h(0.68em)]#body]
}
#let sub(body) = block(width:100%, above:13pt, below:9pt,sticky:true)[
  #set par(justify:false)
  #text(font:uiSans,size:12pt,fill:teal,weight:"bold",body)
]
#let claim(body) = block(width:100%,fill:pale,inset:(x:12pt,y:8pt),stroke:(left:2.1pt+teal),body)
#let numbered(n,body) = block(above:11pt,below:11pt,width:100%)[
  #set text(size:10.95pt) if n in ("367","389","391","408","431","438","458","482")
  #grid(columns:(25pt,1fr,25pt),align:(left,center+horizon,right+horizon),[],body,text(10.4pt,fill:steel)[(#n)])
]
#let fig(path,alt:"") = block(above:9pt,below:3pt,width:100%)[#image(path,alt:alt,width:100%)]
#let cap(body) = block(above:3pt,below:8pt,width:100%)[
  #set text(size:9.6pt,fill:steel)
  #set par(leading:0.55em)
  #body
]
#let proofnames(body) = {
  v(1fr)
  block(width:100%,stroke:(top:0.46pt+rule),inset:(top:6pt))[
    #set par(leading:4pt,justify:false)
    #grid(columns:(36pt,1fr),labeltext[Lean 4],text(font:mono,size:7.6pt,fill:steel,body))
  ]
}
#let tocrow(n,title,where,sub:false) = {
  let f = if sub {steel} else {ink}
  let size = if sub {10.4pt} else {11pt}
  let weight = if sub {"regular"} else {"bold"}
  let num = if n == "" {[]} else {text(size:10pt,fill:teal,n)}
  block(width:100%, above:5.6pt, below:5.6pt)[
    #set text(size:size,weight:weight,fill:f)
    #set par(leading:0.24em)
    #link(where)[#box(width:34pt,num)#title#h(1fr)#context counter(page).at(where).first()]
  ]
}
#let bib(n,authors,title,journal,url) = block(width:100%,above:15pt,below:15pt)[
  #set par(leading:0.66em,justify:false)
  #set text(size:11.25pt)
  #grid(columns:(27pt,1fr),labeltext[\[#n\]],[
    #if authors!=[] [#authors. ]
    #link(url,text(fill:teal,weight:"bold",title))#if authors!=[] [.]#h(0.22em)
    #journal
  ])
]
#let basecite(n) = link(label("ref-"+n),text(fill:teal)[\[#n\]])
