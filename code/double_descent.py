"""Double descent in random-features regression.

Fit minimum-norm least squares on p random ReLU
features of n = 100 points, and print the test
error as the number of features p grows.
"""
import numpy as np

rng = np.random.default_rng(0)
n, d, n_test, trials = 100, 20, 1000, 20
widths = np.geomspace(10, 1000, 40).astype(int)


def test_error(p):
    errors = []
    for _ in range(trials):
        w = rng.normal(size=d) / np.sqrt(d)
        X = rng.normal(size=(n + n_test, d))
        y = X @ w + 0.1 * rng.normal(size=len(X))
        # random ReLU features
        W = rng.normal(size=(d, p)) / np.sqrt(d)
        F = np.maximum(X @ W, 0)
        # minimum-norm least squares fit
        a = np.linalg.pinv(F[:n]) @ y[:n]
        err = F[n:] @ a - y[n:]
        errors.append(np.mean(err**2))
    return np.median(errors)


for p in np.unique(widths):
    print(p, test_error(p))
