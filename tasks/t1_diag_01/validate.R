check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  
  .add(tryCatch(ex('model') && inherits(g('model'),'lm'), error = function(e) FALSE), "model missing/not lm")
  .add(tryCatch(ex('rse') && abs(g('rse') - summary(g('model'))$sigma) < 1e-6, error = function(e) FALSE), "rse incorrect")
  .add(tryCatch(ex('infl_idx') && unname(as.integer(g('infl_idx'))) == unname(which.max(cooks.distance(g('model')))), error = function(e) FALSE), "infl_idx incorrect")
  .add(tryCatch(ex('n_influential') && as.integer(g('n_influential')) == sum(cooks.distance(g('model')) > 4/nobs(g('model'))), error = function(e) FALSE), "n_influential incorrect")
  .add(tryCatch(ex('shapiro_p') && abs(g('shapiro_p') - shapiro.test(residuals(g('model')))$p.value) < 1e-6, error = function(e) FALSE), "shapiro_p incorrect")
  .add(tryCatch(file.exists('plot.png') && file.info('plot.png')$size > 0, error = function(e) FALSE), "plot.png missing/empty")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
