#if "page" not in sys.inputs or "doc" not in sys.inputs {
  panic("Please specify page and doc path.")
}
#let page-num = int(sys.inputs.page)

#set page(margin: 0pt, width: auto, height: auto)
#image(sys.inputs.doc, page: page-num)
