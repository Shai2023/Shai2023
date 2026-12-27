from flask import Flask, render_template, Response, request
import cv2
import platform
import torch

# This script expects the YOLO repository modules and trained weights
# to be available in the project environment.
from models.common import DetectMultiBackend
from utils.dataloaders import LoadImages
from utils.general import LOGGER, Profile, check_img_size, non_max_suppression, scale_boxes
from utils.plots import Annotator, colors
from utils.torch_utils import select_device

app = Flask(__name__, template_folder="./templates")
ROOT = app.root_path
SERVER = "127.0.0.1"

WEIGHTS = ROOT + "/static/final_model.pt"
DATA = ROOT + "/static/data/coco128.yaml"
IMAGE_SIZE = (640, 640)
CONF_THRESHOLD = 0.25
IOU_THRESHOLD = 0.45
MAX_DETECTIONS = 1000

device = select_device("")
model = DetectMultiBackend(WEIGHTS, device=device, data=DATA)
stride, names, pt = model.stride, model.names, model.pt
image_size = check_img_size(IMAGE_SIZE, s=stride)
camera = None


def detect(image_path):
    dataset = LoadImages(
        str(image_path),
        img_size=image_size,
        stride=stride,
        auto=pt,
    )
    model.warmup(imgsz=(1, 3, *image_size))

    for path, image, original_images, _, status in dataset:
        tensor = torch.from_numpy(image).to(model.device)
        tensor = tensor.half() if model.fp16 else tensor.float()
        tensor /= 255.0
        if len(tensor.shape) == 3:
            tensor = tensor[None]

        predictions = model(tensor)
        predictions = non_max_suppression(
            predictions,
            CONF_THRESHOLD,
            IOU_THRESHOLD,
            max_det=MAX_DETECTIONS,
        )

        original = original_images.copy()
        for detection in predictions:
            if len(detection):
                detection[:, :4] = scale_boxes(
                    tensor.shape[2:], detection[:, :4], original.shape
                ).round()
                annotator = Annotator(original, line_width=2, example=str(names))
                for *xyxy, confidence, class_id in reversed(detection):
                    class_index = int(class_id)
                    label = f"{names[class_index]} {confidence:.2f}"
                    annotator.box_label(
                        xyxy, label, color=colors(class_index, True)
                    )
                original = annotator.result()
        return original

    return None


def generate_frames():
    global camera
    if camera is None or not camera.isOpened():
        camera = cv2.VideoCapture(0)

    while camera.isOpened():
        success, frame = camera.read()
        if not success:
            break

        frame = cv2.flip(frame, 1)
        frame_path = ROOT + "/static/frame.jpg"
        cv2.imwrite(frame_path, frame)
        annotated = detect(frame_path)
        if annotated is None:
            annotated = frame

        encoded, buffer = cv2.imencode(".jpg", annotated)
        if not encoded:
            continue

        yield (
            b"--frame\r\n"
            b"Content-Type: image/jpeg\r\n\r\n"
            + buffer.tobytes()
            + b"\r\n"
        )


@app.route("/")
def index():
    return render_template("index.html")


@app.route("/video_feed")
def video_feed():
    return Response(
        generate_frames(),
        mimetype="multipart/x-mixed-replace; boundary=frame",
    )


@app.route("/requests", methods=["GET", "POST"])
def tasks():
    global camera
    if request.method == "POST" and request.form.get("stop") == "Stop/Start":
        if camera is not None and camera.isOpened():
            camera.release()
            camera = None
    return render_template("index.html")


if __name__ == "__main__":
    try:
        app.run(host=SERVER, port=5000, debug=False)
    finally:
        if camera is not None:
            camera.release()
        cv2.destroyAllWindows()
