<<<<<<< SEARCH
# add diagnostics below
=======
# add diagnostics below
rse <- summary(model)$sigma
cooks_d <- cooks.distance(model)
infl_idx <- which.max(cooks_d)
n_influential <- sum(cooks_d > (4/nrow(d)))
shapiro_p <- shapiro.test(residuals(model))$p.value
png('plot.png')
plot(model, which = 1)
dev.off()
>>>>>>> REPLACE
