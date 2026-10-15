# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
rse <- summary(model)$sigma
cooks_dist <- cooks.distance(model)
infl_idx <- which.max(cooks_dist)
n_influential <- sum(cooks_dist > 4/nrow(d))
shapiro_test <- shapiro.test(residuals(model))
shapiro_p <- shapiro_test$p.value

png('plot.png')
plot(fitted(model), residuals(model), main="Residuals vs Fitted", xlab="Fitted values", ylab="Residuals")
abline(h=0, col="red")
dev.off()
