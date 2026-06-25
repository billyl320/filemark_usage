check <- function(env) {
  if (!exists('model', envir = env)) return(list(pass = FALSE, reason = 'no model object'))
  m <- get('model', envir = env)
  if (!inherits(m, 'glm')) return(list(pass = FALSE, reason = 'not a glm'))
  if (m$family$family != 'binomial') return(list(pass = FALSE, reason = 'family is not binomial'))
  list(pass = TRUE, reason = 'ok')
}
