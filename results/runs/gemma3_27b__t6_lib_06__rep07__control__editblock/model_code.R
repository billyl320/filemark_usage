# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA
  g <- sample(c("A", "B"), n, replace = TRUE)
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, 0, 0.5)
  data.frame(y, x1, x2, x3, g)
}

analyze_block_1 <- function(d) {
  summary(d$y)
}

analyze_block_2 <- function(d) {
  sd(d$y)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
  table(d$g)
}

analyze_block_5 <- function(d) {
  mean(d$x2)
}

analyze_block_6 <- function(d) {
  sd(d$x2)
}

analyze_block_7 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_8 <- function(d) {
  summary(d$x3)
}

analyze_block_9 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_10 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_11 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_12 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(model)
}

analyze_block_13 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)
}

analyze_block_14 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_15 <- function(d) {
  model <- lm(y ~ x1, data = d)
  summary(model)
}

analyze_block_16 <- function(d) {
  model <- lm(y ~ x2 + x3, data = d)
  summary(model)
}

analyze_block_17 <- function(d) {
  model <- lm(y ~ x2, data = d)
  summary(model)
}

analyze_block_18 <- function(d) {
  model <- lm(y ~ x3, data = d)
  summary(model)
}

analyze_block_19 <- function(d) {
  model <- lm(y ~ g, data = d)
  summary(model)
}

analyze_block_20 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x1, y = y)) + geom_point()
}

analyze_block_21 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x2, y = y)) + geom_point()
}

analyze_block_22 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x3, y = y)) + geom_point()
}

analyze_block_23 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x1, y = y, color = g)) + geom_point()
}

analyze_block_24 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x2, y = y, color = g)) + geom_point()
}

analyze_block_25 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x3, y = y, color = g)) + geom_point()
}

analyze_block_26 <- function(d) {
  library(dplyr)
  d %>% group_by(g) %>% summarize(mean(y))
}

analyze_block_27 <- function(d) {
  library(dplyr)
  d %>% group_by(g) %>% summarize(sd(y))
}

analyze_block_28 <- function(d) {
  library(dplyr)
  d %>% filter(x1 > 1) %>% nrow()
}

analyze_block_29 <- function(d) {
  library(dplyr)
  d %>% filter(x2 > 0.5) %>% nrow()
}

analyze_block_30 <- function(d) {
  library(dplyr)
  d %>% filter(x3 < -1) %>% nrow()
}

analyze_block_31 <- function(d) {
  library(dplyr)
  d %>% filter(g == "A") %>% nrow()
}

analyze_block_32 <- function(d) {
  library(dplyr)
  d %>% filter(g == "B") %>% nrow()
}

analyze_block_33 <- function(d) {
  library(dplyr)
  d %>% filter(x1 > 1 & g == "A") %>% nrow()
}

analyze_block_34 <- function(d) {
  library(dplyr)
  d %>% filter(x1 > 1 & g == "B") %>% nrow()
}

analyze_block_35 <- function(d) {
  library(dplyr)
  d %>% filter(x2 > 0.5 & g == "A") %>% nrow()
}

analyze_block_36 <- function(d) {
  library(dplyr)
  d %>% filter(x2 > 0.5 & g == "B") %>% nrow()
}

analyze_block_37 <- function(d) {
  library(dplyr)
  d %>% filter(x3 < -1 & g == "A") %>% nrow()
}

analyze_block_38 <- function(d) {
  library(dplyr)
  d %>% filter(x3 < -1 & g == "B") %>% nrow()
}

analyze_block_39 <- function(d) {
  library(dplyr)
  d %>% filter(x1 > 1) %>% summarize(mean(y))
}

analyze_block_40 <- function(d) {
  library(dplyr)
  d %>% filter(x2 > 0.5) %>% summarize(mean(y))
}

analyze_block_41 <- function(d) {
  library(dplyr)
  d %>% filter(x3 < -1) %>% summarize(mean(y))
}

analyze_block_42 <- function(d) {
  library(dplyr)
  d %>% filter(g == "A") %>% summarize(mean(y))
}

analyze_block_43 <- function(d) {
  library(dplyr)
  d %>% filter(g == "B") %>% summarize(mean(y))
}

analyze_block_44 <- function(d) {
  library(dplyr)
  d %>% filter(x1 > 1) %>% summarize(sd(y))
}

analyze_block_45 <- function(d) {
  library(dplyr)
  d %>% filter(x2 > 0.5) %>% summarize(sd(y))
}

analyze_block_46 <- function(d) {
  library(dplyr)
  d %>% filter(x3 < -1) %>% summarize(sd(y))
}

analyze_block_47 <- function(d) {
  library(dplyr)
  d %>% filter(g == "A") %>% summarize(sd(y))
}

analyze_block_48 <- function(d) {
  library(dplyr)
  d %>% filter(g == "B") %>% summarize(sd(y))
}

analyze_block_49 <- function(d) {
  sd(d$x1)
}

analyze_block_50 <- function(d) {
  mean(d$x1)
}

analyze_block_51 <- function(d) {
  sd(d$x2)
}

analyze_block_52 <- function(d) {
  mean(d$x2)
}

analyze_block_53 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_54 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_55 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_56 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_57 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_58 <- function(d) {
  library(dplyr)
  d %>% filter(x1 > 1) %>% nrow()
}

analyze_block_59 <- function(d) {
  library(dplyr)
  d %>% filter(x2 > 0.5) %>% nrow()
}

analyze_block_60 <- function(d) {
  library(dplyr)
  d %>% filter(x3 < -1) %>% nrow()
}

analyze_block_61 <- function(d) {
  sd(d$x1)
}

analyze_block_62 <- function(d) {
  mean(d$x1)
}

analyze_block_63 <- function(d) {
  sd(d$x2)
}

analyze_block_64 <- function(d) {
  mean(d$x2)
}

analyze_block_65 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_66 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_67 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_68 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_69 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_70 <- function(d) {
  library(dplyr)
  d %>% filter(x1 > 1) %>% nrow()
}

analyze_block_71 <- function(d) {
  library(dplyr)
  d %>% filter(x2 > 0.5) %>% nrow()
}

analyze_block_72 <- function(d) {
  library(dplyr)
  d %>% filter(x3 < -1) %>% nrow()
}

analyze_block_73 <- function(d) {
  sd(d$x1)
}

analyze_block_74 <- function(d) {
  mean(d$x1)
}

analyze_block_75 <- function(d) {
  sd(d$x2)
}

analyze_block_76 <- function(d) {
  mean(d$x2)
}

analyze_block_77 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_78 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_79 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_80 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_81 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_82 <- function(d) {
  library(dplyr)
  d %>% filter(x1 > 1) %>% nrow()
}

analyze_block_83 <- function(d) {
  library(dplyr)
  d %>% filter(x2 > 0.5) %>% nrow()
}

analyze_block_84 <- function(d) {
  library(dplyr)
  d %>% filter(x3 < -1) %>% nrow()
}

analyze_block_85 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # Count rows where standardized x1 is greater than 1
  library(dplyr)
  d %>% filter(x1_std > 1) %>% nrow()
}

# ---- main ----
d <- make_data()

# Run all analyses
results <- list()
for (i in 1:85) {
  results[[i]] <- get(paste0("analyze_block_", i))(d)
}

# Print results (optional)
# for (i in 1:85) {
#   print(paste0("Block ", i, ":"))
#   print(results[[i]])
#   print("---")
# }
