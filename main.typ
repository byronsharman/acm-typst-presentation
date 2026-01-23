#import "@preview/typslides:1.3.2": *
#import "@preview/rustycure:0.2.0": qr-code

// Project configuration
#show: typslides.with(
  ratio: "16-9",
  theme: "bluey",
  font: "Libertinus Serif",
  font-size: 20pt,
  link-style: "color",
  show-progress: true,
)

#blank-slide[
  = ACM Typst Presentation
  #datetime(year: 2026, month: 1, day: 20).display("[month repr:long] [day], [year]")

  Welcome to the first meeting of the semester!

  Scan the QR code to join our Discord.
  #image("images/acm-discord-qr-code.png", width: 200pt)

  #place(horizon + right, [
    #set text(size: 12pt)
    #image("images/xkcd-2109.png")
    https://xkcd.com/2109
  ])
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

// #slide(title: "Other issues")[
//   - citations, math formatting, specific formatting rules are all clunky
//   - xkcd from the first slide
// ]

#focus-slide[Introducing Typst]

#let typst_preview(
  filename,
  columns: (1fr, 1fr),
  lang: "typ",
  left-size: 16pt,
  right-size: 20pt
) = grid(
  columns: columns,
  gutter: 25pt,
  {
    set text(left-size)
    raw(lang: lang, read(filename))
  },
  include(filename),
)

#slide(title: "Typst")[
  #align(center, image("images/typst.svg", width: 150pt))
  #v(1em)
  #set text(size: 24pt)
  - Typst is a typesetting program that takes text and turns it into a PDF.#footnote[or SVG, PNG, HTML, etc.]
  - Typst is also a full programming language with conditionals, loops, etc.
  - Typst compiles near-instantly, so you can see your changes in real time.
]

#slide(title: "Typst Basics")[
  #typst_preview("typst-basics-1.typ")
]

#slide(title: "Typst Basics (cont.)")[
  #typst_preview("typst-basics-2.typ")
]

#slide()[
  #typst_preview("dice-example.typ", left-size: 16pt, columns: (1.2fr, 1fr))
]

#slide(title: "Equation typesetting")[
  #set text(size: 32pt)
  #grid(
    columns: (1fr, 1fr),
    gutter: 20pt,
    align: top + center,
    [Word], [Typst],
    image("images/word-eq-screenshot.png", width: 75%),
    [
      $ integral _a ^b (lambda x^2)/(3pi + 7) sqrt(sin theta) dif x $
    ],
    image("images/word-interface-screenshot.png", height: 150pt),
    [
      #set text(size: 18pt)
      ```typst
      $ integral _a ^b (lambda x^2)/(3pi + 7) sqrt(sin theta) dif x $
      ```
    ],
  )
]

#focus-slide[Comparison to LaTeX]

#slide(title: "Comparison to LaTeX: Styling")[
  #grid(
    columns: 3,
    align: top,
    gutter: 1em,
    [
      In LaTeX, you have to write...
      
      ```latex
      this to get \textbf{bold},
      this to get \texttt{monospace},
      this to get \textit{italic}
      ```
    ],
    [
      but in Typst, you can just use:

      ```typ
      this to get *bold*,
      this to get `monospace`,
      this to get _italic_
      ```
    ],
    [
      and it will render as:

      this to get *bold*,
      this to get `monospace`,
      this to get _italic_
    ]
  )
]

#slide(title: "Comparison to LaTeX: Lists")[
  #grid(
    columns: 3,
    align: top,
    gutter: 3em,
    [
      To write this list in Typst...
      
      ```latex
      \begin{itemize}
        \item Fast
        \item Flexible
        \item Intuitive
          \begin{itemize}
            \item Nested
            \item List
          \end{itemize}
      \end{itemize}
      ```
    ],
    [
      ...just type this:

      ```typ
      - Fast
      - Flexible
      - Intuitive
        - Nested
        - List
      ```
    ],
    [
      and it will render as:

      - Fast
      - Flexible
      - Intuitive
        - Nested
        - List
    ]
  )
]

#slide(title: "Comparison to LaTeX: Math")[
  
  In LaTeX, writing math is backslash hell:

  #set text(size: 18pt)
  ```latex
  \begin{align*}
      (A \land \neg B \land C) \land ((A \rightarrow B) \lor \neg C) &= (A \land \neg B \land C) \land ((\neg A \lor B) \lor \neg C)\\
      &= (A \land \neg B \land C) \land (\neg A \lor B \lor \neg C)\\
      &= (A \land \neg B \land C) \land (\neg A \lor (B \lor \neg C))\\
      &= ((A \land \neg B \land C) \land \neg A) \land ((A \land \neg B \land C) \land (B \lor \neg C))\\
      &= (A \land \neg B \land C \land \neg A) \land ((A \land \neg B \land C) \land (B \lor \neg C))\\
      &= ((A \land \neg A) \land \neg B \land C) \land ((A \land \neg B \land C) \land (B \lor \neg C))\\
      &= (F \land \neg B \land C) \land ((A \land \neg B \land C) \land (B \lor \neg C))\\
      &= F \land ((A \land \neg B \land C) \land (B \lor \neg C))\\
      &= F\\
  \end{align*}
  ```
]

#slide(title: "Comparison to LaTeX: Math")[
  In Typst, the equivalent is:
  
  #set text(size: 18pt)
  #raw(lang: "typ", read("mathexample.typ"))
]

#slide(title: "Comparison to LaTeX: Math")[
  And that renders as:
  #include "mathexample.typ"
]

#slide(title: "Comparison to LaTeX: Install Size")[
  #set text(size: 28pt)
  - TexLive Full is around 6 GiB
  - The Typst binary is under 40 MiB
]

#focus-slide[Data & Graphing]

#let userData = csv("users.csv", row-type: dictionary)

#slide(title: "CSV Data")[
  #set text(size: 28pt)
      - Let's try graphing some CSV data (a common task for CS students!) in Typst!
      - We'll use this Kaggle dataset, which lists some data about the top \~5000 users on Codeforces.

  #v(2cm)
  
  https://www.kaggle.com/datasets/abukanabek/codeforces-competitive-history-dataset
]

#slide(title: "Loading a CSV file")[
  #grid(
    columns: (1fr, 1fr),
  )[
    #set text(size: 28pt)
    ```typ
    #let userData = csv(
      "users.csv",
      row-type: dictionary,
    )
    #userData.at(5)
    ```
  ][
    #userData.at(5)
  ]
]

#let points = userData.map(
  user => (
    int(user.at("registrationTimeSeconds")),
    int(user.at("rating")),
  )
)

#slide(title: "Preparing Data")[
  #grid(
    columns: (2fr, 1fr),
    gutter: 1em
  )[
    #set text(size: 18pt)
    ```typ   
    #let points = userData.map(
        user => (
          int(user.at("registrationTimeSeconds")),
          int(user.at("rating")),
        )
    )
    #points.slice(1, 10) // to look at the data!
    ```
    
    #set text(size: 24pt)

    #v(2cm)
    Let's take a look at the relationship between registration time and rating.
  ][
    #points.slice(1, 10)
  ]
]

#import "@preview/cetz:0.3.2"
#import "@preview/cetz-plot:0.1.1"

#let seconds_per_year = 31556952
#let ticks = range(2012, 2027, step: 3).map(year => {
  ((year - 1970) * seconds_per_year, [#year])
})

#slide(title: "Graph")[
  #grid(
    columns: (1fr, 1fr),
    gutter: 3em,
    [
      #set text(size: 18pt)
      ```typ
      #import "@preview/cetz:0.3.2"
      #import "@preview/cetz-plot:0.1.1"
      
      #cetz.canvas({
        import cetz-plot: *
        plot.plot(
          axis-style: "left",
          size: (10, 10),
          // `ticks` omitted for clarity
          x-ticks: ticks,
          {
            plot.add(points, mark: "o", style: (stroke: none), mark-size: 0.1)
          },
        )
      })
      ```
    ],
    [
      #cetz.canvas({
        import cetz-plot: *
        plot.plot(
          axis-style: "left",
          size: (10, 10),
          x-ticks: ticks,
          {
            plot.add(points, mark: "o", style: (stroke: none), mark-size: 0.1)
          },
        )
      })
    ]
  )
]

#slide(title: "Play Time")[
  #grid(
    columns: (65%, auto),
    ```typ
    #import "@preview/rustycure:0.2.0": qr-code
    #qr-code("https://typst.app/play")
    ```,
    qr-code("https://typst.app/play", width: 100%),
  )
]

#slide(title: "An exercise")[
  Let's try to familiarize ourselves with the web editor. Can you figure out
  how to make this in Typst?

  #block(fill: gray.lighten(90%), inset: 10pt)[
    == Fooing a bar
    #h(1fr)
    #lorem(40)
    #place(bottom + right, rect(fill: red)[Bars are best foo'ed with baz!])
  ]
  
  This code block might help you get started:
  ```typ
  #lorem(40)
  #rect(fill: red)[Bars are best foo'ed with baz!]
  ```

  Typst has good documentation – look up the `place` function!
]

#title-slide[Writing a Resume]

#slide(title: "Writing a Resume in Typst")[
  #set text(size: 24pt)
  Typst is a great choice for typesetting your resume because you can:

  - Automatically apply the exact same formatting to all your jobs and projects
  - Spend time updating content instead of remembering how to align text
  - Track changes to your files with Git/version control
  - Organize different pieces of content in separate files
]

#slide(title: "Writing Functions")[
  #set text(size: 24pt)

  Functions are a great tool for reducing repetition and adding consistency.
  #v(1cm)
  
  #typst_preview("functions-example.typ")

  Now, all your jobs will be formatted identically, and you can re-format all of them at once by editing the `work` function.
]

#slide(title: "Example file structure")[
  #grid(
    columns: (1.2fr, 1fr),
    gutter: 3em,
    [
      One great thing about Typst is you can have a different file for each section.

      Then you can import these files from the main file like so:
      
      ```typ
      #import "experience/field-session.typ"
      ```

      If you're new to Typst, start with just a single file. You can then modularize your resume into separate files once you are comfortable.
    ],
    [
      ```
      ├── education
      │   ├── canterbury.typ
      │   └── mines.typ
      ├── experience
      │   ├── acm-president.typ
      │   ├── csci220.typ
      │   └── field-session.typ
      ├── projects
      │   ├── blasterhacks-2024.typ
      │   ├── blasterhacks-2025.typ
      │   └── personal-website.typ
      ├── contact-info.typ
      ├── lib.typ
      └── main.typ
      ```
    ],
  )
]

#slide(title: "Try it yourself!")[
  #grid(
    columns: 2,
    gutter: 2em,
    [You might want to start with \ https://typst.app/universe/package/basic-resume],
    qr-code("https://typst.app/universe/package/basic-resume"),
  )
]
