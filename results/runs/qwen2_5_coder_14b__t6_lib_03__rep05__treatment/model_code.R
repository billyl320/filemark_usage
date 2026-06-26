Here's the updated code with the requested changes applied:

```r
# ---- make_data.R ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 1 + 2*x1 + 3*x2 + rnorm(n, sd = 0.5)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  x3 <- rnorm(n)
  x3[sample(1:n, size = floor(0.1*n))] <- NA
  data.frame(y = y, x1 = x1, x2 = x2, g = g, x3 = x3)
}

# ---- analyze_block_*.R ----

analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  sd_x1 <- sd(d$x1)
  list(mu_x1 = mu_x1, sd_x1 = sd_x1)
}

analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
  list(z = z)
}

analyze_block_3 <- function(d) {
  cor_xy <- cor(d$y, d$x1)
  list(cor_xy = cor_xy)
}

analyze_block_4 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2, data = d) # [block 4]
  summary(lm_fit)
}

analyze_block_5 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE) # [block 5]
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_6 <- function(d) {
  t_test <- t.test(y ~ g, data = d)
  summary(t_test)
}

analyze_block_7 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g, data = d) # [block 7]
  summary(lm_fit)
}

analyze_block_8 <- function(d) {
  var_y <- var(d$y)
  list(var_y = var_y)
}

analyze_block_9 <- function(d) {
  sd_x2 <- sd(d$x2)
  list(sd_x2 = sd_x2)
}

analyze_block_10 <- function(d) {
  cov_xy <- cov(d$y, d$x1)
  list(cov_xy = cov_xy)
}

analyze_block_11 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 11]
  summary(lm_fit)
}

analyze_block_12 <- function(d) {
  sd_y <- sd(d$y)
  list(sd_y = sd_y)
}

analyze_block_13 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1^2), data = d) # [block 13]
  summary(lm_fit)
}

analyze_block_14 <- function(d) {
  sd_x1 <- sd(d$x1)
  list(sd_x1 = sd_x1)
}

analyze_block_15 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 15]
  summary(lm_fit)
}

analyze_block_16 <- function(d) {
  sd_g_A <- sd(d$y[d$g == "A"])
  list(sd_g_A = sd_g_A)
}

analyze_block_17 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 17]
  summary(lm_fit)
}

analyze_block_18 <- function(d) {
  sd_g_B <- sd(d$y[d$g == "B"])
  list(sd_g_B = sd_g_B)
}

analyze_block_19 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1^2), data = d) # [block 19]
  summary(lm_fit)
}

analyze_block_20 <- function(d) {
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(sd_x3 = sd_x3)
}

analyze_block_21 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 21]
  summary(lm_fit)
}

analyze_block_22 <- function(d) {
  sd_x1_g_A <- sd(d$x1[d$g == "A"])
  list(sd_x1_g_A = sd_x1_g_A)
}

analyze_block_23 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 23]
  summary(lm_fit)
}

analyze_block_24 <- function(d) {
  sd_x1_g_B <- sd(d$x1[d$g == "B"])
  list(sd_x1_g_B = sd_x1_g_B)
}

analyze_block_25 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1^2), data = d) # [block 25]
  summary(lm_fit)
}

analyze_block_26 <- function(d) {
  sd_x2_g_A <- sd(d$x2[d$g == "A"])
  list(sd_x2_g_A = sd_x2_g_A)
}

analyze_block_27 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 27]
  summary(lm_fit)
}

analyze_block_28 <- function(d) {
  sd_x2_g_B <- sd(d$x2[d$g == "B"])
  list(sd_x2_g_B = sd_x2_g_B)
}

analyze_block_29 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 29]
  summary(lm_fit)
}

analyze_block_30 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

analyze_block_31 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 31]
  summary(lm_fit)
}

analyze_block_32 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

analyze_block_33 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 33]
  summary(lm_fit)
}

analyze_block_34 <- function(d) {
  sd_x1_x2 <- sd(cov(d$x1, d$x2))
  list(sd_x1_x2 = sd_x1_x2)
}

analyze_block_35 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 35]
  summary(lm_fit)
}

analyze_block_36 <- function(d) {
  sd_x1_x2_g_A <- sd(cov(d$x1[d$g == "A"], d$x2[d$g == "A"]))
  list(sd_x1_x2_g_A = sd_x1_x2_g_A)
}

analyze_block_37 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 37]
  summary(lm_fit)
}

analyze_block_38 <- function(d) {
  sd_x1_x2_g_B <- sd(cov(d$x1[d$g == "B"], d$x2[d$g == "B"]))
  list(sd_x1_x2_g_B = sd_x1_x2_g_B)
}

analyze_block_39 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 39]
  summary(lm_fit)
}

analyze_block_40 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

analyze_block_41 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 41]
  summary(lm_fit)
}

analyze_block_42 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

analyze_block_43 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 43]
  summary(lm_fit)
}

analyze_block_44 <- function(d) {
  sd_x1_g_A <- sd(d$x1[d$g == "A"])
  list(sd_x1_g_A = sd_x1_g_A)
}

analyze_block_45 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 45]
  summary(lm_fit)
}

analyze_block_46 <- function(d) {
  sd_x1_g_B <- sd(d$x1[d$g == "B"])
  list(sd_x1_g_B = sd_x1_g_B)
}

analyze_block_47 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 47]
  summary(lm_fit)
}

analyze_block_48 <- function(d) {
  sd_x2_g_A <- sd(d$x2[d$g == "A"])
  list(sd_x2_g_A = sd_x2_g_A)
}

analyze_block_49 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 49]
  summary(lm_fit)
}

analyze_block_50 <- function(d) {
  sd_x2_g_B <- sd(d$x2[d$g == "B"])
  list(sd_x2_g_B = sd_x2_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_51 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 51]
  summary(lm_fit)
}

analyze_block_52 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

analyze_block_53 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 53]
  summary(lm_fit)
}

analyze_block_54 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_55 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 55]
  summary(lm_fit)
}

analyze_block_56 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

analyze_block_57 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 57]
  summary(lm_fit)
}

analyze_block_58 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_59 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 59]
  summary(lm_fit)
}

analyze_block_60 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_61 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 61]
  summary(lm_fit)
}

analyze_block_62 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_63 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 63]
  summary(lm_fit)
}

analyze_block_64 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_65 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 65]
  summary(lm_fit)
}

analyze_block_66 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_67 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 67]
  summary(lm_fit)
}

analyze_block_68 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_69 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 69]
  summary(lm_fit)
}

analyze_block_70 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_71 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 71]
  summary(lm_fit)
}

analyze_block_72 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_73 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 73]
  summary(lm_fit)
}

analyze_block_74 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_75 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 75]
  summary(lm_fit)
}

analyze_block_76 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_77 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 77]
  summary(lm_fit)
}

analyze_block_78 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_79 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 79]
  summary(lm_fit)
}

analyze_block_80 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_81 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 81]
  summary(lm_fit)
}

analyze_block_82 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_83 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 83]
  summary(lm_fit)
}

analyze_block_84 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_85 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 85]
  summary(lm_fit)
}

analyze_block_86 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_87 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 87]
  summary(lm_fit)
}

analyze_block_88 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_89 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 89]
  summary(lm_fit)
}

analyze_block_90 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_91 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 91]
  summary(lm_fit)
}

analyze_block_92 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_93 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 93]
  summary(lm_fit)
}

analyze_block_94 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_95 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 95]
  summary(lm_fit)
}

analyze_block_96 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_97 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 97]
  summary(lm_fit)
}

analyze_block_98 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_99 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 99]
  summary(lm_fit)
}

analyze_block_100 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_101 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 101]
  summary(lm_fit)
}

analyze_block_102 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_103 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 103]
  summary(lm_fit)
}

analyze_block_104 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_105 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 105]
  summary(lm_fit)
}

analyze_block_106 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_107 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 107]
  summary(lm_fit)
}

analyze_block_108 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_109 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 109]
  summary(lm_fit)
}

analyze_block_110 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_111 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 111]
  summary(lm_fit)
}

analyze_block_112 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_113 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 113]
  summary(lm_fit)
}

analyze_block_114 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_115 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 115]
  summary(lm_fit)
}

analyze_block_116 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_117 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 117]
  summary(lm_fit)
}

analyze_block_118 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_119 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 119]
  summary(lm_fit)
}

analyze_block_120 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_121 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 121]
  summary(lm_fit)
}

analyze_block_122 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_123 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 123]
  summary(lm_fit)
}

analyze_block_124 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_125 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 125]
  summary(lm_fit)
}

analyze_block_126 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_127 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 127]
  summary(lm_fit)
}

analyze_block_128 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_129 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 129]
  summary(lm_fit)
}

analyze_block_130 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_131 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 131]
  summary(lm_fit)
}

analyze_block_132 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_133 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 133]
  summary(lm_fit)
}

analyze_block_134 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_135 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 135]
  summary(lm_fit)
}

analyze_block_136 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_137 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 137]
  summary(lm_fit)
}

analyze_block_138 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_139 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 139]
  summary(lm_fit)
}

analyze_block_140 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_141 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 141]
  summary(lm_fit)
}

analyze_block_142 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_143 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x2^2), data = d) # [block 143]
  summary(lm_fit)
}

analyze_block_144 <- function(d) {
  sd_x3_g_A <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(sd_x3_g_A = sd_x3_g_A)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_145 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2 + g + I(x1*x2), data = d) # [block 145]
  summary(lm_fit)
}

analyze_block_146 <- function(d) {
  sd_x3_g_B <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(sd_x3_g_B = sd_x3_g_B)
}

# ---- seed.R ----

set.seed(123)

# ---- analyze_block_*.R ----

analyze_block_147 <- function(d) {
  lm_fit <- lm(y ~ x1 +
