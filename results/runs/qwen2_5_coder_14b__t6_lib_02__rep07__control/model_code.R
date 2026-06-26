# ---- data generation ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(letters[1:3], size=n, replace=TRUE)
  y <- 2*x1 + 3*x2 + rnorm(n)
  
  data.frame(x1=x1, x2=x2, g=g, y=y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data=d)
  summary(m)
}

analyze_block_2 <- function(d) {
  mean(d$x3, na.rm=TRUE)
}

analyze_block_3 <- function(d) {
  sd(d$x3, na.rm=TRUE)
}

analyze_block_4 <- function(d) {
  median(d$x3, na.rm=TRUE)
}

analyze_block_5 <- function(d) {
  quantile(d$x3, probs=0.25, na.rm=TRUE)
}

analyze_block_6 <- function(d) {
  quantile(d$x3, probs=0.75, na.rm=TRUE)
}

analyze_block_7 <- function(d) {
  range(d$x3, na.rm=TRUE)
}

analyze_block_8 <- function(d) {
  min(d$x3, na.rm=TRUE)
}

analyze_block_9 <- function(d) {
  max(d$x3, na.rm=TRUE)
}

analyze_block_10 <- function(d) {
  sum(d$x3, na.rm=TRUE)
}

analyze_block_11 <- function(d) {
  prod(d$x3, na.rm=TRUE)
}

analyze_block_12 <- function(d) {
  var(d$x3, na.rm=TRUE)
}

analyze_block_13 <- function(d) {
  sd(d$x3, na.rm=TRUE)^2
}

analyze_block_14 <- function(d) {
  IQR(d$x3, na.rm=TRUE)
}

analyze_block_15 <- function(d) {
  fivenum(d$x3, na.rm=TRUE)
}

analyze_block_16 <- function(d) {
  boxplot.stats(d$x3)$stats
}

analyze_block_17 <- function(d) {
  hist(d$x3, plot=FALSE)
}

analyze_block_18 <- function(d) {
  density(d$x3)
}

analyze_block_19 <- function(d) {
  ecdf(d$x3)(d$x3)
}

analyze_block_20 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_21 <- function(d) {
  cov(d$x1, d$y)
}

analyze_block_22 <- function(d) {
  t.test(d$x1 ~ d$g)$estimate
}

analyze_block_23 <- function(d) {
  t.test(d$x1 ~ d$g)$conf.int
}

analyze_block_24 <- function(d) {
  t.test(d$x1 ~ d$g)$p.value
}

analyze_block_25 <- function(d) {
  aov(d$y ~ d$g)$coefficients
}

analyze_block_26 <- function(d) {
  anova(aov(d$y ~ d$g))["d$g", "Sum Sq"]
}

analyze_block_27 <- function(d) {
  anova(aov(d$y ~ d$g))["d$g", "Mean Sq"]
}

analyze_block_28 <- function(d) {
  anova(aov(d$y ~ d$g))["d$g", "F value"]
}

analyze_block_29 <- function(d) {
  anova(aov(d$y ~ d$g))["d$g", "Pr(>F)"]
}

analyze_block_30 <- function(d) {
  lm(y ~ x1 + x2, data=d)$coefficients
}

analyze_block_31 <- function(d) {
  summary(lm(y ~ x1 + x2, data=d))$r.squared
}

analyze_block_32 <- function(d) {
  summary(lm(y ~ x1 + x2, data=d))$adj.r.squared
}

analyze_block_33 <- function(d) {
  summary(lm(y ~ x1 + x2, data=d))$fstatistic[1]
}

analyze_block_34 <- function(d) {
  summary(lm(y ~ x1 + x2, data=d))$fstatistic[2]
}

analyze_block_35 <- function(d) {
  summary(lm(y ~ x1 + x2, data=d))$fstatistic[3]
}

analyze_block_36 <- function(d) {
  summary(lm(y ~ x1 + x2, data=d))$p.value
}

analyze_block_37 <- function(d) {
  confint(lm(y ~ x1 + x2, data=d))
}

analyze_block_38 <- function(d) {
  predict(lm(y ~ x1 + x2, data=d), newdata=data.frame(x1=mean(d$x1), x2=mean(d$x2)))
}

analyze_block_39 <- function(d) {
  confint(lm(y ~ x1 + x2, data=d), level=0.95)
}

analyze_block_40 <- function(d) {
  predict(lm(y ~ x1 + x2, data=d), newdata=data.frame(x1=mean(d$x1), x2=mean(d$x2)), interval="confidence", level=0.95)
}

analyze_block_41 <- function(d) {
  predict(lm(y ~ x1 + x2, data=d), newdata=data.frame(x1=mean(d$x1), x2=mean(d$x2)), interval="prediction", level=0.95)
}

analyze_block_42 <- function(d) {
  residuals(lm(y ~ x1 + x2, data=d))
}

analyze_block_43 <- function(d) {
  rstandard(lm(y ~ x1 + x2, data=d))
}

analyze_block_44 <- function(d) {
  rstudent(lm(y ~ x1 + x2, data=d))
}

analyze_block_45 <- function(d) {
  cooks.distance(lm(y ~ x1 + x2, data=d))
}

analyze_block_46 <- function(d) {
  hatvalues(lm(y ~ x1 + x2, data=d))
}

analyze_block_47 <- function(d) {
  influence.measures(lm(y ~ x1 + x2, data=d))$infmat
}

analyze_block_48 <- function(d) {
  influence.measures(lm(y ~ x1 + x2, data=d))$dffits
}

analyze_block_49 <- function(d) {
  influence.measures(lm(y ~ x1 + x2, data=d))$covratio
}

analyze_block_50 <- function(d) {
  influence.measures(lm(y ~ x1 + x2, data=d))$leverage
}

analyze_block_51 <- function(d) {
  influence.measures(lm(y ~ x1 + x2, data=d))$cooksd
}

analyze_block_52 <- function(d) {
  influence.measures(lm(y ~ x1 + x2, data=d))$dist
}

analyze_block_53 <- function(d) {
  influence.measures(lm(y ~ x1 + x2, data=d))$hat
}

analyze_block_54 <- function(d) {
  influence.measures(lm(y ~ x1 + x2, data=d))$influence
}

analyze_block_55 <- function(d) {
  influence.measures(lm(y ~ x1 + x2, data=d))$dfbetas
}

analyze_block_56 <- function(d) {
  influence.measures(lm(y ~ x1 + x2, data=d))$dcooksd
}

analyze_block_57 <- function(d) {
  influence.measures(lm(y ~ x1 + x2, data=d))$dffits
}

analyze_block_58 <- function(d) {
  influence.measures(lm(y ~ x1 + x2, data=d))$covratio
}

analyze_block_59 <- function(d) {
  influence.measures(lm(y ~ x1 + x2, data=d))$leverage
}

analyze_block_60 <- function(d) {
  influence.measures(lm(y ~ x1 + x2, data=d))$cooksd
}

analyze_block_61 <- function(d) {
  mean(d$x3, na.rm=TRUE)
}

analyze_block_62 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_63 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_64 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_65 <- function(d) {
  m <- lm(y ~ x1 + x2, data=d)
  summary(m)
}

# ---- driver code ----
set.seed(123)

d <- make_data()

res <- list()
for (i in 1:65) {
  res[[i]] <- do.call(paste0("analyze_block_", i), list(d))
}

print(res)
