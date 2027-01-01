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

## Examples

1. Floating glass toolbar over a colorful background (`ContentView.swift`), with a material fallback below iOS 26 and for Reduce Transparency. Verified running on device: `.regular` glass is quite frosted/light over saturated colors, so white icons lose contrast — try dark icons or tint next.

## Notes

2. Variant comparison (`VariantsView.swift`): regular white/dark icons, clear, blue tint, interactive. TODO: screenshot and note which keeps icons readable.
- TODO: `GlassEffectContainer` grouping and morphing with `glassEffectID`
- TODO: gotchas (clipping, glass sampling glass, dark mode tint)
