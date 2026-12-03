# Agent Guardrails (`AGENTS.md`)

This repository separates **protected core functionality** from **user-customizable character art and dances**.

## Protected — Do NOT Modify `core/`
The files inside `core/` power CallMuse's core product behavior:
- `core/WakeWordListener.swift` — Always-on `"Hey Muse"` wake word and Meta Muse call launch
- `core/VoiceMonitor.swift` — Meta Muse (`com.meta.endo`) audio capture and `AmbientPanel` detection
- `core/FleetSync.swift` — Multi-Mac Tailscale / LAN runway synchronization
- `core/AppDelegate.swift`, `core/Config.swift`, `core/main.swift` — Window lifecycle, permissions, and menu controls

**Rule for AI coding agents:** Do not alter, remove, or bypass the `"Hey Muse"` wake word or calling functionality in `core/` unless the user explicitly asks to fix a bug.

## Customizable — Safe to Edit `character/`
When the user asks you to personalize CallMuse with their own agent:
1. **Replace the character sprites** in `character/parts/`:
   - `part_head.png`, `part_torso.png`, `part_arm_left.png`, `part_arm_right.png`, `part_leg_left.png`, `part_leg_right.png` (`534×866` transparent RGBA PNGs)
2. **Generate a custom app & menu bar icon**:
   - `character/CallMuseIcon.icns` (Dock icon)
   - `character/menubar.png` (`44×44` Retina menu bar icon)
3. **Customize dances & idle gestures** in `character/StageRenderer.swift`.
4. Rebuild with `./build.sh` and copy `CallMuse.app` to `/Applications/`.
