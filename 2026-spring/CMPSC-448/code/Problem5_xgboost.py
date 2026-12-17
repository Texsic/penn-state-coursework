"""
Problem 5: XGBoost classifier on the a9a (Adult) dataset.

Hold-out validation: 80/20 split of the training set.
Focused grid over n_estimators, max_depth, learning_rate, reg_lambda.
"""
import time
from sklearn.datasets import load_svmlight_file
from sklearn.model_selection import train_test_split
from sklearn.metrics import accuracy_score
from xgboost import XGBClassifier

X_train_full, y_train_full = load_svmlight_file("a9a",   n_features=123)
X_test,       y_test       = load_svmlight_file("a9a.t", n_features=123)
y_train_full01 = (y_train_full == 1).astype(int)
y_test01       = (y_test       == 1).astype(int)

X_tr, X_val, y_tr, y_val = train_test_split(
    X_train_full, y_train_full01, test_size=0.2,
    random_state=42, stratify=y_train_full01,
)

print(f"Full train: {X_train_full.shape}, Test: {X_test.shape}")
print(f"Inner train: {X_tr.shape}, Validation: {X_val.shape}\n")

# Default-only baseline
default_clf = XGBClassifier(
    objective="binary:logistic", eval_metric="error",
    tree_method="hist", n_jobs=-1, random_state=42,
)
default_clf.fit(X_tr, y_tr)
default_val = accuracy_score(y_val, default_clf.predict(X_val))
print(f"Default XGBoost validation accuracy: {default_val:.4f}\n")

# Focused grid
grid = []
for n_est in [100, 200, 400]:
    for max_d in [3, 5, 6]:
        for lr in [0.05, 0.1]:
            for lam in [1.0, 3.0]:
                grid.append(dict(n_estimators=n_est, max_depth=max_d,
                                 learning_rate=lr, reg_lambda=lam))

print(f"Searching {len(grid)} configurations ...")
t0 = time.time()
results = []
for i, params in enumerate(grid):
    clf = XGBClassifier(
        objective="binary:logistic", eval_metric="error",
        tree_method="hist", n_jobs=-1, random_state=42, **params,
    )
    clf.fit(X_tr, y_tr)
    val_acc = accuracy_score(y_val, clf.predict(X_val))
    tr_acc  = accuracy_score(y_tr,  clf.predict(X_tr))
    results.append((val_acc, tr_acc, params))
    print(f"[{i+1:2d}/{len(grid)}] val={val_acc:.4f} train={tr_acc:.4f} {params}")
print(f"Search time: {time.time()-t0:.1f}s")

results.sort(key=lambda r: -r[0])
best_val, best_tr, best_params = results[0]
print("\nTop 5:")
for v, t, p in results[:5]:
    print(f"  val={v:.4f} train={t:.4f} {p}")

# Final fit on the FULL training set
final = XGBClassifier(
    objective="binary:logistic", eval_metric="error",
    tree_method="hist", n_jobs=-1, random_state=42, **best_params,
)
final.fit(X_train_full, y_train_full01)
train_acc = accuracy_score(y_train_full01, final.predict(X_train_full))
test_acc  = accuracy_score(y_test01,       final.predict(X_test))

print(f"\nBest hyperparameters: {best_params}")
print(f"Validation accuracy: {best_val:.4f}")
print(f"Final training accuracy: {train_acc:.4f}  (error {1-train_acc:.4f})")
print(f"Final TEST accuracy:     {test_acc:.4f}  (error {1-test_acc:.4f})")

with open("xgb_grid_results.csv", "w") as f:
    f.write("val_acc,train_acc,n_estimators,max_depth,learning_rate,reg_lambda\n")
    for v, t, p in results:
        f.write(f"{v:.4f},{t:.4f},{p['n_estimators']},{p['max_depth']},"
                f"{p['learning_rate']},{p['reg_lambda']}\n")
