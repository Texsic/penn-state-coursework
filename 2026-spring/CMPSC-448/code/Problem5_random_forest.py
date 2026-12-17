"""
Problem 5: Random Forest classifier on the a9a (Adult) dataset.

Hold-out validation: 80/20 split.
Search: n_estimators, max_depth, min_samples_leaf, min_impurity_decrease, bootstrap.
"""
import time
from sklearn.datasets import load_svmlight_file
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestClassifier
from sklearn.metrics import accuracy_score

X_train_full, y_train_full = load_svmlight_file("a9a",   n_features=123)
X_test,       y_test       = load_svmlight_file("a9a.t", n_features=123)

# Random Forest is fine with sparse input; labels can stay as +/-1
X_tr, X_val, y_tr, y_val = train_test_split(
    X_train_full, y_train_full, test_size=0.2,
    random_state=42, stratify=y_train_full,
)

print(f"Full train: {X_train_full.shape}, Test: {X_test.shape}")
print(f"Inner train: {X_tr.shape}, Validation: {X_val.shape}\n")

# Default baseline
default_clf = RandomForestClassifier(n_jobs=-1, random_state=42)
default_clf.fit(X_tr, y_tr)
default_val = accuracy_score(y_val, default_clf.predict(X_val))
print(f"Default RF validation accuracy: {default_val:.4f}\n")

grid = []
for n_est in [200, 500]:
    for max_d in [None, 10, 20]:
        for min_leaf in [1, 5, 20]:
            for min_imp in [0.0, 1e-4]:
                for boot in [True]:
                    grid.append(dict(n_estimators=n_est, max_depth=max_d,
                                     min_samples_leaf=min_leaf,
                                     min_impurity_decrease=min_imp,
                                     bootstrap=boot))

print(f"Searching {len(grid)} configs ...")
t0 = time.time()
results = []
for i, params in enumerate(grid):
    clf = RandomForestClassifier(n_jobs=-1, random_state=42, **params)
    clf.fit(X_tr, y_tr)
    val_acc = accuracy_score(y_val, clf.predict(X_val))
    tr_acc  = accuracy_score(y_tr,  clf.predict(X_tr))
    results.append((val_acc, tr_acc, params))
    md = params['max_depth'] if params['max_depth'] is not None else 'None'
    print(f"[{i+1:2d}/{len(grid)}] val={val_acc:.4f} tr={tr_acc:.4f} "
          f"n_est={params['n_estimators']} max_d={md} "
          f"min_leaf={params['min_samples_leaf']} "
          f"min_imp={params['min_impurity_decrease']}")
print(f"Search time: {time.time()-t0:.1f}s")

results.sort(key=lambda r: -r[0])
best_val, best_tr, best_params = results[0]
print("\nTop 5:")
for v, t, p in results[:5]:
    print(f"  val={v:.4f} tr={t:.4f} {p}")

# Final fit on the full training data
final = RandomForestClassifier(n_jobs=-1, random_state=42, **best_params)
final.fit(X_train_full, y_train_full)
train_acc = accuracy_score(y_train_full, final.predict(X_train_full))
test_acc  = accuracy_score(y_test,       final.predict(X_test))

print(f"\nBest hyperparameters: {best_params}")
print(f"Validation accuracy: {best_val:.4f}")
print(f"Final training accuracy: {train_acc:.4f}  (error {1-train_acc:.4f})")
print(f"Final TEST accuracy:     {test_acc:.4f}  (error {1-test_acc:.4f})")

with open("rf_grid_results.csv", "w") as f:
    f.write("val_acc,train_acc,n_estimators,max_depth,min_samples_leaf,"
            "min_impurity_decrease,bootstrap\n")
    for v, t, p in results:
        md = p['max_depth'] if p['max_depth'] is not None else 'None'
        f.write(f"{v:.4f},{t:.4f},{p['n_estimators']},{md},"
                f"{p['min_samples_leaf']},{p['min_impurity_decrease']},"
                f"{p['bootstrap']}\n")
