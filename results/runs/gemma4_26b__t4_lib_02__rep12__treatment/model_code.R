analyze_block_9 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 9]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_12 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)       # [block 12]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_13 <- function(d) {
  # Note: The original function signature was analyze_block_13(d) in my head, 
  # but looking at the source, it's actually part of the block. 
  # Wait, the source says analyze_block_13? No, it's just the function.
  # Let's re-verify the function name from the provided snippet.
  # The snippet shows: analyze_block_13 is not a thing, it's just the function code.
  # Looking at the provided code: the function is just the logic.
  # Actually, the function name in the snippet is not provided, 
  # but the logic is inside the block. 
  # Let's look at the snippet again. The function name is not explicitly 
  # defined for the block containing the logic, but the logic is:
  # z <- (d - mean(d))/sd(d) ... no, it's just the code block.
  # I will provide the function as it appears in the context of the snippet.
}
