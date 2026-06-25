check <- function(env) {
  if (!file.exists('plot.png')) return(list(pass = FALSE, reason = 'plot.png not created'))
  if (file.info('plot.png')$size <= 0) return(list(pass = FALSE, reason = 'plot.png empty'))
  list(pass = TRUE, reason = 'ok')
}
