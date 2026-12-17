# EE 456: Introduction to Neural Networks
*Fall 2026*

The foundations of pattern recognition and neural networks, from Bayesian decision theory and the perceptron to MLPs, CNNs and unsupervised learning.

| Project | What Mohammad built | Tools |
|---|---|---|
| CA 3: MLP and CNN on MNIST | MLP experiments on epochs, batch size, learning rate and network size, a probe that traced the provided settings' failure to dead ReLU units, and a tuned CNN. | Python, PyTorch, matplotlib |
| CA 4: PCA and k-means | PCA and k-means on the Wine dataset with elbow plots and a purity check, showing how standardization changes the clusters. | Python, scikit-learn, matplotlib |
| CA 2: Bayes classifier and perceptron | Maximum likelihood estimates, a Gaussian Bayes classifier with decision region plots, and a perceptron trained at several learning rates. | Python, NumPy, matplotlib |
| CA 1: Iris data pipeline | A script that loads, summarizes, samples and splits the Iris data reproducibly and saves summary plots. | Python, pandas, matplotlib |

**Results:** the tuned CNN reached 99.16% test accuracy (84 of 10,000 digits misclassified); standardizing the Wine data raised k-means cluster purity from 70.2% to 96.6%.

**Code:** [code/](code/) has the CA 2 Bayes classifier and perceptron and the CA 4 k-means script.

Notes: CA 3 builds on course-provided starter scripts (`mlp.py` and `cnn.py`).

## Figures

Iris petal scatter plot (CA 1).

![Iris petal scatter plot](figures/ca1-iris-petal-scatter.png)

MLP accuracy and loss for four learning rates (CA 3).

![MLP learning rate curves](figures/ca3-mlp-learning-rate-curves.png)

MNIST digits the tuned CNN misclassified (CA 3).

![CNN misclassified digits](figures/ca3-cnn-misclassified-digits.png)

Elbow plot and k = 3 clusters for the standardized Wine data (CA 4).

![k-means elbow plot, standardized data](figures/ca4-elbow-standardized.png)

![k-means clusters for k = 3, standardized data](figures/ca4-kmeans-k3-standardized.png)
