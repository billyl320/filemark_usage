# ---- data generation ----

make_data <- function(n = 100) {
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n, mean = 5, sd = 2)
  g <- sample(c("A", "B"), n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 - 4 * x3 + rnorm(n)
  data.frame(x1, x2, x3, g, y)
}

# ---- analysis blocks ----

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  mean(d$y)
}

analyze_block_3 <- function(d) {
  sd(d$x2)
}

analyze_block_4 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  t.test(d$y ~ d$g)$p.value
}

analyze_block_6 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)$coefficients[2]
}

analyze_block_7 <- function(d) {
  quantile(d$x3, 0.9)
}

analyze_block_8 <- function(d) {
  sum(d$g == "A")
}

analyze_block_9 <- function(d) {
  var(d$x1)
}

analyze_block_10 <- function(d) {
  mean(d$x2[d$g == "B"])
}

analyze_block_11 <- function(d) {
  sd(d$x3[d$g == "A"])
}

analyze_block_12 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_13 <- function(d) {
  t.test(d$y ~ d$g)$estimate
}

analyze_block_14 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)$coefficients[3]
}

analyze_block_15 <- function(d) {
  quantile(d$x1, 0.75)
}

analyze_block_16 <- function(d) {
  sum(d$g == "B")
}

analyze_block_17 <- function(d) {
  var(d$x2)
}

analyze_block_18 <- function(d) {
  mean(d$x3[d$g == "A"])
}

analyze_block_19 <- function(d) {
  sd(d$x1[d$g == "B"])
}

analyze_block_20 <- function(d) {
  sum(d$x1 > 1)                 # [block 20]
}

analyze_block_21 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_22 <- function(d) {
  t.test(d$y ~ d$g)$conf.int
}

analyze_block_23 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)$coefficients[4]
}

analyze_block_24 <- function(d) {
  quantile(d$x2, 0.5)
}

analyze_block_25 <- function(d) {
  sum(d$g == "A")
}

analyze_block_26 <- function(d) {
  var(d$x3)
}

analyze_block_27 <- function(d) {
  mean(d$x1[d$g == "B"])
}

analyze_block_28 <- function(d) {
  sd(d$x2[d$g == "A"])
}

analyze_block_29 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_30 <- function(d) {
  t.test(d$y ~ d$g)$p.value
}

analyze_block_31 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)$coefficients[5]
}

analyze_block_32 <- function(d) {
  quantile(d$x3, 0.25)
}

analyze_block_33 <- function(d) {
  sum(d$g == "B")
}

analyze_block_34 <- function(d) {
  var(d$x1)
}

analyze_block_35 <- function(d) {
  mean(d$x2[d$g == "A"])
}

analyze_block_36 <- function(d) {
  sd(d$x3[d$g == "B"])
}

analyze_block_37 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 37]
  sdv <- sd(d$x3)
  list(mu = mu, sdv = sdv)
}

analyze_block_38 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_39 <- function(d) {
  t.test(d$y ~ d$g)$conf.int
}

analyze_block_40 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)$coefficients[6]
}

analyze_block_41 <- function(d) {
  quantile(d$x1, 0.95)
}

analyze_block_42 <- function(d) {
  sum(d$g == "A")
}

analyze_block_43 <- function(d) {
  var(d$x2)
}

analyze_block_44 <- function(d) {
  mean(d$x3[d$g == "B"])
}

analyze_block_45 <- function(d) {
  sd(d$x1[d$g == "A"])
}

analyze_block_46 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_47 <- function(d) {
  t.test(d$y ~ d$g)$p.value
}

analyze_block_48 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)$coefficients[7]
}

analyze_block_49 <- function(d) {
  quantile(d$x2, 0.1)
}

analyze_block_50 <- function(d) {
  sum(d$g == "B")
}

analyze_block_51 <- function(d) {
  var(d$x3)
}

analyze_block_52 <- function(d) {
  mean(d$x1[d$g == "A"])
}

analyze_block_53 <- function(d) {
  sd(d$x2[d$g == "B"])
}

analyze_block_54 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_55 <- function(d) {
  t.test(d$y ~ d$g)$conf.int
}

analyze_block_56 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)$coefficients[8]
}

analyze_block_57 <- function(d) {
  quantile(d$x3, 0.9)
}

analyze_block_58 <- function(d) {
  sum(d$g == "A")
}

analyze_block_59 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 59]
  list(z = z, mean_z = mean(z), sd_z = sd(z))
}

analyze_block_60 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_61 <- function(d) {
  t.test(d$y ~ d$g)$p.value
}

analyze_block_62 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)$coefficients[9]
}

analyze_block_63 <- function(d) {
  quantile(d$x1, 0.5)
}

analyze_block_64 <- function(d) {
  sum(d$g == "B")
}

analyze_block_65 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 65]
  list(cnt = cnt, prop = cnt / nrow(d))
}

analyze_block_66 <- function(d) {
  var(d$x2)
}

analyze_block_67 <- function(d) {
  mean(d$x3[d$g == "A"])
}

analyze_block_68 <- function(d) {
  sd(d$x1[d$g == "B"])
}

analyze_block_69 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_70 <- function(d) {
  t.test(d$y ~ d$g)$conf.int
}

analyze_block_71 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)$coefficients[10]
}

analyze_block_72 <- function(d) {
  quantile(d$x2, 0.9)
}

analyze_block_73 <- function(d) {
  sum(d$g == "A")
}

analyze_block_74 <- function(d) {
  var(d$x3)
}

analyze_block_75 <- function(d) {
  mean(d$x1[d$g == "B"])
}

analyze_block_76 <- function(d) {
  sd(d$x2[d$g == "A"])
}

analyze_block_77 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_78 <- function(d) {
  t.test(d$y ~ d$g)$p.value
}

analyze_block_79 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)$coefficients[11]
}

analyze_block_80 <- function(d) {
  quantile(d$x3, 0.5)
}

analyze_block_81 <- function(d) {
  sum(d$g == "B")
}

analyze_block_82 <- function(d) {
  var(d$x1)
}

analyze_block_83 <- function(d) {
  mean(d$x2[d$g == "A"])
}

analyze_block_84 <- function(d) {
  sd(d$x3[d$g == "B"])
}

analyze_block_85 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_86 <- function(d) {
  t.test(d$y ~ d$g)$conf.int
}

analyze_block_87 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)$coefficients[12]
}

analyze_block_88 <- function(d) {
  quantile(d$x1, 0.95)
}

analyze_block_89 <- function(d) {
  sum(d$g == "A")
}

analyze_block_90 <- function(d) {
  var(d$x2)
}

analyze_block_91 <- function(d) {
  mean(d$x3[d$g == "B"])
}

analyze_block_92 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 92]
  sdv <- sd(d$x3)
  list(mu = mu, sdv = sdv)
}

# ---- driver code ----

set.seed(123)
d <- make_data()

results <- lapply(paste0("analyze_block_", 1:92), function(f) {
  do.call(get(f), list(d))
})

names(results) <- paste0("block_", 1:92)

print(results)
