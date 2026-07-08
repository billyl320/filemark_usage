# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n, mean = 5)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + 1*x2 + 0.5*x3 + rnorm(n, sd = 0.5)
  g <- sample(c("A", "B"), n, replace = TRUE)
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
  cor(d$x2, d$y)
}

analyze_block_5 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_6 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_7 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_8 <- function(d) {
  summary(lm(y ~ x3, data = d))
}

analyze_block_9 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_10 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_11 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_12 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_13 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_14 <- function(d) {
  tapply(d$y, d$g, sd)
}

analyze_block_15 <- function(d) {
  summary(lm(y ~ x1, data = d[d$g == "A", ]))
}

analyze_block_16 <- function(d) {
  summary(lm(y ~ x1, data = d[d$g == "B", ]))
}

analyze_block_17 <- function(d) {
  summary(lm(y ~ x2, data = d[d$g == "A", ]))
}

analyze_block_18 <- function(d) {
  summary(lm(y ~ x2, data = d[d$g == "B", ]))
}

analyze_block_19 <- function(d) {
  summary(lm(y ~ x3, data = d[d$g == "A", ]))
}

analyze_block_20 <- function(d) {
  summary(lm(y ~ x3, data = d[d$g == "B", ]))
}

analyze_block_21 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d[d$g == "A", ]))
}

analyze_block_22 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d[d$g == "B", ]))
}

analyze_block_23 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d[d$g == "A", ]))
}

analyze_block_24 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d[d$g == "B", ]))
}

analyze_block_25 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d[d$g == "A", ]))
}

analyze_block_26 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d[d$g == "B", ]))
}

analyze_block_27 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d[d$g == "A", ]))
}

analyze_block_28 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d[d$g == "B", ]))
}

analyze_block_29 <- function(d) {
  sd(d$x1)
}

analyze_block_30 <- function(d) {
  sd(d$x2)
}

analyze_block_31 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_32 <- function(d) {
  d$x1_centered <- d$x1 - mean(d$x1)
  sd(d$x1_centered)
}

analyze_block_33 <- function(d) {
  d$x2_centered <- d$x2 - mean(d$x2)
  sd(d$x2_centered)
}

analyze_block_34 <- function(d) {
  d$x3_centered <- d$x3 - mean(d$x3, na.rm = TRUE)
  sd(d$x3_centered, na.rm = TRUE)
}

analyze_block_35 <- function(d) {
  d$x1_standardized <- d$x1 / sd(d$x1)
  summary(d$x1_standardized)
}

analyze_block_36 <- function(d) {
  d$x2_standardized <- d$x2 / sd(d$x2)
  summary(d$x2_standardized)
}

analyze_block_37 <- function(d) {
  d$x3_standardized <- d$x3 / sd(d$x3, na.rm = TRUE)
  summary(d$x3_standardized)
}

analyze_block_38 <- function(d) {
  summary(lm(y ~ x1_standardized, data = d))
}

analyze_block_39 <- function(d) {
  summary(lm(y ~ x2_standardized, data = d))
}

analyze_block_40 <- function(d) {
  summary(lm(y ~ x3_standardized, data = d))
}

analyze_block_41 <- function(d) {
  summary(lm(y ~ x1_standardized + x2_standardized, data = d))
}

analyze_block_42 <- function(d) {
  summary(lm(y ~ x1_standardized + x3_standardized, data = d))
}

analyze_block_43 <- function(d) {
  summary(lm(y ~ x2_standardized + x3_standardized, data = d))
}

analyze_block_44 <- function(d) {
  summary(lm(y ~ x1_standardized + x2_standardized + x3_standardized, data = d))
}

analyze_block_45 <- function(d) {
  summary(lm(y ~ x1_standardized, data = d[d$g == "A", ]))
}

analyze_block_46 <- function(d) {
  summary(lm(y ~ x1_standardized, data = d[d$g == "B", ]))
}

analyze_block_47 <- function(d) {
  summary(lm(y ~ x2_standardized, data = d[d$g == "A", ]))
}

analyze_block_48 <- function(d) {
  summary(lm(y ~ x2_standardized, data = d[d$g == "B", ]))
}

analyze_block_49 <- function(d) {
  summary(lm(y ~ x3_standardized, data = d[d$g == "A", ]))
}

analyze_block_50 <- function(d) {
  summary(lm(y ~ x3_standardized, data = d[d$g == "B", ]))
}

analyze_block_51 <- function(d) {
  summary(lm(y ~ x1_standardized + x2_standardized, data = d[d$g == "A", ]))
}

analyze_block_52 <- function(d) {
  summary(lm(y ~ x1_standardized + x2_standardized, data = d[d$g == "B", ]))
}

analyze_block_53 <- function(d) {
  summary(lm(y ~ x1_standardized + x3_standardized, data = d[d$g == "A", ]))
}

analyze_block_54 <- function(d) {
  summary(lm(y ~ x1_standardized + x3_standardized, data = d[d$g == "B", ]))
}

analyze_block_55 <- function(d) {
  summary(lm(y ~ x2_standardized + x3_standardized, data = d[d$g == "A", ]))
}

analyze_block_56 <- function(d) {
  summary(lm(y ~ x2_standardized + x3_standardized, data = d[d$g == "B", ]))
}

analyze_block_57 <- function(d) {
  summary(lm(y ~ x1_standardized + x2_standardized + x3_standardized, data = d[d$g == "A", ]))
}

analyze_block_58 <- function(d) {
  summary(lm(y ~ x1_standardized + x2_standardized + x3_standardized, data = d[d$g == "B", ]))
}

# ---- main ----
set.seed(123)
d <- make_data()

# Apply the requested changes:
# 1. Block 9: Use x1 + x2
# 2. Block 31: Use na.rm = TRUE for mean calculation
# 3. Block 34: Use na.rm = TRUE for sd calculation
# 4. Block 37: Use na.rm = TRUE for sd calculation

res9 <- analyze_block_9(d)
res31 <- analyze_block_31(d)
res34 <- analyze_block_34(d)
res37 <- analyze_block_37(d)

print("Block 9:")
print(res9)
print("Block 31:")
print(res31)
print("Block 34:")
print(res34)
print("Block 37:")
print(res37)
