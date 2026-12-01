
<!-- README.md is generated from README.Rmd. Please edit that file -->

# KRRpkg

The goal of KRRpkg is to fit the kernel ridge regression (KRR) model
with the Gaussian kernel $\mathcal{K}(x, x') = \exp(-\rho \|x - x'\|^2)$
and to predict at new points.

- `krr_fit()`: computes $\hat\alpha = (K + \lambda I_n)^{-1} y$ and
  returns an object of class `krr`
- `predict()`: S3 method for `krr` objects,
  $\hat f(x) = k(x, X)^\top \hat\alpha$

## Installation

You can install the development version of KRRpkg from
[GitHub](https://github.com/) with:

``` r
# install.packages("devtools")
devtools::install_github("yooho1928/KRRpkg")
```

## Example

Simulate a simple regression data set, fit KRR, and predict on a grid.

``` r
library(KRRpkg)

# 1. 데이터 생성 ----
set.seed(1)
n = 150
X = matrix(runif(n, -1, 1), ncol = 1)
ftrue = function(x) sin(2*pi*x) + 0.5*cos(4*pi*x)
y = ftrue(X[, 1]) + rnorm(n, sd = 0.1)

# 2. KRR 적합 ----
fit = krr_fit(X, y, rho = 10, lambda = 0.0001)
head(fit$coefficients)
#> [1]  372.9442 -141.3360 -317.3136  560.7504 -697.7793 -190.7457

# 3. 새로운 점에서 예측 ----
X_new = matrix(seq(-1, 1, len = 300), ncol = 1)
y_pred = predict(fit, X_new)
head(y_pred)
#> [1] 0.5042346 0.5530159 0.5968205 0.6357101 0.6697731 0.6991238

# 4. 학습 데이터 MSE ----
mean((y - fit$fitted_values)^2)
#> [1] 0.008231539
```

<img src="man/figures/README-plot-1.png" width="100%" />
