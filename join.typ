#if "pages" not in sys.inputs {
  panic("Please specify pages.")
}
#let pages = int(sys.inputs.pages)

#set page(margin: 0pt, width: auto, height: auto)
#for i in range(pages) {
  image("outs/" + str(i + 1) + ".png")
  pagebreak(weak: true)
}
