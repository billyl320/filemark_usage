check <- function(env) {
  if (!exists('model', envir = env)) return(list(pass = FALSE, reason = 'no model object'))
  m <- get('model', envir = env)
  if (!inherits(m, 'lm')) return(list(pass = FALSE, reason = 'model is not lm'))
  vars <- all.vars(formula(m))
  need <- c('rating', 'complaints', 'learning')
  if (!all(need %in% vars)) return(list(pass = FALSE, reason = 'formula missing required terms'))
  if (length(coef(m)) < 3) return(list(pass = FALSE, reason = 'too few coefficients'))
  list(pass = TRUE, reason = 'ok')
}
