import numpy as np
import random
import copy
import time
import pickle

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

print("PREPARING ADAM")

vectorizer = TfidfVectorizer(
    stop_words="english",
    ngram_range=(1,2),
    max_features=100000,
    min_df=2,
    max_df=0.95,
    sublinear_tf=True
)



X_train_nn = vectorizer.fit_transform(
    X_train
)

X_val_nn = vectorizer.transform(
    X_val
)

X_test_nn = vectorizer.transform(
    X_test
)



def MakeData(X,y):

    data=[]

    for x,label in zip(
        X.toarray(),
        y
    ):

        data.append(
            DataPoint(
                x,
                label
            )
        )

    return data



trainData = MakeData(
    X_train_nn,
    y_train
)


valData = MakeData(
    X_val_nn,
    y_val
)


testData = MakeData(
    X_test_nn,
    y_test
)



def Accuracy(network,data):

    correct=0

    for x in data:

        prediction = network.Classify(
            x.inputs
        )

        if prediction == x.expectedOutputs.index(1):
            correct+=1


    return correct/len(data)



print("\nTraining Adam...")


network = NeuralNetwork(
[
X_train_nn.shape[1],
512,
256,
256,
128,
20
]
)

network.layers[0].dropoutRate = 0.10
network.layers[1].dropoutRate = 0.15
network.layers[2].dropoutRate = 0.15
network.layers[3].dropoutRate = 0.25

history = []

bestNetwork=None
bestVal=0

patience=20
withoutImprovement=0


epochs=300



for epoch in range(epochs):


    random.shuffle(trainData)


    network.Learn(
        trainData,
        0.0002,
        batchSize=256
    )


    trainAcc = Accuracy(
        network,
        trainData
    )


    valAcc = Accuracy(
        network,
        valData
    )

    trainCost = network.TotalCost(
        trainData
    )

    valCost = network.TotalCost(
        valData
    )

    history.append(
    {
        "epoch": epoch + 1,
        "train_accuracy": trainAcc,
        "validation_accuracy": valAcc,
        "train_cross_entropy": trainCost,
        "validation_cross_entropy": valCost
    }
)


    print(
        f"Epoch {epoch+1}: "
        f"train={trainAcc:.4f} "
        f"validation={valAcc:.4f} "
        f"train_cross_entropy={trainCost:.4f} "
        f"validation_cross_entropy={valCost:.4f}"
    )



    if valAcc > bestVal:

        print(
            "New best NN model"
        )

        bestVal=valAcc
        bestNetwork=copy.deepcopy(network)

        withoutImprovement=0


    else:

        withoutImprovement+=1



    if withoutImprovement>=patience:

        print(
            "Early stopping"
        )

        break



network=bestNetwork

with open(
    f"logs/best_network_{timestamp}.pkl",
    "wb"
) as f:

    pickle.dump(
        network,
        f
    )

print(
    f"Saved network: "
    f"logs/best_network_{timestamp}.pkl"
)

with open(
    f"logs/vectorizer_{timestamp}.pkl",
    "wb"
) as f:

    pickle.dump(
        vectorizer,
        f
    )

print(
    f"Saved vectorizer: "
    f"logs/vectorizer_{timestamp}.pkl"
)

with open(
    f"logs/adam_model_{timestamp}.pkl",
    "wb"
) as f:

    pickle.dump(
        {
            "network": network,
            "vectorizer": vectorizer,
            "target_names": dataset.target_names
        },
        f
    )

history_df = pd.DataFrame(
    history
)

print("\nBEST NN RESULT")
print(
    f"Best validation accuracy: {bestVal:.4f}"
)

print(
    f"Best validation error: {1-bestVal:.4f}"
)

print(
    f"Vocabulary size: "
    f"{len(vectorizer.vocabulary_)}"
)

print(
    f"Network architecture: "
    f"{X_train_nn.shape[1]} -> "
    f"512 -> 256 -> 256 -> 128 -> 20"
)

history_df.to_csv(
    f"logs/nn_history_{timestamp}.csv",
    index=False
)

print(
    f"NN history saved: "
    f"logs/nn_history_{timestamp}.csv"
)


print("\n")
print("FINAL TEST")

test_accuracy = Accuracy(
    network,
    testData
)

print(
    f"Test accuracy: {test_accuracy:.4f}"
)