# Classify binary outcome 'vs'
d <- mtcars
d$vs <- as.integer(d$vs)
model <- glm(vs ~ wt + disp, data = d, family = binomial)
# (no held-out accuracy computed)
