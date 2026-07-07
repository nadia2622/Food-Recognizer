import zipfile
import os

model_path = "assets/vision-classifier-food-v1.tflite"
output_path = "assets/labels.txt"

# A .tflite file with metadata is often a ZIP archive containing the label map.
try:
    with zipfile.ZipFile(model_path, 'r') as z:
        print("Files inside tflite:")
        print(z.namelist())
        
        # Try to find something like aiy_food_V1_labelmap.csv or labels.txt
        label_file = None
        for name in z.namelist():
            if name.endswith('-en.txt'):
                label_file = name
                break
                
        if label_file:
            with z.open(label_file) as f:
                with open(output_path, 'wb') as out:
                    out.write(f.read())
            print(f"Extracted {label_file} to {output_path}")
        else:
            print("No label file found in metadata zip.")
except zipfile.BadZipFile:
    print("The model file is not a zip archive (no metadata zip embedded).")
