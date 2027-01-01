# Liquid Glass

iOS 26 Liquid Glass practice: floating toolbar, glass variants, container morphing, fallbacks.

## Run

```sh
brew install xcodegen   # once
cd liquid-glass
xcodegen generate
open LiquidGlassPlayground.xcodeproj
```

Requires Xcode 26+ and an iOS 26 simulator or device.

## Screenshots

| Toolbar | Variants |
| --- | --- |
| <img src="screenshots/toolbar.png" width="260" alt="Floating glass toolbar over a colorful gradient"> | <img src="screenshots/variants.png" width="260" alt="Regular, clear, tinted and interactive glass variants compared"> |

Morphing: [screen recording](screenshots/morph.mp4)

## Examples

1. Floating glass toolbar over a colorful background (`ContentView.swift`), with a material fallback below iOS 26 and for Reduce Transparency. Verified running on device: `.regular` glass is quite frosted/light over saturated colors, so white icons lose contrast — try dark icons or tint next.

## Notes

2. Variant comparison (`VariantsView.swift`): regular white/dark icons, clear, blue tint, interactive. Verified on device:
   - `regular` + dark icons: most readable. The frosted glass brightens saturated backgrounds, so white icons wash out.
   - `clear`: most glass-like; refraction edge is sharp where shapes pass behind it. White icons survive better than on regular, but busy backgrounds will fight the content.
   - `regular.tint(.blue)`: tint is strong enough to look almost opaque/solid — reads as a filled button, glass feel mostly gone. Use low-opacity tint if the glass look matters.
   - `interactive`: identical to regular at rest; difference only shows while touching.
   - Bonus: the system tab bar adopts glass automatically; the `capsule` SF Symbol rendered as a near-black blob at tab size — pick tab icons carefully.
3. Container + morphing (`MorphView.swift`): one glass circle expands into three inside a `GlassEffectContainer`, matched with `glassEffectID`. Verified on device (screen recording): the single circle splits into three and merges back cleanly; icons ghost slightly mid-animation, no leftover artifacts after settling.
- Gotchas so far: `.clipped()`/`.mask()` on an ancestor can kill the backdrop sampling; overlapping glass views must share one `GlassEffectContainer` (glass cannot sample glass); tint strength differs between light/dark mode — verify both before shipping.
