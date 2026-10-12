<<<<<<< make_data
x3 <- rnorm(n)
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 5]
>>>>>>> REPLACE

<<<<<<< analyze_block_25
mu <- mean(d$x3)                     # [block 25]
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 25]
>>>>>>> REPLACE

<<<<<<< analyze_block_38
cnt <- sum(d$x1 > 0)
>>>>>>> 
analyze_block_38 <- function(d){
  cnt <- sum(d$x1 > 1)                 # [block 38]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

<<<<<<< analyze_block_53
cnt <- sum(d$x1 > 0)
>>>>>>> 
analyze_block_53 <- function(d){
  cnt <- sum(d$x1 > 1)                 # [block 53]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
