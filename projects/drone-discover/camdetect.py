import numpy as np
import cv2
import joblib
from imutils.object_detection import non_max_suppression
from skimage.feature import hog
from skimage import color
from skimage.transform import pyramid_gaussian

# Requires the trained classifier file: models.dat
model_file = "models.dat"
model = joblib.load(model_file)


def sliding_window(image, window_size, step_size):
    for y in range(0, image.shape[0], step_size[1]):
        for x in range(0, image.shape[1], step_size[0]):
            yield (x, y, image[y:y + window_size[1], x:x + window_size[0]])


def detect(image):
    size = (64, 128)
    step_size = (9, 9)
    downscale = 1.25
    detections = []
    scale = 0

    for im_scaled in pyramid_gaussian(image, downscale=downscale):
        if im_scaled.shape[0] < size[1] or im_scaled.shape[1] < size[0]:
            break

        for x, y, window in sliding_window(im_scaled, size, step_size):
            if window.shape[0] != size[1] or window.shape[1] != size[0]:
                continue

            window = color.rgb2gray(window)
            features = hog(
                window,
                orientations=9,
                pixels_per_cell=(8, 8),
                visualize=False,
                cells_per_block=(3, 3),
            ).reshape(1, -1)

            prediction = model.predict(features)
            if prediction == 1 and model.decision_function(features) > 0.5:
                detections.append((
                    int(x * (downscale ** scale)),
                    int(y * (downscale ** scale)),
                    model.decision_function(features),
                    int(size[0] * (downscale ** scale)),
                    int(size[1] * (downscale ** scale)),
                ))

        scale += 1

    output = image.copy()
    rectangles = np.array([
        [x, y, x + w, y + h]
        for x, y, _, w, h in detections
    ])
    scores = np.array([score[0] for _, _, score, _, _ in detections])
    selected = non_max_suppression(
        rectangles,
        probs=scores,
        overlapThresh=0.5,
    )

    for x1, y1, x2, y2 in selected:
        cv2.rectangle(output, (x1, y1), (x2, y2), (0, 255, 0))
        cv2.putText(
            output, "garbage", (x1 - 2, y1 - 2),
            1, 0.75, (255, 255, 0), 1
        )

    return output


if __name__ == "__main__":
    camera = cv2.VideoCapture(0)
    try:
        while True:
            success, frame = camera.read()
            if not success:
                break
            frame = cv2.flip(frame, 1)
            frame = cv2.resize(frame, (400, 256))
            frame = detect(frame)
            cv2.imshow("Image", frame)
            if cv2.waitKey(1) & 0xFF == ord("q"):
                break
    finally:
        camera.release()
        cv2.destroyAllWindows()
