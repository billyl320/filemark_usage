<<<<<<< 
# add diagnostics below
=======
# Store the residual standard error in 'rse'
>>>>>>> 

summary(model)$sigma -> rse

<<<<<<< 
# add diagnostics below
=======
# Using Cook's distance, store the row index of the single most influential observation in 'infl_idx'
>>>>>>> 

cooks.distance(model) -> cooks_dist
max(cooks_dist) -> max_cook
which.max(cooks_dist == max_cook) -> infl_idx

<<<<<<< 
# add diagnostics below
=======
# Count observations whose Cook's distance exceeds 4/n (n = number of observations) and store that count in 'n_influential'
>>>>>>> 

n <- nrow(d)
sum(cooks_dist > 4 * n / n) -> n_influential

<<<<<<< 
# add diagnostics below
=======
# Run a Shapiro-Wilk normality test on the residuals and store its p-value in 'shapiro_p'
>>>>>>> 

residuals(model) -> resid
shapiro.test(resid)$p.value -> shapiro_p

<<<<<<< 
# add diagnostics below
=======
# Create a residuals-vs-fitted plot using base graphics and save it to plot.png
>>>>>>> 

png('plot.png')
plot(residuals(model), fitted(model))
dev.off()
