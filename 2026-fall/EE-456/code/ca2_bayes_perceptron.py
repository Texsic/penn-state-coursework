# -*- coding: utf-8 -*-
"""
EE456 Computer Assignment 2: MLE, Gaussian Bayesian classifier, perceptron
Author: Mohammad Abu Shariha

Part I   estimates class priors, means and ML covariances on a stratified 90/10 split of data1.csv
Part II  builds the Gaussian Bayes classifier from those estimates and evaluates it on the test split
Part III trains a perceptron on data2.csv for several learning rates and plots the final boundary

Each plot is saved as <title>.png in the working directory and then shown.
"""

import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
from matplotlib.colors import ListedColormap
from matplotlib.patches import Patch

COLORS = ["#1f77b4", "#ff7f0e", "#2ca02c"]   # class colors (class 0, 1, 2)
LIGHT = ["#c6dbef", "#fdd0a2", "#c7e9c0"]    # matching light fills for decision regions
MARKERS = ["o", "s", "^"]


# ========== Part I: MLE ==========
class MLE:
    def __init__(self, filename, test_ratio=0.1, seed=42):
        """
        Args:
            filename (str): path to data1.csv
            test_ratio (float): test split ratio (e.g., 0.1)
        """
        self.filename = filename
        self.test_ratio = test_ratio
        self.seed = seed
        self.X_train, self.X_test, self.y_train, self.y_test = self._read_and_split()
        self.classes = np.unique(self.y_train)
        self.priors = {}
        self.means = {}
        self.covs = {}

    def _read_and_split(self): # don't edit this part, I write this for you
        df = pd.read_csv(self.filename)
        X = df[["x1", "x2"]].values
        y = df["label"].values

        np.random.seed(self.seed)
        train_idx, test_idx = [], []
        for c in np.unique(y):
            idx = np.where(y == c)[0]
            np.random.shuffle(idx)
            n_test = int(len(idx) * self.test_ratio)
            test_idx.extend(idx[:n_test])
            train_idx.extend(idx[n_test:])
        return X[train_idx], X[test_idx], y[train_idx], y[test_idx]

    def visualize_train(self, title="xx-123456789-scatter"):
        """
        Plot training data only.

        Args:
            title (str): plot title following the required naming rule
        """
        plt.figure(figsize=(6.4, 5))
        for k, c in enumerate(self.classes):
            mask = (self.y_train == c)
            plt.scatter(self.X_train[mask, 0], self.X_train[mask, 1], s=16, alpha=0.75,
                        marker=MARKERS[k % 3], color=COLORS[k % 3],
                        label=f"Class {c} (N = {mask.sum()})")
        plt.xlabel("x1")
        plt.ylabel("x2")
        plt.title(title)
        plt.legend()
        plt.grid(alpha=0.3)
        plt.tight_layout()
        plt.savefig(f"{title}.png", dpi=200, bbox_inches="tight")
        plt.show()

    def estimate_priors(self):
        """
        Compute priors pi_hat[c] = N_c / N on training set.

        Returns:
            dict: {class -> prior}
        """
        N = len(self.y_train)
        for c in self.classes:
            self.priors[int(c)] = float(np.sum(self.y_train == c) / N)
        return self.priors

    def estimate_means(self):
        """
        Compute class means mu_hat[c] (shape (2,)) on training set.

        Returns:
            dict: {class -> mean vector}
        """
        for c in self.classes:
            self.means[int(c)] = self.X_train[self.y_train == c].mean(axis=0)
        return self.means

    def estimate_covs(self):
        """
        Compute ML covariances Sigma_hat[c] = (diff^T diff)/N_c.

        Returns:
            dict: {class -> 2x2 covariance matrix}
        """
        if not self.means:
            self.estimate_means()
        for c in self.classes:
            Xc = self.X_train[self.y_train == c]
            diff = Xc - self.means[int(c)]
            self.covs[int(c)] = diff.T @ diff / len(Xc)    # ML denominator N_c (not N_c - 1)
        return self.covs


# ========== Part II: Bayesian Classifier ==========
class BayesianClassifier:
    def __init__(self, priors, means, covs):
        """
        Args:
            priors (dict): {class -> prior}
            means  (dict): {class -> mean (2,)}
            covs   (dict): {class -> cov (2,2)}
        """
        self.priors = priors
        self.means = means
        self.covs = covs
        self.classes = list(priors.keys())

    def log_likelihood(self, x, c):
        """
        Compute log p(x|c) for 2D Gaussian with mean mu_c and covariance Sigma_c.

        Args:
            x (ndarray): shape (2,), or (n, 2) to evaluate a batch at once
            c (int): class label

        Returns:
            float: log-likelihood value (ndarray of shape (n,) for a batch)
        """
        mu, Sigma = self.means[c], self.covs[c]
        X = np.atleast_2d(x)                     # (n, d); a single sample becomes (1, d)
        d = X.shape[1]
        diff = X - mu
        _, logdet = np.linalg.slogdet(Sigma)     # log|Sigma| (Sigma is SPD, so the sign is +1)
        sol = np.linalg.solve(Sigma, diff.T)     # Sigma^{-1} (x - mu), no explicit inverse
        quad = np.sum(diff.T * sol, axis=0)      # (x - mu)^T Sigma^{-1} (x - mu), one per sample
        ll = -0.5 * d * np.log(2 * np.pi) - 0.5 * logdet - 0.5 * quad
        return float(ll[0]) if np.ndim(x) == 1 else ll

    def discriminant(self, x, c):
        """
        g_c(x) = log p(x|c) + log pi_c

        Returns:
            float (ndarray of shape (n,) for a batch)
        """
        return self.log_likelihood(x, c) + np.log(self.priors[c])

    def predict(self, X):
        """
        Predict labels for a batch.

        Args:
            X (ndarray): shape (n_samples, 2)

        Returns:
            ndarray: predicted labels, shape (n_samples,)
        """
        G = np.column_stack([self.discriminant(X, c) for c in self.classes])   # (n, K)
        return np.asarray(self.classes)[np.argmax(G, axis=1)]

    def evaluate(self, X_test, y_test):
        """
        Compute Accuracy, NLL, Confusion Matrix, and predictions.

        Returns:
            acc (float)
            nll (float)
            cm  (ndarray): shape (K,K) with rows=true, cols=pred
            y_pred (ndarray): shape (n_test,)
        """
        y_pred = self.predict(X_test)
        acc = float(np.mean(y_pred == y_test))

        # NLL = -(1/N) sum_i log P(y_i|x_i), where log P(c|x) = g_c(x) - log sum_k exp(g_k(x))
        G = np.column_stack([self.discriminant(X_test, c) for c in self.classes])
        g_max = G.max(axis=1, keepdims=True)
        log_evidence = g_max[:, 0] + np.log(np.sum(np.exp(G - g_max), axis=1))   # log-sum-exp
        index = {c: k for k, c in enumerate(self.classes)}
        true_k = np.array([index[c] for c in y_test])
        nll = float(-np.mean(G[np.arange(len(y_test)), true_k] - log_evidence))

        # confusion matrix: rows = true class, columns = predicted class
        K = len(self.classes)
        cm = np.zeros((K, K), dtype=int)
        for t, p in zip(y_test, y_pred):
            cm[index[t], index[p]] += 1
        return acc, nll, cm, y_pred

    def plot_decision_regions(self, X_train, X_test, y_test, y_pred, title="xx-123456789-bayes"):
        """
        Draw decision regions + overlay test points and highlight misclassified ones.

        Args:
            X_train (ndarray): (n_train,2) for grid range
            X_test  (ndarray): (n_test,2)
            y_test  (ndarray): (n_test,)
            y_pred  (ndarray): (n_test,)
            title   (str): plot title
        """
        x1_min, x1_max = X_train[:, 0].min() - 1, X_train[:, 0].max() + 1
        x2_min, x2_max = X_train[:, 1].min() - 1, X_train[:, 1].max() + 1
        xx, yy = np.meshgrid(np.linspace(x1_min, x1_max, 600), np.linspace(x2_min, x2_max, 600))
        classes = np.asarray(self.classes)
        K = len(classes)
        grid_pred = self.predict(np.c_[xx.ravel(), yy.ravel()])
        Z = np.argmax(grid_pred[:, None] == classes[None, :], axis=1).reshape(xx.shape)  # class index

        plt.figure(figsize=(6.8, 5.6))
        plt.contourf(xx, yy, Z, levels=np.arange(K + 1) - 0.5, cmap=ListedColormap(LIGHT[:K]))
        for k, c in enumerate(classes):
            m = (y_test == c)
            plt.scatter(X_test[m, 0], X_test[m, 1], s=34, marker=MARKERS[k % 3], color=COLORS[k % 3],
                        edgecolors="k", linewidths=0.5, label=f"Test, class {c}")
        mis = (y_pred != y_test)
        plt.scatter(X_test[mis, 0], X_test[mis, 1], s=230, facecolors="none", edgecolors="red",
                    linewidths=1.8, label=f"Misclassified ({mis.sum()})")
        handles = plt.gca().get_legend_handles_labels()[0]
        handles += [Patch(facecolor=LIGHT[k % 3], edgecolor="0.6", label=f"Region: class {c}")
                    for k, c in enumerate(classes)]
        plt.xlim(x1_min, x1_max)
        plt.ylim(x2_min, x2_max)
        plt.xlabel("x1")
        plt.ylabel("x2")
        plt.title(title)
        plt.legend(handles=handles, loc="upper left", fontsize=9)
        plt.tight_layout()
        plt.savefig(f"{title}.png", dpi=200, bbox_inches="tight")
        plt.show()


# ========== Part III: Perceptron ==========
class Perceptron:
    def __init__(self, filename):
        """
        Args:
            filename (str): path to data2.csv (binary labels in {-1,+1})
        """
        df = pd.read_csv(filename)
        self.X = df[["x1","x2"]].values
        self.y = df["label"].values
        # Augment for bias term
        self.X_aug = np.hstack([self.X, np.ones((self.X.shape[0],1))])
        self.w = np.zeros(self.X_aug.shape[1])
        self.iterations = 0

    def fit(self, eta=0.1, max_iter=10000):
        """
        Train perceptron until all points are correctly classified or max_iter reached.

        Args:
            eta (float): learning rate
            max_iter (int): maximum epochs

        Returns:
            w (ndarray): learned weights (3,)
            iterations (int): epochs used
        """
        self.w = np.zeros(self.X_aug.shape[1])    # w = [w1, w2, b], reset to zeros for every run
        self.iterations, self.updates, self.converged = 0, 0, False
        self.errors_per_epoch = []
        for epoch in range(1, max_iter + 1):
            errors = 0
            for x_i, y_i in zip(self.X_aug, self.y):
                if y_i * (self.w @ x_i) <= 0:          # misclassified (or on the boundary)
                    self.w += eta * y_i * x_i          # w <- w + eta*y*x  and  b <- b + eta*y
                    errors += 1
            self.iterations = epoch
            self.updates += errors
            self.errors_per_epoch.append(errors)
            if errors == 0:                            # a full pass with no mistakes
                self.converged = True
                break
        return self.w, self.iterations

    def predict(self, X):
        """
        Predict labels for inputs X.

        Args:
            X (ndarray): shape (n_samples,2)

        Returns:
            ndarray: predictions in {-1,+1}, shape (n_samples,)
        """
        X_aug = np.hstack([X, np.ones((X.shape[0], 1))])
        return np.where(X_aug @ self.w >= 0, 1, -1)    # sign(w^T x), with 0 mapped to +1

    def plot_decision_boundary(self, title="xx-123456789-perceptron"):
        """
        Plot training points and the learned decision boundary w1*x1 + w2*x2 + b = 0.
        """
        w1, w2, b = self.w
        x1_min, x1_max = self.X[:, 0].min() - 0.5, self.X[:, 0].max() + 0.5
        x2_min, x2_max = self.X[:, 1].min() - 0.5, self.X[:, 1].max() + 0.5

        plt.figure(figsize=(6.2, 4.6))
        xx, yy = np.meshgrid(np.linspace(x1_min, x1_max, 400), np.linspace(x2_min, x2_max, 400))
        side = self.predict(np.c_[xx.ravel(), yy.ravel()]).reshape(xx.shape)
        plt.contourf(xx, yy, side, levels=[-2, 0, 2], cmap=ListedColormap([LIGHT[1], LIGHT[0]]))
        for lab, mk, col in [(1, "o", COLORS[0]), (-1, "x", COLORS[1])]:
            m = (self.y == lab)
            plt.scatter(self.X[m, 0], self.X[m, 1], marker=mk, color=col, s=36,
                        label=f"Class {lab:+d} (N = {m.sum()})")
        if w2 != 0:
            xs = np.linspace(x1_min, x1_max, 200)
            plt.plot(xs, -(w1 * xs + b) / w2, "k-", linewidth=2, label="Decision boundary")
        else:
            plt.axvline(-b / w1, color="k", linewidth=2, label="Decision boundary")
        plt.xlim(x1_min, x1_max)
        plt.ylim(x2_min, x2_max)
        plt.xlabel("x1")
        plt.ylabel("x2")
        plt.title(title)
        plt.legend(loc="upper center", bbox_to_anchor=(0.5, -0.1), ncol=3, frameon=False)
        plt.tight_layout()
        plt.savefig(f"{title}.png", dpi=200, bbox_inches="tight")
        plt.show()


# ========== Main ==========
if __name__ == "__main__":
    INITIALS = "MAS"
    STUDENT_ID = "000000000"  # placeholder tag used in plot titles
    TAG = f"{INITIALS}-{STUDENT_ID}"
    np.set_printoptions(precision=4, suppress=True)

    # -------- Part I --------
    mle = MLE("data1.csv")
    print(f"Stratified split: {len(mle.y_train)} train / {len(mle.y_test)} test samples")
    mle.visualize_train(title=f"{TAG}-scatter")
    priors = mle.estimate_priors()
    means  = mle.estimate_means()
    covs   = mle.estimate_covs()
    print("\n=== Part I: MLE estimates ===")
    for c in mle.classes:
        print(f"Class {c}: N_train = {np.sum(mle.y_train == c)}, N_test = {np.sum(mle.y_test == c)}")
        print(f"  prior      = {priors[c]:.4f}")
        print(f"  mean       = {means[c]}")
        print(f"  covariance =\n{covs[c]}")

    # -------- Part II --------
    bayes = BayesianClassifier(priors, means, covs)
    acc, nll, cm, y_pred = bayes.evaluate(mle.X_test, mle.y_test)
    print("\n=== Bayesian Classifier Results ===")
    print(f"Accuracy: {acc:.4f} ({np.sum(y_pred == mle.y_test)}/{len(mle.y_test)} correct)")
    print(f"NLL: {nll:.4f}")
    print("Confusion Matrix (rows=true, cols=pred):\n", cm)
    print("Per-class recall:", np.diag(cm) / cm.sum(axis=1))
    bayes.plot_decision_regions(mle.X_train, mle.X_test, mle.y_test, y_pred,
                                title=f"{TAG}-bayes")

    # -------- Part III --------
    per = Perceptron("data2.csv")
    print("\n=== Part III: Perceptron ===")
    runs = {}
    for eta in [0.01, 0.1, 1.0]:
        w, iters = per.fit(eta=eta, max_iter=10000)
        runs[eta] = iters
        status = "Converged" if per.converged else "Did not converge"
        print(f"eta = {eta:<4}: {status} in {iters} iterations (epochs), {per.updates} weight updates")
        print(f"             mistakes per epoch = {per.errors_per_epoch}, w = [w1, w2, b] = {w}")
    best_eta = min(runs, key=runs.get)       # fewest epochs; ties go to the first eta tried
    per.fit(eta=best_eta, max_iter=10000)
    w1, w2, b = per.w
    gap = np.min(per.y * (per.X_aug @ per.w)) / np.linalg.norm(per.w[:2])
    print(f"Plotting eta = {best_eta}: training accuracy = {np.mean(per.predict(per.X) == per.y):.4f}")
    print(f"Boundary: x2 = {-w1 / w2:.4f}*x1 + {-b / w2:.4f}; closest training point is {gap:.4f} away")
    per.plot_decision_boundary(title=f"{TAG}-perceptron")
