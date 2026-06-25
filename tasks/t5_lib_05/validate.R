check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  dd <- get('d', envir = env)
  e_res_2 <- local({ m <- lm(y ~ x1 + x2, data = dd); sqrt(mean((dd$y - predict(m))^2)) })
  e_res_48 <- mean(dd$x3, na.rm = TRUE)
  .add(tryCatch(ex('res_2') && is.finite(g('res_2')$rmse) && abs(g('res_2')$rmse - e_res_2) < 1e-6, error = function(e) FALSE), "block 2 (analyze_block_2) incorrect")
  .add(tryCatch(ex('res_25') && is.finite(g('res_25')$sdz) && abs(g('res_25')$sdz - 1) < 1e-6, error = function(e) FALSE), "block 25 (analyze_block_25) incorrect")
  .add(tryCatch(ex('res_48') && is.finite(g('res_48')$mu) && abs(g('res_48')$mu - e_res_48) < 1e-6, error = function(e) FALSE), "block 48 (analyze_block_48) incorrect")
  .add(tryCatch(ex('res_50') && is.finite(g('res_50')$sdz) && abs(g('res_50')$sdz - 1) < 1e-6, error = function(e) FALSE), "block 50 (analyze_block_50) incorrect")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
