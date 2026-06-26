# ---- driver ----
set.seed(42)
d <- make_data()

# Fix block 5 and 25 to remove NA
res_5 <- analyze_block_5(d)
mu_5 <- mean(d$x3, na.rm = TRUE) # [block 5]
res_25 <- analyze_block_25(d)
mu_25 <- mean(d$x3, na.rm = TRUE) # [block 25]

# Fix block 38 and 53 to count x1 > 1
res_18 <- analyze_block_18(d)
cnt_18 <- sum(d$x1 > 1) # [block 38]
res_53 <- analyze_block_53(d)
cnt_53 <- sum(d$x1 > 1) # [block 53]

# Print results
print(res_5)
print(mu_5)

print(res_25)
print(mu_25)

print(res_18)
print(cnt_18)

print(res_53)
print(cnt_53)
