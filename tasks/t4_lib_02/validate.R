check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  dd <- get('d', envir = env)
  e_res_9 <- sum(dd$x1 > 1)
  e_res_12 <- tapply(dd$y, dd$g, mean)
  e_res_15 <- local({ m <- lm(y ~ x1 + x2, data = dd); sqrt(mean((dd$y - predict(m))^2)) })
  .add(tryCatch(ex('res_9') && g('res_9')$cnt == e_res_9, error = function(e) FALSE), "block 9 (analyze_block_9) incorrect")
  .add(tryCatch(ex('res_12') && length(g('res_12')$gm) == length(e_res_12) && max(abs(as.numeric(g('res_12')$gm) - as.numeric(e_res_12))) < 1e-6, error = function(e) FALSE), "block 12 (analyze_block_12) incorrect")
  .add(tryCatch(ex('res_13') && is.finite(g('res_13')$sdz) && abs(g('res_13')$sdz - 1) < 1e-6, error = function(e) FALSE), "block 13 (analyze_block_13) incorrect")
  .add(tryCatch(ex('res_15') && is.finite(g('res_15')$rmse) && abs(g('res_15')$rmse - e_res_15) < 1e-6, error = function(e) FALSE), "block 15 (analyze_block_15) incorrect")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
