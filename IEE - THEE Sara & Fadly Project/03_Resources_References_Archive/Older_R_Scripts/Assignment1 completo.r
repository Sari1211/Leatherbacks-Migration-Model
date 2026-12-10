
# Image 1: Staircase

pen_x <- 0
pen_y <- 0

up <- function(length = 1, col = "black") {
  new_y <- pen_y + length
  segments(pen_x, pen_y, pen_x, new_y, col=col)
  pen_y <<- new_y }
right <- function(length = 2, col = "black") {
  new_x <- pen_x + length
  segments(pen_x, pen_y, new_x, pen_y, col=col)
  pen_x <<- new_x }
  
new_canvas <- function() {  #resets the pen to the origin and sets up a new plotting window
  pen_x <<- 0
  pen_y <<- 0
  plot(0, 0, xlim = c(-10, 25), ylim = c(-10, 10), type = "n", 
           asp = 1, axes=F, ylab="", xlab="") }

new_canvas()
for (i in 1:7) {
  up (1)
  right(2)
}

# Image 2: Growing Squares

pen_x <- 0
pen_y <- 0

right <- function(length = i, col = "black") {
  new_x <- pen_x + length
  segments(pen_x, pen_y, new_x, pen_y, col=col)
  pen_x <<- new_x }
up <- function(length = i, col = "black") {
  new_y <- pen_y + length
  segments(pen_x, pen_y, pen_x, new_y, col=col)
  pen_y <<- new_y }
left <- function(length = i, col = "black") {
  new_x <- pen_x - length
  segments(pen_x, pen_y, new_x, pen_y, col=col)
  pen_x <<- new_x }
down <- function(length = i, col = "black") {
  new_y <- pen_y - length
  segments(pen_x, pen_y, pen_x, new_y, col=col)
  pen_y <<- new_y }

new_canvas <- function() {  #resets the pen to the origin and sets up a new plotting window
  pen_x <<- 0
  pen_y <<- 0
  plot(0, 0, xlim = c(-10, 25), ylim = c(-10, 10), type = "n", 
       asp = 1, axes=F, ylab="", xlab="") }

new_canvas()
for (i in 1:8) {
  right(i)
  up(i)
  left(i)
  down(i)
}

# Image 3: Decreasing Squares

pen_x <- 0
pen_y <- 0

right <- function(length = i, col = "black") {
  new_x <- pen_x + length
  segments(pen_x, pen_y, new_x, pen_y, col=col)
  pen_x <<- new_x }
up <- function(length = i, col = "black") {
  new_y <- pen_y + length
  segments(pen_x, pen_y, pen_x, new_y, col=col)
  pen_y <<- new_y }
left <- function(length = i, col = "black") {
  new_x <- pen_x - length
  segments(pen_x, pen_y, new_x, pen_y, col=col)
  pen_x <<- new_x }
down <- function(length = i, col = "black") {
  new_y <- pen_y - length
  segments(pen_x, pen_y, pen_x, new_y, col=col)
  pen_y <<- new_y }

new_canvas <- function() {  #resets the pen to the origin and sets up a new plotting window
  pen_x <<- 0
  pen_y <<- 0
  plot(0, 0, xlim = c(-10, 100), ylim = c(-10, 10), type = "n", 
       asp = 1, axes=F, ylab="", xlab="") }

new_canvas()
for (i in 14:1){
  right(i)
  up(i)
  left(i)
  down(i)
  right(i)
}

# Image 4: Colored Barplot 

pen_x <- 0
pen_y <- 0

right <- function(length = 1, col = "blue") {
  new_x <- pen_x + length
  segments(pen_x, pen_y, new_x, pen_y, col=col)
  pen_x <<- new_x }
up <- function(length = i, col = "red") {
  new_y <- pen_y + length
  segments(pen_x, pen_y, pen_x, new_y, col=col)
  pen_y <<- new_y }
down <- function(length = i, col = "red") {
  new_y <- pen_y - length
  segments(pen_x, pen_y, pen_x, new_y, col=col)
  pen_y <<- new_y }

new_canvas <- function() {  #resets the pen to the origin and sets up a new plotting window
  pen_x <<- 0
  pen_y <<- 0
  plot(0, 0, xlim = c(-10, 25), ylim = c(-10, 10), type = "n", 
       asp = 1, axes=F, ylab="", xlab="") }

new_canvas()
for (i in seq(1,10, by=2)) { # visto che i salta di 2, deve arrivare a un valore di 10 per fare 5 loops
  up(i, col="red")
  right(1, col="blue")
  down(i,col="red")
}

# Image 5: Colored Spiral

pen_x <- 0
pen_y <- 0

right <- function(length = i, col) {
  new_x <- pen_x + length
  segments(pen_x, pen_y, new_x, pen_y, col=col)
  pen_x <<- new_x }
up <- function(length = i+0.5, col) {
  new_y <- pen_y + length
  segments(pen_x, pen_y, pen_x, new_y, col=col)
  pen_y <<- new_y }
down <- function(length = i+1.5, col) {
  new_y <- pen_y - length
  segments(pen_x, pen_y, pen_x, new_y, col=col)
  pen_y <<- new_y }
left <- function(length = i+1, col) {
  new_x <- pen_x - length
  segments(pen_x, pen_y, new_x, pen_y, col=col)
  pen_x <<- new_x }

new_canvas <- function() {  #resets the pen to the origin and sets up a new plotting window
  pen_x <<- 0
  pen_y <<- 0
  plot(0, 0, xlim = c(-20, 25), ylim = c(-10, 10), type = "n", 
       asp = 1, axes=F, ylab="", xlab="") }

new_canvas()
for (i in seq(1,32, by=2)) {
  if (i%%4 == 1) {col <- "orange"} else {col <- "purple"}
  right(i, col) # mettiamo i =1 -> la prima linea è lunga 1
  up(i+0.5, col) # la seconda linea è lunga 1.5
  left(i+1,col) # la terza linea è lunga 2
  down(i+1.5, col) # la quarta linea è lunga 2.5 -> il prossimo loop deve iniziare con una lunghezza di 3 quindi (visto che i iniziale era 1) la prossima i (che sarebbe l inizio del secondo loop) deve essere 3 -> lo step è di 2 (by=2)
  # quando i = 1 / 5 / 9 / 13 ... (quindi se divido per un multiplo di 4 ho un resto di 1) le linee devono essere arancioni, mentre se i = 3 / 7 / 11 ... devono essere viola
}

# Image 6: Colorful Comb

pen_x <- 0
pen_y <- 0

right <- function(length = i, col = "black") {
  new_x <- pen_x + length
  segments(pen_x, pen_y, new_x, pen_y, col=col)
  pen_x <<- new_x }
up <- function(length = i, col) {
  new_y <- pen_y + length
  segments(pen_x, pen_y, pen_x, new_y, col=col)
  pen_y <<- new_y }
down <- function(length = i, col) {
  new_y <- pen_y - length
  segments(pen_x, pen_y, pen_x, new_y, col=col)
  pen_y <<- new_y }

new_canvas <- function() {  #resets the pen to the origin and sets up a new plotting window
  pen_x <<- 0
  pen_y <<- 0
  plot(0, 0, xlim = c(-10, 25), ylim = c(-10, 10), type = "n", 
       asp = 1, axes=F, ylab="", xlab="") }

new_canvas()
for (i in 1:6) {
  if(i%%2 == 1) {col <- "gold"} else {col <- "darkgreen"} # se è un numero dispari (quindi se divido per un multiplo di 2 mi dà un resto di 1) il colore è giallo
  up(i, col)
  down(i, col)
  right(2, col="black")
}

# Image 7: Coloreful Zig-Zag with while-loop

pen_x <- 0
pen_y <- 0

right <- function(length = 1, col = "black") {
  new_x <- pen_x + length
  segments(pen_x, pen_y, new_x, pen_y, col=col)
  pen_x <<- new_x }
up <- function(length = i+1, col = "red") {
  new_y <- pen_y + length
  segments(pen_x, pen_y, pen_x, new_y, col=col)
  pen_y <<- new_y }
down <- function(length = i, col = "blue") {
  new_y <- pen_y - length
  segments(pen_x, pen_y, pen_x, new_y, col=col)
  pen_y <<- new_y }

new_canvas <- function() {  #resets the pen to the origin and sets up a new plotting window
  pen_x <<- 0
  pen_y <<- 0
  plot(0, 0, xlim = c(-10, 25), ylim = c(-10, 10), type = "n", 
       asp = 1, axes=F, ylab="", xlab="") }

new_canvas()
i <- 1
while (i <= 8) {
  down(i, col="blue")
  right(1, col="black")
  up(i+1, col="red")
  right(1, col="black")
  i <- i+2
}
