# ---- data generation ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- rnorm(n, mean = 3, sd = 1.5)
  y <- 2 * x1 + 1.5 * x2 + rnorm(n, mean = 0, sd = 1)
  x3 <- rnorm(n, mean = 4, sd = 1) # some values will be NA
  x3[sample(1:n, n/10)] <- NA # introduce missing values in x3
  
  data.frame(x1 = x1, x2 = x2, y = y, x3 = x3)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_3 <- function(d) {
  list(correlation_xy = cor(d$x1, d$y))
}

analyze_block_4 <- function(d) {
  list(summary_stats_x1 = summary(d$x1))
}

analyze_block_5 <- function(d) {
  list(summary_stats_y = summary(d$y))
}

analyze_block_6 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_7 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_8 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_9 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_10 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_11 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_12 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_13 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_14 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_15 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_16 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_17 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_18 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_19 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_20 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_21 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_22 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_23 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_24 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_25 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_26 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_27 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_28 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_29 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_30 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_31 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_32 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_33 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_34 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_35 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_36 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_37 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_38 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_39 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_40 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_41 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_42 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_43 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_44 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_45 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_46 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_47 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_48 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_49 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}

analyze_block_50 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

# ---- driver code ----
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
  analyze_block_40(d),
  analyze_block_41(d),
  analyze_block_42(d),
  analyze_block_43(d),
  analyze_block_44(d),
  analyze_block_45(d),
  analyze_block_46(d),
  analyze_block_47(d),
  analyze_block_48(d),
  analyze_block_49(d),
  analyze_block_50(d)
)

# Print the results
print(res_list)
