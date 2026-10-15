# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_06/seed.R`
Exported: deterministic (generated)


<<<<<<< analyze_block_20
cnt <- sum(d$x1 > 0)                 # [block 20]
=======
cnt <- sum(d$x1 > 1)                 # [block 20]
>>>>>>> REPLACE


<<<<<<< analyze_block_37
mu <- mean(d$x3)                     # [block 37]
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 37]
>>>>>>> REPLACE


<<<<<<< analyze_block_59
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 59]
=======
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 59]
>>>>>>> REPLACE


<<<<<<< analyze_block_65
cnt <- sum(d$x1 > 0)                 # [block 65]
=======
cnt <- sum(d$x1 > 1)                 # [block 65]
>>>>>>> REPLACE


<<<<<<< analyze_block_92
mu <- mean(d$x3)                     # [block 92]
=======
mu <- mean(d$x3, na.rm = TRUE)       # [block 92]
>>>>>>> REPLACE
