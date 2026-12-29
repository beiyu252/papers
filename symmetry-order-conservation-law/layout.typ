// Typesetting shared by both preprint editions. Typst 0.15.
// Latin and mathematics use bundled fonts. Install Noto Serif SC and Noto Sans SC for Chinese.
#let ink = rgb("#162b3b")
#let dark = rgb("#0e2c42")
#let teal = rgb("#056a63")
#let pale = rgb("#e9f4f1")
#let linecolor = rgb("#c5d4d9")
#let muted = rgb("#50626e")
#let bronze = rgb("#93441c")
#let ui-face = ("Noto Sans SC", "Libertinus Serif")
#let body-face = ("Libertinus Serif", "Noto Serif SC")
#let tag(t, color: teal) = text(t, font: ui-face, size: 8.9pt, weight: "bold", fill: color)
#let frame(cn, title, body) = {
  set document(title: title, description: if cn { "整态谱投影、内部条件历史与孤立系统的结构信息" } else { "Whole-system spectral projections, internal conditional histories and structural information in isolated systems" })
  set page(width: 182mm, height: 258mm, margin: (top: 22mm, bottom: 21mm, left: 22mm, right: 21mm),
    header-ascent: 25%, footer-descent: 32%,
    header: context {
      set par(leading:.5em,spacing:0pt)
      set block(spacing:0pt)
      if counter(page).get().first() > 1 {
        set text(font: ui-face, size: 8.8pt, fill: muted)
        link(<front>, text(fill: dark, weight: "bold", title))
        h(1fr)
        link(<contents>, if cn { [目录] } else { [Contents] })
        h(9pt)
        text(fill: linecolor, "|")
        h(9pt)
        if cn { [量子信息 · 理论物理] } else { [Quantum information] }
        v(3.7pt)
        line(length: 100%, stroke: .55pt + linecolor)
      }
    },
    footer: context {
      set par(leading:.5em,spacing:0pt)
      set block(spacing:0pt)
      set text(font:ui-face,size:8.7pt,fill:muted)
      line(length: 100%, stroke: .55pt + linecolor)
      v(5pt)
      set text(font: ui-face,size: 8.7pt,fill: muted)
      if cn { [预印本   /   第 1.1 版   /   未经同行评议] } else { [Preprint   /   Version 1.1   /   Not peer reviewed] }
      h(1fr)
      text(weight: "bold",fill: dark,counter(page).display("1 / 1",both:true))
    })
  set text(font:body-face, size: 11.4pt,fill: ink,lang: if cn { "zh" } else { "en" }, region: if cn {"CN"} else {"US"}, hyphenate: not cn)
  set par(justify:true, leading: .64em, spacing:.84em)
  show strong: x => text(font: if cn {ui-face} else {body-face}, fill:dark,weight:"bold",x.body)
  show link: x => text(fill:teal,x)
  show math.equation.where(block:true): set block(above:1.30em,below:1.30em,breakable:false)
  show math.equation: set text(font: "New Computer Modern Math",fill: dark)
  show raw: x => text(size:.89em,fill:teal,x)
  show heading: it => text(font:ui-face,weight:"bold",fill:dark,it.body)
  body
}
#let front(cn, title, body) = {
  tag(if cn { "量子信息与动力学基础" } else { "QUANTUM INFORMATION AND DYNAMICS" })
  h(1fr)
  text(font:ui-face,fill:muted,size:9pt,if cn { "2026 年 12 月 29 日" } else { "29 December 2026" })
  v(7pt)
  line(length:100%,stroke:1pt + teal)
  v(16pt)
  block(heading(level:1,outlined:false,text(size: if cn {25pt} else {19.2pt},font:if cn {ui-face} else {body-face},weight:"bold",title)))
  v(4pt)
  set par(justify:false,leading:.65em)
  text(font:ui-face,size:if cn {12.3pt} else {12.6pt},fill:teal,
     if cn { [整态谱投影、内部条件历史与孤立系统的结构信息] }
     else { [Whole-system spectral projections, internal conditional histories and structural information in isolated systems] })
  v(19pt)
  tag(if cn { "摘　要" } else { "ABSTRACT" })
  v(5pt)
  set text(size:if cn {12.25pt} else {11.5pt})
  set par(leading:if cn {.91em} else {.66em},spacing:1.63em,justify:true)
  body
  v(1fr)
  align(center, text(fill:dark,size:13pt)[$I_"sym" (rho) + I_"ord" (rho) = log_2 D - S_"vN" (rho)$])
  v(1fr)
  set par(justify:false)
  block(width:100%, stroke:(top:.6pt + linecolor),inset:(top:9pt))[
    #text(font:ui-face,size:9.5pt, fill:muted,
      if cn { [*关键词*　孤立系统　条件历史　谱投影　量子相对熵　约当代数] }
      else { [*Keywords*   isolated systems, conditional histories, spectral projections, quantum relative entropy, Jordan algebras] })
  ]
  v(2pt)
  link("https://github.com/beiyu252/papers/tree/main/symmetry-order-conservation-law",
    text(font:ui-face,size:9.3pt,if cn { [双语正文、Lean 证明与复现材料 ↗] } else { [Bilingual manuscripts, Lean proofs and replication materials ↗] }))
}
#let chapter(cn, key, title, body, sz: 11.65pt, ld: .72em, level: 2, subtitle:none) = {
  set text(size:sz)
  set par(leading:ld,spacing:ld+.78em,justify:true)
  set block(spacing:ld+.57em)
  block(width:100%)[
    #tag(key)
    #h(8pt)
    #if subtitle != none { text(font:ui-face,size:9pt,fill:muted,subtitle) }
    #v(5pt)
    #heading(level:level, outlined:true, text(size:if cn {16.5pt} else {16pt},title))
  ]
  v(4pt)
  body
}
#let fig(p, caption) = block(width:100%,breakable:false, above: 9pt, below:7pt)[
  #align(center, image(p,width:100%))
  #v(3pt)
  #set par(justify:false,leading:.44em)
  #text(font:ui-face,size:9.05pt,fill:muted,caption)
]
#let panel(body) = block(width:100%,inset:(left:10pt,right:10pt,top:8pt,bottom:8pt),fill:pale,stroke:(left:1.8pt+teal),breakable:false,body)
#let listing(cn, entries, title) = {
  heading(level:1, outlined:false,text(size:20pt,title))
  v(9pt)
  set text(size:if cn {11pt} else {11.5pt})
  for (key, name, lab) in entries {
    block(width:100%, above:0pt,below:0pt,inset:(top:6.7pt,bottom:6.7pt),stroke:(bottom:.42pt+linecolor))[
      #link(lab)[#box(width:2.4em, tag(key))#text(fill:dark,name)#h(1fr)#context tag(str(counter(page).at(lab).first()))]
    ]
  }
}
