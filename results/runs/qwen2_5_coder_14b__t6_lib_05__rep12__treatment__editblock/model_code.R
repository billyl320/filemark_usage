# ---- seed.R ----

# Function to generate data
make_data <- function() {
  n <- 100
  set.seed(42)
  d <- data.frame(
    y = rnorm(n, mean = 50, sd = 10),
    x1 = rnorm(n, mean = 30, sd = 5),
    x2 = rnorm(n, mean = 20, sd = 3)
  )
  return(d)
}

# Function to analyze block 1
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
  summary(m)
}

# Function to analyze block 2
analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 2]
  summary(m)
}

# Function to analyze block 3
analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 3]
  summary(m)
}

# Function to analyze block 4
analyze_block_4 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 4]
  summary(m)
}

# Function to analyze block 5
analyze_block_5 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 5]
  summary(m)
}

# Function to analyze block 6
analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 6]
  summary(m)
}

# Function to analyze block 7
analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 7]
  summary(m)
}

# Function to analyze block 8
analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 8]
  summary(m)
}

# Function to analyze block 9
analyze_block_9 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 9]
  summary(m)
}

# Function to analyze block 10
analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 10]
  summary(m)
}

# Function to analyze block 11
analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 11]
  summary(m)
}

# Function to analyze block 12
analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 12]
  summary(m)
}

# Function to analyze block 13
analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 13]
  summary(m)
}

# Function to analyze block 14
analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 14]
  summary(m)
}

# Function to analyze block 15
analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 15]
  summary(m)
}

# Function to analyze block 16
analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 16]
  summary(m)
}

# Function to analyze block 17
analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 17]
  summary(m)
}

# Function to analyze block 18
analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 18]
  summary(m)
}

# Function to analyze block 19
analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 19]
  summary(m)
}

# Function to analyze block 20
analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 20]
  summary(m)
}

# Function to analyze block 21
analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 21]
  summary(m)
}

# Function to analyze block 22
analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 22]
  summary(m)
}

# Function to analyze block 23
analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 23]
  summary(m)
}

# Function to analyze block 24
analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 24]
  summary(m)
}

# Function to analyze block 25
analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 25]
  summary(z)
}

# Function to analyze block 26
analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 26]
  summary(m)
}

# Function to analyze block 27
analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 27]
  summary(m)
}

# Function to analyze block 28
analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 28]
  summary(m)
}

# Function to analyze block 29
analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 29]
  summary(m)
}

# Function to analyze block 30
analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 30]
  summary(m)
}

# Function to analyze block 31
analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 31]
  summary(m)
}

# Function to analyze block 32
analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 32]
  summary(m)
}

# Function to analyze block 33
analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 33]
  summary(m)
}

# Function to analyze block 34
analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 34]
  summary(m)
}

# Function to analyze block 35
analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 35]
  summary(m)
}

# Function to analyze block 36
analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 36]
  summary(m)
}

# Function to analyze block 37
analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 37]
  summary(m)
}

# Function to analyze block 38
analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 38]
  summary(m)
}

# Function to analyze block 39
analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 39]
  summary(m)
}

# Function to analyze block 40
analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 40]
  summary(m)
}

# Function to analyze block 41
analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 41]
  summary(m)
}

# Function to analyze block 42
analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 42]
  summary(m)
}

# Function to analyze block 43
analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 43]
  summary(m)
}

# Function to analyze block 44
analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 44]
  summary(m)
}

# Function to analyze block 45
analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 45]
  summary(m)
}

# Function to analyze block 46
analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 46]
  summary(m)
}

# Function to analyze block 47
analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 47]
  summary(m)
}

# Function to analyze block 48
analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 48]
  summary(m)
}

# Function to analyze block 49
analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 49]
  summary(m)
}

# Function to analyze block 50
analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 50]
  summary(m)
}

# Function to analyze block 51
analyze_block_51 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 51]
  summary(m)
}

# Function to analyze block 52
analyze_block_52 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 52]
  summary(m)
}

# Function to analyze block 53
analyze_block_53 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 53]
  summary(m)
}

# Function to analyze block 54
analyze_block_54 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 54]
  summary(m)
}

# Function to analyze block 55
analyze_block_55 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 55]
  summary(m)
}

# Function to analyze block 56
analyze_block_56 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 56]
  summary(m)
}

# Function to analyze block 57
analyze_block_57 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 57]
  summary(m)
}

# Function to analyze block 58
analyze_block_58 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 58]
  summary(m)
}

# Function to analyze block 59
analyze_block_59 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 59]
  summary(m)
}

# Function to analyze block 60
analyze_block_60 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 60]
  summary(m)
}

# Function to analyze block 61
analyze_block_61 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 61]
  summary(m)
}

# Function to analyze block 62
analyze_block_62 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 62]
  summary(m)
}

# Function to analyze block 63
analyze_block_63 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 63]
  summary(m)
}

# Function to analyze block 64
analyze_block_64 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 64]
  summary(m)
}

# Function to analyze block 65
analyze_block_65 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 65]
  summary(m)
}

# Function to analyze block 66
analyze_block_66 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 66]
  summary(m)
}

# Function to analyze block 67
analyze_block_67 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 67]
  summary(m)
}

# Function to analyze block 68
analyze_block_68 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 68]
  summary(m)
}

# Function to analyze block 69
analyze_block_69 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 69]
  summary(m)
}

# Function to analyze block 70
analyze_block_70 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 70]
  summary(m)
}

# Function to analyze block 71
analyze_block_71 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 71]
  summary(m)
}

# Function to analyze block 72
analyze_block_72 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 72]
  summary(m)
}

# Function to analyze block 73
analyze_block_73 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 73]
  summary(m)
}

# Function to analyze block 74
analyze_block_74 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 74]
  summary(m)
}

# Function to analyze block 75
analyze_block_75 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 75]
  summary(m)
}

# Function to analyze block 76
analyze_block_76 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 76]
  summary(m)
}

# Function to analyze block 77
analyze_block_77 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 77]
  summary(m)
}

# Function to analyze block 78
analyze_block_78 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 78]
  summary(m)
}

# Function to analyze block 79
analyze_block_79 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 79]
  summary(m)
}

# Function to analyze block 80
analyze_block_80 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 80]
  summary(m)
}

# Function to analyze block 81
analyze_block_81 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 81]
  summary(m)
}

# Function to analyze block 82
analyze_block_82 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 82]
  summary(m)
}

# Function to analyze block 83
analyze_block_83 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 83]
  summary(m)
}

# Function to analyze block 84
analyze_block_84 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 84]
  summary(m)
}

# Function to analyze block 85
analyze_block_85 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 85]
  summary(m)
}

# Function to analyze block 86
analyze_block_86 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 86]
  summary(m)
}

# Function to analyze block 87
analyze_block_87 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 87]
  summary(m)
}

# Function to analyze block 88
analyze_block_88 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 88]
  summary(m)
}

# Function to analyze block 89
analyze_block_89 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 89]
  summary(m)
}

# Function to analyze block 90
analyze_block_90 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 90]
  summary(m)
}

# Function to analyze block 91
analyze_block_91 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 91]
  summary(m)
}

# Function to analyze block 92
analyze_block_92 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 92]
  summary(m)
}

# Function to analyze block 93
analyze_block_93 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 93]
  summary(m)
}

# Function to analyze block 94
analyze_block_94 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 94]
  summary(m)
}

# Function to analyze block 95
analyze_block_95 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 95]
  summary(m)
}

# Function to analyze block 96
analyze_block_96 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 96]
  summary(m)
}

# Function to analyze block 97
analyze_block_97 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 97]
  summary(m)
}

# Function to analyze block 98
analyze_block_98 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 98]
  summary(m)
}

# Function to analyze block 99
analyze_block_99 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 99]
  summary(m)
}

# Function to analyze block 100
analyze_block_100 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 100]
  summary(m)
}

# Generate the data
set.seed(12345)
n <- 100
x1 <- rnorm(n)
x2 <- rnorm(n)
y <- 2*x1 + 3*x2 + rnorm(n)

d <- data.frame(x1, x2, y)

# Analyze each block
for (i in 1:100) {
  assign(paste("analyze_block_", i, sep = ""), function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
  })
}

# Example of how to call the function for a specific block
# analyze_block_1(d)

# To call all functions in sequence:
for (i in 1:100) {
  do.call(get(paste("analyze_block_", i, sep = "")), list(d))
}
