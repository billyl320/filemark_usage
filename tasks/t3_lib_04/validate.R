check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  dd <- get('d', envir = env)
  e_res_2 <- sum(dd$x1 > 1)
  e_res_3 <- local({ m <- lm(y ~ x1 + x2, data = dd); sqrt(mean((dd$y - predict(m))^2)) })
  e_res_4 <- mean(dd$x3, na.rm = TRUE)
  .add(tryCatch(ex('res_2') && g('res_2')$cnt == e_res_2, error = function(e) FALSE), "block 2 (analyze_block_2) incorrect")
  .add(tryCatch(ex('res_3') && is.finite(g('res_3')$rmse) && abs(g('res_3')$rmse - e_res_3) < 1e-6, error = function(e) FALSE), "block 3 (analyze_block_3) incorrect")
  .add(tryCatch(ex('res_4') && is.finite(g('res_4')$mu) && abs(g('res_4')$mu - e_res_4) < 1e-6, error = function(e) FALSE), "block 4 (analyze_block_4) incorrect")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
