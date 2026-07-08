# ---- seed.R ----

# Function to generate synthetic data
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 10)
  g <- sample(letters[1:4], n, replace = TRUE)
  data.frame(y = y, x1 = x1, x2 = x2, g = g)
}

# Function to analyze block 1
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
  summary(m)
}

# Function to analyze block 2
analyze_block_2 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 2]
  list(count = cnt)
}

# Function to analyze block 3
analyze_block_3 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 3]
  list(count = cnt)
}

# Function to analyze block 4
analyze_block_4 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 4]
  list(count = cnt)
}

# Function to analyze block 5
analyze_block_5 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 5]
  list(count = cnt)
}

# Function to analyze block 6
analyze_block_6 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 6]
  list(count = cnt)
}

# Function to analyze block 7
analyze_block_7 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 7]
  list(count = cnt)
}

# Function to analyze block 8
analyze_block_8 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 8]
  list(count = cnt)
}

# Function to analyze block 9
analyze_block_9 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 9]
  list(count = cnt)
}

# Function to analyze block 10
analyze_block_10 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 10]
  list(count = cnt)
}

# Function to analyze block 11
analyze_block_11 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 11]
  list(count = cnt)
}

# Function to analyze block 12
analyze_block_12 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 12]
  list(count = cnt)
}

# Function to analyze block 13
analyze_block_13 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 13]
  list(count = cnt)
}

# Function to analyze block 14
analyze_block_14 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 14]
  list(count = cnt)
}

# Function to analyze block 15
analyze_block_15 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 15]
  list(count = cnt)
}

# Function to analyze block 16
analyze_block_16 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 16]
  list(count = cnt)
}

# Function to analyze block 17
analyze_block_17 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 17]
  list(count = cnt)
}

# Function to analyze block 18
analyze_block_18 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 18]
  list(count = cnt)
}

# Function to analyze block 19
analyze_block_19 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 19]
  list(count = cnt)
}

# Function to analyze block 20
analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 20]
  summary(m)
}

# Function to analyze block 21
analyze_block_21 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 21]
  list(count = cnt)
}

# Function to analyze block 22
analyze_block_22 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 22]
  list(count = cnt)
}

# Function to analyze block 23
analyze_block_23 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 23]
  list(count = cnt)
}

# Function to analyze block 24
analyze_block_24 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 24]
  list(count = cnt)
}

# Function to analyze block 25
analyze_block_25 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 25]
  list(count = cnt)
}

# Function to analyze block 26
analyze_block_26 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 26]
  list(count = cnt)
}

# Function to analyze block 27
analyze_block_27 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 27]
  list(count = cnt)
}

# Function to analyze block 28
analyze_block_28 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 28]
  list(count = cnt)
}

# Function to analyze block 29
analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 29]
  list(count = cnt)
}

# Function to analyze block 30
analyze_block_30 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 30]
  list(count = cnt)
}

# Function to analyze block 31
analyze_block_31 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 31]
  list(count = cnt)
}

# Function to analyze block 32
analyze_block_32 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 32]
  list(count = cnt)
}

# Function to analyze block 33
analyze_block_33 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 33]
  list(count = cnt)
}

# Function to analyze block 34
analyze_block_34 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 34]
  list(count = cnt)
}

# Function to analyze block 35
analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 35]
  list(count = cnt)
}

# Function to analyze block 36
analyze_block_36 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 36]
  list(count = cnt)
}

# Function to analyze block 37
analyze_block_37 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 37]
  list(count = cnt)
}

# Function to analyze block 38
analyze_block_38 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 38]
  list(count = cnt)
}

# Function to analyze block 39
analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 39]
  list(count = cnt)
}

# Function to analyze block 40
analyze_block_40 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 40]
  list(count = cnt)
}

# Function to analyze block 41
analyze_block_41 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 41]
  list(count = cnt)
}

# Function to analyze block 42
analyze_block_42 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 42]
  list(count = cnt)
}

# Function to analyze block 43
analyze_block_43 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 43]
  list(count = cnt)
}

# Function to analyze block 44
analyze_block_44 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 44]
  list(count = cnt)
}

# Function to analyze block 45
analyze_block_45 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 45]
  list(count = cnt)
}

# Function to analyze block 46
analyze_block_46 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 46]
  list(count = cnt)
}

# Function to analyze block 47
analyze_block_47 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 47]
  list(count = cnt)
}

# Function to analyze block 48
analyze_block_48 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 48]
  list(count = cnt)
}

# Function to analyze block 49
analyze_block_49 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 49]
  list(count = cnt)
}

# Function to analyze block 50
analyze_block_50 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 50]
  list(count = cnt)
}

# Driver code to run the analysis
d <- make_data()
res <- lapply(1:50, function(i) {
  do.call(paste0("analyze_block_", i), list(d))
})
names(res) <- paste0("block_", 1:50)

print(res)
