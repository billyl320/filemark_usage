# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA  # Introduce some missing values
  y <- 2*x1 + 0.5*x2 - x3 + rnorm(n, 0, 0.5)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  data.frame(x1, x2, x3, y, g)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_4 <- function(d) {
  table(d$g)
}

analyze_block_5 <- function(d) {
  mean(d$y)
}

analyze_block_6 <- function(d) {
  sd(d$y)
}

analyze_block_7 <- function(d) {
  summary(d$x3)
}

analyze_block_8 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_9 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_10 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_11 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_12 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x1, y = y)) + geom_point()
}

analyze_block_13 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x2, y = y)) + geom_point()
}

analyze_block_14 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x3, y = y)) + geom_point()
}

analyze_block_15 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = g, y = y)) + geom_boxplot()
}

analyze_block_16 <- function(d) {
  library(dplyr)
  d %>% group_by(g) %>% summarize(mean_y = mean(y))
}

analyze_block_17 <- function(d) {
  library(dplyr)
  d %>% group_by(g) %>% summarize(sd_y = sd(y))
}

analyze_block_18 <- function(d) {
  library(dplyr)
  d %>% filter(x1 > 0) %>% summarize(mean_y = mean(y))
}

analyze_block_19 <- function(d) {
  library(dplyr)
  d %>% filter(x2 > 0.5) %>% summarize(mean_y = mean(y))
}

analyze_block_20 <- function(d) {
  library(dplyr)
  d %>% filter(x3 > 0) %>% summarize(mean_y = mean(y))
}

analyze_block_21 <- function(d) {
  library(dplyr)
  d %>% filter(g == "A") %>% summarize(mean_y = mean(y))
}

analyze_block_22 <- function(d) {
  library(dplyr)
  d %>% filter(g == "B") %>% summarize(mean_y = mean(y))
}

analyze_block_23 <- function(d) {
  library(dplyr)
  d %>% filter(g == "C") %>% summarize(mean_y = mean(y))
}

analyze_block_24 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_25 <- function(d) {
  # Count observations with x2 > 0.5
  sum(d$x2 > 0.5)
}

analyze_block_26 <- function(d) {
  # Count observations with x3 > 0
  sum(d$x3 > 0)
}

analyze_block_27 <- function(d) {
  # Count observations with g == "A"
  sum(d$g == "A")
}

analyze_block_28 <- function(d) {
  # Count observations with g == "B"
  sum(d$g == "B")
}

analyze_block_29 <- function(d) {
  # Count observations with g == "C"
  sum(d$g == "C")
}

analyze_block_30 <- function(d) {
  # Count observations with y > 0
  sum(d$y > 0)
}

analyze_block_31 <- function(d) {
  # Count observations with y < 0
  sum(d$y < 0)
}

analyze_block_32 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_33 <- function(d) {
  # Count observations with x2 > 0.5
  sum(d$x2 > 0.5)
}

analyze_block_34 <- function(d) {
  # Count observations with x3 > 0
  sum(d$x3 > 0)
}

analyze_block_35 <- function(d) {
  # Count observations with g == "A"
  sum(d$g == "A")
}

analyze_block_36 <- function(d) {
  # Count observations with g == "B"
  sum(d$g == "B")
}

analyze_block_37 <- function(d) {
  # Count observations with g == "C"
  sum(d$g == "C")
}

analyze_block_38 <- function(d) {
  # Count observations with y > 0
  sum(d$y > 0)
}

analyze_block_39 <- function(d) {
  # Count observations with y < 0
  sum(d$y < 0)
}

analyze_block_40 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_41 <- function(d) {
  # Count observations with x2 > 0.5
  sum(d$x2 > 0.5)
}

analyze_block_42 <- function(d) {
  # Count observations with x3 > 0
  sum(d$x3 > 0)
}

analyze_block_43 <- function(d) {
  # Count observations with g == "A"
  sum(d$g == "A")
}

analyze_block_44 <- function(d) {
  # Count observations with g == "B"
  sum(d$g == "B")
}

analyze_block_45 <- function(d) {
  # Count observations with g == "C"
  sum(d$g == "C")
}

analyze_block_46 <- function(d) {
  # Count observations with y > 0
  sum(d$y > 0)
}

analyze_block_47 <- function(d) {
  # Count observations with y < 0
  sum(d$y < 0)
}

analyze_block_48 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_49 <- function(d) {
  # Count observations with x2 > 0.5
  sum(d$x2 > 0.5)
}

analyze_block_50 <- function(d) {
  # Count observations with x3 > 0
  sum(d$x3 > 0)
}

analyze_block_51 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_52 <- function(d) {
  # Count observations with g == "A"
  sum(d$g == "A")
}

analyze_block_53 <- function(d) {
  # Count observations with g == "B"
  sum(d$g == "B")
}

analyze_block_54 <- function(d) {
  # Count observations with g == "C"
  sum(d$g == "C")
}

analyze_block_55 <- function(d) {
  # Count observations with y > 0
  sum(d$y > 0)
}

analyze_block_56 <- function(d) {
  # Count observations with y < 0
  sum(d$y < 0)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Print results for each block
print("Block 1:")
print(analyze_block_1(d))
print("Block 2:")
print(analyze_block_2(d))
print("Block 3:")
print(analyze_block_3(d))
print("Block 4:")
print(analyze_block_4(d))
print("Block 5:")
print(analyze_block_5(d))
print("Block 6:")
print(analyze_block_6(d))
print("Block 7:")
print(analyze_block_7(d))
print("Block 8:")
print(analyze_block_8(d))
print("Block 9:")
print(analyze_block_9(d))
print("Block 10:")
print(analyze_block_10(d))
print("Block 11:")
print(analyze_block_11(d))
print("Block 12:")
analyze_block_12(d)
print("Block 13:")
analyze_block_13(d)
print("Block 14:")
analyze_block_14(d)
print("Block 15:")
analyze_block_15(d)
print("Block 16:")
print(analyze_block_16(d))
print("Block 17:")
print(analyze_block_17(d))
print("Block 18:")
print(analyze_block_18(d))
print("Block 19:")
print(analyze_block_19(d))
print("Block 20:")
print(analyze_block_20(d))
print("Block 21:")
print(analyze_block_21(d))
print("Block 22:")
print(analyze_block_22(d))
print("Block 23:")
print(analyze_block_23(d))
print("Block 24:")
print(analyze_block_24(d))
print("Block 25:")
print(analyze_block_25(d))
print("Block 26:")
print(analyze_block_26(d))
print("Block 27:")
print(analyze_block_27(d))
print("Block 28:")
print(analyze_block_28(d))
print("Block 29:")
print(analyze_block_29(d))
print("Block 30:")
print(analyze_block_30(d))
print("Block 31:")
print(analyze_block_31(d))
print("Block 32:")
print(analyze_block_32(d))
print("Block 33:")
print(analyze_block_33(d))
print("Block 34:")
print(analyze_block_34(d))
print("Block 35:")
print(analyze_block_35(d))
print("Block 36:")
print(analyze_block_36(d))
print("Block 37:")
print(analyze_block_37(d))
print("Block 38:")
print(analyze_block_38(d))
print("Block 39:")
print(analyze_block_39(d))
print("Block 40:")
print(analyze_block_40(d))
print("Block 41:")
print(analyze_block_41(d))
print("Block 42:")
print(analyze_block_42(d))
print("Block 43:")
print(analyze_block_43(d))
print("Block 44:")
print(analyze_block_44(d))
print("Block 45:")
print(analyze_block_45(d))
print("Block 46:")
print(analyze_block_46(d))
print("Block 47:")
print(analyze_block_47(d))
print("Block 48:")
print(analyze_block_48(d))
print("Block 49:")
print(analyze_block_49(d))
print("Block 50:")
print(analyze_block_50(d))
print("Block 51:")
print(analyze_block_51(d))
print("Block 52:")
print(analyze_block_52(d))
print("Block 53:")
print(analyze_block_53(d))
print("Block 54:")
print(analyze_block_54(d))
print("Block 55:")
print(analyze_block_55(d))
print("Block 56:")
print(analyze_block_56(d))
