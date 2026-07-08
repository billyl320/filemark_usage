# ... [Previous blocks 1-34 remain unchanged] ...

# Block 35 was previously checking for > 0 and using median. 
# Updated to check for > 1 and use mean.
analyze_block_35 <- function(d) {
  # Change: x > 1 and mean instead of median
  res <- d[d$x1 > 1, ]
  if(nrow(res) == 0) return(NULL)
  tapply(res$y, res$g, mean)
}

# Block 36 was previously checking for > 0 and using median. 
# Updated to check for > 1 and use mean.
analyze_block_36 <- function(d) {
  # Change: x > 1 and mean instead of median
  res <- d[d$x1 > 1, ]
  if(nrow(res) == 0) return(NULL)
  tapply(res$y, res$g, mean)
}

# ... [Remaining blocks 37-55 remain unchanged] ...
