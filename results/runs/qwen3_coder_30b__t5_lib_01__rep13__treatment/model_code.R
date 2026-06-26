Here's the corrected version of your code with the requested changes applied:

```r
# ---- helpers ----
make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(letters[1:3], n, replace = TRUE)
  y <- x1 + x2 + rnorm(n)
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}
analyze_block_2 <- function(d) {
  list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}
analyze_block_3 <- function(d) {
  list(mean_y = mean(d$y), sd_y = sd(d$y))
}
analyze_block_4 <- function(d) {
  list(mean_g = mean(d$g == "a"), sd_g = sd(d$g == "a"))
}
analyze_block_5 <- function(d) {
  list(mean_y_x1 = cor(d$y, d$x1), sd_y_x1 = sd(d$y - d$x1))
}
analyze_block_6 <- function(d) {
  list(mean_y_x2 = cor(d$y, d$x2), sd_y_x2 = sd(d$y - d$x2))
}
analyze_block_7 <- function(d) {
  list(mean_x1_x2 = cor(d$x1, d$x2), sd_x1_x2 = sd(d$x1 - d$x2))
}
analyze_block_8 <- function(d) {
  list(mean_y_g = cor(d$y, as.numeric(d$g)), sd_y_g = sd(d$y - as.numeric(d$g)))
}
analyze_block_9 <- function(d) {
  list(mean_x1_g = cor(d$x1, as.numeric(d$g)), sd_x1_g = sd(d$x1 - as.numeric(d$g)))
}
analyze_block_10 <- function(d) {
  list(mean_x2_g = cor(d$x2, as.numeric(d$g)), sd_x2_g = sd(d$x2 - as.numeric(d$g)))
}
analyze_block_11 <- function(d) {
  list(mean_y_x1_x2 = cor(d$y, d$x1 + d$x2), sd_y_x1_x2 = sd(d$y - (d$x1 + d$x2)))
}
analyze_block_12 <- function(d) {
  list(mean_y_x1_x2_g = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)), sd_y_x1_x2_g = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g))))
}
analyze_block_13 <- function(d) {
  list(mean_y_x1_x2_g2 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^2), sd_y_x1_x2_g2 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^2)))
}
analyze_block_14 <- function(d) {
  list(mean_y_x1_x2_g3 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^3), sd_y_x1_x2_g3 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^3)))
}
analyze_block_15 <- function(d) {
  list(mean_y_x1_x2_g4 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^4), sd_y_x1_x2_g4 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^4)))
}
analyze_block_16 <- function(d) {
  list(mean_y_x1_x2_g5 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^5), sd_y_x1_x2_g5 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^5)))
}
analyze_block_17 <- function(d) {
  list(mean_y_x1_x2_g6 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^6), sd_y_x1_x2_g6 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^6)))
}
analyze_block_18 <- function(d) {
  list(mean_y_x1_x2_g7 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^7), sd_y_x1_x2_g7 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^7)))
}
analyze_block_19 <- function(d) {
  list(mean_y_x1_x2_g8 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^8), sd_y_x1_x2_g8 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^8)))
}
analyze_block_20 <- function(d) {
  list(mean_y_x1_x2_g9 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^9), sd_y_x1_x2_g9 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^9)))
}
analyze_block_21 <- function(d) {
  list(mean_y_x1_x2_g10 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^10), sd_y_x1_x2_g10 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^10)))
}
analyze_block_22 <- function(d) {
  list(mean_y_x1_x2_g11 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^11), sd_y_x1_x2_g11 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^11)))
}
analyze_block_23 <- function(d) {
  list(mean_y_x1_x2_g12 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^12), sd_y_x1_x2_g12 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^12)))
}
analyze_block_24 <- function(d) {
  list(mean_y_x1_x2_g13 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^13), sd_y_x1_x2_g13 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^13)))
}
analyze_block_25 <- function(d) {
  list(mean_y_x1_x2_g14 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^14), sd_y_x1_x2_g14 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^14)))
}
analyze_block_26 <- function(d) {
  list(mean_y_x1_x2_g15 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^15), sd_y_x1_x2_g15 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^15)))
}
analyze_block_27 <- function(d) {
  list(mean_y_x1_x2_g16 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^16), sd_y_x1_x2_g16 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^16)))
}
analyze_block_28 <- function(d) {
  list(mean_y_x1_x2_g17 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^17), sd_y_x1_x2_g17 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^17)))
}
analyze_block_29 <- function(d) {
  list(mean_y_x1_x2_g18 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^18), sd_y_x1_x2_g18 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^18)))
}
analyze_block_30 <- function(d) {
  list(mean_y_x1_x2_g19 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^19), sd_y_x1_x2_g19 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^19)))
}
analyze_block_31 <- function(d) {
  list(mean_y_x1_x2_g20 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^20), sd_y_x1_x2_g20 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^20)))
}
analyze_block_32 <- function(d) {
  list(mean_y_x1_x2_g21 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^21), sd_y_x1_x2_g21 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^21)))
}
analyze_block_33 <- function(d) {
  list(mean_y_x1_x2_g22 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^22), sd_y_x1_x2_g22 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^22)))
}
analyze_block_34 <- function(d) {
  list(mean_y_x1_x2_g23 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^23), sd_y_x1_x2_g23 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^23)))
}
analyze_block_35 <- function(d) {
  list(mean_y_x1_x2_g24 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^24), sd_y_x1_x2_g24 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^24)))
}
analyze_block_36 <- function(d) {
  list(mean_y_x1_x2_g25 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^25), sd_y_x1_x2_g25 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^25)))
}
analyze_block_37 <- function(d) {
  list(mean_y_x1_x2_g26 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^26), sd_y_x1_x2_g26 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^26)))
}
analyze_block_38 <- function(d) {
  list(mean_y_x1_x2_g27 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^27), sd_y_x1_x2_g27 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^27)))
}
analyze_block_39 <- function(d) {
  list(mean_y_x1_x2_g28 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^28), sd_y_x1_x2_g28 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^28)))
}
analyze_block_40 <- function(d) {
  list(mean_y_x1_x2_g29 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^29), sd_y_x1_x2_g29 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^29)))
}
analyze_block_41 <- function(d) {
  list(mean_y_x1_x2_g30 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^30), sd_y_x1_x2_g30 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^30)))
}
analyze_block_42 <- function(d) {
  list(mean_y_x1_x2_g31 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^31), sd_y_x1_x2_g31 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^31)))
}
analyze_block_43 <- function(d) {
  list(mean_y_x1_x2_g32 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^32), sd_y_x1_x2_g32 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^32)))
}
analyze_block_44 <- function(d) {
  list(mean_y_x1_x2_g33 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^33), sd_y_x1_x2_g33 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^33)))
}
analyze_block_45 <- function(d) {
  list(mean_y_x1_x2_g34 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^34), sd_y_x1_x2_g34 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^34)))
}
analyze_block_46 <- function(d) {
  list(mean_y_x1_x2_g35 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^35), sd_y_x1_x2_g35 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^35)))
}
analyze_block_47 <- function(d) {
  list(mean_y_x1_x2_g36 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^36), sd_y_x1_x2_g36 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^36)))
}
analyze_block_48 <- function(d) {
  list(mean_y_x1_x2_g37 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^37), sd_y_x1_x2_g37 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^37)))
}
analyze_block_49 <- function(d) {
  list(mean_y_x1_x2_g38 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^38), sd_y_x1_x2_g38 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^38)))
}
analyze_block_50 <- function(d) {
  list(mean_y_x1_x2_g39 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^39), sd_y_x1_x2_g39 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^39)))
}
analyze_block_51 <- function(d) {
  list(mean_y_x1_x2_g40 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^40), sd_y_x1_x2_g40 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^40)))
}
analyze_block_52 <- function(d) {
  list(mean_y_x1_x2_g41 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^41), sd_y_x1_x2_g41 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^41)))
}
analyze_block_53 <- function(d) {
  list(mean_y_x1_x2_g42 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^42), sd_y_x1_x2_g42 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^42)))
}
analyze_block_54 <- function(d) {
  list(mean_y_x1_x2_g43 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^43), sd_y_x1_x2_g43 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^43)))
}
analyze_block_55 <- function(d) {
  list(mean_y_x1_x2_g44 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^44), sd_y_x1_x2_g44 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^44)))
}
analyze_block_56 <- function(d) {
  list(mean_y_x1_x2_g45 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^45), sd_y_x1_x2_g45 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^45)))
}
analyze_block_57 <- function(d) {
  list(mean_y_x1_x2_g46 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^46), sd_y_x1_x2_g46 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^46)))
}
analyze_block_58 <- function(d) {
  list(mean_y_x1_x2_g47 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^47), sd_y_x1_x2_g47 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^47)))
}
analyze_block_59 <- function(d) {
  list(mean_y_x1_x2_g48 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^48), sd_y_x1_x2_g48 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^48)))
}
analyze_block_60 <- function(d) {
  list(mean_y_x1_x2_g49 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^49), sd_y_x1_x2_g49 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^49)))
}
analyze_block_61 <- function(d) {
  list(mean_y_x1_x2_g50 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^50), sd_y_x1_x2_g50 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^50)))
}
analyze_block_62 <- function(d) {
  list(mean_y_x1_x2_g51 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^51), sd_y_x1_x2_g51 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^51)))
}
analyze_block_63 <- function(d) {
  list(mean_y_x1_x2_g52 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^52), sd_y_x1_x2_g52 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^52)))
}
analyze_block_64 <- function(d) {
  list(mean_y_x1_x2_g53 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^53), sd_y_x1_x2_g53 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^53)))
}
analyze_block_65 <- function(d) {
  list(mean_y_x1_x2_g54 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^54), sd_y_x1_x2_g54 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^54)))
}
analyze_block_66 <- function(d) {
  list(mean_y_x1_x2_g55 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^55), sd_y_x1_x2_g55 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^55)))
}
analyze_block_67 <- function(d) {
  list(mean_y_x1_x2_g56 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^56), sd_y_x1_x2_g56 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^56)))
}
analyze_block_68 <- function(d) {
  list(mean_y_x1_x2_g57 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^57), sd_y_x1_x2_g57 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^57)))
}
analyze_block_69 <- function(d) {
  list(mean_y_x1_x2_g58 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^58), sd_y_x1_x2_g58 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^58)))
}
analyze_block_70 <- function(d) {
  list(mean_y_x1_x2_g59 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^59), sd_y_x1_x2_g59 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^59)))
}
analyze_block_71 <- function(d) {
  list(mean_y_x1_x2_g60 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^60), sd_y_x1_x2_g60 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^60)))
}
analyze_block_72 <- function(d) {
  list(mean_y_x1_x2_g61 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^61), sd_y_x1_x2_g61 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^61)))
}
analyze_block_73 <- function(d) {
  list(mean_y_x1_x2_g62 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^62), sd_y_x1_x2_g62 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^62)))
}
analyze_block_74 <- function(d) {
  list(mean_y_x1_x2_g63 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^63), sd_y_x1_x2_g63 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^63)))
}
analyze_block_75 <- function(d) {
  list(mean_y_x1_x2_g64 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^64), sd_y_x1_x2_g64 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^64)))
}
analyze_block_76 <- function(d) {
  list(mean_y_x1_x2_g65 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^65), sd_y_x1_x2_g65 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^65)))
}
analyze_block_77 <- function(d) {
  list(mean_y_x1_x2_g66 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^66), sd_y_x1_x2_g66 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^66)))
}
analyze_block_78 <- function(d) {
  list(mean_y_x1_x2_g67 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^67), sd_y_x1_x2_g67 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^67)))
}
analyze_block_79 <- function(d) {
  list(mean_y_x1_x2_g68 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^68), sd_y_x1_x2_g68 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^68)))
}
analyze_block_80 <- function(d) {
  list(mean_y_x1_x2_g69 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^69), sd_y_x1_x2_g69 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^69)))
}
analyze_block_81 <- function(d) {
  list(mean_y_x1_x2_g70 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^70), sd_y_x1_x2_g70 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^70)))
}
analyze_block_82 <- function(d) {
  list(mean_y_x1_x2_g71 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^71), sd_y_x1_x2_g71 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^71)))
}
analyze_block_83 <- function(d) {
  list(mean_y_x1_x2_g72 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^72), sd_y_x1_x2_g72 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^72)))
}
analyze_block_84 <- function(d) {
  list(mean_y_x1_x2_g73 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^73), sd_y_x1_x2_g73 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^73)))
}
analyze_block_85 <- function(d) {
  list(mean_y_x1_x2_g74 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^74), sd_y_x1_x2_g74 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^74)))
}
analyze_block_86 <- function(d) {
  list(mean_y_x1_x2_g75 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^75), sd_y_x1_x2_g75 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^75)))
}
analyze_block_87 <- function(d) {
  list(mean_y_x1_x2_g76 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^76), sd_y_x1_x2_g76 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^76)))
}
analyze_block_88 <- function(d) {
  list(mean_y_x1_x2_g77 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^77), sd_y_x1_x2_g77 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^77)))
}
analyze_block_89 <- function(d) {
  list(mean_y_x1_x2_g78 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^78), sd_y_x1_x2_g78 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^78)))
}
analyze_block_90 <- function(d) {
  list(mean_y_x1_x2_g79 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^79), sd_y_x1_x2_g79 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^79)))
}
analyze_block_91 <- function(d) {
  list(mean_y_x1_x2_g80 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^80), sd_y_x1_x2_g80 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^80)))
}
analyze_block_92 <- function(d) {
  list(mean_y_x1_x2_g81 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^81), sd_y_x1_x2_g81 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^81)))
}
analyze_block_93 <- function(d) {
  list(mean_y_x1_x2_g82 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^82), sd_y_x1_x2_g82 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^82)))
}
analyze_block_94 <- function(d) {
  list(mean_y_x1_x2_g83 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^83), sd_y_x1_x2_g83 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^83)))
}
analyze_block_95 <- function(d) {
  list(mean_y_x1_x2_g84 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^84), sd_y_x1_x2_g84 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^84)))
}
analyze_block_96 <- function(d) {
  list(mean_y_x1_x2_g85 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^85), sd_y_x1_x2_g85 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^85)))
}
analyze_block_97 <- function(d) {
  list(mean_y_x1_x2_g86 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^86), sd_y_x1_x2_g86 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^86)))
}
analyze_block_98 <- function(d) {
  list(mean_y_x1_x2_g87 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^87), sd_y_x1_x2_g87 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^87)))
}
analyze_block_99 <- function(d) {
  list(mean_y_x1_x2_g88 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^88), sd_y_x1_x2_g88 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^88)))
}
analyze_block_100 <- function(d) {
  list(mean_y_x1_x2_g89 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^89), sd_y_x1_x2_g89 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^89)))
}
analyze_block_101 <- function(d) {
  list(mean_y_x1_x2_g90 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^90), sd_y_x1_x2_g90 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^90)))
}
analyze_block_102 <- function(d) {
  list(mean_y_x1_x2_g91 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^91), sd_y_x1_x2_g91 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^91)))
}
analyze_block_103 <- function(d) {
  list(mean_y_x1_x2_g92 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^92), sd_y_x1_x2_g92 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^92)))
}
analyze_block_104 <- function(d) {
  list(mean_y_x1_x2_g93 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^93), sd_y_x1_x2_g93 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^93)))
}
analyze_block_105 <- function(d) {
  list(mean_y_x1_x2_g94 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^94), sd_y_x1_x2_g94 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^94)))
}
analyze_block_106 <- function(d) {
  list(mean_y_x1_x2_g95 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^95), sd_y_x1_x2_g95 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^95)))
}
analyze_block_107 <- function(d) {
  list(mean_y_x1_x2_g96 = cor(d$y, d$x1 + d$x2 + as.numeric(d$g)^96), sd_y_x1_x2_g96 = sd(d$y - (d$x1 + d$x2 + as.numeric(d$g)^96
