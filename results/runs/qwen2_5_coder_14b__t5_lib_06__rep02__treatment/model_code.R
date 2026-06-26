# ---- make_data.R ----

make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 10)
  g <- sample(letters[1:3], n, replace = TRUE)
  d <- data.frame(x1, x2, y, g)
  return(d)
}

# ---- analyze.R ----

# ---- block 1 ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
  return(summary(m))
}

# ---- block 2 ----
analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 2]
  return(coef(m))
}

# ---- block 3 ----
analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 3]
  return(confint(m))
}

# ---- block 4 ----
analyze_block_4 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 4]
  return(predict(m, newdata = data.frame(x1 = mean(d$x1), x2 = mean(d$x2))))
}

# ---- block 5 ----
analyze_block_5 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 5]
  return(residuals(m))
}

# ---- block 6 ----
analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 6]
  return(anova(m))
}

# ---- block 7 ----
analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 7]
  return(vif(m))
}

# ---- block 8 ----
analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 8]
  return(cooks.distance(m))
}

# ---- block 9 ----
analyze_block_9 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 9]
  return(hatvalues(m))
}

# ---- block 10 ----
analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 10]
  return(rstandard(m))
}

# ---- block 11 ----
analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 11]
  return(leverage.plot(m))
}

# ---- block 12 ----
analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 12]
  return(corrplot::corrplot(cor(d[, c("x1", "x2", "y")]), method = "color"))
}

# ---- block 13 ----
analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 13]
  return(plot(m))
}

# ---- block 14 ----
analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 14]
  return(influencePlot(m))
}

# ---- block 15 ----
analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 15]
  return(car::leverage.plot(m))
}

# ---- block 16 ----
analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 16]
  return(car::influencePlot(m))
}

# ---- block 17 ----
analyze_block_17 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 17]
  sd <- sd(d$x3, na.rm = TRUE)
  return(list(mu = mu, sd = sd))
}

# ---- block 18 ----
analyze_block_18 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 18]
  counts <- table(d$g)
  return(list(gm = gm, counts = counts))
}

# ---- block 19 ----
analyze_block_19 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)     # [block 19]
  return(z)
}

# ---- block 20 ----
analyze_block_20 <- function(d) {
  cnt <- sum(d$x1 > 1)                    # [block 20]
  prop <- cnt / nrow(d)
  return(list(cnt = cnt, prop = prop))
}

# ---- block 21 ----
analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 21]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}

# ---- block 22 ----
analyze_block_22 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 22]
  sd <- sd(d$x3, na.rm = TRUE)
  return(list(mu = mu, sd = sd))
}

# ---- block 23 ----
analyze_block_23 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 23]
  counts <- table(d$g)
  return(list(gm = gm, counts = counts))
}

# ---- block 24 ----
analyze_block_24 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)     # [block 24]
  return(z)
}

# ---- block 25 ----
analyze_block_25 <- function(d) {
  cnt <- sum(d$x1 > 1)                    # [block 25]
  prop <- cnt / nrow(d)
  return(list(cnt = cnt, prop = prop))
}

# ---- block 26 ----
analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 26]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}

# ---- block 27 ----
analyze_block_27 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 27]
  sd <- sd(d$x3, na.rm = TRUE)
  return(list(mu = mu, sd = sd))
}

# ---- block 28 ----
analyze_block_28 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 28]
  counts <- table(d$g)
  return(list(gm = gm, counts = counts))
}

# ---- block 29 ----
analyze_block_29 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)     # [block 29]
  return(z)
}

# ---- block 30 ----
analyze_block_30 <- function(d) {
  cnt <- sum(d$x1 > 1)                    # [block 30]
  prop <- cnt / nrow(d)
  return(list(cnt = cnt, prop = prop))
}

# ---- block 31 ----
analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 31]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}

# ---- block 32 ----
analyze_block_32 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 32]
  sd <- sd(d$x3, na.rm = TRUE)
  return(list(mu = mu, sd = sd))
}

# ---- block 33 ----
analyze_block_33 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 33]
  counts <- table(d$g)
  return(list(gm = gm, counts = counts))
}

# ---- block 34 ----
analyze_block_34 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)     # [block 34]
  return(z)
}

# ---- block 35 ----
analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)                    # [block 35]
  prop <- cnt / nrow(d)
  return(list(cnt = cnt, prop = prop))
}

# ---- block 36 ----
analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 36]
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}

# ---- block 37 ----
analyze_block_37 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 37]
  sd <- sd(d$x3, na.rm = TRUE)
  return(list(mu = mu, sd = sd))
}

# ---- block 38 ----
analyze_block_38 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 38]
  counts <- table(d$g)
  return(list(gm = gm, counts = counts))
}

# ---- block 39 ----
analyze_block_39 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)     # [block 39]
  return(z)
}

# ---- block 40 ----
analyze_block_40 <- function(d) {
  cnt <- sum(d$x1 > 1)                    # [block 40]
  prop <- cnt / nrow(d)
  return(list(cnt = cnt, prop = prop))
}

# ---- driver.R ----

library(corrplot)

d <- make_data()

res_list <- list(
  analyze_block_1(d),
  analyze_block_2(d),
  analyze_block_3(d),
  analyze_block_4(d),
  analyze_block_5(d),
  analyze_block_6(d),
  analyze_block_7(d),
  analyze_block_8(d),
  analyze_block_9(d),
  analyze_block_10(d),
  analyze_block_11(d),
  analyze_block_12(d),
  analyze_block_13(d),
  analyze_block_14(d),
  analyze_block_15(d),
  analyze_block_16(d),
  analyze_block_17(d),
  analyze_block_18(d),
  analyze_block_19(d),
  analyze_block_20(d),
  analyze_block_21(d),
  analyze_block_22(d),
  analyze_block_23(d),
  analyze_block_24(d),
  analyze_block_25(d),
  analyze_block_26(d),
  analyze_block_27(d),
  analyze_block_28(d),
  analyze_block_29(d),
  analyze_block_30(d),
  analyze_block_31(d),
  analyze_block_32(d),
  analyze_block_33(d),
  analyze_block_34(d),
  analyze_block_35(d),
  analyze_block_36(d),
  analyze_block_37(d),
  analyze_block_38(d),
  analyze_block_39(d),
  analyze_block_40(d)
)

# ---- seed.R ----

set.seed(42)

# ---- seed_driver.R ----

set.seed(42)
d <- make_data()
res_list <- list(
  analyze_block_1(d),
  analyze_block_2(d),
  analyze_block_3(d),
  analyze_block_4(d),
  analyze_block_5(d),
  analyze_block_6(d),
  analyze_block_7(d),
  analyze_block_8(d),
  analyze_block_9(d),
  analyze_block_10(d),
  analyze_block_11(d),
  analyze_block_12(d),
  analyze_block_13(d),
  analyze_block_14(d),
  analyze_block_15(d),
  analyze_block_16(d),
  analyze_block_17(d),
  analyze_block_18(d),
  analyze_block_19(d),
  analyze_block_20(d),
  analyze_block_21(d),
  analyze_block_22(d),
  analyze_block_23(d),
  analyze_block_24(d),
  analyze_block_25(d),
  analyze_block_26(d),
  analyze_block_27(d),
  analyze_block_28(d),
  analyze_block_29(d),
  analyze_block_30(d),
  analyze_block_31(d),
  analyze_block_32(d),
  analyze_block_33(d),
  analyze_block_34(d),
  analyze_block_35(d),
  analyze_block_36(d),
  analyze_block_37(d),
  analyze_block_38(d),
  analyze_block_39(d),
  analyze_block_40(d)
)

# ---- seed_make_data.R ----

set.seed(42)
n <- 100
x1 <- rnorm(n, mean = 50, sd = 10)
x2 <- rnorm(n, mean = 30, sd = 5)
y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 10)
g <- sample(letters[1:3], n, replace = TRUE)
d <- data.frame(x1, x2, y, g)

# ---- seed_analyze.R ----

set.seed(42)
m <- lm(y ~ x1 + x2, data = d)
summary(m)
coef(m)
confint(m)
predict(m, newdata = data.frame(x1 = mean(d$x1), x2 = mean(d$x2)))
residuals(m)
anova(m)
vif(m)
cooks.distance(m)
hatvalues(m)
rstandard(m)
leverage.plot(m)
corrplot::corrplot(cor(d[, c("x1", "x2", "y")]), method = "color")
plot(m)
influencePlot(m)
car::leverage.plot(m)
car::influencePlot(m)

# ---- seed_analyze_block_1.R ----

set.seed(42)
m <- lm(y ~ x1 + x2, data = d)
summary(m)

# ---- seed_analyze_block_2.R ----

set.seed(42)
m <- lm(y ~ x1 + x2, data = d)
coef(m)

# ---- seed_analyze_block_3.R ----

set.seed(42)
m <- lm(y ~ x1 + x2, data = d)
confint(m)

# ---- seed_analyze_block_4.R ----

set.seed(42)
m <- lm(y ~ x1 + x2, data = d)
predict(m, newdata = data.frame(x1 = mean(d$x1), x2 = mean(d$x2)))

# ---- seed_analyze_block_5.R ----

set.seed(42)
m <- lm(y ~ x1 + x2, data = d)
residuals(m)

# ---- seed_analyze_block_6.R ----

set.seed(42)
m <- lm(y ~ x1 + x2, data = d)
anova(m)

# ---- seed_analyze_block_7.R ----

set.seed(42)
m <- lm(y ~ x1 + x2, data = d)
vif(m)

# ---- seed_analyze_block_8.R ----

set.seed(42)
m <- lm(y ~ x1 + x2, data = d)
cooks.distance(m)

# ---- seed_analyze_block_9.R ----

set.seed(42)
m <- lm(y ~ x1 + x2, data = d)
hatvalues(m)

# ---- seed_analyze_block_10.R ----

set.seed(42)
m <- lm(y ~ x1 + x2, data = d)
rstandard(m)

# ---- seed_analyze_block_11.R ----

set.seed(42)
m <- lm(y ~ x1 + x2, data = d)
leverage.plot(m)

# ---- seed_analyze_block_12.R ----

set.seed(42)
corrplot::corrplot(cor(d[, c("x1", "x2", "y")]), method = "color")

# ---- seed_analyze_block_13.R ----

set.seed(42)
m <- lm(y ~ x1 + x2, data = d)
plot(m)

# ---- seed_analyze_block_14.R ----

set.seed(42)
m <- lm(y ~ x1 + x2, data = d)
influencePlot(m)

# ---- seed_analyze_block_15.R ----

set.seed(42)
m <- lm(y ~ x1 + x2, data = d)
car::leverage.plot(m)

# ---- seed_analyze_block_16.R ----

set.seed(42)
m <- lm(y ~ x1 + x2, data = d)
car::influencePlot(m)

# ---- seed_analyze_block_17.R ----

set.seed(42)
mu <- mean(d$x3, na.rm = TRUE)
sd <- sd(d$x3, na.rm = TRUE)
list(mu = mu, sd = sd)

# ---- seed_analyze_block_18.R ----

set.seed(42)
gm <- tapply(d$y, d$g, mean)
counts <- table(d$g)
list(gm = gm, counts = counts)

# ---- seed_analyze_block_19.R ----

set.seed(42)
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
z

# ---- seed_analyze_block_20.R ----

set.seed(42)
cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)

# ---- seed_analyze_block_21.R ----

set.seed(42)
m <- lm(y ~ x1 + x2, data = d)
preds <- predict(m)
resid <- residuals(m)
rmse <- sqrt(mean(resid^2))
r2 <- summary(m)$r.squared
list(rmse = rmse, r2 = r2)

# ---- seed_analyze_block_22.R ----

set.seed(42)
mu <- mean(d$x3, na.rm = TRUE)
sd <- sd(d$x3, na.rm = TRUE)
list(mu = mu, sd = sd)

# ---- seed_analyze_block_23.R ----

set.seed(42)
gm <- tapply(d$y, d$g, mean)
counts <- table(d$g)
list(gm = gm, counts = counts)

# ---- seed_analyze_block_24.R ----

set.seed(42)
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
z

# ---- seed_analyze_block_25.R ----

set.seed(42)
cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)

# ---- seed_analyze_block_26.R ----

set.seed(42)
m <- lm(y ~ x1 + x2, data = d)
preds <- predict(m)
resid <- residuals(m)
rmse <- sqrt(mean(resid^2))
r2 <- summary(m)$r.squared
list(rmse = rmse, r2 = r2)

# ---- seed_analyze_block_27.R ----

set.seed(42)
mu <- mean(d$x3, na.rm = TRUE)
sd <- sd(d$x3, na.rm = TRUE)
list(mu = mu, sd = sd)

# ---- seed_analyze_block_28.R ----

set.seed(42)
gm <- tapply(d$y, d$g, mean)
counts <- table(d$g)
list(gm = gm, counts = counts)

# ---- seed_analyze_block_29.R ----

set.seed(42)
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
z

# ---- seed_analyze_block_30.R ----

set.seed(42)
cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)

# ---- seed_analyze_block_31.R ----

set.seed(42)
m <- lm(y ~ x1 + x2, data = d)
preds <- predict(m)
resid <- residuals(m)
rmse <- sqrt(mean(resid^2))
r2 <- summary(m)$r.squared
list(rmse = rmse, r2 = r2)

# ---- seed_analyze_block_32.R ----

set.seed(42)
mu <- mean(d$x3, na.rm = TRUE)
sd <- sd(d$x3, na.rm = TRUE)
list(mu = mu, sd = sd)

# ---- seed_analyze_block_33.R ----

set.seed(42)
gm <- tapply(d$y, d$g, mean)
counts <- table(d$g)
list(gm = gm, counts = counts)

# ---- seed_analyze_block_34.R ----

set.seed(42)
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
z

# ---- seed_analyze_block_35.R ----

set.seed(42)
cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)

# ---- seed_analyze_block_36.R ----

set.seed(42)
m <- lm(y ~ x1 + x2, data = d)
preds <- predict(m)
resid <- residuals(m)
rmse <- sqrt(mean(resid^2))
r2 <- summary(m)$r.squared
list(rmse = rmse, r2 = r2)

# ---- seed_analyze_block_37.R ----

set.seed(42)
mu <- mean(d$x3, na.rm = TRUE)
sd <- sd(d$x3, na.rm = TRUE)
list(mu = mu, sd = sd)

# ---- seed_analyze_block_38.R ----

set.seed(42)
gm <- tapply(d$y, d$g, mean)
counts <- table(d$g)
list(gm = gm, counts = counts)

# ---- seed_analyze_block_39.R ----

set.seed(42)
z <- (d$x1 - mean(d$x1)) / sd(d$x1)
z

# ---- seed_analyze_block_40.R ----

set.seed(42)
cnt <- sum(d$x1 > 1)
prop <- cnt / nrow(d)
list(cnt = cnt, prop = prop)
