# CMPSC 432: Exploratory Data Mining
*Fall 2026*

Methods for finding patterns in data: similarity, preprocessing, classification, clustering and association rule mining.

| Project | What Mohammad built | Tools |
|---|---|---|
| PA 1: Credit default classification | A notebook on a 24,000-client credit card dataset with data quality checks, feature rankings, four engineered features and PCA, then decision trees, logistic regression and an MLP compared on the same stratified 5-fold cross-validation folds. | Python, pandas, scikit-learn, matplotlib |
| PA 2: k-means from scratch | k-means and bisecting k-means written from scratch with a set of cluster validity measures, applied to the same data after PCA, compared against scikit-learn, and used to profile the clusters and choose k. | Python, NumPy, pandas, scikit-learn, SciPy |

**Results:** an engineered delinquency feature correlated +0.4002 with default, stronger than any of the 23 original features; k-means++ found the best k = 5 solution in 14 of 20 runs vs. 4 of 20 for random starts.

**Code:** [code/](code/) has both notebooks with outputs. The datasets are not included.

## Figures

Correlation heatmap of the credit card attributes (PA 1).

![Correlation heatmap of the credit card attributes](figures/pa1-correlation-heatmap.png)

k-means clusters for k = 5 in PCA space (PA 2).

![k-means clusters for k = 5 in PCA space](figures/pa2-kmeans-k5-clusters-pca.png)
