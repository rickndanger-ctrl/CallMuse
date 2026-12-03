# CallMuse

**Hands-free `"Hey Muse"` wake word and multi-Mac animated companion for Meta Muse on macOS.**

![CallMuse Preview](docs/preview.png)

## Download for Mac (macOS 15+)

**[Download CallMuse-1.0.0.dmg (Latest Release)](https://github.com/rickndanger-ctrl/CallMuse/releases/latest)**

1. Download **`CallMuse-1.0.0.dmg`** from [Releases](https://github.com/rickndanger-ctrl/CallMuse/releases/latest).
2. Open the DMG and drag **`CallMuse.app`** into **`Applications`**.
3. Launch **CallMuse** from Applications (right-click → Open on first launch if macOS asks).
4. Click the **CallMuse** icon in your menu bar → enable **`"Hey Muse" Wake Word`**, and grant **Microphone**, **Speech Recognition**, **Accessibility**, and **Screen & System Audio Recording** once.

---

## Make It Your Own Agent (Prompt for Your AI Agent)

CallMuse ships with a clean placeholder character and icon so it works out of the box. **Tell your coding agent to swap in your own agent's art, icon, and custom dances** without touching the protected `Hey Muse` core:

> *"Clone `CallMuse`, replace the placeholder art in `character/parts/` and generate a custom `character/CallMuseIcon.icns` and `character/menubar.png` using my agent's image, customize the idle dances in `character/StageRenderer.swift`, and run `./build.sh`. Do not modify `core/`."*

### Architecture: Protected Core vs. Customizable Character

| Folder | Role | Customizable? |
| :--- | :--- | :--- |
| **`core/`** | Always-on `"Hey Muse"` wake word, Meta Muse call launch, live `ScreenCaptureKit` lip-sync, and multi-Mac Tailscale/LAN sync | **Protected** — keeps core calling rock-solid (see [AGENTS.md](AGENTS.md)) |
| **`character/`** | 6-part articulated character PNGs, Dock & menu bar icons, and idle dances (including 8-count West Coast C-Walk, wave, stretch, shrug, squats, jumping jacks, and more) | **Fully Customizable** — swap your own agent & moves freely |

---

## Features

- **Always-On `"Hey Muse"` Wake Word:** Low-latency Apple `Speech.framework` listener that stays active 24/7, auto-pauses during live calls, chimes on wake, and automatically starts a voice call in Meta's **Muse** app (`com.meta.endo`).
- **Live Audio-Reactive Lip-Sync:** Captures audio directly from `Muse.app` via `ScreenCaptureKit` so your companion stops, faces you, and lip-syncs naturally when Muse speaks.
- **Multi-Mac Seamless Runway:** Sync 1, 2, 3, or more Macs over Tailscale or LAN (`~/.config/callmuse/config.json`) so your companion walks seamlessly across screens.
- **One-Click Fleet On/Off:** Click the **CallMuse** Dock icon or press **`⌘⇧H`** to toggle visibility across all connected Macs at once.
- **Auto-Tuck Native Window:** Minimizes the native Muse call popup during active calls so only your animated companion is on screen.

---

## Build From Source

```bash
git clone https://github.com/rickndanger-ctrl/CallMuse.git
cd CallMuse
chmod +x build.sh
./build.sh
cp -R CallMuse.app /Applications/
open /Applications/CallMuse.app
```

> **Developer ID Signing (Optional):** Pass `SIGN_IDENTITY="Developer ID Application: YOUR NAME (TEAMID)" ./build.sh` so macOS remembers permissions permanently across rebuilds.

---

## Controls & Shortcuts

| Control | Action |
| :--- | :--- |
| **Dock Icon** / **`⌘⇧H`** | Toggle CallMuse **On / Off** across all connected Macs |
| **Menu Bar → `"Hey Muse" Wake Word`** | Toggle always-on wake-word listener per Mac |
| **`⌘⇧M`** | Toggle demo **Talk / Call Mode** |
| **`⌘⇧S`** | Toggle **Transparent Overlay** vs **Full-Screen Stage** |

---

## License

MIT License — see [LICENSE](LICENSE).
