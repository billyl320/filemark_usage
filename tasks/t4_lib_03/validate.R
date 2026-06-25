check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  dd <- get('d', envir = env)
  e_res_5 <- mean(dd$x3, na.rm = TRUE)
  e_res_6 <- tapply(dd$y, dd$g, mean)
  e_res_9 <- local({ m <- lm(y ~ x1 + x2, data = dd); sqrt(mean((dd$y - predict(m))^2)) })
  .add(tryCatch(ex('res_5') && is.finite(g('res_5')$mu) && abs(g('res_5')$mu - e_res_5) < 1e-6, error = function(e) FALSE), "block 5 (analyze_block_5) incorrect")
  .add(tryCatch(ex('res_6') && length(g('res_6')$gm) == length(e_res_6) && max(abs(as.numeric(g('res_6')$gm) - as.numeric(e_res_6))) < 1e-6, error = function(e) FALSE), "block 6 (analyze_block_6) incorrect")
  .add(tryCatch(ex('res_9') && is.finite(g('res_9')$rmse) && abs(g('res_9')$rmse - e_res_9) < 1e-6, error = function(e) FALSE), "block 9 (analyze_block_9) incorrect")
  .add(tryCatch(ex('res_12') && is.finite(g('res_12')$sdz) && abs(g('res_12')$sdz - 1) < 1e-6, error = function(e) FALSE), "block 12 (analyze_block_12) incorrect")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
