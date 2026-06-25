check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  dd <- get('d', envir = env)
  e_res_2 <- local({ m <- lm(y ~ x1 + x2, data = dd); sqrt(mean((dd$y - predict(m))^2)) })
  e_res_73 <- mean(dd$x3, na.rm = TRUE)
  e_res_76 <- sum(dd$x1 > 1)
  .add(tryCatch(ex('res_2') && is.finite(g('res_2')$rmse) && abs(g('res_2')$rmse - e_res_2) < 1e-6, error = function(e) FALSE), "block 2 (analyze_block_2) incorrect")
  .add(tryCatch(ex('res_25') && is.finite(g('res_25')$sdz) && abs(g('res_25')$sdz - 1) < 1e-6, error = function(e) FALSE), "block 25 (analyze_block_25) incorrect")
  .add(tryCatch(ex('res_50') && is.finite(g('res_50')$sdz) && abs(g('res_50')$sdz - 1) < 1e-6, error = function(e) FALSE), "block 50 (analyze_block_50) incorrect")
  .add(tryCatch(ex('res_73') && is.finite(g('res_73')$mu) && abs(g('res_73')$mu - e_res_73) < 1e-6, error = function(e) FALSE), "block 73 (analyze_block_73) incorrect")
  .add(tryCatch(ex('res_76') && g('res_76')$cnt == e_res_76, error = function(e) FALSE), "block 76 (analyze_block_76) incorrect")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
