# ---- make_data.R ----
make_data <- function() {
  set.seed(42)
  n <- 1000
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- runif(n, min = 0, max = 100)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 5)
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analyze_block_1.R ----
analyze_block_1 <- function(d) {
  summary(d$x1)
}

# ---- analyze_block_2.R ----
analyze_block_2 <- function(d) {
  sd(d$x2)
}

# ---- analyze_block_3.R ----
analyze_block_3 <- function(d) {
  table(d$g)
}

# ---- analyze_block_4.R ----
analyze_block_4 <- function(d) {
  cor(d$x1, d$y)
}

# ---- analyze_block_5.R ----
analyze_block_5 <- function(d) {
  lm(y ~ x1 + x2, data = d)$coefficients
}

# ---- analyze_block_6.R ----
analyze_block_6 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

# ---- analyze_block_7.R ----
analyze_block_7 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

# ---- analyze_block_8.R ----
analyze_block_8 <- function(d) {
  range(d$x3, na.rm = TRUE)
}

# ---- analyze_block_9.R ----
analyze_block_9 <- function(d) {
  quantile(d$x3, probs = c(0.25, 0.75), na.rm = TRUE)
}

# ---- analyze_block_10.R ----
analyze_block_10 <- function(d) {
  sum(d$x3 > 1, na.rm = TRUE)
}

# ---- analyze_block_11.R ----
analyze_block_11 <- function(d) {
  mean(d$y[d$g == "A"])
}

# ---- analyze_block_12.R ----
analyze_block_12 <- function(d) {
  sd(d$y[d$g == "B"])
}

# ---- analyze_block_13.R ----
analyze_block_13 <- function(d) {
  cor(d$x1, d$x2)
}

# ---- analyze_block_14.R ----
analyze_block_14 <- function(d) {
  lm(y ~ x1 + g, data = d)$coefficients
}

# ---- analyze_block_15.R ----
analyze_block_15 <- function(d) {
  mean(d$y[d$x1 > 60])
}

# ---- analyze_block_16.R ----
analyze_block_16 <- function(d) {
  sd(d$y[d$x2 < 50])
}

# ---- analyze_block_17.R ----
analyze_block_17 <- function(d) {
  tapply(d$y, d$g, mean)
}

# ---- analyze_block_18.R ----
analyze_block_18 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z), mnz = mean(z))
}

# ---- analyze_block_19.R ----
analyze_block_19 <- function(d) {
  sum(d$x1 > 1)
}

# ---- analyze_block_20.R ----
analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(residuals(m)^2)), r2 = summary(m)$r.squared)
}

# ---- analyze_block_21.R ----
analyze_block_21 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

# ---- analyze_block_22.R ----
analyze_block_22 <- function(d) {
  tapply(d$y, d$g, mean)
}

# ---- analyze_block_23.R ----
analyze_block_23 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z), mnz = mean(z))
}

# ---- analyze_block_24.R ----
analyze_block_24 <- function(d) {
  sum(d$x1 > 1)
}

# ---- analyze_block_25.R ----
analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(residuals(m)^2)), r2 = summary(m)$r.squared)
}

# ---- analyze_block_26.R ----
analyze_block_26 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

# ---- analyze_block_27.R ----
analyze_block_27 <- function(d) {
  tapply(d$y, d$g, mean)
}

# ---- analyze_block_28.R ----
analyze_block_28 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z), mnz = mean(z))
}

# ---- analyze_block_29.R ----
analyze_block_29 <- function(d) {
  sum(d$x1 > 1)
}

# ---- analyze_block_30.R ----
analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(residuals(m)^2)), r2 = summary(m)$r.squared)
}

# ---- analyze_block_31.R ----
analyze_block_31 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

# ---- analyze_block_32.R ----
analyze_block_32 <- function(d) {
  tapply(d$y, d$g, mean)
}

# ---- analyze_block_33.R ----
analyze_block_33 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z), mnz = mean(z))
}

# ---- analyze_block_34.R ----
analyze_block_34 <- function(d) {
  sum(d$x1 > 1)
}

# ---- analyze_block_35.R ----
analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(residuals(m)^2)), r2 = summary(m)$r.squared)
}

# ---- analyze_block_36.R ----
analyze_block_36 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

# ---- analyze_block_37.R ----
analyze_block_37 <- function(d) {
  tapply(d$y, d$g, mean)
}

# ---- analyze_block_38.R ----
analyze_block_38 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z), mnz = mean(z))
}

# ---- analyze_block_39.R ----
analyze_block_39 <- function(d) {
  sum(d$x1 > 1)
}

# ---- analyze_block_40.R ----
analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(residuals(m)^2)), r2 = summary(m)$r.squared)
}

# ---- analyze_block_41.R ----
analyze_block_41 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

# ---- analyze_block_42.R ----
analyze_block_42 <- function(d) {
  tapply(d$y, d$g, mean)
}

# ---- analyze_block_43.R ----
analyze_block_43 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z), mnz = mean(z))
}

# ---- analyze_block_44.R ----
analyze_block_44 <- function(d) {
  sum(d$x1 > 1)
}

# ---- analyze_block_45.R ----
analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(residuals(m)^2)), r2 = summary(m)$r.squared)
}

# ---- analyze_block_46.R ----
analyze_block_46 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

# ---- analyze_block_47.R ----
analyze_block_47 <- function(d) {
  tapply(d$y, d$g, mean)
}

# ---- analyze_block_48.R ----
analyze_block_48 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z), mnz = mean(z))
}

# ---- analyze_block_49.R ----
analyze_block_49 <- function(d) {
  sum(d$x1 > 1)
}

# ---- analyze_block_50.R ----
analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(residuals(m)^2)), r2 = summary(m)$r.squared)
}
