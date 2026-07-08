# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + 3*x2 - 1*x3 + rnorm(n, 0, 2)
  d <- data.frame(y = y, x1 = x1, x2 = x2, x3 = x3)
  return(d)
}

analyze_block_1 <- function(d) {
  return(summary(lm(y ~ x1, data = d)))
}

analyze_block_2 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d)))
}

analyze_block_3 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_4 <- function(d) {
  return(cor(d[, c("x1", "x2", "x3")]))
}

analyze_block_5 <- function(d) {
  return(table(is.na(d$x3)))
}

analyze_block_6 <- function(d) {
  return(mean(d$y))
}

analyze_block_7 <- function(d) {
  return(sd(d$y))
}

analyze_block_8 <- function(d) {
  return(range(d$y))
}

analyze_block_9 <- function(d) {
  return(quantile(d$y, probs = c(0.25, 0.5, 0.75)))
}

analyze_block_10 <- function(d) {
  return(hist(d$y, breaks = 10))
}

analyze_block_11 <- function(d) {
  return(plot(d$x1, d$y))
}

analyze_block_12 <- function(d) {
  return(plot(d$x2, d$y))
}

analyze_block_13 <- function(d) {
  return(plot(d$x3, d$y))
}

analyze_block_14 <- function(d) {
  return(pairs(d[, c("x1", "x2", "x3", "y")]))
}

analyze_block_15 <- function(d) {
  return(boxplot(d$y ~ d$x1))
}

analyze_block_16 <- function(d) {
  return(boxplot(d$y ~ d$x2))
}

analyze_block_17 <- function(d) {
  return(boxplot(d$y ~ d$x3))
}

analyze_block_18 <- function(d) {
  return(summary(lm(y ~ x1, data = d)))
}

analyze_block_19 <- function(d) {
  return(summary(lm(y ~ x2, data = d)))
}

analyze_block_20 <- function(d) {
  return(summary(lm(y ~ x3, data = d)))
}

analyze_block_21 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d)))
}

analyze_block_22 <- function(d) {
  return(summary(lm(y ~ x1 + x3, data = d)))
}

analyze_block_23 <- function(d) {
  return(summary(lm(y ~ x2 + x3, data = d)))
}

analyze_block_24 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Corrected: use sd instead of var
  return(summary(z))
}

analyze_block_26 <- function(d) {
  return(sum(is.na(d$x3)))
}

analyze_block_27 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d)))
}

analyze_block_28 <- function(d) {
  return(mean(d$x3, na.rm = TRUE))
}

analyze_block_29 <- function(d) {
  return(sd(d$x3, na.rm = TRUE))
}

analyze_block_30 <- function(d) {
  return(range(d$x3, na.rm = TRUE))
}

analyze_block_31 <- function(d) {
  return(quantile(d$x3, probs = c(0.25, 0.5, 0.75), na.rm = TRUE))
}

analyze_block_32 <- function(d) {
  return(hist(d$x3, breaks = 10, na.rm = TRUE))
}

analyze_block_33 <- function(d) {
  return(plot(d$x1, d$x3, na.rm = TRUE))
}

analyze_block_34 <- function(d) {
  return(plot(d$x2, d$x3, na.rm = TRUE))
}

analyze_block_35 <- function(d) {
  return(pairs(d[, c("x1", "x2", "x3")]))
}

analyze_block_36 <- function(d) {
  return(boxplot(d$y ~ d$x1))
}

analyze_block_37 <- function(d) {
  return(boxplot(d$y ~ d$x2))
}

analyze_block_38 <- function(d) {
  return(boxplot(d$y ~ d$x3))
}

analyze_block_39 <- function(d) {
  return(summary(lm(y ~ x1, data = d)))
}

analyze_block_40 <- function(d) {
  return(summary(lm(y ~ x2, data = d)))
}

analyze_block_41 <- function(d) {
  return(summary(lm(y ~ x3, data = d)))
}

analyze_block_42 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d)))
}

analyze_block_43 <- function(d) {
  return(summary(lm(y ~ x1 + x3, data = d)))
}

analyze_block_44 <- function(d) {
  return(summary(lm(y ~ x2 + x3, data = d)))
}

analyze_block_45 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_46 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Corrected: use sd instead of var
  return(summary(z))
}

analyze_block_47 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d)))
}

analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE) # Corrected: use na.rm = TRUE
  return(mu)
}

analyze_block_49 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Corrected: use sd instead of var
  return(summary(z))
}

analyze_block_51 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d)))
}

analyze_block_52 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d)))
}

analyze_block_53 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_54 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_55 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Corrected: use sd instead of var
  return(summary(z))
}

# ---- main ----
set.seed(123)
d <- make_data()

# Run the analyses
results <- list()
for (i in 1:55) {
  results[[i]] <- get(paste0("analyze_block_", i))(d)
}
