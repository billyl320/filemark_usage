# ---- data generation ----
make_data <- function() {
  n <- sample(100:200, size=1)
  x1 <- rnorm(n, mean=5, sd=2)
  x2 <- runif(n, min=0, max=10)
  x3 <- rexp(n, rate=0.1)
  g <- sample(c("A", "B"), size=n, replace=TRUE)
  y <- 2 + 0.5*x1 - 0.3*x2 + rnorm(n, sd=1)
  data.frame(x1=x1, x2=x2, x3=x3, g=g, y=y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  summary(d$x1)
}
analyze_block_2 <- function(d) {
  hist(d$x1)
}
analyze_block_3 <- function(d) {
  boxplot(d$x1 ~ d$g)
}
analyze_block_4 <- function(d) {
  cor(d$x1, d$x2)
}
analyze_block_5 <- function(d) {
  lm(y ~ x1 + x2, data=d)$coefficients
}
analyze_block_6 <- function(d) {
  table(d$g)
}
analyze_block_7 <- function(d) {
  mean(d$x3, na.rm=TRUE)
}
analyze_block_8 <- function(d) {
  sd(d$x3, na.rm=TRUE)
}
analyze_block_9 <- function(d) {
  quantile(d$x3, probs=c(0.25, 0.75), na.rm=TRUE)
}
analyze_block_10 <- function(d) {
  var(d$x3, na.rm=TRUE)
}
analyze_block_11 <- function(d) {
  summary(lm(y ~ x1 + x2 + g, data=d))
}
analyze_block_12 <- function(d) {
  anova(lm(y ~ x1 + x2 + g, data=d))
}
analyze_block_13 <- function(d) {
  t.test(y ~ g, data=d)
}
analyze_block_14 <- function(d) {
  pairwise.t.test(y ~ g, data=d)
}
analyze_block_15 <- function(d) {
  summary(aov(y ~ x1 * x2, data=d))
}
analyze_block_16 <- function(d) {
  lm(y ~ poly(x1, 2), data=d)$coefficients
}
analyze_block_17 <- function(d) {
  summary(lm(y ~ log(x1 + 1), data=d))
}
analyze_block_18 <- function(d) {
  summary(lm(y ~ I(x1^2), data=d))
}
analyze_block_19 <- function(d) {
  summary(lm(y ~ sqrt(x1), data=d))
}
analyze_block_20 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_21 <- function(d) {
  mean(d$y, na.rm=TRUE)
}
analyze_block_22 <- function(d) {
  sd(d$y, na.rm=TRUE)
}
analyze_block_23 <- function(d) {
  min(d$y, na.rm=TRUE)
}
analyze_block_24 <- function(d) {
  max(d$y, na.rm=TRUE)
}
analyze_block_25 <- function(d) {
  quantile(d$y, probs=c(0.25, 0.75), na.rm=TRUE)
}
analyze_block_26 <- function(d) {
  var(d$y, na.rm=TRUE)
}
analyze_block_27 <- function(d) {
  summary(lm(y ~ x1 + I(x1^2), data=d))
}
analyze_block_28 <- function(d) {
  summary(lm(y ~ x1 + I(log(x1 + 1)), data=d))
}
analyze_block_29 <- function(d) {
  summary(lm(y ~ x1 + I(sqrt(x1)), data=d))
}
analyze_block_30 <- function(d) {
  summary(lm(y ~ x1 + g, data=d))
}
analyze_block_31 <- function(d) {
  summary(lm(y ~ x2 + g, data=d))
}
analyze_block_32 <- function(d) {
  summary(lm(y ~ x1 + x2 + g, data=d))
}
analyze_block_33 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + g, data=d))
}
analyze_block_34 <- function(d) {
  summary(lm(y ~ log(x1 + 1) + g, data=d))
}
analyze_block_35 <- function(d) {
  summary(lm(y ~ I(x1^2) + g, data=d))
}
analyze_block_36 <- function(d) {
  summary(lm(y ~ sqrt(x1) + g, data=d))
}
analyze_block_37 <- function(d) {
  mean(d$x3, na.rm=TRUE)
}
analyze_block_38 <- function(d) {
  sd(d$x3, na.rm=TRUE)
}
analyze_block_39 <- function(d) {
  min(d$x3, na.rm=TRUE)
}
analyze_block_40 <- function(d) {
  max(d$x3, na.rm=TRUE)
}
analyze_block_41 <- function(d) {
  quantile(d$x3, probs=c(0.25, 0.75), na.rm=TRUE)
}
analyze_block_42 <- function(d) {
  var(d$x3, na.rm=TRUE)
}
analyze_block_43 <- function(d) {
  summary(lm(y ~ x1 + I(x1^2) + g, data=d))
}
analyze_block_44 <- function(d) {
  summary(lm(y ~ x1 + I(log(x1 + 1)) + g, data=d))
}
analyze_block_45 <- function(d) {
  summary(lm(y ~ x1 + I(sqrt(x1)) + g, data=d))
}
analyze_block_46 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + I(log(x1 + 1)), data=d))
}
analyze_block_47 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + I(sqrt(x1)), data=d))
}
analyze_block_48 <- function(d) {
  summary(lm(y ~ log(x1 + 1) + I(sqrt(x1)), data=d))
}
analyze_block_49 <- function(d) {
  summary(lm(y ~ x1 + I(log(x1 + 1)) + I(sqrt(x1)), data=d))
}
analyze_block_50 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + x2, data=d))
}
analyze_block_51 <- function(d) {
  summary(lm(y ~ log(x1 + 1) + x2, data=d))
}
analyze_block_52 <- function(d) {
  summary(lm(y ~ I(sqrt(x1)) + x2, data=d))
}
analyze_block_53 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + log(x1 + 1), data=d))
}
analyze_block_54 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + I(sqrt(x1)), data=d))
}
analyze_block_55 <- function(d) {
  summary(lm(y ~ log(x1 + 1) + I(sqrt(x1)), data=d))
}
analyze_block_56 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + x2 + g, data=d))
}
analyze_block_57 <- function(d) {
  summary(lm(y ~ log(x1 + 1) + x2 + g, data=d))
}
analyze_block_58 <- function(d) {
  summary(lm(y ~ I(sqrt(x1)) + x2 + g, data=d))
}
analyze_block_59 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean=mean(z), sd=sd(z))
}
analyze_block_60 <- function(d) {
  summary(lm(y ~ x1 + I(x1^2) + x2, data=d))
}
analyze_block_61 <- function(d) {
  summary(lm(y ~ x1 + I(log(x1 + 1)) + x2, data=d))
}
analyze_block_62 <- function(d) {
  summary(lm(y ~ x1 + I(sqrt(x1)) + x2, data=d))
}
analyze_block_63 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + x2 + g, data=d))
}
analyze_block_64 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean=mean(z), sd=sd(z))
}
analyze_block_65 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_66 <- function(d) {
  summary(lm(y ~ x1 + I(x1^2) + x2 + g, data=d))
}
analyze_block_67 <- function(d) {
  mean(d$x3, na.rm=TRUE)
}
analyze_block_68 <- function(d) {
  sd(d$x3, na.rm=TRUE)
}
analyze_block_69 <- function(d) {
  min(d$x3, na.rm=TRUE)
}
analyze_block_70 <- function(d) {
  max(d$x3, na.rm=TRUE)
}
analyze_block_71 <- function(d) {
  quantile(d$x3, probs=c(0.25, 0.75), na.rm=TRUE)
}
analyze_block_72 <- function(d) {
  var(d$x3, na.rm=TRUE)
}
analyze_block_73 <- function(d) {
  summary(lm(y ~ x1 + I(x1^2) + x2 + g, data=d))
}
analyze_block_74 <- function(d) {
  summary(lm(y ~ log(x1 + 1) + x2 + g, data=d))
}
analyze_block_75 <- function(d) {
  summary(lm(y ~ I(sqrt(x1)) + x2 + g, data=d))
}
analyze_block_76 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + log(x1 + 1), data=d))
}
analyze_block_77 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + I(sqrt(x1)), data=d))
}
analyze_block_78 <- function(d) {
  summary(lm(y ~ log(x1 + 1) + I(sqrt(x1)), data=d))
}
analyze_block_79 <- function(d) {
  summary(lm(y ~ x1 + I(log(x1 + 1)) + I(sqrt(x1)), data=d))
}
analyze_block_80 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + x2 + g, data=d))
}
analyze_block_81 <- function(d) {
  summary(lm(y ~ log(x1 + 1) + x2 + g, data=d))
}
analyze_block_82 <- function(d) {
  summary(lm(y ~ I(sqrt(x1)) + x2 + g, data=d))
}
analyze_block_83 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + log(x1 + 1), data=d))
}
analyze_block_84 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + I(sqrt(x1)), data=d))
}
analyze_block_85 <- function(d) {
  summary(lm(y ~ log(x1 + 1) + I(sqrt(x1)), data=d))
}
analyze_block_86 <- function(d) {
  summary(lm(y ~ x1 + I(log(x1 + 1)) + I(sqrt(x1)), data=d))
}
analyze_block_87 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + log(x1 + 1), data=d))
}
analyze_block_88 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + I(sqrt(x1)), data=d))
}
analyze_block_89 <- function(d) {
  summary(lm(y ~ log(x1 + 1) + I(sqrt(x1)), data=d))
}
analyze_block_90 <- function(d) {
  summary(lm(y ~ x1 + I(log(x1 + 1)) + I(sqrt(x1)), data=d))
}
analyze_block_91 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + log(x1 + 1), data=d))
}
analyze_block_92 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + I(sqrt(x1)), data=d))
}
analyze_block_93 <- function(d) {
  summary(lm(y ~ log(x1 + 1) + I(sqrt(x1)), data=d))
}
analyze_block_94 <- function(d) {
  summary(lm(y ~ x1 + I(log(x1 + 1)) + I(sqrt(x1)), data=d))
}
analyze_block_95 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + log(x1 + 1), data=d))
}
analyze_block_96 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + I(sqrt(x1)), data=d))
}
analyze_block_97 <- function(d) {
  summary(lm(y ~ log(x1 + 1) + I(sqrt(x1)), data=d))
}
analyze_block_98 <- function(d) {
  summary(lm(y ~ x1 + I(log(x1 + 1)) + I(sqrt(x1)), data=d))
}
analyze_block_99 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + log(x1 + 1), data=d))
}
analyze_block_100 <- function(d) {
  summary(lm(y ~ poly(x1, 2) + I(sqrt(x1)), data=d))
}

# ---- driver code ----
set.seed(42)
d <- make_data()

results <- list()
for (i in 1:100) {
  results[[i]] <- do.call(get(paste0("analyze_block_", i)), list(d))
}

print(results)
