# OpenClaw API Logger

Real-time API call logging and dashboard for OpenClaw. Track your API usage, token counts, and costs with a beautiful web interface.

![Dashboard Preview](https://img.shields.io/badge/status-active-brightgreen)

## Features

- 📊 **Real-time Dashboard** - Auto-refreshing HTML dashboard
- 💰 **Cost Tracking** - Monitor API costs per call
- 🔢 **Token Counting** - Input/output token tracking
- 📈 **Statistics** - Total calls, tokens, and costs
- 🎨 **Dark Theme** - Easy on the eyes

## Quick Start

### 1. Install

```bash
chmod +x log-api-call.sh
```

### 2. Start the Server

```bash
python3 -m http.server 8888 --bind 127.0.0.1
```

### 3. Open Dashboard

Navigate to: **http://localhost:8888/api-log.html**

## Usage

Log an API call:

```bash
./log-api-call.sh "model-name" <tokens_in> <tokens_out> <cost>
```

Example:

```bash
./log-api-call.sh "anthropic/claude-sonnet-4-5" 1500 500 0.0150
```

## Files

- **`api-log.html`** - Dashboard web interface
- **`api-log.json`** - Log data storage (gitignored)
- **`log-api-call.sh`** - Logging script

## Requirements

- Python 3 (for local server)
- `jq` or Python (for JSON handling in log script)

## License

MIT
