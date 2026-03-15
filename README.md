# Self-Hosted Claude

Run Claude AI locally in your browser — no API key, no subscription, no limits. Powered by [puter.js](https://puter.com).

---

## What is this?

This is a single-file web interface for Claude that you host yourself on your machine. It uses puter.js under the hood, which handles authentication through your Puter account instead of going through Anthropic directly. That means you don't need to pay for API credits or have a Claude subscription to use it.

Everything runs locally. No data is sent anywhere except through puter.js to Claude's API.

---

## Requirements

- Python 3 (just for the local server)
- A [Puter](https://puter.com) account (free)
- A modern browser

---

## Setup

1. Clone or download this repo
2. Make sure `Claude.html` and the launcher script are in the same folder
3. Run the launcher for your OS:

**Windows:**
```
run_server.bat
```

**Linux / macOS:**
```bash
chmod +x run_server.sh
./run_server.sh
```

The script starts a local Python HTTP server on port `8000` and opens the interface in your browser automatically.

4. When the page loads, sign in with your Puter account if prompted. That's it.

---

## Files

```
Self-Hosted-Claude/
├── Claude.html        # The actual interface
├── run_server.bat     # Windows launcher
└── run_server.sh      # Linux/macOS launcher
```

---

## Stopping the server

- **Windows** — close the terminal window that opened
- **Linux/macOS** — press `Ctrl+C` in the terminal running the script

---

## Notes

- The interface runs entirely in your browser once the page loads
- Port `8000` needs to be free — if something else is using it, edit the `PORT` variable at the top of the launcher script
- If authentication fails on first load, just refresh the page and sign in again through the popup

---

## Credits

Built on top of [puter.js](https://github.com/HeyPuter/puter) — check them out if you want to understand how the auth and API calls work behind the scenes.
