# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

rse <- model$sigma
infl_idx <- which(cooks.distance(model) == max(cooks.distance(model)))
n_influential <- sum(cooks.distance(model) > 4/nrow(d))
shapiro_p <- shapiro.test(residuals(model))$p.value

png('plot.png')
plot(fitted(model), residuals(model))
abline(h = 0, col = 'red')
dev.off()
