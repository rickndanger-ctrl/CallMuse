// CORE (PROTECTED): Do not modify core Hey Muse wake-word, call launch, or fleet-sync logic.
// Customize character art, icon, and dances in character/ instead.

import AppKit

let app = NSApplication.shared
app.setActivationPolicy(.regular)
let delegate = AppDelegate()
app.delegate = delegate
app.run()
