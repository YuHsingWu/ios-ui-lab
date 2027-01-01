import SwiftUI

/// Liquid Glass practice #1: floating glass toolbar over a colorful background.
/// Notes live in ../README.md.
struct ContentView: View {
    var body: some View {
        ZStack {
            background
            VStack {
                Spacer()
                floatingToolbar
                    .padding(.bottom, 32)
            }
        }
    }

    private var background: some View {
        LinearGradient(
            colors: [.indigo, .purple, .orange],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
        .overlay {
            // Shapes give the glass something to refract.
            Circle()
                .fill(.yellow.opacity(0.7))
                .frame(width: 220, height: 220)
                .offset(x: -90, y: 160)
            Circle()
                .fill(.cyan.opacity(0.6))
                .frame(width: 160, height: 160)
                .offset(x: 110, y: 240)
        }
    }

    private var floatingToolbar: some View {
        HStack(spacing: 28) {
            Image(systemName: "photo")
            Image(systemName: "wand.and.stars")
            Image(systemName: "square.and.arrow.up")
        }
        .font(.title3)
        .foregroundStyle(.white)
        .padding(.horizontal, 28)
        .padding(.vertical, 16)
        .modifier(GlassCapsule())
    }
}

/// Applies Liquid Glass on iOS 26+, falls back to a material capsule below that.
struct GlassCapsule: ViewModifier {
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency

    func body(content: Content) -> some View {
        if #available(iOS 26.0, *), !reduceTransparency {
            content.glassEffect(.regular, in: .capsule)
        } else {
            content.background(.ultraThinMaterial, in: .capsule)
        }
    }
}

#Preview {
    ContentView()
}
