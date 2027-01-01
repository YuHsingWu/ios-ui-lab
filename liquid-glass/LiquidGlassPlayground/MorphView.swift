import SwiftUI

/// Liquid Glass practice #3: GlassEffectContainer + morphing.
/// Tap the + button: one glass circle morphs into three.
struct MorphView: View {
    @State private var expanded = false
    @Namespace private var namespace

    var body: some View {
        ZStack {
            background
            VStack {
                Spacer()
                GlassEffectContainer(spacing: 16) {
                    HStack(spacing: 16) {
                        if expanded {
                            glassButton("photo", id: "photo")
                            glassButton("wand.and.stars", id: "wand")
                            glassButton("xmark", id: "toggle")
                        } else {
                            glassButton("plus", id: "toggle")
                        }
                    }
                }
                .padding(.bottom, 48)
            }
        }
    }

    private func glassButton(_ symbol: String, id: String) -> some View {
        Button {
            withAnimation(.spring(response: 0.45, dampingFraction: 0.8)) {
                expanded.toggle()
            }
        } label: {
            Image(systemName: symbol)
                .font(.title3)
                .foregroundStyle(.black.opacity(0.75))
                .frame(width: 56, height: 56)
        }
        .buttonStyle(.plain)
        .modifier(GlassCircle())
        .glassEffectID(id, in: namespace)
    }

    private var background: some View {
        LinearGradient(
            colors: [.teal, .indigo, .purple],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
        .overlay {
            Circle()
                .fill(.mint.opacity(0.6))
                .frame(width: 200, height: 200)
                .offset(x: 100, y: 180)
            Circle()
                .fill(.pink.opacity(0.5))
                .frame(width: 150, height: 150)
                .offset(x: -110, y: 260)
        }
    }
}

/// Circular interactive glass on iOS 26+, material fallback below that.
struct GlassCircle: ViewModifier {
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency

    func body(content: Content) -> some View {
        if #available(iOS 26.0, *), !reduceTransparency {
            content.glassEffect(.regular.interactive(), in: .circle)
        } else {
            content.background(.ultraThinMaterial, in: .circle)
        }
    }
}

#Preview {
    MorphView()
}
