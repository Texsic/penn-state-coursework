# -*- coding: utf-8 -*-
"""EE 456 Computer Assignment 4: K-means on the Wine dataset.

Mohammad Abu Shariha

Task 1: PCA (2 components) of the raw data, colored by the true labels.
Task 2: K-means for k = 2..7 on the raw data, elbow plot, clusters for the chosen k.
Task 3: the same after StandardScaler.

Every figure is also saved as a PNG in the working directory for the report.
"""

import numpy as np
import matplotlib.pyplot as plt
from sklearn.datasets import load_wine
from sklearn.cluster import KMeans
from sklearn.preprocessing import StandardScaler
from sklearn.decomposition import PCA

SEED = 42        # fixes the K-means initialization so every run gives the same numbers
N_INIT = 10      # K-means restarts per k; the run with the lowest SSE is kept


def cluster_purity(labels, y):
    """Share of samples whose cluster's majority true class equals their own class.

    Used only to check the clusters against the true labels after clustering;
    K-means itself never sees y.
    """
    hits = 0
    for c in np.unique(labels):
        members = y[labels == c]
        hits += np.bincount(members).max()
    return hits / len(y)


# ========================================================
# Task 0: Load Dataset (Given)
# ========================================================
wine = load_wine()
X = wine.data
y = wine.target   # only used for visualization in Task 1

print("Data shape:", X.shape)
print("Unique classes:", np.unique(y))


# ========================================================
# Task 1: PCA → visualize true labels
# ========================================================

pca_raw = PCA(n_components=2)
X_pca_raw = pca_raw.fit_transform(X)
print("[No scaling] PCA explained variance ratio:",
      np.round(pca_raw.explained_variance_ratio_, 4))

# Visualization (given)
plt.figure(figsize=(5, 4))
plt.scatter(X_pca_raw[:, 0], X_pca_raw[:, 1], c=y, alpha=0.8)
plt.title("Task 1: PCA (no scaling) with true labels")
plt.xlabel("PC1")
plt.ylabel("PC2")
plt.tight_layout()
plt.savefig("task1_pca_raw_true.png", dpi=200)
plt.show()


# ========================================================
# Task 2: K-means + SSE curve
# ========================================================

Ks = range(2, 8)
inertias_raw = []

for k in Ks:

    kmeans = KMeans(n_clusters=k, n_init=N_INIT, random_state=SEED)
    labels = kmeans.fit_predict(X)

    inertias_raw.append(kmeans.inertia_)

    print(f"[No scaling] k={k}: SSE={inertias_raw[-1]:.2f}")

# Elbow Plot (given)
plt.figure(figsize=(5, 4))
plt.plot(Ks, inertias_raw, marker='o')
plt.title("Task 2: Elbow method (no scaling)")
plt.xlabel("Number of clusters k")
plt.ylabel("SSE")
plt.tight_layout()
plt.savefig("task2_elbow_raw.png", dpi=200)
plt.show()

# Elbow at k = 3: the drops from k=2->3 and k=3->4 are the large ones,
# and from k=4 on each extra cluster removes far less SSE (see report).
best_k_raw = 3

kmeans_best_raw = KMeans(n_clusters=best_k_raw, n_init=N_INIT, random_state=SEED)
labels_best_raw = kmeans_best_raw.fit_predict(X)
print(f"[No scaling] k={best_k_raw}: cluster sizes={np.bincount(labels_best_raw)}, "
      f"purity vs. true labels={cluster_purity(labels_best_raw, y):.4f}")

# Visualization (given)
plt.figure(figsize=(5, 4))
plt.scatter(X_pca_raw[:, 0], X_pca_raw[:, 1], c=labels_best_raw, alpha=0.8)
plt.title(f"Task 2: K-means (k={best_k_raw}, no scaling)")
plt.xlabel("PC1")
plt.ylabel("PC2")
plt.tight_layout()
plt.savefig("task2_kmeans_raw.png", dpi=200)
plt.show()


# ========================================================
# Task 3: Standardization + repeat Task 2
# ========================================================

scaler = StandardScaler()
X_scaled = scaler.fit_transform(X)

pca_scaled = PCA(n_components=2)
X_pca_scaled = pca_scaled.fit_transform(X_scaled)
print("[Scaled] PCA explained variance ratio:",
      np.round(pca_scaled.explained_variance_ratio_, 4))

# Visualization (given)
plt.figure(figsize=(5, 4))
plt.scatter(X_pca_scaled[:, 0], X_pca_scaled[:, 1], c=y, alpha=0.8)
plt.title("Task 3: PCA (scaled) with true labels")
plt.xlabel("PC1")
plt.ylabel("PC2")
plt.tight_layout()
plt.savefig("task3_pca_scaled_true.png", dpi=200)
plt.show()

inertias_scaled = []

for k in Ks:

    kmeans = KMeans(n_clusters=k, n_init=N_INIT, random_state=SEED)
    labels = kmeans.fit_predict(X_scaled)

    inertias_scaled.append(kmeans.inertia_)

    print(f"[Scaled] k={k}: SSE={inertias_scaled[-1]:.2f}")

# Plot SSE curve (given)
plt.figure(figsize=(5, 4))
plt.plot(Ks, inertias_scaled, marker='o')
plt.title("Task 3: Elbow method (scaled)")
plt.xlabel("Number of clusters k")
plt.ylabel("SSE")
plt.tight_layout()
plt.savefig("task3_elbow_scaled.png", dpi=200)
plt.show()

# Clear elbow at k = 3: large drop from k=2 to 3, then a nearly linear, much
# smaller decrease for every k after that (see report).
best_k_scaled = 3

kmeans_best_scaled = KMeans(n_clusters=best_k_scaled, n_init=N_INIT, random_state=SEED)
labels_best_scaled = kmeans_best_scaled.fit_predict(X_scaled)
print(f"[Scaled] k={best_k_scaled}: cluster sizes={np.bincount(labels_best_scaled)}, "
      f"purity vs. true labels={cluster_purity(labels_best_scaled, y):.4f}")

# Visualization (given)
plt.figure(figsize=(5, 4))
plt.scatter(X_pca_scaled[:, 0], X_pca_scaled[:, 1], c=labels_best_scaled, alpha=0.8)
plt.title(f"Task 3: K-means (k={best_k_scaled}, scaled)")
plt.xlabel("PC1")
plt.ylabel("PC2")
plt.tight_layout()
plt.savefig("task3_kmeans_scaled.png", dpi=200)
plt.show()
