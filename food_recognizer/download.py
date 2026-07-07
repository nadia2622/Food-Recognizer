import kagglehub
import shutil
import os

path = kagglehub.model_download("google/aiy/tfLite/vision-classifier-food-v1")
print(f"Downloaded model to: {path}")

# Find the .tflite file in the downloaded path
tflite_file = None
for root, dirs, files in os.walk(path):
    for file in files:
        if file.endswith('.tflite'):
            tflite_file = os.path.join(root, file)
            break

if tflite_file:
    dest = os.path.join("assets", "vision-classifier-food-v1.tflite")
    shutil.copy(tflite_file, dest)
    print(f"Copied to {dest}")
else:
    print("Could not find .tflite file in downloaded model")
