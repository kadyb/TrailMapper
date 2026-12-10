\name{geom_smooth}
\alias{geom_smooth}

\title{Smooth a line or polygon}

\usage{
geom_smooth(x, smooth = 0.3)
}

\description{
Smooth a line or polygon.
}

\arguments{
  \item{x}{A \code{SpatVector} containing a polygon or a line.}
  \item{smooth}{(Numeric). The smoothing factor ranging from 0 to 1.
  The higher the value, the greater the smoothing. Default value is 0.3.}
}

\value{SpatVector}

\examples{
library("terra")
f = system.file("ex/lux.shp", package = "terra")
v = vect(f)[1, ]
s = geom_smooth(v, smooth = 0.2)

plot(v)
plot(s, border = "blue", lty = "dashed", add = TRUE)
}
