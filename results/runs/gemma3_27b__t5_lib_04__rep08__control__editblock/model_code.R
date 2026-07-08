# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- sample(c(0, 1), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 + x3 + rnorm(n, 0, 0.5)
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_2 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_3 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_4 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_5 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_6 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_7 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_8 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_9 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_10 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_11 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_12 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_13 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_14 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_15 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_16 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_17 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_18 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_19 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_20 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_21 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_22 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_23 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(model)$r.squared)
}

analyze_block_24 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_25 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(model)$r.squared)
}

analyze_block_26 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_27 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_28 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(model)$r.squared)
}

analyze_block_29 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_30 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(model)$r.squared)
}

analyze_block_31 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_32 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_33 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(model)$r.squared)
}

analyze_block_34 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_35 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(model)$r.squared)
}

analyze_block_36 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_37 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_38 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(model)$r.squared)
}

analyze_block_39 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_40 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(model)$r.squared)
}

analyze_block_41 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_42 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_43 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(model)$r.squared)
}

analyze_block_44 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_45 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(model)$r.squared)
}

analyze_block_46 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_47 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_48 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(model)$r.squared)
}

analyze_block_49 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_50 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(model)$r.squared)
}

analyze_block_51 <- function(d) {
  sd_x1 <- sd(d$x1)
  z <- d$x1 / sd_x1
  list(sdz = sd(z))
}

analyze_block_52 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_53 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(model)$r.squared)
}

analyze_block_54 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

analyze_block_55 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  list(r2 = summary(model)$r.squared)
}

# ---- main ----
data <- make_data()

results <- list()
results$block1 <- analyze_block_1(data)
results$block2 <- analyze_block_2(data)
results$block3 <- analyze_block_3(data)
results$block4 <- analyze_block_4(data)
results$block5 <- analyze_block_5(data)
results$block6 <- analyze_block_6(data)
results$block7 <- analyze_block_7(data)
results$block8 <- analyze_block_8(data)
results$block9 <- analyze_block_9(data)
results$block10 <- analyze_block_10(data)
results$block11 <- analyze_block_11(data)
results$block12 <- analyze_block_12(data)
results$block13 <- analyze_block_13(data)
results$block14 <- analyze_block_14(data)
results$block15 <- analyze_block_15(data)
results$block16 <- analyze_block_16(data)
results$block17 <- analyze_block_17(data)
results$block18 <- analyze_block_18(data)
results$block19 <- analyze_block_19(data)
results$block20 <- analyze_block_20(data)
results$block21 <- analyze_block_21(data)
results$block22 <- analyze_block_22(data)
results$block23 <- analyze_block_23(data)
results$block24 <- analyze_block_24(data)
results$block25 <- analyze_block_25(data)
results$block26 <- analyze_block_26(data)
results$block27 <- analyze_block_27(data)
results$block28 <- analyze_block_28(data)
results$block29 <- analyze_block_29(data)
results$block30 <- analyze_block_30(data)
results$block31 <- analyze_block_31(data)
results$block32 <- analyze_block_32(data)
results$block33 <- analyze_block_33(data)
results$block34 <- analyze_block_34(data)
results$block35 <- analyze_block_35(data)
results$block36 <- analyze_block_36(data)
results$block37 <- analyze_block_37(data)
results$block38 <- analyze_block_38(data)
results$block39 <- analyze_block_39(data)
results$block40 <- analyze_block_40(data)
results$block41 <- analyze_block_41(data)
results$block42 <- analyze_block_42(data)
results$block43 <- analyze_block_43(data)
results$block44 <- analyze_block_44(data)
results$block45 <- analyze_block_45(data)
results$block46 <- analyze_block_46(data)
results$block47 <- analyze_block_47(data)
results$block48 <- analyze_block_48(data)
results$block49 <- analyze_block_49(data)
results$block50 <- analyze_block_50(data)
results$block51 <- analyze_block_51(data)
results$block52 <- analyze_block_52(data)
results$block53 <- analyze_block_53(data)
results$block54 <- analyze_block_54(data)
results$block55 <- analyze_block_55(data)

print(results)
