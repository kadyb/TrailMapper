# Generate center points

Generate center points on the center line. The points are then used to
generate transects.

## Usage

``` r
centerpoints(x, interval)
```

## Arguments

- x:

  A `SpatVector` representing the centerline.

- interval:

  (Numeric). Distance between center points.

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

plot(boundary, border = "grey")
plot(cl, lwd = 2, add = TRUE)
plot(pts, col = "blue", add = TRUE)
text(pts, pos = 4, cex = 0.7)
```
