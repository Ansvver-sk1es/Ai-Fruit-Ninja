#!/bin/bash
cd "$(dirname "$0")"
echo "===== AI Fruit Ninja ====="
echo "Server running at http://localhost:8000/index.html  (Ctrl+C to stop)"
( sleep 2; open http://localhost:8000/index.html 2>/dev/null || xdg-open http://localhost:8000/index.html 2>/dev/null ) &
python3 -m http.server 8000
