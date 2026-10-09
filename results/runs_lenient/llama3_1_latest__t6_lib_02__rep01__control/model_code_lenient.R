res_57 <- analyze_block_57(d)
analyze_block_57 <- function(d) {
  res <- list()
  res$mean_x1 <- mean(d$x1, na.rm = TRUE)
  res$median_x2 <- median(d$x2, na.rm = TRUE)
  return(res)
}
res_58 <- analyze_block_58(d)
analyze_block_58 <- function(d) {
  res <- list()
  res$mean_x1 <- mean(d$x1[d$x1 > 0], na.rm = TRUE)
  return(res)
}
res_59 <- analyze_block_59(d)
analyze_block_59 <- function(d) {
  res <- list()
  res$mean_x2 <- mean(d$x2[d$x1 > 0], na.rm = TRUE)
  return(res)
}
res_60 <- analyze_block_60(d)
analyze_block_60 <- function(d) {
  res <- list()
  m <- lm(y ~ x1 + x2, data = d)
  res$coefficients <- coef(m)
  res$r_squared <- summary(m)$r.squared
  return(res)
}
res_61 <- analyze_block_61(d)
analyze_block_61 <- function(d) {
  res <- list()
  res$mean_x3 <- mean(d$x3, na.rm = TRUE)
  return(res)
}
res_62 <- analyze_block_62(d)
analyze_block_62 <- function(d) {
  res <- list()
  res$group_means_y <- tapply(d$y, d$g, mean)
  return(res)
}
res_63 <- analyze_block_63(d)
analyze_block_63 <- function(d) {
  res <- list()
  res$mean_x1 <- mean(d$x1[d$x2 > 0], na.rm = TRUE)
  return(res)
}
res_64 <- analyze_block_64(d)
analyze_block_64 <- function(d) {
  res <- list()
  res$mean_x3 <- mean(d$x3[d$x1 > 0], na.rm = TRUE)
  return(res)
}
res_65 <- analyze_block_65(d)
analyze_block_65 <- function(d) {
  res <- list()
  m <- lm(y ~ x1 + x2, data = d)
  res$coefficients <- coef(m)
  res$r_squared <- summary(m)$r.squared
  return(res)
}
res_66 <- analyze_block_66(d)
analyze_block_66 <- function(d) {
  res <- list()
  res$mean_x3 <- mean(d$x3, na.rm = TRUE)
  return(res)
}
res_67 <- analyze_block_67(d)
analyze_block_67 <- function(d) {
  res <- list()
  res$group_means_y <- tapply(d$y, d$g, mean)
  return(res)
}
res_68 <- analyze_block_68(d)
analyze_block_68 <- function(d) {
  res <- list()
  res$mean_x1 <- mean(d$x1[d$x2 > 0], na.rm = TRUE)
  return(res)
}
res_69 <- analyze_block_69(d)
analyze_block_69 <- function(d) {
  res <- list()
  res$mean_x3 <- mean(d$x3[d$x1 > 0], na.rm = TRUE)
  return(res)
}
res_70 <- analyze_block_70(d)
analyze_block_70 <- function(d) {
  res <- list()
  m <- lm(y ~ x1 + x2, data = d)
  res$coefficients <- coef(m)
  res$r_squared <- summary(m)$r.squared
  return(res)
}
res_71 <- analyze_block_71(d)
analyze_block_71 <- function(d) {
  res <- list()
  res$mean_x3 <- mean(d$x3, na.rm = TRUE)
  return(res)
}
res_72 <- analyze_block_72(d)
analyze_block_72 <- function(d) {
  res <- list()
  res$group_means_y <- tapply(d$y, d$g, mean)
  return(res)
}
res_73 <- analyze_block_73(d)
analyze_block_73 <- function(d) {
  res <- list()
  res$mean_x1 <- mean(d$x1[d$x2 > 0], na.rm = TRUE)
  return(res)
}
res_74 <- analyze_block_74(d)
analyze_block_74 <- function(d) {
  res <- list()
  res$mean_x3 <- mean(d$x3[d$x1 > 0], na.rm = TRUE)
  return(res)
}
res_75 <- analyze_block_75(d)
analyze_block_75 <- function(d) {
  res <- list()
  m <- lm(y ~ x1 + x2, data = d)
  res$coefficients <- coef(m)
  res$r_squared <- summary(m)$r.squared
  return(res)
}
res_76 <- analyze_block_76(d)
analyze_block_76 <- function(d) {
  res <- list()
  res$mean_x3 <- mean(d$x3, na.rm = TRUE)
  return(res)
}
res_77 <- analyze_block_77(d)
analyze_block_77 <- function(d) {
  res <- list()
  res$group_means_y <- tapply(d$y, d$g, mean)
  return(res)
}
res_78 <- analyze_block_78(d)
analyze_block_78 <- function(d) {
  res <- list()
  res$mean_x1 <- mean(d$x1[d$x2 > 0], na.rm = TRUE)
  return(res)
}
res_79 <- analyze_block_79(d)
analyze_block_79 <- function(d) {
  res <- list()
  res$mean_x3 <- mean(d$x3[d$x1 > 0], na.rm = TRUE)
  return(res)
}
res_80 <- analyze_block_80(d)
analyze_block_80 <- function(d) {
  res <- list()
  m <- lm(y ~ x1 + x2, data = d)
  res$coefficients <- coef(m)
  res$r_squared <- summary(m)$r.squared
  return(res)
}
res_81 <- analyze_block_81(d)
analyze_block_81 <- function(d) {
  res <- list()
  res$mean_x3 <- mean(d$x3, na.rm = TRUE)
  return(res)
}
res_82 <- analyze_block_82(d)
analyze_block_82 <- function(d) {
  res <- list()
  res$group_means_y <- tapply(d$y, d$g, mean)
  return(res)
}
res_83 <- analyze_block_83(d)
analyze_block_83 <- function(d) {
  res <- list()
  res$mean_x1 <- mean(d$x1[d$x2 > 0], na.rm = TRUE)
  return(res)
}
res_84 <- analyze_block_84(d)
analyze_block_84 <- function(d) {
  res <- list()
  res$mean_x3 <- mean(d$x3[d$x1 > 0], na.rm = TRUE)
  return(res)
}
res_85 <- analyze_block_85(d)
analyze_block_85 <- function(d) {
  res <- list()
  m <- lm(y ~ x1 + x2, data = d)
  res$coefficients <- coef(m)
  res$r_squared <- summary(m)$r.squared
  return(res)
}
res_86 <- analyze_block_86(d)
analyze_block_86 <- function(d) {
  res <- list()
  res$mean_x3 <- mean(d$x3, na.rm = TRUE)
  return(res)
}
res_87 <- analyze_block_87(d)
analyze_block_87 <- function(d) {
  res <- list()
  res$group_means_y <- tapply(d$y, d$g, mean)
  return(res)
}
res_88 <- analyze_block_88(d)
analyze_block_88 <- function(d) {
  res <- list()
  res$mean_x1 <- mean(d$x1[d$x2 > 0], na.rm = TRUE)
  return(res)
}
res_89 <- analyze_block_89(d)
analyze_block_89 <- function(d) {
  res <- list()
  res$mean_x3 <- mean(d$x3[d$x1 > 0], na.rm = TRUE)
  return(res)
}
res_90 <- analyze_block_90(d)
analyze_block_90 <- function(d) {
  res <- list()
  m <- lm(y ~ x1 + x2, data = d)
  res$coefficients <- coef(m)
  res$r_squared <- summary(m)$r.squared
  return(res)
}
