check <- function(env) {
  if (!exists('col_mean', envir = env)) return(list(pass = FALSE, reason = 'no col_mean'))
  v <- get('col_mean', envir = env)
  if (!is.numeric(v) || length(v) != 1 || !is.finite(v)) return(list(pass = FALSE, reason = 'col_mean is not a finite scalar'))
  target <- mean(airquality$Solar.R, na.rm = TRUE)
  if (abs(v - target) > 1e-6) return(list(pass = FALSE, reason = 'col_mean differs from NA-removed mean'))
  list(pass = TRUE, reason = 'ok')
}
