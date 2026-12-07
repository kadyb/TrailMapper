# Get values

Get raster values for transects or center points.

## Usage

``` r
get_values(x, y)
```

## Arguments

- x:

  A `SpatRaster` containing at least one layer.

- y:

  A `SpatVector` containing transects or central points.

## Value

Data frame, if transects were used.

SpatVector, if center points were used.

## Examples

``` r
library("terra")

DEM = system.file("DEM.tif", package = "TrailMapper")
DEM = rast(DEM)

boundary = system.file("boundary.gpkg", package = "TrailMapper")
boundary = vect(boundary)
boundary$ID = 1 # this is now required to work

cl = centerline(boundary, smooth = 0)
pts = centerpoints(cl, interval = 2)
tr = transects(cl, pts, boundary)

# sample for centerpoints (SpatVector)
pts = get_values(DEM, pts)

# sample for transects (data frame)
tr_smp = get_values(DEM, tr)
```
