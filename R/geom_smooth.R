geom_smooth = function(x, smooth = 0.3) {

  if (terra::geomtype(x) == "polygons") {
    type = "polygons"
  } else if (terra::geomtype(x) == "lines") {
    type = "lines"
  } else {
    stop("Smoothing works only for lines or polygons.")
  }

  if (smooth <= 0) {
    stop("The value of the smooth parameter must be greater than 0.")
  }

  crds = terra::crds(x)

  if (type == "polygons") {
    crds = crds[-nrow(crds), ]
    n = nrow(crds)
    crds = rbind(crds, crds, crds)
  }

  idx = seq_len(nrow(crds))
  smooth_x = stats::smooth.spline(idx, crds[, 1L], spar = smooth)$y
  smooth_y = stats::smooth.spline(idx, crds[, 2L], spar = smooth)$y
  mat = cbind(smooth_x, smooth_y)

  if (type == "polygons") {
    # extract the middle points
    mat = mat[(n + 1L):(2L * n), ]
    mat = rbind(mat, mat[1L, ])
  }

  smoothed = terra::vect(mat, type = type, crs = terra::crs(x))
  return(smoothed)
}
