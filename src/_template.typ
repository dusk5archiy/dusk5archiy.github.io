#let page(title: "", body) = {
  set text(size: 11pt)
  set par(justify: true, leading: 0.65em)

  [
    _ #title _
    #body
  ]
}
