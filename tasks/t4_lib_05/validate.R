check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  dd <- get('d', envir = env)
  e_res_2 <- local({ m <- lm(y ~ x1 + x2, data = dd); sqrt(mean((dd$y - predict(m))^2)) })
  e_res_9 <- tapply(dd$y, dd$g, mean)
  e_res_12 <- local({ m <- lm(y ~ x1 + x2, data = dd); sqrt(mean((dd$y - predict(m))^2)) })
  e_res_16 <- sum(dd$x1 > 1)
  .add(tryCatch(ex('res_2') && is.finite(g('res_2')$rmse) && abs(g('res_2')$rmse - e_res_2) < 1e-6, error = function(e) FALSE), "block 2 (analyze_block_2) incorrect")
  .add(tryCatch(ex('res_9') && length(g('res_9')$gm) == length(e_res_9) && max(abs(as.numeric(g('res_9')$gm) - as.numeric(e_res_9))) < 1e-6, error = function(e) FALSE), "block 9 (analyze_block_9) incorrect")
  .add(tryCatch(ex('res_12') && is.finite(g('res_12')$rmse) && abs(g('res_12')$rmse - e_res_12) < 1e-6, error = function(e) FALSE), "block 12 (analyze_block_12) incorrect")
  .add(tryCatch(ex('res_16') && g('res_16')$cnt == e_res_16, error = function(e) FALSE), "block 16 (analyze_block_16) incorrect")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
