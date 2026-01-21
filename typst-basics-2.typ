But that's not all: Typst is a real programming language.

You could, for example, store a variable:

#let name = "ACM"
Hello, #name!

Or write a for loop:

#for i in range(5) [
  This is line #i.\
]