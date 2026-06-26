# ---- functions ----
analyze_block_1 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_2 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_3 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count = sum(d$x1 > 1))
}

analyze_block_4 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_5 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_6 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_7 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count = sum(d$x1 > 1))
}

analyze_block_8 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_9 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_10 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_11 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count = sum(d$x1 > 1))
}

analyze_block_12 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_13 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_14 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_15 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count = sum(d$x1 > 1))
}

analyze_block_16 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_17 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_18 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_19 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count = sum(d$x1 > 1))
}

analyze_block_20 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_21 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_22 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_23 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count = sum(d$x1 > 1))
}

analyze_block_24 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_25 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_26 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_27 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count = sum(d$x1 > 1))
}

analyze_block_28 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_29 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_30 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_31 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count = sum(d$x1 > 1))
}

analyze_block_32 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_33 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_34 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_35 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count = sum(d$x1 > 1))
}

analyze_block_36 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_37 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_38 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_39 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count = sum(d$x1 > 1))
}

analyze_block_40 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_41 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_42 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_43 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count = sum(d$x1 > 1))
}

analyze_block_44 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_45 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_46 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_47 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count = sum(d$x1 > 1))
}

analyze_block_48 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_49 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_50 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_51 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count = sum(d$x1 > 1))
}

analyze_block_52 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_53 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_54 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_55 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count = sum(d$x1 > 1))
}

analyze_block_56 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_57 <- function(d) {
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_58 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

analyze_block_59 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  list(count = sum(d$x1 > 1))
}

analyze_block_60 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(d$y ~ d$x1 + d$x2)
  list(r2 = summary(m)$r.squared)
}

# ---- driver code ----
# You can run this to test the functions
# d <- data.frame(x1 = rnorm(100), x2 = rnorm(100), y = rnorm(100))
# analyze_block_1(d)
# analyze_block_2(d)
# etc.
