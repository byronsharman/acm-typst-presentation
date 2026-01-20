#import "@preview/typslides:1.3.2": *

// Project configuration
#show: typslides.with(
  ratio: "16-9",
  theme: "bluey",
  // font: "Liberation Sans",
  font: "Libertinus Serif",
  font-size: 20pt,
  link-style: "color",
  show-progress: true,
)

#blank-slide[
  // #set page(margin: 0pt)

  = ACM Typst Workshop
  #datetime(year: 2026, month: 1, day: 20).display("[month repr:long] [day], [year]")

  Welcome to the first meeting of the semester!

  Scan the QR code to join our Discord.
  #image("images/acm-discord-qr-code.png", width: 200pt)

  #place(horizon + right, [
    #set text(size: 12pt)
    #image("images/xkcd-2109.png")
    https://xkcd.com/2179
  ])
  //#place(bottom + right, [https://xkcd.com/2179])
]

#slide(title: "Announcements or whatever will go here")[
  foo bar baz quux
]

#slide(title: "Let's start with everyone's favorite computer program...")[]

#slide(title: "Let's start with everyone's favorite computer program...")[
  #align(center, text(size: 48pt)[Microsoft Word!])
]

#slide(title: "How would you make this document in Word...")[
  #grid(columns: 2,
    image("images/cranial-biomechanics-of-diplodocus.pdf"),
    align(right)[
      ...and ensure every other research paper in your journal has the exact
      same formatting?
    ],
  )
]

// #blank-slide({
//   set page(margin: 25pt)
//   set text(size: 12pt)
//   align(center + horizon, image("images/xkcd-2109.png"))
//   place(bottom + right, [https://xkcd.com/2179])
//   // figure(caption: [https://xkcd.com/2179], image("images/xkcd-2109.png"))
// })

#slide(title: "Other issues")[
  - citations, math formatting, specific formatting rules are all clunky
  - xkcd from the first slide
]

- WYSIWYG editors like Microsoft Word and Google Docs
  - advantages, disadvantages
    - citations: clunky
    - anything with auto fields - annoying
    - Google Docs is very good for collaboration. Word is terrible (gets out of sync easily, can't edit the same area of the document at the same time)
    - if you format anything by hand, it's a little bit off
    - #{
        set text(size: 12pt)
        figure(caption: [https://xkcd.com/2179], image("images/xkcd-2109.png"))
      }
- LaTeX
  - How many people have used LaTeX?
  - example of LaTeX syntax
  - what problems from WYSIWYG editors does LaTeX solve?
    - (not exactly a fair question, since LaTeX predates most WYSIWYG editors, but makes for a good thought exercise)
  - what problems does LaTeX itself have?
- Typst
  - released in 2023
  - written in Rust (btw)
  - like LaTeX, but much simpler syntax
  - "real" programming language with functions, variables, for loops, etc.
    - we'll see examples of where this comes in handy
- (brief, very simple examples)
- (tell everyone to go to https://typst.app/play)
- (copy some examples from the docs)

OK, now try to recreate this with Typst:\
(think of something that would be interesting/fun to make)

OK, now let's do something a little bit more interesting: a resume
Typst is extremely good for resumes because you have source control and you can comment stuff out\
if you use Word or Google Docs to format your resume, trust me: you'll never be able to go back after you get used to this...

direct people to https://typst.app/universe/package/basic-resume

Have people make a resume

// The front slide is the first slide of your presentation
#front-slide(
  title: "This is a sample presentation",
  subtitle: [Using _typslides_],
  authors: "A. Manjavacas",
  info: [#link("https://github.com/manjavacas/typslides")],
)

// Title slides create new sections
#title-slide[
  This is a _Title slide_
]

// A simple slide
#slide[
  - This is a simple `slide` with no title.
  - #stress("Bold and coloured") text by using `#stress(text)`.
  - Sample link: #link("typst.app").
    - Link styling using `link-style`: `"color"`, `"underline"`, `"both"`
  - Font selection using `font: "Fira Sans"`, `size: 21pt`.

  #framed[This text has been written using `#framed(text)`. The background color of the box is customisable.]

  #framed(title: "Frame with title")[This text has been written using `#framed(title:"Frame with title")[text]`.]
]

// Focus slide
#focus-slide[
  This is an auto-resized _focus slide_.
]

// Blank slide
#blank-slide[
  - This is a `#blank-slide`.

  - Available #stress[themes]#footnote[Use them as *color* functions! e.g., `#reddy("your text")`]:

  #framed(back-color: white)[
    #bluey("bluey"), #reddy("reddy"), #greeny("greeny"), #yelly("yelly"), #purply("purply"), #dusky("dusky"), darky.
  ]

  // #show: typslides.with(
  //   ratio: "16-9",
  //   theme: "bluey",
  //   ...
  // )
  

  - Or just use *your own theme color*:
    - `theme: rgb("30500B")`
]

// Slide with title
#slide(title: "Outlined slide", outlined: true)[
  - Check out the *progress bar* at the bottom of the slide.

    #h(1cm) `show-progress: true`

  - Outline slides with `outlined: true`.

  #grayed([This is a `#grayed` text. Useful for equations.])
  #grayed($ P_t = alpha - 1 / (sqrt(x) + f(y)) $)

]

