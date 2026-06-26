Here is the revised version of the `seed.R` file with the requested changes:

```r
# ---- make_data ----
make_data <- function() {
  n <- sample(10:20, 1)
  x1 <- rnorm(n)
  x2 <- runif(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n)
  g <- sample(c("A", "B"), n, replace = TRUE)
  data.frame(x1 = x1, x2 = x2, y = y, g = g)
}

# ---- analyze_block_1 ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

# ---- analyze_block_2 ----
analyze_block_2 <- function(d) {
  list(min_y = min(d$y), max_y = max(d$y))
}

# ---- analyze_block_3 ----
analyze_block_3 <- function(d) {
  list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

# ---- analyze_block_4 ----
analyze_block_4 <- function(d) {
  list(correlation_xy = cor(d$x1, d$y))
}

# ---- analyze_block_5 ----
analyze_block_5 <- function(d) {
  list(mean_y_given_gA = mean(d$y[d$g == "A"]), mean_y_given_gB = mean(d$y[d$g == "B"]))
}

# ---- analyze_block_6 ----
analyze_block_6 <- function(d) {
  list(sd_y_given_gA = sd(d$y[d$g == "A"]), sd_y_given_gB = sd(d$y[d$g == "B"]))
}

# ---- analyze_block_7 ----
analyze_block_7 <- function(d) {
  list(count_x1_positive = sum(d$x1 > 0))
}

# ---- analyze_block_8 ----
analyze_block_8 <- function(d) {
  list(count_x2_greater_than_mean = sum(d$x2 > mean(d$x2)))
}

# ---- analyze_block_9 ----
analyze_block_9 <- function(d) {
  list(mean_y_given_x1_positive = mean(d$y[d$x1 > 0]))
}

# ---- analyze_block_10 ----
analyze_block_10 <- function(d) {
  list(sd_y_given_x1_positive = sd(d$y[d$x1 > 0]))
}

# ---- analyze_block_11 ----
analyze_block_11 <- function(d) {
  list(mean_y_given_x2_greater_than_mean = mean(d$y[d$x2 > mean(d$x2)]))
}

# ---- analyze_block_12 ----
analyze_block_12 <- function(d) {
  list(sd_y_given_x2_greater_than_mean = sd(d$y[d$x2 > mean(d$x2)]))
}

# ---- analyze_block_13 ----
analyze_block_13 <- function(d) {
  list(count_gA = sum(d$g == "A"), count_gB = sum(d$g == "B"))
}

# ---- analyze_block_14 ----
analyze_block_14 <- function(d) {
  list(mean_x1_given_gA = mean(d$x1[d$g == "A"]), mean_x1_given_gB = mean(d$x1[d$g == "B"]))
}

# ---- analyze_block_15 ----
analyze_block_15 <- function(d) {
  list(sd_x1_given_gA = sd(d$x1[d$g == "A"]), sd_x1_given_gB = sd(d$x1[d$g == "B"]))
}

# ---- analyze_block_16 ----
analyze_block_16 <- function(d) {
  list(mean_x2_given_gA = mean(d$x2[d$g == "A"]), mean_x2_given_gB = mean(d$x2[d$g == "B"]))
}

# ---- analyze_block_17 ----
analyze_block_17 <- function(d) {
  list(sd_x2_given_gA = sd(d$x2[d$g == "A"]), sd_x2_given_gB = sd(d$x2[d$g == "B"]))
}

# ---- analyze_block_18 ----
analyze_block_18 <- function(d) {
  list(mean_y_given_x1_greater_than_mean = mean(d$y[d$x1 > mean(d$x1)]))
}

# ---- analyze_block_19 ----
analyze_block_19 <- function(d) {
  list(sd_y_given_x1_greater_than_mean = sd(d$y[d$x1 > mean(d$x1)]))
}

# ---- analyze_block_20 ----
analyze_block_20 <- function(d) {
  list(mean_y_given_x2_positive = mean(d$y[d$x2 > 0]))
}

# ---- analyze_block_21 ----
analyze_block_21 <- function(d) {
  list(sd_y_given_x2_positive = sd(d$y[d$x2 > 0]))
}

# ---- analyze_block_22 ----
analyze_block_22 <- function(d) {
  list(mean_y_given_gA_and_x1_positive = mean(d$y[d$g == "A" & d$x1 > 0]))
}

# ---- analyze_block_23 ----
analyze_block_23 <- function(d) {
  list(sd_y_given_gA_and_x1_positive = sd(d$y[d$g == "A" & d$x1 > 0]))
}

# ---- analyze_block_24 ----
analyze_block_24 <- function(d) {
  list(mean_y_given_gB_and_x1_positive = mean(d$y[d$g == "B" & d$x1 > 0]))
}

# ---- analyze_block_25 ----
analyze_block_25 <- function(d) {
  list(sd_y_given_gB_and_x1_positive = sd(d$y[d$g == "B" & d$x1 > 0]))
}

# ---- analyze_block_26 ----
analyze_block_26 <- function(d) {
  list(mean_y_given_gA_and_x2_greater_than_mean = mean(d$y[d$g == "A" & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_27 ----
analyze_block_27 <- function(d) {
  list(sd_y_given_gA_and_x2_greater_than_mean = sd(d$y[d$g == "A" & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_28 ----
analyze_block_28 <- function(d) {
  list(mean_y_given_gB_and_x2_greater_than_mean = mean(d$y[d$g == "B" & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_29 ----
analyze_block_29 <- function(d) {
  list(sd_y_given_gB_and_x2_greater_than_mean = sd(d$y[d$g == "B" & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_30 ----
analyze_block_30 <- function(d) {
  list(mean_y_given_gA_and_x1_greater_than_mean = mean(d$y[d$g == "A" & d$x1 > mean(d$x1)]))
}

# ---- analyze_block_31 ----
analyze_block_31 <- function(d) {
  list(sd_y_given_gA_and_x1_greater_than_mean = sd(d$y[d$g == "A" & d$x1 > mean(d$x1)]))
}

# ---- analyze_block_32 ----
analyze_block_32 <- function(d) {
  list(mean_y_given_gB_and_x1_greater_than_mean = mean(d$y[d$g == "B" & d$x1 > mean(d$x1)]))
}

# ---- analyze_block_33 ----
analyze_block_33 <- function(d) {
  list(sd_y_given_gB_and_x1_greater_than_mean = sd(d$y[d$g == "B" & d$x1 > mean(d$x1)]))
}

# ---- analyze_block_34 ----
analyze_block_34 <- function(d) {
  list(mean_y_given_gA_and_x2_positive = mean(d$y[d$g == "A" & d$x2 > 0]))
}

# ---- analyze_block_35 ----
analyze_block_35 <- function(d) {
  list(sd_y_given_gA_and_x2_positive = sd(d$y[d$g == "A" & d$x2 > 0]))
}

# ---- analyze_block_36 ----
analyze_block_36 <- function(d) {
  list(mean_y_given_gB_and_x2_positive = mean(d$y[d$g == "B" & d$x2 > 0]))
}

# ---- analyze_block_37 ----
analyze_block_37 <- function(d) {
  list(sd_y_given_gB_and_x2_positive = sd(d$y[d$g == "B" & d$x2 > 0]))
}

# ---- analyze_block_38 ----
analyze_block_38 <- function(d) {
  list(mean_y_given_gA_and_x1_greater_than_mean_and_x2_positive = mean(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_39 ----
analyze_block_39 <- function(d) {
  list(sd_y_given_gA_and_x1_greater_than_mean_and_x2_positive = sd(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_40 ----
analyze_block_40 <- function(d) {
  list(mean_y_given_gB_and_x1_greater_than_mean_and_x2_positive = mean(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_41 ----
analyze_block_41 <- function(d) {
  list(sd_y_given_gB_and_x1_greater_than_mean_and_x2_positive = sd(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_42 ----
analyze_block_42 <- function(d) {
  list(mean_y_given_gA_and_x1_greater_than_mean_and_x2_greater_than_mean = mean(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_43 ----
analyze_block_43 <- function(d) {
  list(sd_y_given_gA_and_x1_greater_than_mean_and_x2_greater_than_mean = sd(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_44 ----
analyze_block_44 <- function(d) {
  list(mean_y_given_gB_and_x1_greater_than_mean_and_x2_greater_than_mean = mean(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_45 ----
analyze_block_45 <- function(d) {
  list(sd_y_given_gB_and_x1_greater_than_mean_and_x2_greater_than_mean = sd(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_46 ----
analyze_block_46 <- function(d) {
  list(mean_y_given_gA_and_x1_positive_and_x2_greater_than_mean = mean(d$y[d$g == "A" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_47 ----
analyze_block_47 <- function(d) {
  list(sd_y_given_gA_and_x1_positive_and_x2_greater_than_mean = sd(d$y[d$g == "A" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_48 ----
analyze_block_48 <- function(d) {
  list(mean_y_given_gB_and_x1_positive_and_x2_greater_than_mean = mean(d$y[d$g == "B" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_49 ----
analyze_block_49 <- function(d) {
  list(sd_y_given_gB_and_x1_positive_and_x2_greater_than_mean = sd(d$y[d$g == "B" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_50 ----
analyze_block_50 <- function(d) {
  list(mean_y_given_gA_and_x1_positive_and_x2_positive = mean(d$y[d$g == "A" & d$x1 > 0 & d$x2 > 0]))
}

# ---- analyze_block_51 ----
analyze_block_51 <- function(d) {
  list(sd_y_given_gA_and_x1_positive_and_x2_positive = sd(d$y[d$g == "A" & d$x1 > 0 & d$x2 > 0]))
}

# ---- analyze_block_52 ----
analyze_block_52 <- function(d) {
  list(mean_y_given_gB_and_x1_positive_and_x2_positive = mean(d$y[d$g == "B" & d$x1 > 0 & d$x2 > 0]))
}

# ---- analyze_block_53 ----
analyze_block_53 <- function(d) {
  list(sd_y_given_gB_and_x1_positive_and_x2_positive = sd(d$y[d$g == "B" & d$x1 > 0 & d$x2 > 0]))
}

# ---- analyze_block_54 ----
analyze_block_54 <- function(d) {
  list(mean_y_given_gA_and_x1_greater_than_mean_and_x2_positive = mean(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_55 ----
analyze_block_55 <- function(d) {
  list(sd_y_given_gA_and_x1_greater_than_mean_and_x2_positive = sd(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_56 ----
analyze_block_56 <- function(d) {
  list(mean_y_given_gB_and_x1_greater_than_mean_and_x2_positive = mean(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_57 ----
analyze_block_57 <- function(d) {
  list(sd_y_given_gB_and_x1_greater_than_mean_and_x2_positive = sd(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_58 ----
analyze_block_58 <- function(d) {
  list(mean_y_given_gA_and_x1_greater_than_mean_and_x2_greater_than_mean = mean(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_59 ----
analyze_block_59 <- function(d) {
  list(sd_y_given_gA_and_x1_greater_than_mean_and_x2_greater_than_mean = sd(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_60 ----
analyze_block_60 <- function(d) {
  list(mean_y_given_gB_and_x1_greater_than_mean_and_x2_greater_than_mean = mean(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_61 ----
analyze_block_61 <- function(d) {
  list(sd_y_given_gB_and_x1_greater_than_mean_and_x2_greater_than_mean = sd(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_62 ----
analyze_block_62 <- function(d) {
  list(mean_y_given_gA_and_x1_positive_and_x2_greater_than_mean = mean(d$y[d$g == "A" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_63 ----
analyze_block_63 <- function(d) {
  list(sd_y_given_gA_and_x1_positive_and_x2_greater_than_mean = sd(d$y[d$g == "A" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_64 ----
analyze_block_64 <- function(d) {
  list(mean_y_given_gB_and_x1_positive_and_x2_greater_than_mean = mean(d$y[d$g == "B" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_65 ----
analyze_block_65 <- function(d) {
  list(sd_y_given_gB_and_x1_positive_and_x2_greater_than_mean = sd(d$y[d$g == "B" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_66 ----
analyze_block_66 <- function(d) {
  list(mean_y_given_gA_and_x1_positive_and_x2_positive = mean(d$y[d$g == "A" & d$x1 > 0 & d$x2 > 0]))
}

# ---- analyze_block_67 ----
analyze_block_67 <- function(d) {
  list(sd_y_given_gA_and_x1_positive_and_x2_positive = sd(d$y[d$g == "A" & d$x1 > 0 & d$x2 > 0]))
}

# ---- analyze_block_68 ----
analyze_block_68 <- function(d) {
  list(mean_y_given_gB_and_x1_positive_and_x2_positive = mean(d$y[d$g == "B" & d$x1 > 0 & d$x2 > 0]))
}

# ---- analyze_block_69 ----
analyze_block_69 <- function(d) {
  list(sd_y_given_gB_and_x1_positive_and_x2_positive = sd(d$y[d$g == "B" & d$x1 > 0 & d$x2 > 0]))
}

# ---- analyze_block_70 ----
analyze_block_70 <- function(d) {
  list(mean_y_given_gA_and_x1_greater_than_mean_and_x2_positive = mean(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_71 ----
analyze_block_71 <- function(d) {
  list(sd_y_given_gA_and_x1_greater_than_mean_and_x2_positive = sd(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_72 ----
analyze_block_72 <- function(d) {
  list(mean_y_given_gB_and_x1_greater_than_mean_and_x2_positive = mean(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_73 ----
analyze_block_73 <- function(d) {
  list(sd_y_given_gB_and_x1_greater_than_mean_and_x2_positive = sd(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_74 ----
analyze_block_74 <- function(d) {
  list(mean_y_given_gA_and_x1_greater_than_mean_and_x2_greater_than_mean = mean(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_75 ----
analyze_block_75 <- function(d) {
  list(sd_y_given_gA_and_x1_greater_than_mean_and_x2_greater_than_mean = sd(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_76 ----
analyze_block_76 <- function(d) {
  list(mean_y_given_gB_and_x1_greater_than_mean_and_x2_greater_than_mean = mean(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_77 ----
analyze_block_77 <- function(d) {
  list(sd_y_given_gB_and_x1_greater_than_mean_and_x2_greater_than_mean = sd(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_78 ----
analyze_block_78 <- function(d) {
  list(mean_y_given_gA_and_x1_positive_and_x2_greater_than_mean = mean(d$y[d$g == "A" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_79 ----
analyze_block_79 <- function(d) {
  list(sd_y_given_gA_and_x1_positive_and_x2_greater_than_mean = sd(d$y[d$g == "A" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_80 ----
analyze_block_80 <- function(d) {
  list(mean_y_given_gB_and_x1_positive_and_x2_greater_than_mean = mean(d$y[d$g == "B" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_81 ----
analyze_block_81 <- function(d) {
  list(sd_y_given_gB_and_x1_positive_and_x2_greater_than_mean = sd(d$y[d$g == "B" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_82 ----
analyze_block_82 <- function(d) {
  list(mean_y_given_gA_and_x1_positive_and_x2_positive = mean(d$y[d$g == "A" & d$x1 > 0 & d$x2 > 0]))
}

# ---- analyze_block_83 ----
analyze_block_83 <- function(d) {
  list(sd_y_given_gA_and_x1_positive_and_x2_positive = sd(d$y[d$g == "A" & d$x1 > 0 & d$x2 > 0]))
}

# ---- analyze_block_84 ----
analyze_block_84 <- function(d) {
  list(mean_y_given_gB_and_x1_positive_and_x2_positive = mean(d$y[d$g == "B" & d$x1 > 0 & d$x2 > 0]))
}

# ---- analyze_block_85 ----
analyze_block_85 <- function(d) {
  list(sd_y_given_gB_and_x1_positive_and_x2_positive = sd(d$y[d$g == "B" & d$x1 > 0 & d$x2 > 0]))
}

# ---- analyze_block_86 ----
analyze_block_86 <- function(d) {
  list(mean_y_given_gA_and_x1_greater_than_mean_and_x2_positive = mean(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_87 ----
analyze_block_87 <- function(d) {
  list(sd_y_given_gA_and_x1_greater_than_mean_and_x2_positive = sd(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_88 ----
analyze_block_88 <- function(d) {
  list(mean_y_given_gB_and_x1_greater_than_mean_and_x2_positive = mean(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_89 ----
analyze_block_89 <- function(d) {
  list(sd_y_given_gB_and_x1_greater_than_mean_and_x2_positive = sd(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_90 ----
analyze_block_90 <- function(d) {
  list(mean_y_given_gA_and_x1_greater_than_mean_and_x2_greater_than_mean = mean(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_91 ----
analyze_block_91 <- function(d) {
  list(sd_y_given_gA_and_x1_greater_than_mean_and_x2_greater_than_mean = sd(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_92 ----
analyze_block_92 <- function(d) {
  list(mean_y_given_gB_and_x1_greater_than_mean_and_x2_greater_than_mean = mean(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_93 ----
analyze_block_93 <- function(d) {
  list(sd_y_given_gB_and_x1_greater_than_mean_and_x2_greater_than_mean = sd(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_94 ----
analyze_block_94 <- function(d) {
  list(mean_y_given_gA_and_x1_positive_and_x2_greater_than_mean = mean(d$y[d$g == "A" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_95 ----
analyze_block_95 <- function(d) {
  list(sd_y_given_gA_and_x1_positive_and_x2_greater_than_mean = sd(d$y[d$g == "A" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_96 ----
analyze_block_96 <- function(d) {
  list(mean_y_given_gB_and_x1_positive_and_x2_greater_than_mean = mean(d$y[d$g == "B" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_97 ----
analyze_block_97 <- function(d) {
  list(sd_y_given_gB_and_x1_positive_and_x2_greater_than_mean = sd(d$y[d$g == "B" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_98 ----
analyze_block_98 <- function(d) {
  list(mean_y_given_gA_and_x1_positive_and_x2_positive = mean(d$y[d$g == "A" & d$x1 > 0 & d$x2 > 0]))
}

# ---- analyze_block_99 ----
analyze_block_99 <- function(d) {
  list(sd_y_given_gA_and_x1_positive_and_x2_positive = sd(d$y[d$g == "A" & d$x1 > 0 & d$x2 > 0]))
}

# ---- analyze_block_100 ----
analyze_block_100 <- function(d) {
  list(mean_y_given_gB_and_x1_positive_and_x2_positive = mean(d$y[d$g == "B" & d$x1 > 0 & d$x2 > 0]))
}

# ---- analyze_block_101 ----
analyze_block_101 <- function(d) {
  list(sd_y_given_gB_and_x1_positive_and_x2_positive = sd(d$y[d$g == "B" & d$x1 > 0 & d$x2 > 0]))
}

# ---- analyze_block_102 ----
analyze_block_102 <- function(d) {
  list(mean_y_given_gA_and_x1_greater_than_mean_and_x2_positive = mean(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_103 ----
analyze_block_103 <- function(d) {
  list(sd_y_given_gA_and_x1_greater_than_mean_and_x2_positive = sd(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_104 ----
analyze_block_104 <- function(d) {
  list(mean_y_given_gB_and_x1_greater_than_mean_and_x2_positive = mean(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_105 ----
analyze_block_105 <- function(d) {
  list(sd_y_given_gB_and_x1_greater_than_mean_and_x2_positive = sd(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_106 ----
analyze_block_106 <- function(d) {
  list(mean_y_given_gA_and_x1_greater_than_mean_and_x2_greater_than_mean = mean(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_107 ----
analyze_block_107 <- function(d) {
  list(sd_y_given_gA_and_x1_greater_than_mean_and_x2_greater_than_mean = sd(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_108 ----
analyze_block_108 <- function(d) {
  list(mean_y_given_gB_and_x1_greater_than_mean_and_x2_greater_than_mean = mean(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_109 ----
analyze_block_109 <- function(d) {
  list(sd_y_given_gB_and_x1_greater_than_mean_and_x2_greater_than_mean = sd(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_110 ----
analyze_block_110 <- function(d) {
  list(mean_y_given_gA_and_x1_positive_and_x2_greater_than_mean = mean(d$y[d$g == "A" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_111 ----
analyze_block_111 <- function(d) {
  list(sd_y_given_gA_and_x1_positive_and_x2_greater_than_mean = sd(d$y[d$g == "A" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_112 ----
analyze_block_112 <- function(d) {
  list(mean_y_given_gB_and_x1_positive_and_x2_greater_than_mean = mean(d$y[d$g == "B" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_113 ----
analyze_block_113 <- function(d) {
  list(sd_y_given_gB_and_x1_positive_and_x2_greater_than_mean = sd(d$y[d$g == "B" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_114 ----
analyze_block_114 <- function(d) {
  list(mean_y_given_gA_and_x1_positive_and_x2_positive = mean(d$y[d$g == "A" & d$x1 > 0 & d$x2 > 0]))
}

# ---- analyze_block_115 ----
analyze_block_115 <- function(d) {
  list(sd_y_given_gA_and_x1_positive_and_x2_positive = sd(d$y[d$g == "A" & d$x1 > 0 & d$x2 > 0]))
}

# ---- analyze_block_116 ----
analyze_block_116 <- function(d) {
  list(mean_y_given_gB_and_x1_positive_and_x2_positive = mean(d$y[d$g == "B" & d$x1 > 0 & d$x2 > 0]))
}

# ---- analyze_block_117 ----
analyze_block_117 <- function(d) {
  list(sd_y_given_gB_and_x1_positive_and_x2_positive = sd(d$y[d$g == "B" & d$x1 > 0 & d$x2 > 0]))
}

# ---- analyze_block_118 ----
analyze_block_118 <- function(d) {
  list(mean_y_given_gA_and_x1_greater_than_mean_and_x2_positive = mean(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_119 ----
analyze_block_119 <- function(d) {
  list(sd_y_given_gA_and_x1_greater_than_mean_and_x2_positive = sd(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_120 ----
analyze_block_120 <- function(d) {
  list(mean_y_given_gB_and_x1_greater_than_mean_and_x2_positive = mean(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_121 ----
analyze_block_121 <- function(d) {
  list(sd_y_given_gB_and_x1_greater_than_mean_and_x2_positive = sd(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > 0]))
}

# ---- analyze_block_122 ----
analyze_block_122 <- function(d) {
  list(mean_y_given_gA_and_x1_greater_than_mean_and_x2_greater_than_mean = mean(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_123 ----
analyze_block_123 <- function(d) {
  list(sd_y_given_gA_and_x1_greater_than_mean_and_x2_greater_than_mean = sd(d$y[d$g == "A" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_124 ----
analyze_block_124 <- function(d) {
  list(mean_y_given_gB_and_x1_greater_than_mean_and_x2_greater_than_mean = mean(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_125 ----
analyze_block_125 <- function(d) {
  list(sd_y_given_gB_and_x1_greater_than_mean_and_x2_greater_than_mean = sd(d$y[d$g == "B" & d$x1 > mean(d$x1) & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_126 ----
analyze_block_126 <- function(d) {
  list(mean_y_given_gA_and_x1_positive_and_x2_greater_than_mean = mean(d$y[d$g == "A" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_127 ----
analyze_block_127 <- function(d) {
  list(sd_y_given_gA_and_x1_positive_and_x2_greater_than_mean = sd(d$y[d$g == "A" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_128 ----
analyze_block_128 <- function(d) {
  list(mean_y_given_gB_and_x1_positive_and_x2_greater_than_mean = mean(d$y[d$g == "B" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_129 ----
analyze_block_129 <- function(d) {
  list(sd_y_given_gB_and_x1_positive_and_x2_greater_than_mean = sd(d$y[d$g == "B" & d$x1 > 0 & d$x2 > mean(d$x2)]))
}

# ---- analyze_block_130 ----
analyze_block_130 <- function(d) {
  list(mean_y_given_gA_and_x1
