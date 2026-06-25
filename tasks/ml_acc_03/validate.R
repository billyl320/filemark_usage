check <- function(env) {
  if (!exists('test_acc', envir = env)) return(list(pass = FALSE, reason = 'no test_acc'))
  a <- get('test_acc', envir = env)
  if (!is.numeric(a) || length(a) != 1 || !is.finite(a) || a < 0 || a > 1) return(list(pass = FALSE, reason = 'test_acc not in [0,1]'))
  list(pass = TRUE, reason = 'ok')
}
