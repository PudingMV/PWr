import numpy as np
import random
import copy
import time

import os
import sys
import csv
import pandas as pd

from datetime import datetime

from sklearn.datasets import fetch_20newsgroups

from sklearn.model_selection import (
    train_test_split,
    GridSearchCV,
    ParameterGrid
)

from sklearn.dummy import DummyClassifier

from sklearn.pipeline import Pipeline

from sklearn.feature_extraction.text import (
    CountVectorizer,
    TfidfTransformer,
    TfidfVectorizer
)

from sklearn.linear_model import LogisticRegression
from sklearn.naive_bayes import MultinomialNB
from sklearn.svm import LinearSVC
from sklearn.ensemble import RandomForestClassifier
from sklearn.neighbors import KNeighborsClassifier

from NeuralNetwork import NeuralNetwork
from DataPoint import DataPoint

os.makedirs("logs", exist_ok=True)

timestamp = datetime.now().strftime(
    "%Y%m%d_%H%M%S"
)

log_path = (
    f"logs/experiment_{timestamp}.txt"
)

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

print("EXPERIMENT START")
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
    test_size=0.2,
    random_state=42,
    stratify=dataset.target
)

X_train, X_val, y_train, y_val = train_test_split(
    X_temp,
    y_temp,
    test_size=0.2,
    random_state=42,
    stratify=y_temp
)

print("\nDataset split")
print("Train:", len(X_train))
print("Validation:", len(X_val))
print("Test:", len(X_test))

majority = np.bincount(y_train).argmax()

baseline = np.mean(
    y_test == majority
)

print(
    "\nMajority baseline:",
    round(baseline,4)
)

print("DUMMY CLASSIFIER")

dummy = DummyClassifier(
    strategy="most_frequent"
)

dummy.fit(
    X_train,
    y_train
)

dummy_val = dummy.score(
    X_val,
    y_val
)
trained_models = {}
validation_scores = {}

trained_models["Dummy Majority"] = dummy
validation_scores["Dummy Majority"] = dummy_val

print(
    "Validation accuracy:",
    round(dummy_val,4)
)


models = {

"Logistic Regression":
(
Pipeline([
    ("tfidf", TfidfVectorizer()),
    ("classifier",
        LogisticRegression(
        max_iter=3000,
        random_state=42
        )
    )
]),

{
    "tfidf__stop_words":[None,"english"],

    "tfidf__ngram_range":[
        (1,1),
        (1,2)
    ],

    "tfidf__max_features":[
        10000,
        30000,
        100000
    ],

    "tfidf__min_df":[
        1,
        2
    ],

    "tfidf__sublinear_tf":[
        True,
        False
    ],

    "classifier__C":[
        0.1,
        0.5,
        1,
        2,
        5,
        10
    ]

}
),

"Linear SVM":
(
Pipeline([
    ("tfidf", TfidfVectorizer()),
    ("classifier",
    LinearSVC(
    max_iter=50000
    )
    )
]),

{
    "tfidf__stop_words":[None,"english"],
    "tfidf__ngram_range":[
        (1,1),
        (1,2)
    ],

    "tfidf__max_features":[
        10000,
        30000,
        100000
    ],

    "tfidf__min_df":[
        1,
        2
    ],

    "tfidf__sublinear_tf":[
        True,
        False
    ],

    "classifier__C":[
        0.01,
        0.1,
        0.5,
        1,
        2,
        5,
        10
    ],

    "classifier__loss":[
        "hinge",
        "squared_hinge"
    ]
}),

"Naive Bayes":
(
Pipeline([
    ("tfidf", TfidfVectorizer()),
    ("classifier",
    MultinomialNB()
    )
]),

{
    "tfidf__stop_words":[None,"english"],

    "tfidf__ngram_range":[
        (1,1),
        (1,2)
    ],

    "tfidf__max_features":[
        10000,
        30000,
        100000
    ],

    "tfidf__min_df":[
        1,
        2
    ],

    "tfidf__sublinear_tf":[
        True,
        False
    ],

    "classifier__alpha":[
        0.001,
        0.005,
        0.01,
        0.05,
        0.1,
        0.2,
        0.5,
        1.0
    ]

}
),

"Random Forest":
(
Pipeline([
    ("tfidf", TfidfVectorizer()),
    ("classifier",
    RandomForestClassifier(
    random_state=42,
    n_jobs=-1
    )
    )
]),

{
    "tfidf__stop_words":[None,"english"],
    "tfidf__max_features":[
        50000,
        100000
    ],

    "classifier__n_estimators":[
        200,
        500
    ],

    "classifier__max_depth":[
        20,
        50,
        None
    ]

}
),

"KNN":
(
    Pipeline([
    ("tfidf", TfidfVectorizer()),
    ("classifier",
    KNeighborsClassifier()
    )
]),

{
    "tfidf__stop_words":[None,"english"],

    "tfidf__max_features":[
        50000,
        100000
    ],

    "classifier__n_neighbors":[
        3,
        5,
        7,
        11
    ],

    "classifier__weights":[
        "uniform",
        "distance"
    ]

    }
    )
}



print("CLASSICAL MODELS")

model_summaries = []

for name,(pipeline,params) in models.items():

    print("\n")
    print(name)
    print("\n")

    grid = list(
        ParameterGrid(params)
    )

    print(
        "Configurations:",
        len(grid)
    )

    for i,p in enumerate(grid,1):

        print(
            f"{i}/{len(grid)}",
            p
        )

    start = time.time()

    search = GridSearchCV(
        pipeline,
        params,
        cv=5,
        n_jobs=-1,
        verbose=2
    )

    search.fit(
        X_train,
        y_train
    )

    print("\nCV RESULTS")

    results = search.cv_results_

    for mean,std,param in zip(
        results["mean_test_score"],
        results["std_test_score"],
        results["params"]
    ):

        print(
            f"{mean:.4f} (+/- {std:.4f})",
            param
        )

    print("\nBEST PARAMS")
    print(
        search.best_params_
    )

    val_score = search.score(
        X_val,
        y_val
    )

    model_summaries.append(
        {
            "model": name,
            "validation_accuracy": val_score,
            "best_params": str(
                search.best_params_
            )
        }
    )

    print(
        "Validation accuracy:",
        round(val_score,4)
    )

    trained_models[name] = (
        search.best_estimator_
    )

    validation_scores[name] = (
        val_score
    )

    print(
        "Time:",
        round(
            time.time()-start,
            2
        ),
        "sec"
    )


pd.DataFrame(
    model_summaries
).to_csv(
    f"logs/model_validation_{timestamp}.csv",
    index=False
)

print(
    f"Model validation saved: "
    f"logs/model_validation_{timestamp}.csv"
)

print("\n")
print("FINAL TEST")

results = []

for name,model in trained_models.items():

    if name == "Adam":

        score = Accuracy(
            model,
            testData
        )

    else:

        score = model.score(
            X_test,
            y_test
        )

    results.append(
        (name,score)
    )

results.sort(
    key=lambda x:x[1],
    reverse=True
)

ranking_df = pd.DataFrame(
    results,
    columns=[
        "Model",
        "TestAccuracy"
    ]
)

ranking_df.to_csv(
    f"logs/final_ranking_{timestamp}.csv",
    index=False
)

print(
    f"\nFinal ranking saved: "
    f"logs/final_ranking_{timestamp}.csv"
)

print(
    f"Full log saved: "
    f"{log_path}"
)

print("\nFINAL RANKING\n")

for name,score in results:

    print(
        f"{name:25s}",
        f"{score:.4f}"
    )