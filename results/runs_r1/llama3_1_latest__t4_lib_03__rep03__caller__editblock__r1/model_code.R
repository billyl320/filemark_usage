<<<<<<< make_data
x3[seq(1, n, by = 10)] <- NA            # inject missingness
=======
x3[seq(1, n, by = 10)] <- NA; x3[is.na(x3)] <- NA            # inject missingness
>>>>>>> REPLACE

<<<<<<< analyze_block_5
mu <- mean(d$x3)                     # [block 5]
>>>>>>> REPLACE
mu <- mean(d$x3, na.rm = TRUE)

<<<<<<< analyze_block_6
gm <- tapply(d$y, d$g, median)       # [block 6]
>>>>>>> REPLACE
gm <- tapply(d$y, d$g, mean)

<<<<<<< analyze_block_9
m <- lm(y ~ x1, data = d)            # [block 9]
>>>>>>> REPLACE
m <- lm(y ~ x1 + x2, data = d)

<<<<<<< analyze_block_12
z <- (d$x1 - mean(d$x1)) / var(d$x1)
>>>>>>> REPLACE
z <- (d$x1 - mean(d$x1)) / sd(d$x1)

<<<<<<< analyze_block_18
analyze_block_18 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 18]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
