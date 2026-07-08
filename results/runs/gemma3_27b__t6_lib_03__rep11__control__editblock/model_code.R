# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, 0, 0.5)
  g <- sample(c("A", "B"), n, replace = TRUE)
  data.frame(y, x1, x2, x3, g)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) { list(summary(lm(y ~ x1, data = d))) }
analyze_block_2 <- function(d) { list(summary(lm(y ~ x2, data = d))) }
analyze_block_3 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_4 <- function(d) { list(summary(lm(y ~ x1 * x2, data = d))) }
analyze_block_5 <- function(d) { list(summary(lm(y ~ x1 + x2 + x1*x2, data = d))) }
analyze_block_6 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d))) }
analyze_block_7 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + x1*x2, data = d))) }
analyze_block_8 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + x1*x3, data = d))) }
analyze_block_9 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + x2*x3, data = d))) }
analyze_block_10 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + x1*x2*x3, data = d))) }
analyze_block_11 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + x1*x2 + x1*x3 + x2*x3, data = d))) }
analyze_block_12 <- function(d) { list(table(d$g))}
analyze_block_13 <- function(d) { list(summary(lm(y ~ x1 + g, data = d)))}
analyze_block_14 <- function(d) { list(summary(lm(y ~ x2 + g, data = d)))}
analyze_block_15 <- function(d) { list(summary(lm(y ~ x1 + x2 + g, data = d)))}
analyze_block_16 <- function(d) { list(summary(lm(y ~ x1 * g, data = d)))}
analyze_block_17 <- function(d) { list(summary(lm(y ~ x2 * g, data = d)))}
analyze_block_18 <- function(d) { list(summary(lm(y ~ x1 + x2 + x1*g + x2*g, data = d)))}
analyze_block_19 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g, data = d)))}
analyze_block_20 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x1*g, data = d)))}
analyze_block_21 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x2*g, data = d)))}
analyze_block_22 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x3*g, data = d)))}
analyze_block_23 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x1*x2 + x1*g + x2*g, data = d)))}
analyze_block_24 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x1*x3 + x1*g + x3*g, data = d)))}
analyze_block_25 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x2*x3 + x2*g + x3*g, data = d)))}
analyze_block_26 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x1*x2 + x1*g + x2*g + x1*x3 + x1*g + x3*g, data = d)))}
analyze_block_27 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x1*x2 + x2*g + x3*g + x1*x3 + x1*g + x2*x3 + x2*g + x3*g, data = d)))}
analyze_block_28 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x1*x2*g + x1*x3*g + x2*x3*g, data = d)))}
analyze_block_29 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x1*x2*g + x1*x3*g + x2*x3*g + x1*x2*x3*g, data = d)))}
analyze_block_30 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x1*x2 + x1*g + x2*g + x1*x3 + x1*g + x3*g + x2*x3 + x2*g + x3*g + x1*x2*g + x1*x3*g + x2*x3*g, data = d)))}
analyze_block_31 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x1*x2 + x1*g + x2*g + x1*x3 + x1*g + x3*g + x2*x3 + x2*g + x3*g + x1*x2*g + x1*x3*g + x2*x3*g + x1*x2*x3*g, data = d)))}
analyze_block_32 <- function(d) { list(summary(lm(y ~ x1, data = d)))}
analyze_block_33 <- function(d) { list(summary(lm(y ~ x2, data = d)))}
analyze_block_34 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d)))}
analyze_block_35 <- function(d) { list(summary(lm(y ~ x1 * x2, data = d)))}
analyze_block_36 <- function(d) { list(summary(lm(y ~ x1 + x2 + x1*x2, data = d)))}
analyze_block_37 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d)))}
analyze_block_38 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + x1*x2, data = d)))}
analyze_block_39 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + x1*x3, data = d)))}
analyze_block_40 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + x2*x3, data = d)))}
analyze_block_41 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + x1*x2*x3, data = d)))}
analyze_block_42 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + x1*x2 + x1*x3 + x2*x3, data = d)))}
analyze_block_43 <- function(d) { list(table(d$g))}
analyze_block_44 <- function(d) { list(summary(lm(y ~ x1 + g, data = d)))}
analyze_block_45 <- function(d) { list(summary(lm(y ~ x2 + g, data = d)))}
analyze_block_46 <- function(d) { list(summary(lm(y ~ x1 + x2 + g, data = d)))}
analyze_block_47 <- function(d) { list(summary(lm(y ~ x1 * g, data = d)))}
analyze_block_48 <- function(d) { list(summary(lm(y ~ x2 * g, data = d)))}
analyze_block_49 <- function(d) { list(summary(lm(y ~ x1 + x2 + x1*g + x2*g, data = d)))}
analyze_block_50 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g, data = d)))}

# ---- modified analysis functions ----
analyze_block_1 <- function(d) {
  x1_scaled <- d$x1 / sd(d$x1)
  list(summary(lm(y ~ x1_scaled, data = d)))
}

analyze_block_2 <- function(d) {
  x2_scaled <- d$x2 / sd(d$x2)
  list(summary(lm(y ~ x2_scaled, data = d)))
}

analyze_block_3 <- function(d) {
  x1_scaled <- d$x1 / sd(d$x1)
  x2_scaled <- d$x2 / sd(d$x2)
  list(summary(lm(y ~ x1_scaled + x2_scaled, data = d)))
}

analyze_block_4 <- function(d) {
  x1_scaled <- d$x1 / sd(d$x1)
  x2_scaled <- d$x2 / sd(d$x2)
  list(summary(lm(y ~ x1_scaled * x2_scaled, data = d)))
}

analyze_block_5 <- function(d) {
  x1_scaled <- d$x1 / sd(d$x1)
  x2_scaled <- d$x2 / sd(d$x2)
  list(summary(lm(y ~ x1_scaled + x2_scaled + x1_scaled*x2_scaled, data = d)))
}

analyze_block_6 <- function(d) {
  x1_scaled <- d$x1 / sd(d$x1)
  x2_scaled <- d$x2 / sd(d$x2)
  x3_scaled <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(summary(lm(y ~ x1_scaled + x2_scaled + x3_scaled, data = d)))
}

analyze_block_7 <- function(d) {
  x1_scaled <- d$x1 / sd(d$x1)
  x2_scaled <- d$x2 / sd(d$x2)
  x3_scaled <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(summary(lm(y ~ x1_scaled + x2_scaled + x3_scaled + x1_scaled*x2_scaled, data = d)))
}

analyze_block_8 <- function(d) {
  x1_scaled <- d$x1 / sd(d$x1)
  x2_scaled <- d$x2 / sd(d$x2)
  x3_scaled <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(summary(lm(y ~ x1_scaled + x2_scaled + x3_scaled + x1_scaled*x3_scaled, data = d)))
}

analyze_block_9 <- function(d) {
  x1_scaled <- d$x1 / sd(d$x1)
  x2_scaled <- d$x2 / sd(d$x2)
  x3_scaled <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(summary(lm(y ~ x1_scaled + x2_scaled + x3_scaled + x2_scaled*x3_scaled, data = d)))
}

analyze_block_10 <- function(d) {
  x1_scaled <- d$x1 / sd(d$x1)
  x2_scaled <- d$x2 / sd(d$x2)
  x3_scaled <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(summary(lm(y ~ x1_scaled + x2_scaled + x3_scaled + x1_scaled*x2_scaled*x3_scaled, data = d)))
}

analyze_block_11 <- function(d) {
  x1_scaled <- d$x1 / sd(d$x1)
  x2_scaled <- d$x2 / sd(d$x2)
  x3_scaled <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(summary(lm(y ~ x1_scaled + x2_scaled + x3_scaled + x1_scaled*x2_scaled + x1_scaled*x3_scaled + x2_scaled*x3_scaled, data = d)))
}

analyze_block_12 <- function(d) { list(table(d$g))}
analyze_block_13 <- function(d) { list(summary(lm(y ~ x1 + g, data = d)))}
analyze_block_14 <- function(d) { list(summary(lm(y ~ x2 + g, data = d)))}
analyze_block_15 <- function(d) { list(summary(lm(y ~ x1 + x2 + g, data = d)))}
analyze_block_16 <- function(d) { list(summary(lm(y ~ x1 * g, data = d)))}
analyze_block_17 <- function(d) { list(summary(lm(y ~ x2 * g, data = d)))}
analyze_block_18 <- function(d) { list(summary(lm(y ~ x1 + x2 + x1*g + x2*g, data = d)))}
analyze_block_19 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g, data = d)))}
analyze_block_20 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x1*g, data = d)))}
analyze_block_21 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x2*g, data = d)))}
analyze_block_22 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x3*g, data = d)))}
analyze_block_23 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x1*x2 + x1*g + x2*g, data = d)))}
analyze_block_24 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x1*x3 + x1*g + x3*g, data = d)))}
analyze_block_25 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x2*x3 + x2*g + x3*g, data = d)))}
analyze_block_26 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x1*x2 + x1*g + x2*g + x1*x3 + x1*g + x3*g, data = d)))}
analyze_block_27 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x1*x2 + x1*g + x2*g + x1*x3 + x1*g + x3*g + x2*x3 + x2*g + x3*g, data = d)))}
analyze_block_28 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x1*x2*g + x1*x3*g + x2*x3*g, data = d)))}
analyze_block_29 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x1*x2*x3*g, data = d)))}
analyze_block_30 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3 + g + x1*x2 + x1*g + x2*g + x1*x3 + x1*g + x3*g + x2*x3 + x2*g + x3*g, data = d)))}

# ---- run the analysis ----
data <- data.frame(x1 = rnorm(100), x2 = rnorm(100), x3 = rnorm(100), g = factor(sample(c("A", "B"), 100, replace = TRUE)))

results <- list()
for (i in 1:30) {
  results[[i]] <- get(paste0("analyze_block_", i))(data)
}

print(results)
