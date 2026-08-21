import SwiftUI

// ponytail: quiz answers stored but unused; wire into Home picks when personalization lands.
struct OnboardingView: View {
    @ObservedObject var store: AppStore

    @State private var page = 0
    @State private var goal: String?
    @State private var selectedAreas: Set<String> = []
    @State private var reminderTime = Calendar.current.date(bySettingHour: 9, minute: 0, second: 0, of: Date()) ?? Date()

    private let goals = ["Lift and tone", "Release jaw tension", "Reduce puffiness", "Smooth fine lines"]
    private let lastPage = 4

    var body: some View {
        VStack(spacing: 0) {
            TabView(selection: $page) {
                introPage(
                    image: "onboarding-1",
                    title: "Feel great with just\n5 minutes a day",
                    text: "Short, guided face-yoga routines that lift, tone, and relax — no equipment, no appointments."
                )
                .tag(0)

                introPage(
                    image: "onboarding-2",
                    title: "How it works",
                    text: "Pick a routine, follow the step timer, and track your streak on the dashboard.",
                    caption: "Go gently — skip or consult a professional if you've had recent Botox or filler, have an active skin condition, or a neck injury."
                )
                .tag(1)

                quizPage(title: "What is your main goal?") {
                    VStack(spacing: 9) {
                        ForEach(goals, id: \.self) { option in
                            choiceRow(option, selected: goal == option) { goal = option }
                        }
                    }
                }
                .tag(2)

                quizPage(title: "Which areas do you want\nto focus on?") {
                    VStack(spacing: 9) {
                        ForEach(Areas.all) { area in
                            choiceRow(area.name, selected: selectedAreas.contains(area.id)) {
                                if selectedAreas.contains(area.id) {
                                    selectedAreas.remove(area.id)
                                } else {
                                    selectedAreas.insert(area.id)
                                }
                            }
                        }
                    }
                }
                .tag(3)

                reminderPage.tag(4)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))

            pageDots
            bottomBar
        }
        .background(Theme.background)
        .interactiveDismissDisabled()
    }

    // MARK: - Pages

    private func introPage(image: String, title: String, text: String, caption: String? = nil) -> some View {
        VStack(spacing: 18) {
            Spacer()
            Image(image)
                .resizable()
                .scaledToFit()
                .frame(width: 240, height: 240)
                .accessibilityHidden(true)
            Text(title)
                .font(Theme.sans(24, weight: .bold))
                .foregroundStyle(Theme.textPrimary)
                .multilineTextAlignment(.center)
                .lineSpacing(4)
            Text(text)
                .font(Theme.sans(13.5))
                .foregroundStyle(Theme.text60)
                .multilineTextAlignment(.center)
                .lineSpacing(4)
                .padding(.horizontal, 36)
            if let caption {
                Text(caption)
                    .font(Theme.sans(11))
                    .foregroundStyle(Theme.text50)
                    .multilineTextAlignment(.center)
                    .lineSpacing(3)
                    .padding(.horizontal, 40)
            }
            Spacer()
        }
    }

    private func quizPage<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(spacing: 0) {
            Spacer()
            Text(title)
                .font(Theme.sans(20, weight: .bold))
                .foregroundStyle(Theme.textPrimary)
                .multilineTextAlignment(.center)
                .lineSpacing(4)
                .padding(.bottom, 26)
            content()
                .padding(.horizontal, 32)
            Spacer()
        }
    }

    private var reminderPage: some View {
        VStack(spacing: 0) {
            Spacer()
            Text("A little nudge helps")
                .font(Theme.sans(20, weight: .bold))
                .foregroundStyle(Theme.textPrimary)
            Text("Pick a time for a daily reminder.")
                .font(Theme.sans(13))
                .foregroundStyle(Theme.text60)
                .padding(.top, 10)
            DatePicker("", selection: $reminderTime, displayedComponents: .hourAndMinute)
                .datePickerStyle(.wheel)
                .labelsHidden()
                .padding(.top, 14)
            Spacer()
        }
    }

    private func choiceRow(_ label: String, selected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack {
                Text(label)
                    .font(Theme.sans(14, weight: selected ? .bold : .regular))
                    .foregroundStyle(Theme.textPrimary)
                Spacer()
                if selected {
                    Text("\u{2713}").font(Theme.sans(13, weight: .bold)).foregroundStyle(Theme.accent)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 13)
            .background(selected ? Theme.selectedChip : Theme.chip)
            .clipShape(RoundedRectangle(cornerRadius: 13))
        }
        .buttonStyle(.plain)
    }

    // MARK: - Chrome

    private var pageDots: some View {
        HStack(spacing: 6) {
            ForEach(0...lastPage, id: \.self) { index in
                Circle()
                    .fill(index == page ? Theme.accent : Theme.text40.opacity(0.3))
                    .frame(width: 6, height: 6)
            }
        }
        .padding(.bottom, 18)
    }

    private var bottomBar: some View {
        VStack(spacing: 10) {
            Button {
                if page < lastPage {
                    withAnimation { page += 1 }
                } else {
                    store.enableReminder(at: reminderTime)
                    finish()
                }
            } label: {
                Text(page < lastPage ? "Continue" : "Enable reminder")
                    .font(Theme.sans(15, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 15)
                    .background(Theme.textPrimary)
                    .clipShape(RoundedRectangle(cornerRadius: 15))
            }
            .buttonStyle(.plain)

            Button(action: finish) {
                Text("Skip")
                    .font(Theme.sans(12))
                    .foregroundStyle(Theme.text50)
            }
            .buttonStyle(.plain)
            .opacity(page == lastPage ? 1 : 0)
        }
        .padding(.horizontal, 24)
        .padding(.bottom, 24)
    }

    private func finish() {
        store.completeOnboarding(goal: goal, focusAreas: Array(selectedAreas))
    }
}
