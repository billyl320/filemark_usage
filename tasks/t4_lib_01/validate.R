check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  dd <- get('d', envir = env)
  e_res_3 <- tapply(dd$y, dd$g, mean)
  e_res_7 <- mean(dd$x3, na.rm = TRUE)
  e_res_15 <- sum(dd$x1 > 1)
  e_res_16 <- local({ m <- lm(y ~ x1 + x2, data = dd); sqrt(mean((dd$y - predict(m))^2)) })
  .add(tryCatch(ex('res_3') && length(g('res_3')$gm) == length(e_res_3) && max(abs(as.numeric(g('res_3')$gm) - as.numeric(e_res_3))) < 1e-6, error = function(e) FALSE), "block 3 (analyze_block_3) incorrect")
  .add(tryCatch(ex('res_7') && is.finite(g('res_7')$mu) && abs(g('res_7')$mu - e_res_7) < 1e-6, error = function(e) FALSE), "block 7 (analyze_block_7) incorrect")
  .add(tryCatch(ex('res_15') && g('res_15')$cnt == e_res_15, error = function(e) FALSE), "block 15 (analyze_block_15) incorrect")
  .add(tryCatch(ex('res_16') && is.finite(g('res_16')$rmse) && abs(g('res_16')$rmse - e_res_16) < 1e-6, error = function(e) FALSE), "block 16 (analyze_block_16) incorrect")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
