check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  ..m <- tapply(iris$Sepal.Length, iris$Species, mean, na.rm = TRUE)
  ng <- length(..m)
  tg <- names(..m)[which.max(..m)]
  gm <- mean(iris$Sepal.Length, na.rm = TRUE)
  .add(tryCatch(ex('grp_means') && is.data.frame(g('grp_means')) && nrow(g('grp_means')) == ng, error = function(e) FALSE), "grp_means missing or wrong number of groups")
  .add(tryCatch(ex('top_group') && as.character(g('top_group')) == tg, error = function(e) FALSE), "top_group incorrect")
  .add(tryCatch(ex('grand_mean') && abs(g('grand_mean') - gm) < 1e-6, error = function(e) FALSE), "grand_mean incorrect")
  .add(tryCatch(file.exists('plot.png') && file.info('plot.png')$size > 0, error = function(e) FALSE), "plot.png missing/empty")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
