// SPDX-License-Identifier: AGPL-3.0-or-later
// Layout of the manifesto: A4, IBM Plex (fonts/, OFL), black on white. Deliberately without the falkOSS brand – the
// manifesto belongs to no organisation.

#let ink = rgb("#0B0D10")
#let grey = rgb("#5F6873")
#let mono = "IBM Plex Mono"
#let sans = "IBM Plex Sans"

#let titles = (en: "The Almendo Manifesto", de: "Das Almendo-Manifest", eo: "La Almenda Manifesto")

#let manifesto(lang: "en", status: none, date: none, rev: none, body) = {
  set document(title: titles.at(lang))
  set text(font: sans, size: 10pt, lang: lang, region: (en: "gb", de: "de").at(lang, default: none), fill: ink)
  set par(leading: 0.66em, spacing: 1.1em)
  set page(
    paper: "a4",
    margin: (top: 20mm, bottom: 20mm, left: 30mm, right: 30mm),
    footer: context {
      set text(font: mono, size: 7pt, fill: grey)
      [#(status, date, rev).filter(x => x != none).join(" · ") #h(1fr) CC BY 4.0 · #counter(page).display() / #counter(page).final().first()]
    },
  )
  show heading: set text(font: mono, weight: "bold", hyphenate: false)
  show heading.where(level: 1): it => block(below: 6mm, text(size: 21pt, it.body))
  show heading.where(level: 2): it => block(above: 7mm, below: 3.2mm, sticky: true, text(size: 13pt, it.body))
  show heading.where(level: 3): it => block(above: 6.5mm, below: 2.8mm, sticky: true, text(size: 10.5pt, it.body))
  // the values in depth start on a page of their own, so the first page stands alone
  show <the-values-in-depth>: it => { pagebreak(weak: true); it }
  show <die-werte-im-einzelnen>: it => { pagebreak(weak: true); it }
  show <la-valoroj-detale>: it => { pagebreak(weak: true); it }
  set enum(numbering: n => text(font: mono, weight: "bold")[#n.], spacing: 0.9em)
  set footnote.entry(separator: line(length: 22mm, stroke: 0.5pt + grey))
  show footnote.entry: set text(size: 7.5pt, fill: grey)
  show link: set text(fill: rgb("#2F4A63"))
  body
}
