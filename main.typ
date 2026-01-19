#import "@preview/touying:0.6.1": *
#import themes.simple: *

#show: simple-theme.with(aspect-ratio: "16-9")

#show link: set text(fill: blue)
#show link: underline

#slide[
  = ACM Typst Workshop
  #datetime.today().display("[month repr:long] [day], [year]")

  #v(1.5em)

  Welcome to the first meeting of the semester!

  Scan the QR code to join our Discord.

  #place(bottom + right, image("acm-discord-qr-code.png", width: 200pt))
]

== Announcements or whatever will go here

foo bar baz quux

- WYSIWYG editors like Microsoft Word and Google Docs
  - advantages, disadvantages
    - citations: clunky
    - anything with auto fields - annoying
    - Google Docs is very good for collaboration. Word is terrible (gets out of sync easily, can't edit the same area of the document at the same time)
    - if you format anything by hand, it's a little bit off
    - #{
        set text(size: 12pt)
        figure(caption: [https://xkcd.com/2179], image("xkcd-2109.png"))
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

// #{
//   show: simple-theme.with(
//     config-page(
//       margin: 0pt,
//       header: none,
//       footer: none,
//     ),
//   )
//   // set align(center)
//   // block(image("xkcd-2109.png"))
//   place(horizon + center, image("xkcd-2109.png"))
// }

