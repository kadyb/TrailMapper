centerline = function(x, keep = 1, smooth = 0.3,
                      start_point = NULL, end_point = NULL) {

  if (!inherits(x, "SpatVector")) {
    stop("`x` must be a SpatVector.")
  }

  if (terra::is.lines(x)) {
    x = terra::as.polygons(x)
  }

  if (is.null(start_point) || is.null(end_point)) {
    centerline = centerline::cnt_path_guess(x, keep = keep, method = "voronoi")
  } else {
    skeleton = centerline::cnt_skeleton(x, keep = keep, method = "voronoi")
    centerline = centerline::cnt_path(skeleton, start_point, end_point)
  }

  if (ncol(centerline) != 0) {
    terra::values(centerline) = NULL
  }

  if (smooth > 0 && !is.null(smooth)) {
    centerline = geom_smooth(centerline, smooth = smooth)
  }

  centerline = terra::crop(centerline, x)

  line_len = terra::perim(centerline)
  centerline$length = line_len
  centerline$sinuosity = .sinuosity(centerline, line_len)

  return(centerline)

}

.sinuosity = function(x, line_len) {
  coords = terra::crds(x)
  first = coords[1L, ]
  last = coords[nrow(coords), ]
  d = stats::dist(rbind(first, last))
  d = as.vector(d)
  sinuosity = line_len / d
  return(sinuosity)
}
