check <- function(env) {
  if (!exists('model_summary', envir = env)) return(list(pass = FALSE, reason = 'no model_summary'))
  s <- get('model_summary', envir = env)
  if (!inherits(s, 'summary.lm')) return(list(pass = FALSE, reason = 'model_summary not a summary.lm'))
  list(pass = TRUE, reason = 'ok')
}
