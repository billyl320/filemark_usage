# ---- seed.R ----

# Function to generate data
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
  g <- sample(letters[1:3], n, replace = TRUE)
  data.frame(x1 = x1, x2 = x2, y = y, g = g)
}

# Function to analyze block 1
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

# Function to analyze block 2
analyze_block_2 <- function(d) {
  list(mean_y = mean(d$y), sd_y = sd(d$y))
}

# Function to analyze block 3
analyze_block_3 <- function(d) {
  list(correlation_xy = cor(d$x1, d$y))
}

# Function to analyze block 4
analyze_block_4 <- function(d) {
  list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

# Function to analyze block 5
analyze_block_5 <- function(d) {
  list(min_y = min(d$y), max_y = max(d$y))
}

# Function to analyze block 6
analyze_block_6 <- function(d) {
  list(mean_g_a = mean(d$y[d$g == "a"]), mean_g_b = mean(d$y[d$g == "b"]), mean_g_c = mean(d$y[d$g == "c"]))
}

# Function to analyze block 7
analyze_block_7 <- function(d) {
  list(sd_g_a = sd(d$y[d$g == "a"]), sd_g_b = sd(d$y[d$g == "b"]), sd_g_c = sd(d$y[d$g == "c"]))
}

# Function to analyze block 8
analyze_block_8 <- function(d) {
  list(correlation_x1_g = cor(d$x1, as.numeric(d$g)))
}

# Function to analyze block 9
analyze_block_9 <- function(d) {
  list(correlation_x2_g = cor(d$x2, as.numeric(d$g)))
}

# Function to analyze block 10
analyze_block_10 <- function(d) {
  list(mean_group_means = mean(c(mean(d$y[d$g == "a"]), mean(d$y[d$g == "b"]), mean(d$y[d$g == "c"]))))
}

# Function to analyze block 11
analyze_block_11 <- function(d) {
  list(sd_group_means = sd(c(mean(d$y[d$g == "a"]), mean(d$y[d$g == "b"]), mean(d$y[d$g == "c"]))))
}

# Function to analyze block 12
analyze_block_12 <- function(d) {
  list(correlation_y_g = cor(d$y, as.numeric(d$g)))
}

# Function to analyze block 13
analyze_block_13 <- function(d) {
  list(mean_x1_group_a = mean(d$x1[d$g == "a"]), mean_x1_group_b = mean(d$x1[d$g == "b"]), mean_x1_group_c = mean(d$x1[d$g == "c"]))
}

# Function to analyze block 14
analyze_block_14 <- function(d) {
  list(sd_x1_group_a = sd(d$x1[d$g == "a"]), sd_x1_group_b = sd(d$x1[d$g == "b"]), sd_x1_group_c = sd(d$x1[d$g == "c"]))
}

# Function to analyze block 15
analyze_block_15 <- function(d) {
  list(cnt_x1_greater_than_1 = sum(d$x1 > 1))
}

# Function to analyze block 16
analyze_block_16 <- function(d) {
  list(mean_group_a = mean(d$y[d$g == "a"]), mean_group_b = mean(d$y[d$g == "b"]), mean_group_c = mean(d$y[d$g == "c"]))
}

# Function to analyze block 17
analyze_block_17 <- function(d) {
  list(mean_x3 = mean(ifelse(!is.na(d$x3), d$x3, NA)), sd_x3 = sd(ifelse(!is.na(d$x3), d$x3, NA)))
}

# Function to analyze block 18
analyze_block_18 <- function(d) {
  list(group_means = tapply(d$y, d$g, mean))
}

# Function to analyze block 19
analyze_block_19 <- function(d) {
  list(standardized_x1 = scale(d$x1))
}

# Function to analyze block 20
analyze_block_20 <- function(d) {
  list(cnt_x1_greater_than_1 = sum(d$x1 > 1))
}

# Function to analyze block 21
analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# Function to analyze block 22
analyze_block_22 <- function(d) {
  list(mean_x3 = mean(ifelse(!is.na(d$x3), d$x3, NA)), sd_x3 = sd(ifelse(!is.na(d$x3), d$x3, NA)))
}

# Function to analyze block 23
analyze_block_23 <- function(d) {
  list(group_means = tapply(d$y, d$g, mean))
}

# Function to analyze block 24
analyze_block_24 <- function(d) {
  list(standardized_x1 = scale(d$x1))
}

# Function to analyze block 25
analyze_block_25 <- function(d) {
  list(cnt_x1_greater_than_1 = sum(d$x1 > 1))
}

# Function to analyze block 26
analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# Function to analyze block 27
analyze_block_27 <- function(d) {
  list(mean_x3 = mean(ifelse(!is.na(d$x3), d$x3, NA)), sd_x3 = sd(ifelse(!is.na(d$x3), d$x3, NA)))
}

# Function to analyze block 28
analyze_block_28 <- function(d) {
  list(group_means = tapply(d$y, d$g, mean))
}

# Function to analyze block 29
analyze_block_29 <- function(d) {
  list(standardized_x1 = scale(d$x1))
}

# Function to analyze block 30
analyze_block_30 <- function(d) {
  list(cnt_x1_greater_than_1 = sum(d$x1 > 1))
}

# Function to analyze block 31
analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# Function to analyze block 32
analyze_block_32 <- function(d) {
  list(mean_x3 = mean(ifelse(!is.na(d$x3), d$x3, NA)), sd_x3 = sd(ifelse(!is.na(d$x3), d$x3, NA)))
}

# Function to analyze block 33
analyze_block_33 <- function(d) {
  list(group_means = tapply(d$y, d$g, mean))
}

# Function to analyze block 34
analyze_block_34 <- function(d) {
  list(standardized_x1 = scale(d$x1))
}

# Function to analyze block 35
analyze_block_35 <- function(d) {
  list(cnt_x1_greater_than_1 = sum(d$x1 > 1))
}

# Function to analyze block 36
analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# Function to analyze block 37
analyze_block_37 <- function(d) {
  list(mean_x3 = mean(ifelse(!is.na(d$x3), d$x3, NA)), sd_x3 = sd(ifelse(!is.na(d$x3), d$x3, NA)))
}

# Function to analyze block 38
analyze_block_38 <- function(d) {
  list(group_means = tapply(d$y, d$g, mean))
}

# Function to analyze block 39
analyze_block_39 <- function(d) {
  list(standardized_x1 = scale(d$x1))
}

# Function to analyze block 40
analyze_block_40 <- function(d) {
  list(cnt_x1_greater_than_1 = sum(d$x1 > 1))
}

# Function to analyze block 41
analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# Function to analyze block 42
analyze_block_42 <- function(d) {
  list(mean_x3 = mean(ifelse(!is.na(d$x3), d$x3, NA)), sd_x3 = sd(ifelse(!is.na(d$x3), d$x3, NA)))
}

# Function to analyze block 43
analyze_block_43 <- function(d) {
  list(group_means = tapply(d$y, d$g, mean))
}

# Function to analyze block 44
analyze_block_44 <- function(d) {
  list(standardized_x1 = scale(d$x1))
}

# Function to analyze block 45
analyze_block_45 <- function(d) {
  list(cnt_x1_greater_than_1 = sum(d$x1 > 1))
}

# Function to analyze block 46
analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# Function to analyze block 47
analyze_block_47 <- function(d) {
  list(mean_x3 = mean(ifelse(!is.na(d$x3), d$x3, NA)), sd_x3 = sd(ifelse(!is.na(d$x3), d$x3, NA)))
}

# Function to analyze block 48
analyze_block_48 <- function(d) {
  list(group_means = tapply(d$y, d$g, mean))
}

# Function to analyze block 49
analyze_block_49 <- function(d) {
  list(standardized_x1 = scale(d$x1))
}

# Function to analyze block 50
analyze_block_50 <- function(d) {
  list(cnt_x1_greater_than_1 = sum(d$x1 > 1))
}
