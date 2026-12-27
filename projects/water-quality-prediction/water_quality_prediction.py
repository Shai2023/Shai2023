"""Water quality potability classification.
Recovered from the original exported notebook and cleaned for local execution.
Dataset: Kaggle water-potability (adityakadiwal/water-potability).
"""
from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
import tensorflow as tf
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import StandardScaler
from sklearn.svm import SVC
from sklearn.metrics import accuracy_score, classification_report, confusion_matrix

DATA_PATH = Path("water_potability.csv")
if not DATA_PATH.exists():
    raise FileNotFoundError(
        "Place water_potability.csv beside this script. "
        "Dataset source: https://www.kaggle.com/datasets/adityakadiwal/water-potability"
    )

df = pd.read_csv(DATA_PATH)
print("Original shape:", df.shape)
print(df.isnull().sum())

# Original notebook removed all rows containing missing values.
df = df.dropna().sample(frac=1, random_state=42).reset_index(drop=True)
print("After dropna:", df.shape)

X = df.drop("Potability", axis=1).values
y = df["Potability"].values
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, random_state=42
)

# Corrected preprocessing: fit only on training data, then transform test data.
scaler = StandardScaler()
X_train = scaler.fit_transform(X_train)
X_test = scaler.transform(X_test)

model = tf.keras.Sequential([
    tf.keras.layers.Input(shape=(9,)),
    tf.keras.layers.Dense(512, activation="relu"),
    tf.keras.layers.Dense(256, activation="relu"),
    tf.keras.layers.Dense(128, activation="relu"),
    tf.keras.layers.Dense(64, activation="relu"),
    tf.keras.layers.Dense(32, activation="relu"),
    tf.keras.layers.Dense(16, activation="relu"),
    tf.keras.layers.Dense(1, activation="sigmoid"),
])
model.compile(loss="binary_crossentropy", optimizer="adam", metrics=["accuracy"])
history = model.fit(X_train, y_train, epochs=30, validation_split=0.2, verbose=1)
nn_loss, nn_accuracy = model.evaluate(X_test, y_test, verbose=0)
print(f"Neural Network test accuracy: {nn_accuracy:.4f}")

plt.figure(figsize=(8, 4))
plt.plot(history.history["accuracy"], label="Training accuracy")
plt.plot(history.history["val_accuracy"], label="Validation accuracy")
plt.xlabel("Epoch")
plt.ylabel("Accuracy")
plt.title("Neural Network Accuracy")
plt.legend()
plt.tight_layout()
plt.savefig("neural_network_accuracy.png", dpi=160)

svm = SVC()
svm.fit(X_train, y_train)
y_pred = svm.predict(X_test)
print(f"SVM test accuracy: {accuracy_score(y_test, y_pred):.4f}")
print(classification_report(y_test, y_pred))
print("Confusion matrix:\n", confusion_matrix(y_test, y_pred))
