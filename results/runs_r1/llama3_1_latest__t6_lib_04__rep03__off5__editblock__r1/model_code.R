<<<<<<< analyze_block_6
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 6]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
analyze_block_6 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 6]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
>>>>>>> analyze_block_6

<<<<<<< analyze_block_12
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 12]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_12

<<<<<<< analyze_block_34
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 34]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_34

<<<<<<< analyze_block_78
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 78]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_78

<<<<<<< analyze_block_87
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 0)                 # [block 87]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
analyze_block_87 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 87]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
>>>>>>> analyze_block_87

<<<<<<< analyze_block_2
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 2]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_2

<<<<<<< analyze_block_11
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 11]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
analyze_block_11 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 11]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
>>>>>>> analyze_block_11

<<<<<<< analyze_block_5
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 5]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_5

<<<<<<< analyze_block_33
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 33]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_33

<<<<<<< analyze_block_10
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 10]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_10

<<<<<<< analyze_block_41
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 41]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
analyze_block_41 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 41]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
>>>>>>> analyze_block_41

<<<<<<< analyze_block_38
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 38]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_38

<<<<<<< analyze_block_46
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 46]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_46

<<<<<<< analyze_block_23
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 23]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_23

<<<<<<< analyze_block_19
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 19]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_19

<<<<<<< analyze_block_16
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 16]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
analyze_block_16 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 16]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
>>>>>>> analyze_block_16

<<<<<<< analyze_block_13
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 13]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_13

<<<<<<< analyze_block_30
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 30]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_30

<<<<<<< analyze_block_17
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 17]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_17

<<<<<<< analyze_block_14
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 14]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
analyze_block_14 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 14]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
>>>>>>> analyze_block_14

<<<<<<< analyze_block_21
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 21]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_21

<<<<<<< analyze_block_28
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 28]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_28

<<<<<<< analyze_block_18
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 18]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_18

<<<<<<< analyze_block_15
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 15]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
analyze_block_15 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 15]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
>>>>>>> analyze_block_15

<<<<<<< analyze_block_32
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 32]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_32

<<<<<<< analyze_block_39
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 39]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_39

<<<<<<< analyze_block_22
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 22]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_22

<<<<<<< analyze_block_20
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 20]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
analyze_block_20 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 20]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
>>>>>>> analyze_block_20

<<<<<<< analyze_block_36
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 36]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_36

<<<<<<< analyze_block_37
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 37]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_37

<<<<<<< analyze_block_43
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 43]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_43

<<<<<<< analyze_block_44
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 44]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_44

<<<<<<< analyze_block_51
# how many observations have x1 greater than 1
cnt <- sum(d$x1 > 1)                 # [block 51]
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
=======
analyze_block_51 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 51]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
>>>>>>> analyze_block_51

<<<<<<< analyze_block_48
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 48]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_48

<<<<<<< analyze_block_49
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 49]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_49

<<<<<<< analyze_block_56
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 56]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_56

<<<<<<< analyze_block_53
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 53]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_53

<<<<<<< analyze_block_54
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 54]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_54

<<<<<<< analyze_block_59
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 59]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_59

<<<<<<< analyze_block_55
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 55]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_55

<<<<<<< analyze_block_60
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 60]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_60

<<<<<<< analyze_block_61
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 61]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_61

<<<<<<< analyze_block_57
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 57]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_57

<<<<<<< analyze_block_62
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 62]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_62

<<<<<<< analyze_block_63
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 63]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_63

<<<<<<< analyze_block_58
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 58]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_58

<<<<<<< analyze_block_64
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 64]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_64

<<<<<<< analyze_block_65
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 65]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_65

<<<<<<< analyze_block_60
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 60]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_60

<<<<<<< analyze_block_66
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 66]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_66

<<<<<<< analyze_block_67
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 67]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_67

<<<<<<< analyze_block_69
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 69]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_69

<<<<<<< analyze_block_70
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 70]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_70

<<<<<<< analyze_block_71
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 71]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_71

<<<<<<< analyze_block_72
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 72]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_72

<<<<<<< analyze_block_73
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 73]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_73

<<<<<<< analyze_block_74
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 74]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_74

<<<<<<< analyze_block_75
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 75]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_75

<<<<<<< analyze_block_76
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 76]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_76

<<<<<<< analyze_block_77
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 77]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_77

<<<<<<< analyze_block_78
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 78]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_78

<<<<<<< analyze_block_79
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 79]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_79

<<<<<<< analyze_block_80
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 80]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_80

<<<<<<< analyze_block_81
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 81]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_81

<<<<<<< analyze_block_82
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 82]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_82

<<<<<<< analyze_block_83
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 83]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_83

<<<<<<< analyze_block_84
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 84]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_84

<<<<<<< analyze_block_85
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 85]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_85

<<<<<<< analyze_block_86
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 86]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_86

<<<<<<< analyze_block_87
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 87]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_87

<<<<<<< analyze_block_88
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 88]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_88

<<<<<<< analyze_block_89
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 89]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_89

<<<<<<< analyze_block_90
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 90]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_90

<<<<<<< analyze_block_91
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 91]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_91

<<<<<<< analyze_block_92
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 92]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_92

<<<<<<< analyze_block_93
# two-predictor linear model and its in-sample RMSE
m <- lm(y ~ x1 + x2, data = d)       # [block 93]
preds <- predict(m)
resid <- d$y - preds
rmse  <- sqrt(mean(resid^2))
r2    <- summary(m)$r.squared
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> analyze_block_93

<<<<<<< analyze_block_94
# average of x3, which contains missing values
mu <- mean(d$x3, na.rm = TRUE)       # [block 94]
sdv <- sd(d$x3, na.rm = TRUE)
rng <- range(d$x3, na.rm = TRUE)
list(mu = mu, sdv = sdv, rng = rng)
>>>>>>> analyze_block_94

<<<<<<< analyze_block_95
# group-wise summary of y by factor g
gm <- tapply(d$y, d$g, mean)         # [block 95]
counts <- table(d$g)
list(gm = gm, counts = counts)
>>>>>>> analyze_block_95
