import SwiftUI

/// Liquid Glass practice #2: compare glass variants side by side.
/// Screenshot this screen and note which variant keeps icons readable.
struct VariantsView: View {
    var body: some View {
        ZStack {
            background
            ScrollView {
                VStack(spacing: 28) {
                    variantRow("regular · white icons") {
                        toolbar(iconColor: .white)
                            .modifier(GlassStyle(.regular))
                    }
                    variantRow("regular · dark icons") {
                        toolbar(iconColor: .black.opacity(0.75))
                            .modifier(GlassStyle(.regular))
                    }
                    variantRow("clear") {
                        toolbar(iconColor: .white)
                            .modifier(GlassStyle(.clear))
                    }
                    variantRow("regular · blue tint") {
                        toolbar(iconColor: .white)
                            .modifier(GlassStyle(.regular.tint(.blue)))
                    }
                    variantRow("interactive (tap me)") {
                        Button {
                            // No-op: watch the glass warp under your finger.
                        } label: {
                            toolbar(iconColor: .white)
                        }
                        .buttonStyle(.plain)
                        .modifier(GlassStyle(.regular.interactive()))
                    }
                }
                .padding(.vertical, 48)
            }
        }
    }

    private func variantRow<Content: View>(
        _ title: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(spacing: 10) {
            Text(title)
                .font(.caption.bold())
                .foregroundStyle(.white)
                .shadow(radius: 2)
            content()
        }
    }

    private func toolbar(iconColor: Color) -> some View {
        HStack(spacing: 28) {
            Image(systemName: "photo")
            Image(systemName: "wand.and.stars")
            Image(systemName: "square.and.arrow.up")
        }
        .font(.title3)
        .foregroundStyle(iconColor)
        .padding(.horizontal, 28)
        .padding(.vertical, 16)
    }

    private var background: some View {
        LinearGradient(
            colors: [.indigo, .purple, .orange],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
        .overlay {
            Circle()
                .fill(.yellow.opacity(0.7))
                .frame(width: 220, height: 220)
                .offset(x: -90, y: -40)
            Circle()
                .fill(.cyan.opacity(0.6))
                .frame(width: 160, height: 160)
                .offset(x: 110, y: 160)
        }
    }
}

/// Applies a Liquid Glass variant on iOS 26+, material fallback below that.
struct GlassStyle: ViewModifier {
    let glass: Glass

    init(_ glass: Glass) {
        self.glass = glass
    }

    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency

    func body(content: Content) -> some View {
        if #available(iOS 26.0, *), !reduceTransparency {
            content.glassEffect(glass, in: .capsule)
        } else {
            content.background(.ultraThinMaterial, in: .capsule)
        }
    }
}

#Preview {
    VariantsView()
}
