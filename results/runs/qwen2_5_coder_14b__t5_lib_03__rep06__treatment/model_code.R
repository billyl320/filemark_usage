 ```R
# ---- seed.R ----

# Function to generate data
make_data <- function() {
  set.seed(42)
  n <- 1000
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n),
    g = sample(c("A", "B"), n, replace = TRUE),
    x3 = rnorm(n, mean = 0, sd = 1)
  )
  # Introduce some NA values in x3
  d$x3[sample(1:n, size = 100)] <- NA
  return(d)
}

# Analyze blocks

# ---- analyze_block_1.R ----
analyze_block_1 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 1]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 1]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_2.R ----
analyze_block_2 <- function(d) {
  median_y <- median(d$y)                            # [block 2]
  return(list(median_y = median_y))
}

# ---- analyze_block_3.R ----
analyze_block_3 <- function(d) {
  max_x1 <- max(d$x1)                                # [block 3]
  min_x1 <- min(d$x1)                                # [block 3]
  return(list(max_x1 = max_x1, min_x1 = min_x1))
}

# ---- analyze_block_4.R ----
analyze_block_4 <- function(d) {
  mean_g_A <- mean(d$y[d$g == "A"])                  # [block 4]
  mean_g_B <- mean(d$y[d$g == "B"])                  # [block 4]
  return(list(mean_g_A = mean_g_A, mean_g_B = mean_g_B))
}

# ---- analyze_block_5.R ----
analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 5]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 5]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_6.R ----
analyze_block_6 <- function(d) {
  median_y <- median(d$y)                            # [block 6]
  return(list(median_y = median_y))
}

# ---- analyze_block_7.R ----
analyze_block_7 <- function(d) {
  max_x1 <- max(d$x1)                                # [block 7]
  min_x1 <- min(d$x1)                                # [block 7]
  return(list(max_x1 = max_x1, min_x1 = min_x1))
}

# ---- analyze_block_8.R ----
analyze_block_8 <- function(d) {
  mean_g_A <- mean(d$y[d$g == "A"])                  # [block 8]
  mean_g_B <- mean(d$y[d$g == "B"])                  # [block 8]
  return(list(mean_g_A = mean_g_A, mean_g_B = mean_g_B))
}

# ---- analyze_block_9.R ----
analyze_block_9 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 9]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 9]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_10.R ----
analyze_block_10 <- function(d) {
  median_y <- median(d$y)                            # [block 10]
  return(list(median_y = median_y))
}

# ---- analyze_block_11.R ----
analyze_block_11 <- function(d) {
  max_x1 <- max(d$x1)                                # [block 11]
  min_x1 <- min(d$x1)                                # [block 11]
  return(list(max_x1 = max_x1, min_x1 = min_x1))
}

# ---- analyze_block_12.R ----
analyze_block_12 <- function(d) {
  mean_g_A <- mean(d$y[d$g == "A"])                  # [block 12]
  mean_g_B <- mean(d$y[d$g == "B"])                  # [block 12]
  return(list(mean_g_A = mean_g_A, mean_g_B = mean_g_B))
}

# ---- analyze_block_13.R ----
analyze_block_13 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 13]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 13]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_14.R ----
analyze_block_14 <- function(d) {
  median_y <- median(d$y)                            # [block 14]
  return(list(median_y = median_y))
}

# ---- analyze_block_15.R ----
analyze_block_15 <- function(d) {
  max_x1 <- max(d$x1)                                # [block 15]
  min_x1 <- min(d$x1)                                # [block 15]
  return(list(max_x1 = max_x1, min_x1 = min_x1))
}

# ---- analyze_block_16.R ----
analyze_block_16 <- function(d) {
  mean_g_A <- mean(d$y[d$g == "A"])                  # [block 16]
  mean_g_B <- mean(d$y[d$g == "B"])                  # [block 16]
  return(list(mean_g_A = mean_g_A, mean_g_B = mean_g_B))
}

# ---- analyze_block_17.R ----
analyze_block_17 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 17]
  return(list(z = z))
}

# ---- analyze_block_18.R ----
analyze_block_18 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 18]
  prop <- cnt / nrow(d)                              # [block 18]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_19.R ----
analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 19]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_20.R ----
analyze_block_20 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 20]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 20]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_21.R ----
analyze_block_21 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 21]
  return(list(gm = gm))
}

# ---- analyze_block_22.R ----
analyze_block_22 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 22]
  return(list(z = z))
}

# ---- analyze_block_23.R ----
analyze_block_23 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 23]
  prop <- cnt / nrow(d)                              # [block 23]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_24.R ----
analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 24]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_25.R ----
analyze_block_25 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 25]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 25]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_26.R ----
analyze_block_26 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 26]
  return(list(gm = gm))
}

# ---- analyze_block_27.R ----
analyze_block_27 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 27]
  return(list(z = z))
}

# ---- analyze_block_28.R ----
analyze_block_28 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 28]
  prop <- cnt / nrow(d)                              # [block 28]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_29.R ----
analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 29]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_30.R ----
analyze_block_30 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 30]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 30]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_31.R ----
analyze_block_31 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 31]
  return(list(gm = gm))
}

# ---- analyze_block_32.R ----
analyze_block_32 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 32]
  return(list(z = z))
}

# ---- analyze_block_33.R ----
analyze_block_33 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 33]
  prop <- cnt / nrow(d)                              # [block 33]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_34.R ----
analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 34]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_35.R ----
analyze_block_35 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 35]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 35]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_36.R ----
analyze_block_36 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 36]
  return(list(gm = gm))
}

# ---- analyze_block_37.R ----
analyze_block_37 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 37]
  return(list(z = z))
}

# ---- analyze_block_38.R ----
analyze_block_38 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 38]
  prop <- cnt / nrow(d)                              # [block 38]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_39.R ----
analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 39]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_40.R ----
analyze_block_40 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 40]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 40]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_41.R ----
analyze_block_41 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 41]
  return(list(gm = gm))
}

# ---- analyze_block_42.R ----
analyze_block_42 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 42]
  return(list(z = z))
}

# ---- analyze_block_43.R ----
analyze_block_43 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 43]
  prop <- cnt / nrow(d)                              # [block 43]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_44.R ----
analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 44]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_45.R ----
analyze_block_45 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 45]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 45]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_46.R ----
analyze_block_46 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 46]
  return(list(gm = gm))
}

# ---- analyze_block_47.R ----
analyze_block_47 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 47]
  return(list(z = z))
}

# ---- analyze_block_48.R ----
analyze_block_48 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 48]
  prop <- cnt / nrow(d)                              # [block 48]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_49.R ----
analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 49]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_50.R ----
analyze_block_50 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 50]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 50]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_51.R ----
analyze_block_51 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 51]
  return(list(gm = gm))
}

# ---- analyze_block_52.R ----
analyze_block_52 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 52]
  return(list(z = z))
}

# ---- analyze_block_53.R ----
analyze_block_53 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 53]
  prop <- cnt / nrow(d)                              # [block 53]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_54.R ----
analyze_block_54 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 54]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_55.R ----
analyze_block_55 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 55]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 55]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_56.R ----
analyze_block_56 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 56]
  return(list(gm = gm))
}

# ---- analyze_block_57.R ----
analyze_block_57 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 57]
  return(list(z = z))
}

# ---- analyze_block_58.R ----
analyze_block_58 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 58]
  prop <- cnt / nrow(d)                              # [block 58]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_59.R ----
analyze_block_59 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 59]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_60.R ----
analyze_block_60 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 60]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 60]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_61.R ----
analyze_block_61 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 61]
  return(list(gm = gm))
}

# ---- analyze_block_62.R ----
analyze_block_62 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 62]
  return(list(z = z))
}

# ---- analyze_block_63.R ----
analyze_block_63 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 63]
  prop <- cnt / nrow(d)                              # [block 63]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_64.R ----
analyze_block_64 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 64]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_65.R ----
analyze_block_65 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 65]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 65]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_66.R ----
analyze_block_66 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 66]
  return(list(gm = gm))
}

# ---- analyze_block_67.R ----
analyze_block_67 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 67]
  return(list(z = z))
}

# ---- analyze_block_68.R ----
analyze_block_68 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 68]
  prop <- cnt / nrow(d)                              # [block 68]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_69.R ----
analyze_block_69 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 69]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_70.R ----
analyze_block_70 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 70]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 70]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_71.R ----
analyze_block_71 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 71]
  return(list(gm = gm))
}

# ---- analyze_block_72.R ----
analyze_block_72 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 72]
  return(list(z = z))
}

# ---- analyze_block_73.R ----
analyze_block_73 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 73]
  prop <- cnt / nrow(d)                              # [block 73]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_74.R ----
analyze_block_74 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 74]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_75.R ----
analyze_block_75 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 75]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 75]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_76.R ----
analyze_block_76 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 76]
  return(list(gm = gm))
}

# ---- analyze_block_77.R ----
analyze_block_77 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 77]
  return(list(z = z))
}

# ---- analyze_block_78.R ----
analyze_block_78 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 78]
  prop <- cnt / nrow(d)                              # [block 78]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_79.R ----
analyze_block_79 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 79]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_80.R ----
analyze_block_80 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 80]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 80]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_81.R ----
analyze_block_81 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 81]
  return(list(gm = gm))
}

# ---- analyze_block_82.R ----
analyze_block_82 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 82]
  return(list(z = z))
}

# ---- analyze_block_83.R ----
analyze_block_83 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 83]
  prop <- cnt / nrow(d)                              # [block 83]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_84.R ----
analyze_block_84 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 84]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_85.R ----
analyze_block_85 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 85]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 85]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_86.R ----
analyze_block_86 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 86]
  return(list(gm = gm))
}

# ---- analyze_block_87.R ----
analyze_block_87 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 87]
  return(list(z = z))
}

# ---- analyze_block_88.R ----
analyze_block_88 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 88]
  prop <- cnt / nrow(d)                              # [block 88]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_89.R ----
analyze_block_89 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 89]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_90.R ----
analyze_block_90 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 90]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 90]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_91.R ----
analyze_block_91 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 91]
  return(list(gm = gm))
}

# ---- analyze_block_92.R ----
analyze_block_92 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 92]
  return(list(z = z))
}

# ---- analyze_block_93.R ----
analyze_block_93 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 93]
  prop <- cnt / nrow(d)                              # [block 93]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_94.R ----
analyze_block_94 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 94]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_95.R ----
analyze_block_95 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 95]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 95]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_96.R ----
analyze_block_96 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 96]
  return(list(gm = gm))
}

# ---- analyze_block_97.R ----
analyze_block_97 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 97]
  return(list(z = z))
}

# ---- analyze_block_98.R ----
analyze_block_98 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 98]
  prop <- cnt / nrow(d)                              # [block 98]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_99.R ----
analyze_block_99 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 99]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_100.R ----
analyze_block_100 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 100]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 100]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_101.R ----
analyze_block_101 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 101]
  return(list(gm = gm))
}

# ---- analyze_block_102.R ----
analyze_block_102 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 102]
  return(list(z = z))
}

# ---- analyze_block_103.R ----
analyze_block_103 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 103]
  prop <- cnt / nrow(d)                              # [block 103]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_104.R ----
analyze_block_104 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 104]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_105.R ----
analyze_block_105 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 105]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 105]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_106.R ----
analyze_block_106 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 106]
  return(list(gm = gm))
}

# ---- analyze_block_107.R ----
analyze_block_107 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 107]
  return(list(z = z))
}

# ---- analyze_block_108.R ----
analyze_block_108 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 108]
  prop <- cnt / nrow(d)                              # [block 108]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_109.R ----
analyze_block_109 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 109]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_110.R ----
analyze_block_110 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 110]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 110]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_111.R ----
analyze_block_111 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 111]
  return(list(gm = gm))
}

# ---- analyze_block_112.R ----
analyze_block_112 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 112]
  return(list(z = z))
}

# ---- analyze_block_113.R ----
analyze_block_113 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 113]
  prop <- cnt / nrow(d)                              # [block 113]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_114.R ----
analyze_block_114 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 114]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_115.R ----
analyze_block_115 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 115]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 115]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_116.R ----
analyze_block_116 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 116]
  return(list(gm = gm))
}

# ---- analyze_block_117.R ----
analyze_block_117 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 117]
  return(list(z = z))
}

# ---- analyze_block_118.R ----
analyze_block_118 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 118]
  prop <- cnt / nrow(d)                              # [block 118]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_119.R ----
analyze_block_119 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 119]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_120.R ----
analyze_block_120 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 120]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 120]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_121.R ----
analyze_block_121 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 121]
  return(list(gm = gm))
}

# ---- analyze_block_122.R ----
analyze_block_122 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)                # [block 122]
  return(list(z = z))
}

# ---- analyze_block_123.R ----
analyze_block_123 <- function(d) {
  cnt <- sum(d$x1 > 1)                               # [block 123]
  prop <- cnt / nrow(d)                              # [block 123]
  return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_124.R ----
analyze_block_124 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)                      # [block 124]
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# ---- analyze_block_125.R ----
analyze_block_125 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 125]
  sd <- sd(d$x3, na.rm = TRUE)                       # [block 125]
  return(list(mu = mu, sd = sd))
}

# ---- analyze_block_126.R ----
analyze_block_126 <- function(d) {
  gm <- tapply(d$y, d$g, mean)                        # [block 126]
  return(list(gm = gm))
}

# ---- analyze_block_127.R ----
analyze_block_127 <- function(d) {
  z <- (
