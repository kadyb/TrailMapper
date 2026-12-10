# Smooth a line or polygon

Smooth a line or polygon.

## Usage

``` r
geom_smooth(x, smooth = 0.3)
```

## Arguments

- x:

  A `SpatVector` containing a polygon or a line.

- smooth:

  (Numeric). The smoothing factor ranging from 0 to 1. The higher the
  value, the greater the smoothing. Default value is 0.3.

## Value

SpatVector

## Examples

``` r
library("terra")
f = system.file("ex/lux.shp", package = "terra")
v = vect(f)[1, ]
s = geom_smooth(v, smooth = 0.2)

plot(v)
plot(s, border = "blue", lty = "dashed", add = TRUE)
```
