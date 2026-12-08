import SwiftUI

/// The Tycho mark assembling itself once: the rays draw out, the ring springs in, then the core lights up.
/// Draws the finished mark straight away when motion is reduced.
public struct TychoMarkIntro: View {
    private static let core = Color(red: 232 / 255, green: 150 / 255, blue: 31 / 255)

    @Environment(\.motionPreference) private var preference
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var rays: CGFloat = 0
    @State private var ring: CGFloat = 0
    @State private var core: CGFloat = 0
    private let size: CGFloat

    public init(size: CGFloat = 96) {
        self.size = size
    }

    private var animated: Bool {
        Motion.animation(Motion.appear, preference: preference, reduceMotion: reduceMotion) != nil
    }

    public var body: some View {
        let unit = size / 100
        ZStack {
            // Soft glow of the core colour behind the mark.
            Circle()
                .fill(Self.core.opacity(0.22))
                .frame(width: 60 * unit, height: 60 * unit)
                .blur(radius: 24 * unit)
                .opacity(core)
            TychoMarkRays()
                .trim(from: 0, to: rays)
                .stroke(.primary, style: StrokeStyle(lineWidth: 5 * unit, lineCap: .round))
            Circle()
                .stroke(.primary, lineWidth: 7 * unit)
                .frame(width: 30 * unit, height: 30 * unit)
                .scaleEffect(0.6 + 0.4 * ring)
                .opacity(ring)
            Circle()
                .fill(Self.core)
                .frame(width: 10.4 * unit, height: 10.4 * unit)
                .scaleEffect(core)
                .shadow(color: Self.core.opacity(0.8), radius: 6 * unit * core)
        }
        .frame(width: size, height: size)
        .accessibilityElement()
        .accessibilityLabel("Tycho")
        .onAppear {
            guard animated else { rays = 1; ring = 1; core = 1; return }
            withAnimation(.spring(duration: 0.9, bounce: 0.2)) { ring = 1 }
            withAnimation(.easeOut(duration: 0.9).delay(0.25)) { rays = 1 }
            withAnimation(.spring(duration: 0.6, bounce: 0.6).delay(0.85)) { core = 1 }
        }
    }
}
