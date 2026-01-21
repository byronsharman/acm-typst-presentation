#let work(title, company, ..bullets) = [
  == #title
  #box(fill: yellow, inset: 2mm, company)
  #list(..bullets)
]

#work(
  "Teaching Assistant",
  "Colorado School of Mines",
  [Oversaw _weekly_ office hours.],
  [Delivered valuable feedback to students.],
)