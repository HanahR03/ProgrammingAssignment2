## Put comments here that give an overall description of what your
## functions do

## There are teo functions makeCacheMatrix, makeCacheMatrix
## makeCacheMatrix consists of set, get, setinv, getinv
## library(MASS) is used to calculate inverse for nonsquaredas well as square matrices
library(MASS)
makeCacheMatrix <- function(x = matrix()) {
  inv <- NULL
  set <- function(y){
    x <<- y
    inv <<- NULL
  }
  get <- function() x
  setInverse <- function(inverse) inv <<- inverse
  getInverse <- function() {
                           inver<-ginv(x)
                           inver%*%x
  }
  list(set = set, get = get, setInverse = setInverse, getInverse = getInverse)
}


## Write a short comment describing this function
## This is used to get the cache data 
cacheSolve <- function(x, ...) 
{
  inv <- x$getInverse()
  if(!is.null(inv)){
    message("getting cached data")
    return(inv)
  }
  data <- x$get()
  inv <- solve(data)
  x$setInverse(inv)
  inv      
}


