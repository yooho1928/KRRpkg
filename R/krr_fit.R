# gaussian kernel matrix between two data matrices (internal function)
# K[i, j] = exp(-rho * ||X1[i, ] - X2[j, ]||^2)
kernel_matrix = function(X1, X2, rho = 1)
{
  n1 = nrow(X1)
  n2 = nrow(X2)
  K = matrix(0, nrow = n1, ncol = n2)

  for (i in 1:n1)
    for (j in 1:n2)
      K[i, j] = exp(-rho * sum((X1[i, ] - X2[j, ])^2))

  return(K)
}

#' Fitting kernel ridge regression
#'
#' @description
#' Fits kernel ridge regression (KRR) with the Gaussian kernel
#' \eqn{\mathcal{K}(x, x') = \exp(-\rho \|x - x'\|^2)}.
#' The coefficient vector is computed by
#' \eqn{\hat\alpha = (K + \lambda I_n)^{-1} y}, where
#' \eqn{K_{ij} = \mathcal{K}(x_i, x_j)}.
#'
#' @param X Numeric matrix of predictors (n x d). A numeric vector is treated as a one-column matrix.
#' @param y Numeric response vector of length n.
#' @param rho Positive numeric value, scale parameter of the Gaussian kernel. Default is 1.
#' @param lambda Positive numeric value, ridge penalty parameter. Default is 0.0001.
#'
#' @return An object of class \code{"krr"}, a list containing
#' \item{coefficients}{estimated coefficient vector \eqn{\hat\alpha}}
#' \item{fitted_values}{fitted values \eqn{K \hat\alpha} at the training points}
#' \item{rho}{kernel parameter used}
#' \item{lambda}{penalty parameter used}
#' \item{X}{training predictor matrix}
#' \item{y}{training response vector}
#'
#' @examples
#' set.seed(1)
#' n = 100
#' X = matrix(runif(n, -1, 1), ncol = 1)
#' y = sin(2 * pi * X[, 1]) + rnorm(n, sd = 0.1)
#' fit = krr_fit(X, y, rho = 10, lambda = 0.0001)
#' head(fit$coefficients)
#'
#' @rdname fit
#' @export
krr_fit = function(X, y, rho = 1, lambda = 0.0001)
{
  X = as.matrix(X)
  y = as.numeric(y)
  n = nrow(X)

  # alpha_hat = (K + lambda * I_n)^{-1} y
  K = kernel_matrix(X, X, rho)
  coef_hat = solve(K + diag(lambda, n), y)

  rslt = list(coefficients = coef_hat,
              fitted_values = as.numeric(K %*% coef_hat),
              rho = rho,
              lambda = lambda,
              X = X,
              y = y)
  class(rslt) = "krr"

  return(rslt)
}
