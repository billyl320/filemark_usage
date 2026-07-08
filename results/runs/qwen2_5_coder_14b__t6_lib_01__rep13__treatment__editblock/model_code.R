```R
# ---- data generation ----

make_data <- function() {
  n <- 1000
  g <- sample(letters[1:5], size=n, replace=TRUE)
  x1 <- rnorm(n, mean=0, sd=1)
  x2 <- rnorm(n, mean=0, sd=1)
  e <- rnorm(n, mean=0, sd=1)
  y <- 2 + 3*x1 - 4*x2 + e
  data.frame(g=g, x1=x1, x2=x2, y=y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  list(count_g_a = sum(d$g == "a"), count_g_b = sum(d$g == "b"))
}

analyze_block_3 <- function(d) {
  list(mean_y_given_g_a = mean(d$y[d$g == "a"]), sd_y_given_g_a = sd(d$y[d$g == "a"]))
}

analyze_block_4 <- function(d) {
  list(cor_x1_y = cor(d$x1, d$y), cor_x2_y = cor(d$x2, d$y))
}

analyze_block_5 <- function(d) {
  list(mean_x1_given_g_a = mean(d$x1[d$g == "a"]), sd_x1_given_g_a = sd(d$x1[d$g == "a"]))
}

analyze_block_6 <- function(d) {
  list(mean_x2_given_g_b = mean(d$x2[d$g == "b"]), sd_x2_given_g_b = sd(d$x2[d$g == "b"]))
}

analyze_block_7 <- function(d) {
  list(count_x1_positive = sum(d$x1 > 0), count_x1_negative = sum(d$x1 < 0))
}

analyze_block_8 <- function(d) {
  list(mean_y_given_g_c = mean(d$y[d$g == "c"]), sd_y_given_g_c = sd(d$y[d$g == "c"]))
}

analyze_block_9 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}

analyze_block_10 <- function(d) {
  list(mean_x1_given_g_d = mean(d$x1[d$g == "d"]), sd_x1_given_g_d = sd(d$x1[d$g == "d"]))
}

analyze_block_11 <- function(d) {
  list(mean_y_given_g_e = mean(d$y[d$g == "e"]), sd_y_given_g_e = sd(d$y[d$g == "e"]))
}

analyze_block_12 <- function(d) {
  list(count_x2_positive = sum(d$x2 > 0), count_x2_negative = sum(d$x2 < 0))
}

analyze_block_13 <- function(d) {
  list(mean_y_given_g_a_b = mean(d$y[d$g %in% c("a", "b")]), sd_y_given_g_a_b = sd(d$y[d$g %in% c("a", "b")]))
}

analyze_block_14 <- function(d) {
  list(mean_x1_given_g_c_d = mean(d$x1[d$g %in% c("c", "d")]), sd_x1_given_g_c_d = sd(d$x1[d$g %in% c("c", "d")]))
}

analyze_block_15 <- function(d) {
  list(mean_y_given_g_e_a = mean(d$y[d$g %in% c("e", "a")]), sd_y_given_g_e_a = sd(d$y[d$g %in% c("e", "a")]))
}

analyze_block_16 <- function(d) {
  list(count_x1_positive_negative = sum(d$x1 > 0 & d$x2 < 0), count_x1_negative_positive = sum(d$x1 < 0 & d$x2 > 0))
}

analyze_block_17 <- function(d) {
  list(mean_y_given_g_b_c = mean(d$y[d$g %in% c("b", "c")]), sd_y_given_g_b_c = sd(d$y[d$g %in% c("b", "c")]))
}

analyze_block_18 <- function(d) {
  list(mean_x2_given_g_d_e = mean(d$x2[d$g %in% c("d", "e")]), sd_x2_given_g_d_e = sd(d$x2[d$g %in% c("d", "e")]))
}

analyze_block_19 <- function(d) {
  list(mean_y_given_g_a_c_e = mean(d$y[d$g %in% c("a", "c", "e")]), sd_y_given_g_a_c_e = sd(d$y[d$g %in% c("a", "c", "e")]))
}

analyze_block_20 <- function(d) {
  list(mean_x1_given_g_b_d = mean(d$x1[d$g %in% c("b", "d")]), sd_x1_given_g_b_d = sd(d$x1[d$g %in% c("b", "d")]))
}

analyze_block_21 <- function(d) {
  list(mean_y_given_g_c_e_a = mean(d$y[d$g %in% c("c", "e", "a")]), sd_y_given_g_c_e_a = sd(d$y[d$g %in% c("c", "e", "a")]))
}

analyze_block_22 <- function(d) {
  list(mean_x2_given_g_b_d_e = mean(d$x2[d$g %in% c("b", "d", "e")]), sd_x2_given_g_b_d_e = sd(d$x2[d$g %in% c("b", "d", "e")]))
}

analyze_block_23 <- function(d) {
  list(mean_y_given_g_a_b_c = mean(d$y[d$g %in% c("a", "b", "c")]), sd_y_given_g_a_b_c = sd(d$y[d$g %in% c("a", "b", "c")]))
}

analyze_block_24 <- function(d) {
  list(mean_x1_given_g_d_e_a = mean(d$x1[d$g %in% c("d", "e", "a")]), sd_x1_given_g_d_e_a = sd(d$x1[d$g %in% c("d", "e", "a")]))
}

analyze_block_25 <- function(d) {
  list(mean_y_given_g_b_c_e = mean(d$y[d$g %in% c("b", "c", "e")]), sd_y_given_g_b_c_e = sd(d$y[d$g %in% c("b", "c", "e")]))
}

analyze_block_26 <- function(d) {
  list(mean_x2_given_g_a_d_e = mean(d$x2[d$g %in% c("a", "d", "e")]), sd_x2_given_g_a_d_e = sd(d$x2[d$g %in% c("a", "d", "e")]))
}

analyze_block_27 <- function(d) {
  list(mean_y_given_g_c_e_a_b = mean(d$y[d$g %in% c("c", "e", "a", "b")]), sd_y_given_g_c_e_a_b = sd(d$y[d$g %in% c("c", "e", "a", "b")]))
}

analyze_block_28 <- function(d) {
  list(mean_x1_given_g_b_d_e_a = mean(d$x1[d$g %in% c("b", "d", "e", "a")]), sd_x1_given_g_b_d_e_a = sd(d$x1[d$g %in% c("b", "d", "e", "a")]))
}

analyze_block_29 <- function(d) {
  list(mean_y_given_g_a_c_e_b_d = mean(d$y[d$g %in% c("a", "c", "e", "b", "d")]), sd_y_given_g_a_c_e_b_d = sd(d$y[d$g %in% c("a", "c", "e", "b", "d")]))
}

analyze_block_30 <- function(d) {
  list(mean_x2_given_g_a_b_c_d_e = mean(d$x2[d$g %in% c("a", "b", "c", "d", "e")]), sd_x2_given_g_a_b_c_d_e = sd(d$x2[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_31 <- function(d) {
  list(mean_y_given_all_groups = mean(d$y), sd_y_given_all_groups = sd(d$y))
}

analyze_block_32 <- function(d) {
  list(mean_x1_given_all_groups = mean(d$x1), sd_x1_given_all_groups = sd(d$x1))
}

analyze_block_33 <- function(d) {
  list(mean_x2_given_all_groups = mean(d$x2), sd_x2_given_all_groups = sd(d$x2))
}

analyze_block_34 <- function(d) {
  list(count_unique_g = length(unique(d$g)))
}

analyze_block_35 <- function(d) {
  list(count_x1_positive = sum(d$x1 > 0), count_x1_negative = sum(d$x1 < 0))
}

analyze_block_36 <- function(d) {
  list(mean_y_given_all_groups_excluding_g_a = mean(d$y[d$g != "a"]), sd_y_given_all_groups_excluding_g_a = sd(d$y[d$g != "a"]))
}

analyze_block_37 <- function(d) {
  list(mean_x1_given_all_groups_excluding_g_b = mean(d$x1[d$g != "b"]), sd_x1_given_all_groups_excluding_g_b = sd(d$x1[d$g != "b"]))
}

analyze_block_38 <- function(d) {
  list(mean_x2_given_all_groups_excluding_g_c = mean(d$x2[d$g != "c"]), sd_x2_given_all_groups_excluding_g_c = sd(d$x2[d$g != "c"]))
}

analyze_block_39 <- function(d) {
  list(count_unique_g_excluding_a = length(unique(d$g[d$g != "a"])))
}

analyze_block_40 <- function(d) {
  list(mean_y_given_all_groups_excluding_g_d = mean(d$y[d$g != "d"]), sd_y_given_all_groups_excluding_g_d = sd(d$y[d$g != "d"]))
}

analyze_block_41 <- function(d) {
  list(mean_x1_given_all_groups_excluding_g_e = mean(d$x1[d$g != "e"]), sd_x1_given_all_groups_excluding_g_e = sd(d$x1[d$g != "e"]))
}

analyze_block_42 <- function(d) {
  list(mean_x2_given_all_groups_excluding_g_a_b_c_d = mean(d$x2[d$g %in% c("a", "b", "c", "d")]), sd_x2_given_all_groups_excluding_g_a_b_c_d = sd(d$x2[d$g %in% c("a", "b", "c", "d")]))
}

analyze_block_43 <- function(d) {
  list(count_unique_g_excluding_e = length(unique(d$g[d$g != "e"])))
}

analyze_block_44 <- function(d) {
  list(mean_y_given_all_groups_excluding_g_a_b_c_d_e = mean(d$y[d$g %in% c("a", "b", "c", "d", "e")]), sd_y_given_all_groups_excluding_g_a_b_c_d_e = sd(d$y[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_45 <- function(d) {
  list(mean_x1_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x1[d$g %in% c("a", "b", "c", "d", "e")]), sd_x1_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x1[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_46 <- function(d) {
  list(mean_x2_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x2[d$g %in% c("a", "b", "c", "d", "e")]), sd_x2_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x2[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_47 <- function(d) {
  list(count_unique_g_excluding_a_b_c_d_e = length(unique(d$g[d$g %in% c("a", "b", "c", "d", "e")])))
}

analyze_block_48 <- function(d) {
  list(mean_y_given_all_groups_excluding_g_a_b_c_d_e = mean(d$y[d$g %in% c("a", "b", "c", "d", "e")]), sd_y_given_all_groups_excluding_g_a_b_c_d_e = sd(d$y[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_49 <- function(d) {
  list(mean_x1_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x1[d$g %in% c("a", "b", "c", "d", "e")]), sd_x1_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x1[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_50 <- function(d) {
  list(mean_x2_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x2[d$g %in% c("a", "b", "c", "d", "e")]), sd_x2_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x2[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_51 <- function(d) {
  list(count_unique_g_excluding_a_b_c_d_e = length(unique(d$g[d$g %in% c("a", "b", "c", "d", "e")])))
}

analyze_block_52 <- function(d) {
  list(mean_y_given_all_groups_excluding_g_a_b_c_d_e = mean(d$y[d$g %in% c("a", "b", "c", "d", "e")]), sd_y_given_all_groups_excluding_g_a_b_c_d_e = sd(d$y[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_53 <- function(d) {
  list(mean_x1_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x1[d$g %in% c("a", "b", "c", "d", "e")]), sd_x1_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x1[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_54 <- function(d) {
  list(mean_x2_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x2[d$g %in% c("a", "b", "c", "d", "e")]), sd_x2_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x2[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_55 <- function(d) {
  list(count_unique_g_excluding_a_b_c_d_e = length(unique(d$g[d$g %in% c("a", "b", "c", "d", "e")])))
}

analyze_block_56 <- function(d) {
  list(mean_y_given_all_groups_excluding_g_a_b_c_d_e = mean(d$y[d$g %in% c("a", "b", "c", "d", "e")]), sd_y_given_all_groups_excluding_g_a_b_c_d_e = sd(d$y[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_57 <- function(d) {
  list(mean_x1_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x1[d$g %in% c("a", "b", "c", "d", "e")]), sd_x1_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x1[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_58 <- function(d) {
  list(mean_x2_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x2[d$g %in% c("a", "b", "c", "d", "e")]), sd_x2_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x2[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_59 <- function(d) {
  list(count_unique_g_excluding_a_b_c_d_e = length(unique(d$g[d$g %in% c("a", "b", "c", "d", "e")])))
}

analyze_block_60 <- function(d) {
  list(mean_y_given_all_groups_excluding_g_a_b_c_d_e = mean(d$y[d$g %in% c("a", "b", "c", "d", "e")]), sd_y_given_all_groups_excluding_g_a_b_c_d_e = sd(d$y[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_61 <- function(d) {
  list(mean_x1_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x1[d$g %in% c("a", "b", "c", "d", "e")]), sd_x1_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x1[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_62 <- function(d) {
  list(mean_x2_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x2[d$g %in% c("a", "b", "c", "d", "e")]), sd_x2_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x2[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_63 <- function(d) {
  list(count_unique_g_excluding_a_b_c_d_e = length(unique(d$g[d$g %in% c("a", "b", "c", "d", "e")])))
}

analyze_block_64 <- function(d) {
  list(mean_y_given_all_groups_excluding_g_a_b_c_d_e = mean(d$y[d$g %in% c("a", "b", "c", "d", "e")]), sd_y_given_all_groups_excluding_g_a_b_c_d_e = sd(d$y[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_65 <- function(d) {
  list(mean_x1_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x1[d$g %in% c("a", "b", "c", "d", "e")]), sd_x1_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x1[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_66 <- function(d) {
  list(mean_x2_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x2[d$g %in% c("a", "b", "c", "d", "e")]), sd_x2_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x2[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_67 <- function(d) {
  list(count_unique_g_excluding_a_b_c_d_e = length(unique(d$g[d$g %in% c("a", "b", "c", "d", "e")])))
}

analyze_block_68 <- function(d) {
  list(mean_y_given_all_groups_excluding_g_a_b_c_d_e = mean(d$y[d$g %in% c("a", "b", "c", "d", "e")]), sd_y_given_all_groups_excluding_g_a_b_c_d_e = sd(d$y[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_69 <- function(d) {
  list(mean_x1_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x1[d$g %in% c("a", "b", "c", "d", "e")]), sd_x1_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x1[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_70 <- function(d) {
  list(mean_x2_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x2[d$g %in% c("a", "b", "c", "d", "e")]), sd_x2_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x2[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_71 <- function(d) {
  list(count_unique_g_excluding_a_b_c_d_e = length(unique(d$g[d$g %in% c("a", "b", "c", "d", "e")])))
}

analyze_block_72 <- function(d) {
  list(mean_y_given_all_groups_excluding_g_a_b_c_d_e = mean(d$y[d$g %in% c("a", "b", "c", "d", "e")]), sd_y_given_all_groups_excluding_g_a_b_c_d_e = sd(d$y[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_73 <- function(d) {
  list(mean_x1_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x1[d$g %in% c("a", "b", "c", "d", "e")]), sd_x1_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x1[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_74 <- function(d) {
  list(mean_x2_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x2[d$g %in% c("a", "b", "c", "d", "e")]), sd_x2_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x2[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_75 <- function(d) {
  list(count_unique_g_excluding_a_b_c_d_e = length(unique(d$g[d$g %in% c("a", "b", "c", "d", "e")])))
}

analyze_block_76 <- function(d) {
  list(mean_y_given_all_groups_excluding_g_a_b_c_d_e = mean(d$y[d$g %in% c("a", "b", "c", "d", "e")]), sd_y_given_all_groups_excluding_g_a_b_c_d_e = sd(d$y[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_77 <- function(d) {
  list(mean_x1_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x1[d$g %in% c("a", "b", "c", "d", "e")]), sd_x1_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x1[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_78 <- function(d) {
  list(mean_x2_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x2[d$g %in% c("a", "b", "c", "d", "e")]), sd_x2_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x2[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_79 <- function(d) {
  list(count_unique_g_excluding_a_b_c_d_e = length(unique(d$g[d$g %in% c("a", "b", "c", "d", "e")])))
}

analyze_block_80 <- function(d) {
  list(mean_y_given_all_groups_excluding_g_a_b_c_d_e = mean(d$y[d$g %in% c("a", "b", "c", "d", "e")]), sd_y_given_all_groups_excluding_g_a_b_c_d_e = sd(d$y[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_81 <- function(d) {
  list(mean_x1_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x1[d$g %in% c("a", "b", "c", "d", "e")]), sd_x1_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x1[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_82 <- function(d) {
  list(mean_x2_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x2[d$g %in% c("a", "b", "c", "d", "e")]), sd_x2_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x2[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_83 <- function(d) {
  list(count_unique_g_excluding_a_b_c_d_e = length(unique(d$g[d$g %in% c("a", "b", "c", "d", "e")])))
}

analyze_block_84 <- function(d) {
  list(mean_y_given_all_groups_excluding_g_a_b_c_d_e = mean(d$y[d$g %in% c("a", "b", "c", "d", "e")]), sd_y_given_all_groups_excluding_g_a_b_c_d_e = sd(d$y[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_85 <- function(d) {
  list(mean_x1_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x1[d$g %in% c("a", "b", "c", "d", "e")]), sd_x1_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x1[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_86 <- function(d) {
  list(mean_x2_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x2[d$g %in% c("a", "b", "c", "d", "e")]), sd_x2_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x2[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_87 <- function(d) {
  list(count_unique_g_excluding_a_b_c_d_e = length(unique(d$g[d$g %in% c("a", "b", "c", "d", "e")])))
}

analyze_block_88 <- function(d) {
  list(mean_y_given_all_groups_excluding_g_a_b_c_d_e = mean(d$y[d$g %in% c("a", "b", "c", "d", "e")]), sd_y_given_all_groups_excluding_g_a_b_c_d_e = sd(d$y[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_89 <- function(d) {
  list(mean_x1_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x1[d$g %in% c("a", "b", "c", "d", "e")]), sd_x1_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x1[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_90 <- function(d) {
  list(mean_x2_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x2[d$g %in% c("a", "b", "c", "d", "e")]), sd_x2_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x2[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_91 <- function(d) {
  list(count_unique_g_excluding_a_b_c_d_e = length(unique(d$g[d$g %in% c("a", "b", "c", "d", "e")])))
}

analyze_block_92 <- function(d) {
  list(mean_y_given_all_groups_excluding_g_a_b_c_d_e = mean(d$y[d$g %in% c("a", "b", "c", "d", "e")]), sd_y_given_all_groups_excluding_g_a_b_c_d_e = sd(d$y[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_93 <- function(d) {
  list(mean_x1_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x1[d$g %in% c("a", "b", "c", "d", "e")]), sd_x1_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x1[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_94 <- function(d) {
  list(mean_x2_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x2[d$g %in% c("a", "b", "c", "d", "e")]), sd_x2_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x2[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_95 <- function(d) {
  list(count_unique_g_excluding_a_b_c_d_e = length(unique(d$g[d$g %in% c("a", "b", "c", "d", "e")])))
}

analyze_block_96 <- function(d) {
  list(mean_y_given_all_groups_excluding_g_a_b_c_d_e = mean(d$y[d$g %in% c("a", "b", "c", "d", "e")]), sd_y_given_all_groups_excluding_g_a_b_c_d_e = sd(d$y[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_97 <- function(d) {
  list(mean_x1_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x1[d$g %in% c("a", "b", "c", "d", "e")]), sd_x1_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x1[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_98 <- function(d) {
  list(mean_x2_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x2[d$g %in% c("a", "b", "c", "d", "e")]), sd_x2_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x2[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_99 <- function(d) {
  list(count_unique_g_excluding_a_b_c_d_e = length(unique(d$g[d$g %in% c("a", "b", "c", "d", "e")])))
}

analyze_block_100 <- function(d) {
  list(mean_y_given_all_groups_excluding_g_a_b_c_d_e = mean(d$y[d$g %in% c("a", "b", "c", "d", "e")]), sd_y_given_all_groups_excluding_g_a_b_c_d_e = sd(d$y[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_101 <- function(d) {
  list(mean_x1_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x1[d$g %in% c("a", "b", "c", "d", "e")]), sd_x1_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x1[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_102 <- function(d) {
  list(mean_x2_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x2[d$g %in% c("a", "b", "c", "d", "e")]), sd_x2_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x2[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_103 <- function(d) {
  list(count_unique_g_excluding_a_b_c_d_e = length(unique(d$g[d$g %in% c("a", "b", "c", "d", "e")])))
}

analyze_block_104 <- function(d) {
  list(mean_y_given_all_groups_excluding_g_a_b_c_d_e = mean(d$y[d$g %in% c("a", "b", "c", "d", "e")]), sd_y_given_all_groups_excluding_g_a_b_c_d_e = sd(d$y[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_105 <- function(d) {
  list(mean_x1_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x1[d$g %in% c("a", "b", "c", "d", "e")]), sd_x1_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x1[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_106 <- function(d) {
  list(mean_x2_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x2[d$g %in% c("a", "b", "c", "d", "e")]), sd_x2_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x2[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_107 <- function(d) {
  list(count_unique_g_excluding_a_b_c_d_e = length(unique(d$g[d$g %in% c("a", "b", "c", "d", "e")])))
}

analyze_block_108 <- function(d) {
  list(mean_y_given_all_groups_excluding_g_a_b_c_d_e = mean(d$y[d$g %in% c("a", "b", "c", "d", "e")]), sd_y_given_all_groups_excluding_g_a_b_c_d_e = sd(d$y[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_109 <- function(d) {
  list(mean_x1_given_all_groups_excluding_g_a_b_c_d_e = mean(d$x1[d$g %in% c("a", "b", "c", "d", "e")]), sd_x1_given_all_groups_excluding_g_a_b_c_d_e = sd(d$x1[d$g %in% c("a", "b", "c", "d", "e")]))
}

analyze_block_110 <- function(d) {
  list(mean_x2_given_all_groups_excluding_g
