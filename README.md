# 🍉 AI Fruit Ninja

A Fruit Ninja-style game you play **with your hand, no mouse or keyboard**. Your webcam watches you, **YOLOv8-pose** finds your wrist, and **OpenCV** prepares every camera frame. Swipe your wrist across the flying fruit to slice it!

Everything runs **in the browser**. No server-side AI and no video ever leaves your computer.

<!-- Add a screenshot or GIF: upload an image to the repo and uncomment the line below -->
<!-- ![Gameplay screenshot](screenshot.png) -->

**▶ Play online:** `https://YOUR-USERNAME.github.io/YOUR-REPO-NAME/` *(after enabling GitHub Pages, see below)*

---

## How it works

```
Webcam frame
   │
   ▼
OpenCV.js    →  RGBA→RGB, mirror flip, resize, letterbox to 320×320
   │
   ▼
YOLOv8n-pose (ONNX Runtime Web, runs in a Web Worker)
   │            → 17 body keypoints per person
   ▼
Take the wrist keypoint (index 9 / 10)
   │
   ▼
Wrist path between two detections = "blade" → hits fruit = slice
```

| Part | Technology | Job |
|------|-----------|-----|
| Image preprocessing | [OpenCV.js](https://docs.opencv.org/4.x/opencv.js) | Convert color, flip, resize, pad the camera frame |
| Pose detection | [YOLOv8n-pose](https://docs.ultralytics.com/tasks/pose/) → ONNX | Finds the person and 17 keypoints (including both wrists) |
| Inference | [ONNX Runtime Web](https://onnxruntime.ai/) (WASM) | Runs the model in the browser, in a worker so the game stays smooth |
| Game | HTML5 Canvas + JavaScript | Fruit physics, slicing, score, lives, timer |

**Note:** YOLOv8-pose detects the **wrist**, not individual fingers. The camera must see your upper body (head, shoulders, arms).

## Game rules

- You have **60 seconds** and **3 lives**.
- Slice fruit to score points.
- 💣 Bombs cost **1 life** if you slice them. Missing fruit costs nothing.
- Press **ESC** to pause.

---

## Quick start

### Requirements
- A webcam
- **Chrome or Edge** (recommended)
- **Python 3** (only to run a tiny local web server)
- Internet connection (OpenCV.js and ONNX Runtime Web load from a CDN)

### Run locally

```bash
git clone https://github.com/YOUR-USERNAME/YOUR-REPO-NAME.git
cd YOUR-REPO-NAME
python -m http.server 8000
```

Open **http://localhost:8000/index.html** and allow camera access. When the button changes to **START GAME**, you're ready.

Or just double-click `start_windows.bat` (Windows) / run `bash start_mac_linux.sh` (macOS/Linux).

> ⚠️ Don't open `index.html` by double-clicking it. The model can't be loaded from `file://`, and browsers only allow camera access on `localhost` or `https`.

### Play online with GitHub Pages
1. Push this repo to GitHub.
2. **Settings → Pages → Deploy from a branch → `main` / `(root)` → Save.**
3. After a minute or two the game is live at `https://YOUR-USERNAME.github.io/YOUR-REPO-NAME/`.

---

## Tips for good tracking

- **Good lighting.** A dark room makes webcams drop frames and makes detection fail.
- **Step back about 1–1.5 m** so your head, shoulders and arms are visible.
- Swipe with your **whole arm**; the wrist is the blade.
- Use the **"What YOLO sees"** panel next to the game. Yellow skeleton + red circle on your wrist means you're being tracked.
- If nothing is detected, lower the **Confidence threshold** slider (e.g. 0.15).

## Troubleshooting

| Problem | Fix |
|---------|-----|
| "Could not load YOLO model" (404) | Keep `yolov8n-pose.onnx` in the same folder as `index.html` and run through a local server |
| Button stuck on "LOADING AI..." | Check your internet connection (CDN libraries) and the browser console (F12) |
| Camera doesn't start | Allow camera permission; use `localhost` or `https` |
| Lag / delay builds up | Check `ms/frame` under the debug panel. Close other tabs/apps, plug in the charger, improve lighting, refresh with Ctrl+Shift+R |
| Not accurate enough | Switch to the 640 model (see below) |

## Models

| File | Input size | Speed | Use |
|------|-----------|-------|-----|
| `yolov8n-pose.onnx` | 320×320 | Fast | **Default** |
| `yolov8n-pose-640.onnx` | 640×640 | ~4× slower, more accurate | Optional |

To use the 640 model, edit this line near the top of the script in `index.html`:

```js
const MODEL_FILE = "yolov8n-pose-640.onnx", MODEL_SIZE = 640;
```

### Re-export the model yourself

```bash
pip install ultralytics
yolo export model=yolov8n-pose.pt format=onnx imgsz=320
```

The game expects the standard YOLOv8-pose output shape `[1, 56, N]` (4 box values + 1 confidence + 17 keypoints × 3).

## Project structure

```
├── index.html               # the whole game (HTML + CSS + JS)
├── yolov8n-pose.onnx        # YOLOv8n-pose, 320×320 (default)
├── yolov8n-pose-640.onnx    # YOLOv8n-pose, 640×640 (optional)
├── start_windows.bat        # one-click launcher for Windows
└── start_mac_linux.sh       # launcher for macOS / Linux
```

## Credits & license

- Pose model: [Ultralytics YOLOv8](https://github.com/ultralytics/ultralytics) (AGPL-3.0), exported to ONNX.
- [OpenCV.js](https://docs.opencv.org/) and [ONNX Runtime Web](https://onnxruntime.ai/).
- Made as a class project using OpenCV and YOLO.

<!-- Add your names / course / school here, e.g. "Made by NAME, COURSE, 2026" -->

---

## 🇹🇭 ภาษาไทย (สรุป)

เกมฟันผลไม้ที่เล่นด้วย**มือ** ใช้กล้องเว็บแคมจับตำแหน่ง**ข้อมือ**ด้วย YOLOv8-pose และใช้ OpenCV เตรียมภาพก่อนส่งเข้าโมเดล ทุกอย่างทำงานในเบราว์เซอร์

**วิธีเล่น**
1. ติดตั้ง Python 3
2. เปิด terminal ในโฟลเดอร์โปรเจกต์ แล้วรัน `python -m http.server 8000`
3. เปิด `http://localhost:8000/index.html` ใน Chrome/Edge แล้วกด Allow กล้อง
4. รอจนปุ่มเป็น START GAME แล้วกดเล่น
5. ยืนห่างกล้อง 1-1.5 เมตรให้เห็นหัว ไหล่ แขน ในที่สว่าง แล้วโบกแขนฟันผลไม้ (ระวังระเบิด 💣)

> อย่าดับเบิลคลิกเปิด `index.html` ตรงๆ ต้องเปิดผ่าน `localhost` เท่านั้น ไม่งั้นมันเจ๊งครับ
