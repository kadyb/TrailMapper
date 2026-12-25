# Plot transects

Plot transects.

## Usage

``` r
plot_transects(x, index = NULL, var = NULL, ylab = NULL, fixed_y = TRUE,
               save_dir = NULL, ...)
```

## Arguments

- x:

  A data frame containing sampling points from transects. It should
  include at least the following columns: ID, x, y, and elevation.

- index:

  (Numeric). Which transects should be displayed? The default is `NULL`,
  which displays all transects.

- var:

  (Numeric or character). Variable (column) to be plotted on the Y-axis.
  The default is the elevation.

- ylab:

  (Character). The Y-axis label. The default is the variable name.

- fixed_y:

  (Logical). Should the Y-axis (e.g., elevation) be constant for all
  transects? The default is `TRUE`.

- save_dir:

  The path to the directory where the images will be saved. The default
  value is `NULL`, which means they will not be saved to disk.

- ...:

  Parameters that will be passed to
  [`png`](https://rdrr.io/r/grDevices/png.html) such as `width`,
  `height`, and `resolution`.

## Value

If `save_dir = NULL`, it displays the image. If a directory is
specified, the image will be saved to disk in PNG format.

## Examples

``` r
library("terra")

DEM = system.file("DEM.tif", package = "TrailMapper")
DEM = rast(DEM)

boundary = system.file("boundary.gpkg", package = "TrailMapper")
boundary = vect(boundary)

cl = centerline(boundary, smooth = 0)
pts = centerpoints(cl, interval = 2)
tr = transects(cl, pts, boundary)
tr_smp = get_values(DEM, tr)

# plot transect no. 1
plot_transects(tr_smp, index = 1, ylab = "Elevation [m]")
```
