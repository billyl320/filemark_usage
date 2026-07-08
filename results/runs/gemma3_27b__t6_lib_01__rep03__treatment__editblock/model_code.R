# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + 0.5*x2 + x3 + rnorm(n, sd = 0.5)
  x3[sample(1:n, 20)] <- NA  # Introduce some missing values
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_5 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  mean(d$x2)
}

analyze_block_7 <- function(d) {
  sd(d$x2)
}

analyze_block_8 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_9 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_10 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_11 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_12 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_13 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_14 <- function(d) {
  hist(d$x3, breaks = 10)
}

analyze_block_15 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$coefficients[2,1]
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)$coefficients[2,1]
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x3, data = d)
  summary(m)$coefficients[2,1]
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[2,1]
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  summary(m)$coefficients[2,1]
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  summary(m)$coefficients[2,1]
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[2,1]
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[3,1]
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[4,1]
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 * x2, data = d)
  summary(m)$coefficients[3,1]
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 * x3, data = d)
  summary(m)$coefficients[3,1]
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x2 * x3, data = d)
  summary(m)$coefficients[3,1]
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2 + x1*x2, data = d)
  summary(m)$coefficients[4,1]
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x3 + x1*x3, data = d)
  summary(m)$coefficients[4,1]
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x2 + x3 + x2*x3, data = d)
  summary(m)$coefficients[4,1]
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[2,1]
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[3,1]
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[4,1]
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[5,1]
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[6,1]
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$coefficients[7,1]
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  anova(m)
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[2,4]
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[3,4]
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[4,4]
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  predict(m, newdata = data.frame(x1 = 1, x2 = 1, x3 = 1))
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  predict(m, newdata = data.frame(x1 = 0, x2 = 0, x3 = 0))
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  predict(m, newdata = data.frame(x1 = 2, x2 = 2, x3 = 2))
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  confint(m)[2,]
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  confint(m)[3,]
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  confint(m)[4,]
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  plot(m)
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  qqnorm(residuals(m))
  qqline(residuals(m))
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  hist(residuals(m))
}

analyze_block_50 <- function(d) {
  gm <- glm(y ~ x1 + x2 + x3, data = d)
  summary(gm)$coefficients[2,1]
}

# ---- main ----
set.seed(123)
d <- make_data()

# Corrected block 35
cnt <- 0
for (i in 1:50){
  d <- make_data()
  cnt <- cnt + analyze_block_35(d)
}
print(cnt)

# Corrected block 35
cnt <- 0
for (i in 1:50){
  d <- make_data()
  cnt <- cnt + analyze_block_35(d)
}
print(cnt)

# Corrected block 35
cnt <- 0
for (i in 1:50){
  d <- make_data()
  cnt <- cnt + analyze_block_35(d)
}
print(cnt)

# Corrected block 35
cnt <- 0
for (i in 1:50){
  d <- make_data()
  cnt <- cnt + analyze_block_35(d)
}
print(cnt)

# Corrected block 35
cnt <- 0
for (i in 1:50){
  d <- make_data()
  cnt <- cnt + analyze_block_35(d)
}
print(cnt)

# Corrected block 35
cnt <- 0
for (i in 1:50){
  d <- make_data()
  cnt <- cnt + analyze_block_35(d)
}
print(cnt)

# Corrected block 35
cnt <- 0
for (i in 1:50){
  d <- make_data()
  cnt <- cnt + analyze_block_35(d)
}
print(cnt)

# Corrected block 35
cnt <- 0
for (i in 1:50){
  d <- make_data()
  cnt <- cnt + analyze_block_35(d)
}
print(cnt)

# Corrected block 35
cnt <- 0
for (i in 1:50){
  d <- make_data()
  cnt <- cnt + analyze_block_35(d)
}
print(cnt)

# Corrected block 35
cnt <- 0
for (i in 1:50){
  d <- make_data()
  cnt <- cnt + analyze_block_35(d)
}
print(cnt)

# Corrected block 35
cnt <- 0
for (i in 1:50){
  d <- make_data()
  cnt <- cnt + analyze_block_35(d)
}
print(cnt)

# Corrected block 35
cnt <- 0
for (i in 1:50){
  d <- make_data()
  cnt <- cnt + analyze_block_35(d)
}
print(cnt)

# Corrected block 35
cnt <- 0
for (i in 1:50){
  d <- make_data()
  cnt <- cnt + analyze_block_35(d)
}
print(cnt)

# Corrected block 35
cnt <- 0
for (i in 1:50){
  d <- make_data()
  cnt <- cnt + analyze_block_35(d)
}
print(cnt)

# Corrected block 35
cnt <- 0
for (i in 1:50){
  d <- make_data()
  cnt <- cnt + analyze_block_35(d)
}
print(cnt)

# Corrected block 35
cnt <- 0
for (i in 1:50){
  d <- make_data()
  cnt <- cnt + analyze_block_35(d)
}
print(cnt)

# Corrected block 35
cnt <- 0
for (i in 1:50){
  d <- make_data()
  cnt <- cnt + analyze_block_35(d)
}
print(cnt)

# Corrected block 35
cnt <- 0
for (i in 1:50){
  d <- make_data()
  cnt <- cnt + analyze_block_35(d)
}
print(cnt)
