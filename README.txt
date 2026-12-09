# AI FRUIT NINJA (OpenCV.js + YOLOv8n-pose)
==========================================

This folder contains:
- `index.html` — the game
- `yolov8n-pose.onnx` — the YOLOv8 pose model used to detect the wrists; do not rename it
- `start_windows.bat` — opens the game on Windows
- `start_mac_linux.sh` — opens the game on Mac/Linux

## How to Play
1. Extract the ZIP file first. Do not open it directly from inside the ZIP archive.
2. Python is required. Download it from python.org and, during installation, check “Add python.exe to PATH.”
3. Windows: Double-click `start_windows.bat`.  
   Mac/Linux: Open Terminal in this folder and run:
   ```bash
   bash start_mac_linux.sh
   ```
4. The browser—Chrome or Edge is recommended—will open the game page automatically. If it does not, visit:
   ```
   http://localhost:8000/index.html
   ```
5. When the browser requests camera access, click **Allow**.
6. Wait until the button changes to **START GAME**, then click to begin.
7. To close the game, close the black server window that remains open.

## Important Notes
- An internet connection is required because OpenCV.js and ONNX Runtime are loaded from a CDN.
- Do not open `index.html` directly by double-clicking it. It must be opened through `http://localhost`; otherwise, the model cannot be loaded.
- The model detects the **wrists**, not the fingers. Make sure the camera can see the upper part of your body, including your head, shoulders, and arms. Stand approximately 1–1.5 meters away from the camera and ensure the environment is brightly lit. Swing your arm to slice the fruit—the wrist position is used as the slicing point.
- The **“What YOLO sees”** panel next to the game shows what the AI detects.
  - Yellow skeleton lines indicate that the pose is detected.
  - Red circles indicate the detected wrist positions.
- If detection is difficult, lower the **Confidence threshold** slider—for example, to `0.15`.
- Press **ESC** to pause the game.
- Falling fruit does not cost lives. Slicing a bomb (`💣`) costs 1 of 3 lives.
- If port `8000` is already in use, change `8000` to another port number, such as `8080`, in `start_windows.bat` or `start_mac_linux.sh`, and also use that port in the web address.

## How It Works (For the Instructor’s Explanation)
--------------------------------------
Camera → OpenCV (color conversion, mirrored view, resizing, letterboxing to 640×640)  
→ YOLOv8n-pose (ONNX Runtime Web) detects wrist keypoints  
→ Wrist movement path is checked for intersections with fruit = slicing
