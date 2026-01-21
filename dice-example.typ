This functionality can be extremely powerful!

#let dice-images = range(1, 7).map(i => image(
  "images/dice/dice-six-faces-" + str(i) + ".png"
))

#table(
  columns: (2em,) * 7,
  align: horizon + center,
  [], ..dice-images,
  ..(
    range(2, 13)
      .map(str)
      .windows(6)
      .zip(dice-images)
      .map(array.rev)
      .flatten()
  )
)
