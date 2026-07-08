# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n)
  )
  return(d)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_2 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_14 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_15 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_28 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_29 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_43 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_44 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_58 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_59 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_74 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_75 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_89 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_90 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_105 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_106 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_121 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_122 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_137 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_138 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_153 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_154 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_169 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_170 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_185 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_186 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_201 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_202 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_217 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_218 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_233 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_234 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_249 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_250 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_265 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_266 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_281 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_282 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_297 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_298 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_313 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_314 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_329 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_330 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_345 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_346 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_361 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_362 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_377 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_378 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_393 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_394 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_409 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_410 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_425 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_426 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_441 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_442 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_457 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_458 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_473 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_474 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_489 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_490 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_505 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_506 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_521 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_522 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_537 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_538 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_553 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_554 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_569 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_570 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_585 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_586 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_599 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_600 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_615 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_616 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_631 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_632 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_647 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_648 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_663 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_664 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_679 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_680 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_695 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_696 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_711 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_712 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_727 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_728 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_743 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_744 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_759 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_760 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_775 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_776 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_791 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_792 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_807 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_808 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_823 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_824 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_839 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_840 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_855 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_856 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_871 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_872 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_887 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_888 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_903 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_904 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_919 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_920 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_935 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_936 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_951 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_952 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_967 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_968 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_983 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_984 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_999 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z = z)
}

analyze_block_1000 <- function(d) {
  # Group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
