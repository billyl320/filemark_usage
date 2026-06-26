--- a/seed.R
+++ b/seed.R
@@ -246,7 +246,7 @@
 # ---- driver ----
 set.seed(42)
 d <- make_data()
-res_1 <- analyze_block_1(d)
+
 res_2 <- analyze_block_2(d)
 res_3 <- analyze_block_3(d)
 res_4 <- analyze_block_4(d)
@@ -289,7 +289,7 @@
 res_29 <- analyze_block_29(d)
 res_30 <- analyze_block_30(d)
 res_31 <- analyze_block_31(d)
-res_32 <- analyze_block_32(d)
+
 res_33 <- analyze_block_33(d)
 res_34 <- analyze_block_34(d)
 res_35 <- analyze_block_35(d)
@@ -342,7 +342,7 @@
 res_46 <- analyze_block_46(d)
 res_47 <- analyze_block_47(d)
 res_48 <- analyze_block_48(d)
-res_49 <- analyze_block_49(d)
+
 res_50 <- analyze_block_50(d)
 res_51 <- analyze_block_51(d)
 res_52 <- analyze_block_52(d)
@@ -363,7 +363,7 @@
 # how many observations have x1 greater than 1
 cnt <- sum(d$x1 > 1)                 # [block 29]
