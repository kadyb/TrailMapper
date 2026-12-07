# Generate transects

Generate transects for the centerline.

## Usage

``` r
transects(x, centerpoints, polygon, transect.length = NULL)
```

## Arguments

- x:

  A `SpatVector` representing the centerline.

- centerpoints:

  A `SpatVector` containing center points.

- polygon:

  A `SpatVector` containing a polygon (or a line) that defines the
  boundary of an area.

- transect.length:

  (Numeric). Transect length. By default, this is automatically
  estimated. If the transect is too short, enter your preferred value.

## Value

SpatVector

## Examples

``` r
library("terra")

boundary = system.file("boundary.gpkg", package = "TrailMapper")
boundary = vect(boundary)
boundary$ID = 1 # this is now required to work

cl = centerline(boundary, smooth = 0)
pts = centerpoints(cl, interval = 2)
tr = transects(cl, pts, boundary)

plot(boundary, border = "grey")
plot(cl, lwd = 2, add = TRUE)
plot(tr, add = TRUE)
```
