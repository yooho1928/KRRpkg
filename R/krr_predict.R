#' Predicting from a kernel ridge regression fit
#'
#' @description
#' S3 method of \code{\link[stats]{predict}} for objects of class \code{"krr"}.
#' For new points \eqn{x}, the prediction is
#' \eqn{\hat f(x) = k(x, X)^\top \hat\alpha}, where
#' \eqn{k(x, X) = (\mathcal{K}(x, x_1), \ldots, \mathcal{K}(x, x_n))}.
#'
#' @param object An object of class \code{"krr"} returned by \code{\link{krr_fit}}.
#' @param X_new Numeric matrix of new predictor values (m x d), with the same number of columns as the training data. A numeric vector is treated as a one-column matrix.
#' @param ... Further arguments (not used).
#'
#' @return Numeric vector of length m with the predicted values at \code{X_new}.
#'
#' @examples
#' set.seed(1)
#' n = 100
#' X = matrix(runif(n, -1, 1), ncol = 1)
#' y = sin(2 * pi * X[, 1]) + rnorm(n, sd = 0.1)
#' fit = krr_fit(X, y, rho = 10)
#' X_new = matrix(seq(-1, 1, len = 5), ncol = 1)
#' predict(fit, X_new)
#'
#' @rdname predict
#' @importFrom stats predict
#' @export
predict.krr = function(object, X_new, ...)
{
  X_new = as.matrix(X_new)
  if (ncol(X_new) != ncol(object$X))
    stop("X_new must have the same number of columns as the training data")

  # f_hat(x) = k(x, X)^T alpha_hat
  K_new = kernel_matrix(X_new, object$X, object$rho)
  pred_values = as.numeric(K_new %*% object$coefficients)

  return(pred_values)
}
