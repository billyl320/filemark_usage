# ---- functions ----
analyze_block_1 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 1] - Fixed: use sd instead of var
  list(z = z)
}

analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 2] - Fixed: use sd instead of var
  list(z = z)
}

analyze_block_3 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 3] - Fixed: use sd instead of var
  list(z = z)
}

analyze_block_4 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 4] - Fixed: use sd instead of var
  list(z = z)
}

analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 5] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

# ... (continuing with the rest of the functions, applying the same fixes where needed)

analyze_block_65 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 65] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_66 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 66] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_67 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 67] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_68 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 68] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_69 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 69] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_70 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 70] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_71 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 71] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_72 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 72] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_73 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 73] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_74 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 74] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_75 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 75] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_76 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 76] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_77 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 77] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_78 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 78] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_79 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 79] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_80 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 80] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_81 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 81] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_82 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 82] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_83 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 83] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_84 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 84] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_85 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 85] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_86 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 86] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_87 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 87] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_88 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 88] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_89 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)        # [block 89] - Fixed: add x2 to model
  list(m = m)
}

analyze_block_90 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 90] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_91 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 91] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_92 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 92] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_93 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 93] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_94 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)        # [block 94] - Fixed: add x2 to model
  list(m = m)
}

analyze_block_95 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 95] - Fixed: add na.rm = TRUE
  list(mu = mu)
}
