check <- function(env) {
  if (!exists('test_rmse', envir = env)) return(list(pass = FALSE, reason = 'no test_rmse'))
  r <- get('test_rmse', envir = env)
  if (!is.numeric(r) || length(r) != 1 || !is.finite(r) || r <= 0) return(list(pass = FALSE, reason = 'test_rmse not a positive finite scalar'))
  list(pass = TRUE, reason = 'ok')
}
