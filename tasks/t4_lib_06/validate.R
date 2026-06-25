check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  dd <- get('d', envir = env)
  e_res_1 <- local({ m <- lm(y ~ x1 + x2, data = dd); sqrt(mean((dd$y - predict(m))^2)) })
  e_res_5 <- sum(dd$x1 > 1)
  e_res_6 <- local({ m <- lm(y ~ x1 + x2, data = dd); sqrt(mean((dd$y - predict(m))^2)) })
  e_res_7 <- mean(dd$x3, na.rm = TRUE)
  .add(tryCatch(ex('res_1') && is.finite(g('res_1')$rmse) && abs(g('res_1')$rmse - e_res_1) < 1e-6, error = function(e) FALSE), "block 1 (analyze_block_1) incorrect")
  .add(tryCatch(ex('res_5') && g('res_5')$cnt == e_res_5, error = function(e) FALSE), "block 5 (analyze_block_5) incorrect")
  .add(tryCatch(ex('res_6') && is.finite(g('res_6')$rmse) && abs(g('res_6')$rmse - e_res_6) < 1e-6, error = function(e) FALSE), "block 6 (analyze_block_6) incorrect")
  .add(tryCatch(ex('res_7') && is.finite(g('res_7')$mu) && abs(g('res_7')$mu - e_res_7) < 1e-6, error = function(e) FALSE), "block 7 (analyze_block_7) incorrect")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
