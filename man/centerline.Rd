\name{centerline}
\alias{centerline}

\title{Generate a centerline}

\usage{
centerline(x, keep = 1, smooth = 0.3, start_point = NULL, end_point = NULL)
}

\description{
Generate a centerline.

If you don't specify the start and end points, generating the centerline
takes much longer. You can use the \link[terra:draw]{terra::draw()} function
to create points based on the map.
}

\arguments{
  \item{x}{A \code{SpatVector} containing a polygon or a line that defines
  the boundary of an area.}
  \item{keep}{(Numeric). The proportion of vertices from the polygon to be
  retained. The lower the value, the faster the processing, but at the cost
  of accuracy. For complex polygons (i.e., long, narrow, and winding ones),
  a value that is too low may cause the centerline to be truncated. Default
  value is 1.}
  \item{smooth}{(Numeric). The smoothing factor of the centerline ranging
  from 0 to 1. The higher the value, the greater the smoothing. Default value
  is 0.3.}
  \item{start_point}{A \code{SpatVector} containing the point that defines
  the start of the line.}
  \item{end_point}{A \code{SpatVector} containing a point that defines
  the end of the line.}
}

\value{SpatVector}

\examples{
library("terra")

boundary = system.file("boundary.gpkg", package = "TrailMapper")
boundary = vect(boundary)

cl = centerline(boundary, smooth = 0)

plot(boundary, border = "grey")
plot(cl, lwd = 2, add = TRUE)

# using the start and end points
p1 = vect(cbind(631877.5, 5814236), crs = crs(boundary))
p2 = vect(cbind(631871, 5814218), crs = crs(boundary))

cl = centerline(boundary, start_point = p1, end_point = p2, smooth = 0)
}
