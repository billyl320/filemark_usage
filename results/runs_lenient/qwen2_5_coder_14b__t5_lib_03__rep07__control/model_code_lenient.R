analyze_block_18 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_23 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_28 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_33 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_38 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_43 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_48 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  d <- data.frame(
    x1 = rnorm(n, mean = 5, sd = 2),
    x2 = rbinom(n, size = 1, prob = 0.5),
    g = sample(c("A", "B", "C"), n, replace = TRUE)
  )
  d$x3 <- ifelse(d$g == "A", rnorm(n, mean = 10), NA)
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  sd_x1 <- sd(d$x1)
  list(mu_x1 = mu_x1, sd_x1 = sd_x1)
}

analyze_block_2 <- function(d) {
  prop_gA <- sum(d$g == "A") / nrow(d)
  list(prop_gA = prop_gA)
}

analyze_block_3 <- function(d) {
  mu_x2 <- mean(d$x2)
  sd_x2 <- sd(d$x2)
  list(mu_x2 = mu_x2, sd_x2 = sd_x2)
}

analyze_block_4 <- function(d) {
  prop_gB <- sum(d$g == "B") / nrow(d)
  list(prop_gB = prop_gB)
}

analyze_block_5 <- function(d) {
  mu_x1_gA <- mean(d$x1[d$g == "A"])
  sd_x1_gA <- sd(d$x1[d$g == "A"])
  list(mu_x1_gA = mu_x1_gA, sd_x1_gA = sd_x1_gA)
}

analyze_block_6 <- function(d) {
  prop_gC <- sum(d$g == "C") / nrow(d)
  list(prop_gC = prop_gC)
}

analyze_block_7 <- function(d) {
  mu_x1_gB <- mean(d$x1[d$g == "B"])
  sd_x1_gB <- sd(d$x1[d$g == "B"])
  list(mu_x1_gB = mu_x1_gB, sd_x1_gB = sd_x1_gB)
}

analyze_block_8 <- function(d) {
  mu_x2_gA <- mean(d$x2[d$g == "A"])
  sd_x2_gA <- sd(d$x2[d$g == "A"])
  list(mu_x2_gA = mu_x2_gA, sd_x2_gA = sd_x2_gA)
}

analyze_block_9 <- function(d) {
  mu_x1_gC <- mean(d$x1[d$g == "C"])
  sd_x1_gC <- sd(d$x1[d$g == "C"])
  list(mu_x1_gC = mu_x1_gC, sd_x1_gC = sd_x1_gC)
}

analyze_block_10 <- function(d) {
  mu_x2_gB <- mean(d$x2[d$g == "B"])
  sd_x2_gB <- sd(d$x2[d$g == "B"])
  list(mu_x2_gB = mu_x2_gB, sd_x2_gB = sd_x2_gB)
}

analyze_block_11 <- function(d) {
  mu_x2_gC <- mean(d$x2[d$g == "C"])
  sd_x2_gC <- sd(d$x2[d$g == "C"])
  list(mu_x2_gC = mu_x2_gC, sd_x2_gC = sd_x2_gC)
}

analyze_block_12 <- function(d) {
  cnt <- sum(d$x3 > 0, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_13 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_14 <- function(d) {
  cnt <- sum(d$x3 > 0, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_15 <- function(d) {
  mu_x3_gA <- mean(d$x3[d$g == "A"], na.rm = TRUE)
  sd_x3_gA <- sd(d$x3[d$g == "A"], na.rm = TRUE)
  list(mu_x3_gA = mu_x3_gA, sd_x3_gA = sd_x3_gA)
}

analyze_block_16 <- function(d) {
  cnt <- sum(d$x3 > 0, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_17 <- function(d) {
  mu_x3_gB <- mean(d$x3[d$g == "B"], na.rm = TRUE)
  sd_x3_gB <- sd(d$x3[d$g == "B"], na.rm = TRUE)
  list(mu_x3_gB = mu_x3_gB, sd_x3_gB = sd_x3_gB)
}

analyze_block_18 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_19 <- function(d) {
  mu_x3_gC <- mean(d$x3[d$g == "C"], na.rm = TRUE)
  sd_x3_gC <- sd(d$x3[d$g == "C"], na.rm = TRUE)
  list(mu_x3_gC = mu_x3_gC, sd_x3_gC = sd_x3_gC)
}

analyze_block_20 <- function(d) {
  cnt <- sum(d$x3 > 0, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_21 <- function(d) {
  mu_x1_gA_gB <- mean(d$x1[d$g %in% c("A", "B")])
  sd_x1_gA_gB <- sd(d$x1[d$g %in% c("A", "B")])
  list(mu_x1_gA_gB = mu_x1_gA_gB, sd_x1_gA_gB = sd_x1_gA_gB)
}

analyze_block_22 <- function(d) {
  cnt <- sum(d$x3 > 0, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_23 <- function(d) {
  mu_x1_gA_gC <- mean(d$x1[d$g %in% c("A", "C")])
  sd_x1_gA_gC <- sd(d$x1[d$g %in% c("A", "C")])
  list(mu_x1_gA_gC = mu_x1_gA_gC, sd_x1_gA_gC = sd_x1_gA_gC)
}

analyze_block_24 <- function(d) {
  cnt <- sum(d$x3 > 0, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_25 <- function(d) {
  mu_x1_gB_gC <- mean(d$x1[d$g %in% c("B", "C")])
  sd_x1_gB_gC <- sd(d$x1[d$g %in% c("B", "C")])
  list(mu_x1_gB_gC = mu_x1_gB_gC, sd_x1_gB_gC = sd_x1_gB_gC)
}

analyze_block_26 <- function(d) {
  cnt <- sum(d$x3 > 0, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_27 <- function(d) {
  mu_x2_gA_gB <- mean(d$x2[d$g %in% c("A", "B")])
  sd_x2_gA_gB <- sd(d$x2[d$g %in% c("A", "B")])
  list(mu_x2_gA_gB = mu_x2_gA_gB, sd_x2_gA_gB = sd_x2_gA_gB)
}

analyze_block_28 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_29 <- function(d) {
  mu_x2_gA_gC <- mean(d$x2[d$g %in% c("A", "C")])
  sd_x2_gA_gC <- sd(d$x2[d$g %in% c("A", "C")])
  list(mu_x2_gA_gC = mu_x2_gA_gC, sd_x2_gA_gC = sd_x2_gA_gC)
}

analyze_block_30 <- function(d) {
  cnt <- sum(d$x3 > 0, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_31 <- function(d) {
  mu_x2_gB_gC <- mean(d$x2[d$g %in% c("B", "C")])
  sd_x2_gB_gC <- sd(d$x2[d$g %in% c("B", "C")])
  list(mu_x2_gB_gC = mu_x2_gB_gC, sd_x2_gB_gC = sd_x2_gB_gC)
}

analyze_block_32 <- function(d) {
  cnt <- sum(d$x3 > 0, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_33 <- function(d) {
  mu_x1_gA_gB_gC <- mean(d$x1[d$g %in% c("A", "B", "C")])
  sd_x1_gA_gB_gC <- sd(d$x1[d$g %in% c("A", "B", "C")])
  list(mu_x1_gA_gB_gC = mu_x1_gA_gB_gC, sd_x1_gA_gB_gC = sd_x1_gA_gB_gC)
}

analyze_block_34 <- function(d) {
  cnt <- sum(d$x3 > 0, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_35 <- function(d) {
  mu_x2_gA_gB_gC <- mean(d$x2[d$g %in% c("A", "B", "C")])
  sd_x2_gA_gB_gC <- sd(d$x2[d$g %in% c("A", "B", "C")])
  list(mu_x2_gA_gB_gC = mu_x2_gA_gB_gC, sd_x2_gA_gB_gC = sd_x2_gA_gB_gC)
}

analyze_block_36 <- function(d) {
  cnt <- sum(d$x3 > 0, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_37 <- function(d) {
  mu_x3_gA_gB <- mean(d$x3[d$g %in% c("A", "B")], na.rm = TRUE)
  sd_x3_gA_gB <- sd(d$x3[d$g %in% c("A", "B")], na.rm = TRUE)
  list(mu_x3_gA_gB = mu_x3_gA_gB, sd_x3_gA_gB = sd_x3_gA_gB)
}

analyze_block_38 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_39 <- function(d) {
  mu_x3_gA_gC <- mean(d$x3[d$g %in% c("A", "C")], na.rm = TRUE)
  sd_x3_gA_gC <- sd(d$x3[d$g %in% c("A", "C")], na.rm = TRUE)
  list(mu_x3_gA_gC = mu_x3_gA_gC, sd_x3_gA_gC = sd_x3_gA_gC)
}

analyze_block_40 <- function(d) {
  cnt <- sum(d$x3 > 0, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_41 <- function(d) {
  mu_x3_gB_gC <- mean(d$x3[d$g %in% c("B", "C")], na.rm = TRUE)
  sd_x3_gB_gC <- sd(d$x3[d$g %in% c("B", "C")], na.rm = TRUE)
  list(mu_x3_gB_gC = mu_x3_gB_gC, sd_x3_gB_gC = sd_x3_gB_gC)
}

analyze_block_42 <- function(d) {
  cnt <- sum(d$x3 > 0, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_43 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_44 <- function(d) {
  mu_x3_gA_gB_gC <- mean(d$x3[d$g %in% c("A", "B", "C")], na.rm = TRUE)
  sd_x3_gA_gB_gC <- sd(d$x3[d$g %in% c("A", "B", "C")], na.rm = TRUE)
  list(mu_x3_gA_gB_gC = mu_x3_gA_gB_gC, sd_x3_gA_gB_gC = sd_x3_gA_gB_gC)
}

analyze_block_45 <- function(d) {
  cnt <- sum(d$x3 > 0, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_46 <- function(d) {
  mu_x1_gA_gB_gC <- mean(d$x1[d$g %in% c("A", "B", "C")])
  sd_x1_gA_gB_gC <- sd(d$x1[d$g %in% c("A", "B", "C")])
  list(mu_x1_gA_gB_gC = mu_x1_gA_gB_gC, sd_x1_gA_gB_gC = sd_x1_gA_gB_gC)
}

analyze_block_47 <- function(d) {
  cnt <- sum(d$x3 > 0, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_48 <- function(d) {
  mu_x2_gA_gB_gC <- mean(d$x2[d$g %in% c("A", "B", "C")])
  sd_x2_gA_gB_gC <- sd(d$x2[d$g %in% c("A", "B", "C")])
  list(mu_x2_gA_gB_gC = mu_x2_gA_gB_gC, sd_x2_gA_gB_gC = sd_x2_gA_gB_gC)
}

analyze_block_49 <- function(d) {
  cnt <- sum(d$x3 > 0, na.rm = TRUE)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_50 <- function(d) {
  mu_x3_gA_gB_gC <- mean(d$x3[d$g %in% c("A", "B", "C")], na.rm = TRUE)
  sd_x3_gA_gB_gC <- sd(d$x3[d$g %in% c("A", "B", "C")], na.rm = TRUE)
  list(mu_x3_gA_gB_gC = mu_x3_gA_gB_gC, sd_x3_gA_gB_gC = sd_x3_gA_gB_gC)
}

# Example usage
data <- make_data()
result <- analyze_data(data)
print(result)
