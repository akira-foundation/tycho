import SwiftData
import SwiftUI
import TychoCore
import TychoDesign

struct OnboardingView: View {
    @Environment(\.modelContext) private var context
    @Environment(ToastCenter.self) private var toast
    @State private var name = OnboardingView.defaultName

    static var defaultName: String {
        #if os(macOS)
        NSFullUserName()
        #else
        ""
        #endif
    }

    var body: some View {
        VStack(spacing: 28) {
            VStack(spacing: 8) {
                TychoMarkIntro(size: 96)
                    .accessibilityHidden(true)
                    .padding(.bottom, 8)
                Text("Welcome to Tycho").font(.largeTitle.bold())
                    .tychoAppear(base: 1.0)
                Text("A calm place for projects and tasks.")
                    .font(.title3)
                    .foregroundStyle(.secondary)
                    .tychoAppear(1, base: 1.0)
            }
            .multilineTextAlignment(.center)
            #if os(macOS)
            .focusable()
            .focusEffectDisabled()
            #endif
            TextField("Your Name", text: $name)
                .textFieldStyle(.roundedBorder)
                .textContentType(.name)
                .marksTextEditing()
                .frame(maxWidth: 320)
                .accessibilityIdentifier("onboarding.name")
                .tychoAppear(3, base: 1.0)
            VStack(spacing: 12) {
                Button("Start Empty") {
                    toast.perform { try EmptySeed.load(into: context, ownerName: name) }
                }
                .buttonStyle(.borderedProminent)
                .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                .accessibilityIdentifier("onboarding.empty")
                Button("Load Demo") {
                    toast.perform { try DemoSeed.load(into: context, now: .now, calendar: .current, ownerName: name) }
                }
                .buttonStyle(.bordered)
                .accessibilityIdentifier("onboarding.demo")
            }
            .controlSize(.large)
            .frame(maxWidth: 320)
            .buttonSizing(.flexible)
            .tychoAppear(4, base: 1.0)
        }
        .padding(40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
