# ---- functions ----
make_data <- function() {
  n <- 200
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n),
    x4 = rnorm(n)
  )
  d$y <- 2*d$x1 + d$x2 - 0.5*d$x3 + rnorm(n, sd = 0.5)
  d$g <- sample(c("A", "B", "C"), n, replace = TRUE)
  d$x3[sample(1:n, 20)] <- NA  # introduce some missingness
  return(d)
}

analyze_block_1 <- function(d) {
  return(mean(d$x1))
}

analyze_block_2 <- function(d) {
  return(sd(d$x2))
}

analyze_block_3 <- function(d) {
  return(cor(d$x1, d$x2))
}

analyze_block_4 <- function(d) {
  return(summary(d$x3))
}

analyze_block_5 <- function(d) {
  return(table(d$g))
}

analyze_block_6 <- function(d) {
  return(mean(d$y))
}

analyze_block_7 <- function(d) {
  return(sd(d$y))
}

analyze_block_8 <- function(d) {
  return(cor(d$x1, d$y))
}

analyze_block_9 <- function(d) {
  return(cor(d$x2, d$y))
}

analyze_block_10 <- function(d) {
  return(cor(d$x3, d$y))
}

analyze_block_11 <- function(d) {
  return(summary(lm(y ~ x1, data = d)))
}

analyze_block_12 <- function(d) {
  return(summary(lm(y ~ x2, data = d)))
}

analyze_block_13 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d)))
}

analyze_block_14 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_15 <- function(d) {
  return(table(d$g, useNA = "ifany"))
}

analyze_block_16 <- function(d) {
  return(mean(d$y[d$g == "A"]))
}

analyze_block_17 <- function(d) {
  return(mean(d$y[d$g == "B"]))
}

analyze_block_18 <- function(d) {
  return(mean(d$y[d$g == "C"]))
}

analyze_block_19 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d[d$g == "A"])))
}

analyze_block_20 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d[d$g == "B"])))
}

analyze_block_21 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d[d$g == "C"])))
}

analyze_block_22 <- function(d) {
  return(mean(d$x1, na.rm = TRUE))
}

analyze_block_23 <- function(d) {
  return(mean(d$x2, na.rm = TRUE))
}

analyze_block_24 <- function(d) {
  return(mean(d$x3, na.rm = TRUE))
}

analyze_block_25 <- function(d) {
  return(mean(d$x4, na.rm = TRUE))
}

analyze_block_26 <- function(d) {
  return(sum(is.na(d$x3)))
}

analyze_block_27 <- function(d) {
  return(sd(d$x1, na.rm = TRUE))
}

analyze_block_28 <- function(d) {
  return(sd(d$x2, na.rm = TRUE))
}

analyze_block_29 <- function(d) {
  return(sd(d$x3, na.rm = TRUE))
}

analyze_block_30 <- function(d) {
  return(sd(d$x4, na.rm = TRUE))
}

analyze_block_31 <- function(d) {
  return(cor(d$x1, d$y, use = "complete.obs"))
}

analyze_block_32 <- function(d) {
  return(cor(d$x2, d$y, use = "complete.obs"))
}

analyze_block_33 <- function(d) {
  return(cor(d$x3, d$y, use = "complete.obs"))
}

analyze_block_34 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit)))
}

analyze_block_35 <- function(d) {
  return(sum(d$x1 > 1))
}

analyze_block_36 <- function(d) {
  return(summary(d$x1[d$g == "A"]))
}

analyze_block_37 <- function(d) {
  return(summary(d$x1[d$g == "B"]))
}

analyze_block_38 <- function(d) {
  return(summary(d$x1[d$g == "C"]))
}

analyze_block_39 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d[d$x1 > 0])))
}

analyze_block_40 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d[d$x2 > 0])))
}

analyze_block_41 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d[d$x3 > 0])))
}

analyze_block_42 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d[d$x4 > 0])))
}

analyze_block_43 <- function(d) {
  return(mean(d$y[d$x1 > 0]))
}

analyze_block_44 <- function(d) {
  return(mean(d$y[d$x2 > 0]))
}

analyze_block_45 <- function(d) {
  return(mean(d$y[d$x3 > 0]))
}

analyze_block_46 <- function(d) {
  return(mean(d$y[d$x4 > 0]))
}

analyze_block_47 <- function(d) {
  return(summary(lm(y ~ x1 * x2, data = d)))
}

analyze_block_48 <- function(d) {
  return(tapply(d$y, d$g, mean))
}

analyze_block_49 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d[d$g == "A"])))
}

analyze_block_50 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d[d$g == "B"])))
}

analyze_block_51 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d[d$g == "C"])))
}

analyze_block_52 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x1:x2, data = d)))
}

analyze_block_53 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x1:x2, data = d[d$g == "A"])))
}

analyze_block_54 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x1:x2, data = d[d$g == "B"])))
}

analyze_block_55 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x1:x2, data = d[d$g == "C"])))
}

analyze_block_56 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3 + x1:x2, data = d)))
}

analyze_block_57 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3 + x1:x2, data = d[d$g == "A"])))
}

analyze_block_58 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3 + x1:x2, data = d[d$g == "B"])))
}

analyze_block_59 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3 + x1:x2, data = d[d$g == "C"])))
}

analyze_block_60 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3 + x4 + x1:x2 + x1:x3 + x1:x4 + x2:x3 + x2:x4 + x3:x4, data = d)))
}

# ---- main ----
set.seed(123)
d <- make_data()

# Apply the analysis functions
results <- list()
for (i in 1:60) {
  results[[i]] <- analyze_block_i <- get(paste0("analyze_block_", i))(d)
}

# Print the results (optional)
# for (i in 1:60) {
#   print(paste("Block", i, ":"))
#   print(results[[i]])
#   print("---")
# }
