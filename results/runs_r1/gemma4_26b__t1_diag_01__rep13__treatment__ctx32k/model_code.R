# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below
rse <- summary(model)$sigma
cooks_dist <- cooks.distance(model)
infl_idx <- which.max(cooks_dist)
n <- nrow(d)
n_influential <- sum(cooks_dist > (4/n))
shapiro_p <- shapiro.test(residuals(model))$p.value
png('plot.png')
plot(fitted(model), residuals(model), xlab = "Fitted values", ylab = "Residuals")
abline(h = 0, col = "red")
dev.off()
