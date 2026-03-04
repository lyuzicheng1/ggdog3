#' Randomly choose one Lu option
#'
#' Prints the options and marks exactly one with a check mark (√).
#'
#' @export
lu_or_not <- function(seed = NULL) {
  if (!is.null(seed)) set.seed(seed)
  opts <- c(
    'No Lu Today',
    'No Lu Two Days',
    'No Lu Three Days',
    'Lu Once',
    'Lu Twice',
    "Lu others’",
    'Let Others Lu yours',
    'Lu until dizzy'
  )
  i <- sample.int(length(opts), 1)
  prefix <- rep('  ', length(opts))
  prefix[i] <- '√ '
  lines <- paste0(prefix, opts)
  cat(paste(lines, collapse = '\n'), '\n')
  invisible(i)
}
