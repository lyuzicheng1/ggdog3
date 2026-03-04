#' Randomly show one image from p1.jpg to p9.jpg
#'
#' @export
rf <- function(seed = NULL) {
  if (!is.null(seed)) set.seed(seed)
  img_dir <- system.file('extdata', package = 'ggdog3')
  files <- file.path(img_dir, paste0('p', 1:9, '.jpg'))
  ok <- file.exists(files)
  if (!all(ok)) stop('Missing image(s): ', paste(basename(files[!ok]), collapse = ', '))
  f <- sample(files, 1)
  img <- jpeg::readJPEG(f)
  grid::grid.newpage()
  grid::grid.raster(img)
  invisible(f)
}
