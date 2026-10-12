<<<<<<< block_1_model
m <- lm(y ~ x1, data = d)
=======
m <- lm(y ~ x1 + x2, data = d)
>>>>>>> block_1_model

<<<<<<< block_5_count
cnt <- sum(d$x1 > 0)
>>>>>>> block_5_count
< <<<<<<< block_5_count
sum(d$x1 > 1)
>>>>>>>

<<<<<<< block_6_model
m <- lm(y ~ x1, data = d)
>>>>>>> block_6_model
< <<<<<<< block_6_model
m <- lm(y ~ x1 + x2, data = d)
>>>>>>>

<<<<<<< block_7_mean
mu <- mean(d$x3)
>>>>>>> block_7_mean
< <<<<<<< block_7_mean
mu <- mean(d$x3, na.rm = TRUE)
>>>>>>>
