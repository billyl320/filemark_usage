# ---- helpers ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- c(rnorm(n-5), rep(NA, 5))
  y <- x1 + x2 + rnorm(n, 0, 0.5)
  data.frame(x1, x2, x3, y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  list(gm = tapply(d$y, d$x1, mean), counts = table(d$x1))
}
analyze_block_2 <- function(d) {
  list(sdz = sd((d$x1 - mean(d$x1)) / sd(d$x1)), mn = mean(d$x1))
}
analyze_block_3 <- function(d) {
  list(cnt = sum(d$x1 > 1), prp = mean(d$x1 > 1))
}
analyze_block_4 <- function(d) {
  list(rmse = sqrt(mean((d$y - (d$x1 + d$x2))^2)), r2 = cor(d$y, d$x1 + d$x2)^2)
}
analyze_block_5 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE), sdv = sd(d$x3, na.rm = TRUE))
}
analyze_block_6 <- function(d) {
  list(gm = tapply(d$y, d$x2, mean), counts = table(d$x2))
}
analyze_block_7 <- function(d) {
  list(sdz = sd((d$x1 - mean(d$x1)) / sd(d$x1)), mn = mean(d$x1))
}
analyze_block_8 <- function(d) {
  list(cnt = sum(d$x2 > 1), prp = mean(d$x2 > 1))
}
analyze_block_9 <- function(d) {
  list(rmse = sqrt(mean((d$y - (d$x1 + d$x2))^2)), r2 = cor(d$y, d$x1 + d$x2)^2)
}
analyze_block_10 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE), sdv = sd(d$x3, na.rm = TRUE))
}
analyze_block_11 <- function(d) {
  list(gm = tapply(d$y, d$x1, mean), counts = table(d$x1))
}
analyze_block_12 <- function(d) {
  list(sdz = sd((d$x1 - mean(d$x1)) / sd(d$x1)), mn = mean(d$x1))
}
analyze_block_13 <- function(d) {
  list(cnt = sum(d$x1 > 1), prp = mean(d$x1 > 1))
}
analyze_block_14 <- function(d) {
  list(rmse = sqrt(mean((d$y - (d$x1 + d$x2))^2)), r2 = cor(d$y, d$x1 + d$x2)^2)
}
analyze_block_15 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE), sdv = sd(d$x3, na.rm = TRUE))
}
analyze_block_16 <- function(d) {
  list(gm = tapply(d$y, d$x2, mean), counts = table(d$x2))
}
analyze_block_17 <- function(d) {
  list(sdz = sd((d$x1 - mean(d$x1)) / sd(d$x1)), mn = mean(d$x1))
}
analyze_block_18 <- function(d) {
  list(cnt = sum(d$x2 > 1), prp = mean(d$x2 > 1))
}
analyze_block_19 <- function(d) {
  list(rmse = sqrt(mean((d$y - (d$x1 + d$x2))^2)), r2 = cor(d$y, d$x1 + d$x2)^2)
}
analyze_block_20 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE), sdv = sd(d$x3, na.rm = TRUE))
}
analyze_block_21 <- function(d) {
  list(gm = tapply(d$y, d$x1, mean), counts = table(d$x1))
}
analyze_block_22 <- function(d) {
  list(sdz = sd((d$x1 - mean(d$x1)) / sd(d$x1)), mn = mean(d$x1))
}
analyze_block_23 <- function(d) {
  list(cnt = sum(d$x1 > 1), prp = mean(d$x1 > 1))
}
analyze_block_24 <- function(d) {
  list(rmse = sqrt(mean((d$y - (d$x1 + d$x2))^2)), r2 = cor(d$y, d$x1 + d$x2)^2)
}
analyze_block_25 <- function(d) {
  list(sdz = sd((d$x1 - mean(d$x1)) / sd(d$x1)), mn = mean(d$x1))
}
analyze_block_26 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE), sdv = sd(d$x3, na.rm = TRUE))
}
analyze_block_27 <- function(d) {
  list(gm = tapply(d$y, d$x2, mean), counts = table(d$x2))
}
analyze_block_28 <- function(d) {
  list(sdz = sd((d$x1 - mean(d$x1)) / sd(d$x1)), mn = mean(d$x1))
}
analyze_block_29 <- function(d) {
  list(cnt = sum(d$x2 > 1), prp = mean(d$x2 > 1))
}
analyze_block_30 <- function(d) {
  list(rmse = sqrt(mean((d$y - (d$x1 + d$x2))^2)), r2 = cor(d$y, d$x1 + d$x2)^2)
}
analyze_block_31 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE), sdv = sd(d$x3, na.rm = TRUE))
}
analyze_block_32 <- function(d) {
  list(gm = tapply(d$y, d$x1, mean), counts = table(d$x1))
}
analyze_block_33 <- function(d) {
  list(sdz = sd((d$x1 - mean(d$x1)) / sd(d$x1)), mn = mean(d$x1))
}
analyze_block_34 <- function(d) {
  list(cnt = sum(d$x1 > 1), prp = mean(d$x1 > 1))
}
analyze_block_35 <- function(d) {
  list(rmse = sqrt(mean((d$y - (d$x1 + d$x2))^2)), r2 = cor(d$y, d$x1 + d$x2)^2)
}
analyze_block_36 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE), sdv = sd(d$x3, na.rm = TRUE))
}
analyze_block_37 <- function(d) {
  list(gm = tapply(d$y, d$x2, mean), counts = table(d$x2))
}
analyze_block_38 <- function(d) {
  list(sdz = sd((d$x1 - mean(d$x1)) / sd(d$x1)), mn = mean(d$x1))
}
analyze_block_39 <- function(d) {
  list(cnt = sum(d$x2 > 1), prp = mean(d$x2 > 1))
}
analyze_block_40 <- function(d) {
  list(rmse = sqrt(mean((d$y - (d$x1 + d$x2))^2)), r2 = cor(d$y, d$x1 + d$x2)^2)
}
analyze_block_41 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE), sdv = sd(d$x3, na.rm = TRUE))
}
analyze_block_42 <- function(d) {
  list(gm = tapply(d$y, d$x1, mean), counts = table(d$x1))
}
analyze_block_43 <- function(d) {
  list(sdz = sd((d$x1 - mean(d$x1)) / sd(d$x1)), mn = mean(d$x1))
}
analyze_block_44 <- function(d) {
  list(cnt = sum(d$x1 > 1), prp = mean(d$x1 > 1))
}
analyze_block_45 <- function(d) {
  list(rmse = sqrt(mean((d$y - (d$x1 + d$x2))^2)), r2 = cor(d$y, d$x1 + d$x2)^2)
}
analyze_block_46 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE), sdv = sd(d$x3, na.rm = TRUE))
}
analyze_block_47 <- function(d) {
  list(gm = tapply(d$y, d$x2, mean), counts = table(d$x2))
}
analyze_block_48 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE), sdv = sd(d$x3, na.rm = TRUE))
}
analyze_block_49 <- function(d) {
  list(sdz = sd((d$x1 - mean(d$x1)) / sd(d$x1)), mn = mean(d$x1))
}
analyze_block_50 <- function(d) {
  list(sdz = sd((d$x1 - mean(d$x1)) / sd(d$x1)), mn = mean(d$x1))
}
analyze_block_51 <- function(d) {
  list(cnt = sum(d$x2 > 1), prp = mean(d$x2 > 1))
}
analyze_block_52 <- function(d) {
  list(rmse = sqrt(mean((d$y - (d$x1 + d$x2))^2)), r2 = cor(d$y, d$x1 + d$x2)^2)
}
analyze_block_53 <- function(d) {
  list(mu = mean(d$x3, na.rm = TRUE), sdv = sd(d$x3, na.rm = TRUE))
}
analyze_block_54 <- function(d) {
  list(gm = tapply(d$y, d$x1, mean), counts = table(d$x1))
}
analyze_block_55 <- function(d) {
  list(sdz = sd((d$x1 - mean(d$x1)) / sd(d$x1)), mn = mean(d$x1))
}

# ---- You probably want to run this ----
# res <- lapply(1:55, function(i) do.call(paste0("analyze_block_", i), list(d = d)))
