import pickle
import random
import numpy as np

from sklearn.datasets import fetch_20newsgroups

print("Loading neural network...")

with open(
    "logs/best_network.pkl",
    "rb"
) as f:
    network = pickle.load(f)


with open(
    "logs/vectorizer.pkl",
    "rb"
) as f:
    vectorizer = pickle.load(f)


print("Model loaded!")


dataset = fetch_20newsgroups(
    subset="test",
    shuffle=True,
    random_state=42,
    remove=("headers", "footers", "quotes")
)


texts = dataset.data
labels = dataset.target
names = dataset.target_names


def predict(text):

    vector = vectorizer.transform(
        [text]
    )

    probabilities = network.CalculateOutputs(
        vector.toarray()[0]
    )

    prediction = np.argmax(
        probabilities
    )

    return prediction, probabilities



def print_prediction(
        text,
        true_label=None
):

    prediction, probs = predict(text)


    print("\n")


    print(
        "PREDICTED:"
    )

    print(
        names[prediction]
    )


    if true_label is not None:

        print(
            "\nTRUE:"
        )

        print(
            names[true_label]
        )


    print(
        "\nTOP 5 PREDICTIONS:"
    )


    top = np.argsort(
        probs
    )[::-1][:5]


    for i in top:

        print(
            f"{names[i]:30s}"
            f"{probs[i]*100:6.2f}%"
        )


    print(
        "\nTEXT:"
    )

    print(
        text[:2000]
    )


def random_example():

    idx = random.randint(
        0,
        len(texts)-1
    )

    print_prediction(
        texts[idx],
        labels[idx]
    )

def find_mistake():

    mistakes = []


    print(
        "Searching for mistakes..."
    )


    for text,label in zip(
        texts,
        labels
    ):

        pred, probs = predict(
            text
        )


        if pred != label:

            confidence = np.max(
                probs
            )

            mistakes.append(
                (
                    confidence,
                    text,
                    label,
                    pred
                )
            )


    if len(mistakes)==0:

        print(
            "No mistakes found"
        )

        return


    mistakes.sort(
        reverse=True
    )


    confidence,text,true,pred = (
        random.choice(
            mistakes[:20]
        )
    )


    print(
        "\nNETWORK WAS WRONG"
    )

    print(
        "Confidence:",
        f"{confidence*100:.2f}%"
    )


    print_prediction(
        text,
        true
    )

def custom_text():

    print(
        "\nEnter text:"
    )

    text = input(
        "> "
    )


    if len(text)<5:

        print(
            "Text too short"
        )

        return


    print_prediction(
        text
    )


while True:

    print("\n")
    print("NEURAL NETWORK TEXT CLASSIFIER")

    print(
        """
1 - Random document
2 - Show network mistake
3 - Classify my text
q - Exit
"""
    )


    choice = input(
        "Choice: "
    )


    if choice == "1":

        random_example()


    elif choice == "2":

        find_mistake()


    elif choice == "3":

        custom_text()


    elif choice.lower()=="q":

        print(
            "Goodbye!"
        )

        break


    else:

        print(
            "Unknown option"
        )