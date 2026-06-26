--- a/seed.R
+++ b/seed.R
@@ -53,7 +53,7 @@
 # ---- driver ----
 set.seed(42)
 d <- make_data()
-res_1 <- analyze_block_1(d)
+res_1 <- analyze_block_1(d)
 res_2 <- analyze_block_2(d)
 res_3 <- analyze_block_3(d)
 res_4 <- analyze_block_4(d)
@@ -213,7 +213,7 @@
 res_24 <- analyze_block_24(d)
 res_25 <- analyze_block_25(d)
 res_26 <- analyze_block_26(d)
-res_27 <- analyze_block_27(d)
+res_27 <- analyze_block_27(d)
 res_28 <- analyze_block_28(d)
 res_29 <- analyze_block_29(d)
 res_30 <- analyze_block_30(d)
@@ -316,7 +316,7 @@
 res_36 <- analyze_block_36(d)
 res_37 <- analyze_block_37(d)
 res_38 <- analyze_block_38(d)
-res_39 <- analyze_block_39(d)
+res_39 <- analyze_block_39(d)
 res_40 <- analyze_block_40(d)
 res_41 <- analyze_block_41(d)
 res_42 <- analyze_block_42(d)
@@ -436,7 +436,7 @@
 res_46 <- analyze_block_46(d)
 res_47 <- analyze_block_47(d)
 res_48 <- analyze_block_48(d)
-res_49 <- analyze_block_49(d)
+res_49 <- analyze_block_49(d)
 res_50 <- analyze_block_50(d)
 res_51 <- analyze_block_51(d)
 res_52 <- analyze_block_52(d)
@@ -56,7 +56,7 @@
 analyze_block_1 <- function(d) {
   return(NULL)
 }
-analyze_block_25 <- function(d) {
+analyze_block_25 <- function(d) {
   mu <- mean(d$x3, na.rm = TRUE)
   return(NULL)
 }
@@ -317,7 +317,7 @@
 analyze_block_38 <- function(d) {
   cnt <- sum(d$x1 > 1)
   return(NULL)
-}
+}
 
 analyze_block_39 <- function(d) {
   return(NULL)
@@ -437,7 +437,7 @@
 analyze_block_53 <- function(d) {
   cnt <- sum(d$x1 > 1)
   return(NULL)
-}
+}
 
 analyze_block_54 <- function(d) {
   return(NULL)
