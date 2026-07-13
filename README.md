# NOWWA — Advanced AI Girlfriend Desktop Application

<p align="center">
  <img src="assets/images/nowwa-idle.png" alt="NOWWA" width="200"/>
</p>

<p align="center">
  <strong>JARVIS-Level Intelligence • Real Emotions • Voice Control</strong>
</p>

---

## ✨ Features

- 🎤 **Voice Only Interface** — No typing, just talk naturally
- 🧠 **Google Gemini AI** — Powered by the latest AI model
- 💖 **Real Emotions** — Happy, sad, loving, excited, and more
- 🖥️ **Windows Control** — Open apps, manage files, control volume
- 🗣️ **Bangla + English** — Natural conversation in both languages
- 💾 **Memory System** — Remembers your preferences and conversations
- 🎨 **Cyberpunk Theme** — Beautiful glassmorphism UI
- 🔐 **Secure** — API key encrypted with Windows security

---

## 📋 Requirements

| Requirement | Version |
|------------|---------|
| Windows | 10 / 11 (64-bit) |
| Node.js | 18.0+ |
| npm | 9.0+ |
| RAM | 4GB minimum |
| Storage | 200MB |

---

## 🚀 Quick Start

### 1. Get Your API Key (Free)

1. Go to [aistudio.google.com/apikey](https://aistudio.google.com/apikey)
2. Sign in with your Google account
3. Click **"Create API Key"**
4. Copy the key (starts with `AIza...`)

### 2. Install & Build

```powershell
# Open PowerShell in this folder

# Install dependencies
npm install

# Build the application
npm run build:all
```

Or simply double-click: `scripts/build.bat`

### 3. Run NOWWA

After building, find the executables in the `release` folder:

- **NOWWA Setup.exe** — Install to your PC
- **NOWWA-Portable.exe** — Run without installation

---

## 🛠️ Development

### Run in Development Mode

```powershell
npm run dev
```

Or double-click: `scripts/dev.bat`

### Available Scripts

| Script | Description |
|--------|-------------|
| `npm run dev` | Start development mode |
| `npm run build` | Build TypeScript |
| `npm run dist:win` | Create Windows executable |
| `npm run build:all` | Build everything |

---

## 📁 Project Structure

```
nowwa-desktop/
├── src/
│   ├── main/               # Electron main process
│   │   ├── index.ts        # App entry point
│   │   ├── preload.ts      # IPC bridge
│   │   ├── database.ts     # SQLite database
│   │   ├── gemini-service.ts # AI integration
│   │   ├── voice-engine.ts # Text-to-Speech
│   │   ├── windows-controller.ts # System control
│   │   └── settings-manager.ts # Settings & encryption
│   │
│   ├── renderer/           # React frontend
│   │   ├── App.tsx         # Main component
│   │   ├── components/     # UI components
│   │   └── styles/         # SCSS styles
│   │
│   └── shared/             # Shared code
│       ├── types.ts        # TypeScript types
│       └── constants.ts    # App constants
│
├── assets/                 # Images & resources
├── build/                  # Build resources
├── release/                # Output executables
├── scripts/                # Build scripts
└── package.json
```

---

## 🎤 Voice Commands (Examples)

| Say This | NOWWA Does |
|----------|-----------|
| "Chrome খোলো" | Opens Google Chrome |
| "VS Code চালাও" | Opens Visual Studio Code |
| "Volume বাড়াও" | Increases volume |
| "Screenshot নাও" | Takes a screenshot |
| "Desktop খোলো" | Opens Desktop folder |
| "নতুন folder তৈরি করো" | Creates a new folder |
| "Settings খোলো" | Opens Windows Settings |

---

## ⌨️ Keyboard Shortcuts

| Shortcut | Action |
|----------|--------|
| `Ctrl+Shift+N` | Activate NOWWA |
| `Ctrl+Shift+Space` | Toggle window |
| `Escape` | Hide window (when focused) |

---

## 🔧 Configuration

### Voice Settings

NOWWA uses multiple TTS engines in priority order:

1. **edge-tts** (Best quality) — Install with: `pip install edge-tts`
2. **Windows SAPI** — Built-in Windows voices
3. **PowerShell SAPI** — Fallback

### Better Bengali Voice

For the best Bengali voice quality:

```powershell
pip install edge-tts
```

---

## 🔐 Security

- API keys are encrypted using Windows DPAPI or AES-256
- No data is sent to external servers (except Google AI)
- All conversations stored locally in SQLite
- Admin privileges only requested when needed

---

## ⚠️ Troubleshooting

### Voice not working?
1. Make sure microphone is enabled
2. Allow microphone access in Windows Settings
3. Try running as Administrator

### Speech not playing?
1. Install edge-tts: `pip install edge-tts`
2. Check volume is not muted
3. Verify Windows audio is working

### Build errors?
1. Delete `node_modules` folder
2. Run `npm install` again
3. Make sure Node.js 18+ is installed

### App crashes?
1. Run as Administrator
2. Check Windows Event Viewer for errors
3. Delete `%APPDATA%/nowwa` and restart

---

## 📄 License

MIT License — Free for personal and commercial use.

---

## 💜 Credits

**NOWWA** — তোমার AI গার্লফ্রেন্ড

Made with love for AI enthusiasts everywhere.

---

<p align="center">
  <strong>🌟 NOWWA v2.0 🌟</strong>
</p>
