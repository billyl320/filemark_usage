# ---- data generation ----
make_data <- function() {
  n <- sample(50:100, 1)
  x1 <- rnorm(n)
  x2 <- runif(n)
  y <- 2 + 3 * x1 - 4 * x2 + rnorm(n, sd = 2)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  
  # Introduce missing values in x3
  x3 <- x1 + x2
  x3[sample(1:n, round(0.1 * n))] <- NA
  
  data.frame(x1 = x1, x2 = x2, y = y, g = g, x3 = x3)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1, na.rm = TRUE), sd_x1 = sd(d$x1, na.rm = TRUE))
}

analyze_block_2 <- function(d) {
  list(min_y = min(d$y, na.rm = TRUE), max_y = max(d$y, na.rm = TRUE))
}

analyze_block_3 <- function(d) {
  list(mean_x2 = mean(d$x2, na.rm = TRUE), sd_x2 = sd(d$x2, na.rm = TRUE))
}

analyze_block_4 <- function(d) {
  list(cor_xy = cor(d$x1, d$y, use = "complete.obs"))
}

analyze_block_5 <- function(d) {
  list(mean_gA = mean(d$y[d$g == "A"], na.rm = TRUE),
       mean_gB = mean(d$y[d$g == "B"], na.rm = TRUE),
       mean_gC = mean(d$y[d$g == "C"], na.rm = TRUE))
}

analyze_block_6 <- function(d) {
  list(sd_x3 = sd(d$x3, na.rm = TRUE), n_missing_x3 = sum(is.na(d$x3)))
}

analyze_block_7 <- function(d) {
  list(mean_y_given_gA = mean(d$y[d$g == "A"], na.rm = TRUE),
       mean_y_given_gB = mean(d$y[d$g == "B"], na.rm = TRUE),
       mean_y_given_gC = mean(d$y[d$g == "C"], na.rm = TRUE))
}

analyze_block_8 <- function(d) {
  list(mean_x1_given_gA = mean(d$x1[d$g == "A"], na.rm = TRUE),
       mean_x1_given_gB = mean(d$x1[d$g == "B"], na.rm = TRUE),
       mean_x1_given_gC = mean(d$x1[d$g == "C"], na.rm = TRUE))
}

analyze_block_9 <- function(d) {
  list(mean_x2_given_gA = mean(d$x2[d$g == "A"], na.rm = TRUE),
       mean_x2_given_gB = mean(d$x2[d$g == "B"], na.rm = TRUE),
       mean_x2_given_gC = mean(d$x2[d$g == "C"], na.rm = TRUE))
}

analyze_block_10 <- function(d) {
  list(cor_x1_y_given_gA = cor(d$x1[d$g == "A"], d$y[d$g == "A"], use = "complete.obs"),
       cor_x1_y_given_gB = cor(d$x1[d$g == "B"], d$y[d$g == "B"], use = "complete.obs"),
       cor_x1_y_given_gC = cor(d$x1[d$g == "C"], d$y[d$g == "C"], use = "complete.obs"))
}

analyze_block_11 <- function(d) {
  list(cor_x2_y_given_gA = cor(d$x2[d$g == "A"], d$y[d$g == "A"], use = "complete.obs"),
       cor_x2_y_given_gB = cor(d$x2[d$g == "B"], d$y[d$g == "B"], use = "complete.obs"),
       cor_x2_y_given_gC = cor(d$x2[d$g == "C"], d$y[d$g == "C"], use = "complete.obs"))
}

analyze_block_12 <- function(d) {
  list(mean_x3_given_gA = mean(d$x3[d$g == "A"], na.rm = TRUE),
       mean_x3_given_gB = mean(d$x3[d$g == "B"], na.rm = TRUE),
       mean_x3_given_gC = mean(d$x3[d$g == "C"], na.rm = TRUE))
}

analyze_block_13 <- function(d) {
  list(sd_x3_given_gA = sd(d$x3[d$g == "A"], na.rm = TRUE),
       sd_x3_given_gB = sd(d$x3[d$g == "B"], na.rm = TRUE),
       sd_x3_given_gC = sd(d$x3[d$g == "C"], na.rm = TRUE))
}

analyze_block_14 <- function(d) {
  list(mean_y_given_x1_pos = mean(d$y[d$x1 > 0], na.rm = TRUE),
       mean_y_given_x1_neg = mean(d$y[d$x1 <= 0], na.rm = TRUE))
}

analyze_block_15 <- function(d) {
  list(cnt_x1_greater_than_1 = sum(d$x1 > 1, na.rm = TRUE))
}

analyze_block_16 <- function(d) {
  list(mean_y_given_gA_and_x1_pos = mean(d$y[d$g == "A" & d$x1 > 0], na.rm = TRUE),
       mean_y_given_gB_and_x1_pos = mean(d$y[d$g == "B" & d$x1 > 0], na.rm = TRUE),
       mean_y_given_gC_and_x1_pos = mean(d$y[d$g == "C" & d$x1 > 0], na.rm = TRUE))
}

analyze_block_17 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_18 <- function(d) {
  list(mean_y_given_gA = mean(d$y[d$g == "A"], na.rm = TRUE),
       mean_y_given_gB = mean(d$y[d$g == "B"], na.rm = TRUE),
       mean_y_given_gC = mean(d$y[d$g == "C"], na.rm = TRUE))
}

analyze_block_19 <- function(d) {
  list(mean_x1_standardized = mean(scale(d$x1, scale = FALSE), na.rm = TRUE),
       sd_x1_standardized = sd(scale(d$x1, scale = FALSE), na.rm = TRUE))
}

analyze_block_20 <- function(d) {
  list(cnt_x1_greater_than_1 = sum(d$x1 > 1, na.rm = TRUE))
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_22 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_23 <- function(d) {
  list(mean_y_given_gA = mean(d$y[d$g == "A"], na.rm = TRUE),
       mean_y_given_gB = mean(d$y[d$g == "B"], na.rm = TRUE),
       mean_y_given_gC = mean(d$y[d$g == "C"], na.rm = TRUE))
}

analyze_block_24 <- function(d) {
  list(mean_x1_standardized = mean(scale(d$x1, scale = FALSE), na.rm = TRUE),
       sd_x1_standardized = sd(scale(d$x1, scale = FALSE), na.rm = TRUE))
}

analyze_block_25 <- function(d) {
  list(cnt_x1_greater_than_1 = sum(d$x1 > 1, na.rm = TRUE))
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_27 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_28 <- function(d) {
  list(mean_y_given_gA = mean(d$y[d$g == "A"], na.rm = TRUE),
       mean_y_given_gB = mean(d$y[d$g == "B"], na.rm = TRUE),
       mean_y_given_gC = mean(d$y[d$g == "C"], na.rm = TRUE))
}

analyze_block_29 <- function(d) {
  list(mean_x1_standardized = mean(scale(d$x1, scale = FALSE), na.rm = TRUE),
       sd_x1_standardized = sd(scale(d$x1, scale = FALSE), na.rm = TRUE))
}

analyze_block_30 <- function(d) {
  list(cnt_x1_greater_than_1 = sum(d$x1 > 1, na.rm = TRUE))
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_32 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_33 <- function(d) {
  list(mean_y_given_gA = mean(d$y[d$g == "A"], na.rm = TRUE),
       mean_y_given_gB = mean(d$y[d$g == "B"], na.rm = TRUE),
       mean_y_given_gC = mean(d$y[d$g == "C"], na.rm = TRUE))
}

analyze_block_34 <- function(d) {
  list(mean_x1_standardized = mean(scale(d$x1, scale = FALSE), na.rm = TRUE),
       sd_x1_standardized = sd(scale(d$x1, scale = FALSE), na.rm = TRUE))
}

analyze_block_35 <- function(d) {
  list(cnt_x1_greater_than_1 = sum(d$x1 > 1, na.rm = TRUE))
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

# ---- driver code ----
set.seed(42)

d <- make_data()

res <- list(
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
  analyze_block_36(d)
)

print(res)
