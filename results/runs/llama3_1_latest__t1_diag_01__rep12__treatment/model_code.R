# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))

# add diagnostics below
rse <- model$sigma  # Store the residual standard error (the model's sigma) in a variable named 'rse'.

cookdist <- cooks.distance(model)  # Compute Cook's distance for each observation
infl_idx <- which.max(cookdist)  # Using Cook's distance, store the row index of the single most influential observation in 'infl_idx'.

n_influential <- sum(cookdist > 4/nrow(d))  # Count observations whose Cook's distance exceeds 4/n (n = number of observations) and store that count in 'n_influential'.

shapiro_test <- shapiro.test(residuals(model))  # Run a Shapiro-Wilk normality test on the residuals and store its p-value in 'shapiro_p'.
p_value <- shapiro_test$p.value

png('plot.png')  # Create a residuals-vs-fitted plot using base graphics
plot(fitted(model), residuals(model))
abline(h = 0, col = "red")
dev.off()
