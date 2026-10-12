<<<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 20]
=======
  cnt <- sum(d$x1 > 1)                 # [block 20]
>>>>>>>>> REPLACE
<<<<<<<<< SEARCH
  mu <- mean(d$x3)                     # [block 37]
=======
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 37]
>>>>>>>>> REPLACE
<<<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 59]
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 59]
>>>>>>>>> REPLACE
<<<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 65]
=======
  cnt <- sum(d$x1 > 1)                 # [block 65]
>>>>>>>>> REPLACE
<<<<<<<<< SEARCH
  mu <- mean(d$x3)                     # [block 92]
=======
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 92]
>>>>>>>>> REPLACE
