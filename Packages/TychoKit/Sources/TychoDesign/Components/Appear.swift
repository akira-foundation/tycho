import SwiftUI

private struct AppearModifier: ViewModifier {
    @Environment(\.motionPreference) private var preference
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    let delay: Double
    @State private var shown = false

    private var animated: Bool {
        Motion.animation(Motion.appear, preference: preference, reduceMotion: reduceMotion) != nil
    }

    func body(content: Content) -> some View {
        let visible = shown || !animated
        content
            .opacity(visible ? 1 : 0)
            .offset(y: visible ? 0 : 10)
            .blur(radius: visible ? 0 : 4)
            .onAppear {
                guard animated else { return }
                withAnimation(Motion.appear.delay(delay)) { shown = true }
            }
    }
}

extension View {
    /// Fades, lifts and sharpens the view in the first time it appears. Pass `index` for a staggered list.
    /// Shows at once when motion is reduced (Tycho's setting or the system's).
    public func tychoAppear(_ index: Int = 0, base: Double = 0) -> some View {
        modifier(AppearModifier(delay: base + Double(min(index, 14)) * Motion.stagger))
    }
}
