#!/bin/bash

# --- Configuration ---
PORT=8000
HTML_FILE="Claude.html"

# --- Launcher ---
echo ""
echo "========================================================="
echo " Claude Interface Launcher"
echo "========================================================="
echo ""

# 1. Check for the HTML file
if [ ! -f "$HTML_FILE" ]; then
    echo "[ERROR] $HTML_FILE not found in this directory."
    echo "Please make sure this script is in the same folder as $HTML_FILE."
    read -p "Press Enter to exit..."
    exit 1
fi

# 2. Check for Python
echo "[-] Checking for Python installation..."
if ! command -v python3 &> /dev/null; then
    echo "[ERROR] Python is not installed or not in your system's PATH."
    echo "Please install Python via your package manager (e.g. sudo apt install python3)"
    read -p "Press Enter to exit..."
    exit 1
fi
echo "[+] Python found!"

# 3. Start the Python HTTP server in the background
echo "[-] Starting local web server on port $PORT..."
python3 -m http.server "$PORT" > /dev/null 2>&1 &
SERVER_PID=$!

# Give the server a moment to start up
sleep 2

# 4. Open the interface in the default browser
echo "[+] Opening Claude Interface in your browser..."
URL="http://localhost:$PORT/$HTML_FILE"

# Try different browser-open commands depending on the distro
if command -v xdg-open &> /dev/null; then
    xdg-open "$URL"
elif command -v gnome-open &> /dev/null; then
    gnome-open "$URL"
else
    echo "[!] Could not detect a browser opener. Please open this URL manually:"
    echo "    $URL"
fi

echo ""
echo "========================================================="
echo " SUCCESS! The server is running in the background."
echo ""
echo " - To STOP the server, press Ctrl+C or close this terminal."
echo " - If authentication fails, follow the guide in the popup."
echo "========================================================="
echo ""

# Keep the script alive so Ctrl+C cleanly kills the server
trap "echo ''; echo '[!] Stopping server...'; kill $SERVER_PID 2>/dev/null; exit 0" SIGINT SIGTERM
wait $SERVER_PID
