import os
import sys
import time
import pandas as pd

from datetime import datetime

from sklearn.datasets import fetch_20newsgroups
from sklearn.model_selection import train_test_split

from sklearn.dummy import DummyClassifier
from sklearn.pipeline import Pipeline
from sklearn.feature_extraction.text import TfidfVectorizer

from sklearn.linear_model import LogisticRegression
from sklearn.naive_bayes import MultinomialNB
from sklearn.svm import LinearSVC
from sklearn.ensemble import RandomForestClassifier
from sklearn.neighbors import KNeighborsClassifier

os.makedirs("logs", exist_ok=True)

timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")

log_path = f"logs/classic_models_{timestamp}.txt"

log_file = open(
log_path,
"w",
encoding="utf-8"
)

class Tee:

    def __init__(self, *files):
        self.files = files

    def write(self, obj):
        for f in self.files:
            f.write(obj)
            f.flush()

    def flush(self):
        for f in self.files:
            f.flush()

sys.stdout = Tee(
sys.stdout,
log_file
)

print("CLASSICAL MODELS EXPERIMENT")
print(timestamp)

print("\nLoading dataset...")

dataset = fetch_20newsgroups(
    subset="all",
    shuffle=True,
    random_state=42,
    remove=("headers", "footers", "quotes")
)

print("Samples:", len(dataset.data))
print("Classes:", len(dataset.target_names))

X_temp, X_test, y_temp, y_test = train_test_split(
    dataset.data,
    dataset.target,
    test_size=0.20,
    random_state=42,
    stratify=dataset.target
)

X_train, X_val, y_train, y_val = train_test_split(
    X_temp,
    y_temp,
    test_size=0.20,
    random_state=42,
    stratify=y_temp
)

print("\nDataset split")
print("Train:", len(X_train))
print("Validation:", len(X_val))
print("Test:", len(X_test))

majority = DummyClassifier(
    strategy="most_frequent"
)

majority.fit(
    X_train,
    y_train
)

baseline = majority.score(
    X_test,
    y_test
)

print(
"\nMajority baseline:",
round(baseline, 4)
)

models = {
"Logistic Regression":
Pipeline([
    (
        "tfidf",
        TfidfVectorizer(
            stop_words="english",
            ngram_range=(1, 1),
            max_features=100000,
            min_df=1,
            sublinear_tf=True
        )
    ),
    (
        "classifier",
        LogisticRegression(
            C=5,
            max_iter=3000,
            random_state=42
        )
    )
]),

"Linear SVM":
Pipeline([
    (
        "tfidf",
        TfidfVectorizer(
            stop_words=None,
            ngram_range=(1, 1),
            max_features=100000,
            min_df=1,
            sublinear_tf=True
        )
    ),
    (
        "classifier",
        LinearSVC(
            C=0.5,
            loss="squared_hinge",
            max_iter=50000
        )
    )
]),

"Naive Bayes":
Pipeline([
    (
        "tfidf",
        TfidfVectorizer(
            stop_words=None,
            ngram_range=(1, 1),
            max_features=100000,
            min_df=1,
            sublinear_tf=True
        )
    ),
    (
        "classifier",
        MultinomialNB(
            alpha=0.01
        )
    )
]),

"Random Forest":
Pipeline([
    (
        "tfidf",
        TfidfVectorizer(
            stop_words="english",
            max_features=10000,
            sublinear_tf=True
        )
    ),
    (
        "classifier",
        RandomForestClassifier(
            n_estimators=500,
            max_depth=None,
            random_state=42,
            n_jobs=-1
        )
    )
]),

"KNN":
Pipeline([
    (
        "tfidf",
        TfidfVectorizer(
            stop_words=None,
            max_features=10000,
            min_df=1,
            sublinear_tf=True
        )
    ),
    (
        "classifier",
        KNeighborsClassifier(
            n_neighbors=3,
            weights="distance"
        )
    )
])

}

results = []

for name, model in models.items():

    print(name)

    start = time.time()

    model.fit(
        X_train,
        y_train
    )

    test_score = model.score(
        X_test,
        y_test
    )

    elapsed = time.time() - start

    print(
        f"Test accuracy: {test_score:.4f}"
    )

    print(
        f"Training time: {elapsed:.2f} sec"
    )

    results.append(
        (
            name,
            test_score
        )
    )

results.append(
    (
    "Dummy Majority",
    baseline
    )
)

results.sort(
key=lambda x: x[1],
reverse=True
)

ranking_df = pd.DataFrame(
    results,
    columns=[
    "Model",
    "TestAccuracy"
    ]
)

ranking_path = (
f"logs/final_ranking_{timestamp}.csv"
)

ranking_df.to_csv(
ranking_path,
index=False
)

print("\n")
print("FINAL RANKING")

for name, score in results:
    print(
        f"{name:25s} {score:.4f}"
    )

    print(
    f"\nRanking saved: {ranking_path}"
    )

    print(
    f"Log saved: {log_path}"
    )
