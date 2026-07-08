--- a/seed.R
+++ b/seed.R
@@ -21,7 +21,7 @@
 # ---- functions ----
 analyze_block_1 <- function(d) {
   m <- lm(y ~ x1 + x2, data = d)            # [block 1]
-  return(summary(m)$coefficients)
+  return(summary(m)$coefficients)
 }
 
 analyze_block_2 <- function(d) {
@@ -174,7 +174,7 @@
 analyze_block_20 <- function(d) {
   cnt <- sum(d$x1 > 1)                 # [block 20]
   return(cnt)
-}
+}
 
 analyze_block_21 <- function(d) {
   return(cor(d$x1, d$x2))
@@ -239,7 +239,7 @@
 analyze_block_28 <- function(d) {
   gm <- tapply(d$y, d$g, mean)       # [block 28]
   return(gm)
-}
+}
 
 analyze_block_29 <- function(d) {
   return(sd(d$y))
@@ -311,7 +311,7 @@
 analyze_block_37 <- function(d) {
   mu <- mean(d$x3, na.rm = TRUE)                     # [block 37]
   return(mu)
-}
+}
 
 analyze_block_38 <- function(d) {
   return(sum(d$x3, na.rm = TRUE))
