# ---- helper functions ----

make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
  d <- data.frame(x1, x2, y)
  return(d)
}

# ---- analyze blocks ----

analyze_block_1 <- function(d) {
  # No changes needed
  summary(d)
}

analyze_block_2 <- function(d) {
  # No changes needed
  cor(d$x1, d$y)
}

analyze_block_3 <- function(d) {
  # No changes needed
  lm(y ~ x1, data = d)
}

analyze_block_4 <- function(d) {
  # No changes needed
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_5 <- function(d) {
  # No changes needed
  mean(d$x1)
}

analyze_block_6 <- function(d) {
  # No changes needed
  sd(d$x1)
}

analyze_block_7 <- function(d) {
  # No changes needed
  var(d$x1)
}

analyze_block_8 <- function(d) {
  # No changes needed
  quantile(d$x1, probs = c(0.25, 0.5, 0.75))
}

analyze_block_9 <- function(d) {
  # No changes needed
  hist(d$x1)
}

analyze_block_10 <- function(d) {
  # No changes needed
  boxplot(d$x1)
}

analyze_block_11 <- function(d) {
  # No changes needed
  plot(d$x1, d$y)
}

analyze_block_12 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point()
}

analyze_block_13 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_smooth(method = "lm")
}

analyze_block_14 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_point()
}

analyze_block_15 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_smooth(method = "lm")
}

analyze_block_16 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, color = factor(d$g))) + geom_density()
}

analyze_block_17 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, color = factor(d$g))) + geom_density()
}

analyze_block_18 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(d$g))) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_19 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(d$g))) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_20 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, fill = factor(d$g))) + geom_histogram(bins = 30)
}

analyze_block_21 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, fill = factor(d$g))) + geom_histogram(bins = 30)
}

analyze_block_22 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(d$g))) + geom_boxplot()
}

analyze_block_23 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(d$g))) + geom_boxplot()
}

analyze_block_24 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_25 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_26 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_27 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_28 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point() + facet_grid(~ g)
}

analyze_block_29 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_point() + facet_grid(~ g)
}

analyze_block_30 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_31 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_32 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_33 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_34 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_35 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_36 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_37 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_38 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_39 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_40 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_41 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_42 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_43 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_44 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_45 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_46 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_47 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_48 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_49 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_50 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_51 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_52 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_53 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_54 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_55 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_56 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_57 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_58 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_59 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_60 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_61 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_62 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_63 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_64 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_65 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_66 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_67 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_68 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_69 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_70 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_71 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_72 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_73 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_74 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_75 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_76 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_77 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_78 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_79 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_80 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_81 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_82 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_83 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_84 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_85 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_86 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_87 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_88 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_89 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_90 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_91 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_92 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_93 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_94 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_95 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_96 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_97 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y)) + geom_point() + facet_wrap(~ g)
}

analyze_block_98 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_99 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x2, y = y, color = factor(g))) + geom_smooth(method = "lm")
}

analyze_block_100 <- function(d) {
  # No changes needed
  ggplot(data = d, aes(x = x1, y = y)) + geom_point() + facet_wrap(~ g)
}

# Example usage:
d <- data.frame(x1 = rnorm(100), x2 = rnorm(100), y = rnorm(100))
analyze_block_1(d)  # This will plot the relationship between x1 and y
