plot_transects = function(x, index = NULL, var = NULL, ylab = NULL,
                          fixed_y = TRUE, save_dir = NULL, ...) {

  if (!is.data.frame(x) || ncol(x) < 4L) {
    stop("`x` must be a data frame with at least four columns: ID, x, y, and elevation.")
  }

  if (!is.null(save_dir)) {
    if (!dir.exists(save_dir)) {
      dir.create(save_dir)
    }
  }

  if (is.null(index)) {
    lines = unique(x[[1L]])
    idx = seq_len(nrow(x))
  } else {
    lines = index
    idx = which(x[[1L]] %in% index)

    if (length(idx) == 0L) {
      stop("None of the provided transect IDs occur in `x`.")
    }

  }

  if (is.null(var)) {
    var = 4L # elevation
  } else if (is.character(var)) {
    if (!var %in% colnames(x)) {
      stop("Invalid column name.")
    }
    var = match(var, colnames(x))
  } else if (is.numeric(var)) {
    if (var < 4L || var > ncol(x)) {
      stop("Invalid column index.")
    }
    var = as.integer(var)
  } else {
    stop("`var` must be a column name or a column index.")
  }

  # default Y-axis name
  if (is.null(ylab)) {
    ylab = names(x)[var]
  }

  if (isTRUE(fixed_y)) {
    elev_max = ceiling(max(x[idx, var], na.rm = TRUE))
    elev_min = floor(min(x[idx, var], na.rm = TRUE))
    ylim = c(elev_min, elev_max)
  } else {
    ylim = NULL
  }

  for (i in lines) {
    sel = which(x[[1L]] == i)

    len = length(sel)
    first = x[sel, ][1L, 2:3]
    last = x[sel, ][len, 2:3]

    d = stats::dist(rbind(first, last))
    d = as.vector(d)
    x_labels = seq(0, d, length.out = len)

    draw_plot = function(var, ylab) {
      plot(x_labels, x[sel, var], type = "l", ylim = ylim,
           xlab = "Distance [m]", ylab = ylab, main = paste("Transect", i))
    }

    if (is.null(save_dir)) {
      draw_plot(var, ylab)
    } else {
      filename = paste0("transect_", i, ".png")
      file = file.path(save_dir, filename)
      grDevices::png(filename = file, ...)
      draw_plot(var, ylab)
      grDevices::dev.off()
    }
  }

  invisible(NULL)
}
