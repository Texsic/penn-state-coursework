# CMPSC 448: Machine Learning and AI
*Spring 2026*

A survey of machine learning, from regression, nearest neighbors and gradient descent to SVMs, ensembles and reinforcement learning.

| Project | What Mohammad built | Tools |
|---|---|---|
| HW 3: Boosting and random forests | Tuned XGBoost and Random Forest on the LIBSVM a9a dataset with a stratified hold-out split and a 36-configuration grid per model, then refit the best configuration. | Python, scikit-learn, XGBoost |
| HW 2: Gradient descent and k-NN | Batch and stochastic gradient descent for a regularized loss written from scratch with convergence plots, and a k-NN notebook that picks k with 5-fold cross-validation on raw and standardized features. | Python, NumPy, scikit-learn, matplotlib |
| HW 1: Exploratory data analysis | A pandas notebook that answers eight questions about the UCI Adult census data. | Python, pandas |
| No-Code Hackathon | A team concept for an AI early-warning system that flags students at risk of falling behind, with explanations an advisor can act on. | No-code ML tools |

**Results:** XGBoost reached 0.8534 and Random Forest 0.8491 test accuracy on a9a.

**Code:** [code/](code/) has the HW 3 XGBoost and Random Forest grid searches as scripts and notebooks.

## Figures

k-NN cross-validation accuracy, raw vs. standardized features (HW 2).

![k-NN cross-validation accuracy vs. k](figures/knn-cv-accuracy-raw-vs-standardized.png)

Batch gradient descent objective per iteration (HW 2).

![Batch gradient descent objective vs. iteration](figures/bgd-objective-vs-iteration.png)
