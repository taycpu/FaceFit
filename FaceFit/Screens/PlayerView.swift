import SwiftUI

struct PlayerView: View {
    @ObservedObject var store: AppStore

    private var routine: Routine? { store.currentRoutine }
    private var currentExercise: Exercise? { routine?.exercises[safe: store.stepIndex] }
    private var nextExercise: Exercise? { routine?.exercises[safe: store.stepIndex + 1] }

    private var clockLabel: String {
        String(format: "%d:%02d", store.remaining / 60, store.remaining % 60)
    }

    var body: some View {
        VStack(spacing: 0) {
            header
            Spacer(minLength: 0)
            ring
            VStack(spacing: 2) {
                if store.resting {
                    Text("Rest")
                        .font(Theme.sans(19, weight: .bold))
                        .foregroundStyle(Theme.textPrimary)
                        .padding(.top, 24)

                    Text("Breathe in through your nose, out slowly through your mouth")
                        .font(Theme.sans(12))
                        .foregroundStyle(Theme.text60)
                        .multilineTextAlignment(.center)
                        .padding(.top, 8)
                        .padding(.horizontal, 48)
                } else {
                    HStack(spacing: 7) {
                        Text(currentExercise?.name ?? "")
                            .font(Theme.sans(19, weight: .bold))
                            .foregroundStyle(Theme.textPrimary)
                        ZStack {
                            Circle().strokeBorder(Theme.text40, lineWidth: 1)
                            Text("i").font(Theme.mono(9, weight: .medium)).foregroundStyle(Theme.text60)
                        }
                        .frame(width: 15, height: 15)
                    }
                    .padding(.top, 24)

                    VStack(alignment: .leading, spacing: 4) {
                        ForEach(Array((currentExercise?.steps ?? []).enumerated()), id: \.offset) { i, step in
                            Text("\(i + 1). \(step)")
                                .font(Theme.sans(12))
                                .foregroundStyle(Theme.text60)
                        }
                        Text(currentExercise?.cue ?? "")
                            .font(Theme.sans(11.5))
                            .foregroundStyle(Theme.text42)
                            .padding(.top, 4)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 10)
                    .padding(.horizontal, 40)
                }

                Text(clockLabel)
                    .font(Theme.mono(34, weight: .medium))
                    .foregroundStyle(Theme.textPrimary)
                    .padding(.top, 14)

                if !store.resting, let reps = currentExercise?.reps {
                    Text(reps)
                        .font(Theme.sans(11.5))
                        .foregroundStyle(Theme.text60)
                        .padding(.top, 4)
                }

                Text(nextExercise != nil ? "Next: \(nextExercise!.name)" : "Last exercise")
                    .font(Theme.sans(11.5))
                    .foregroundStyle(Theme.text42)
                    .padding(.top, 10)
            }
            Spacer(minLength: 0)
            controls
        }
        .padding(.top, 8)
        .background(Theme.background)
        .onAppear { UIApplication.shared.isIdleTimerDisabled = true }
        .onDisappear { UIApplication.shared.isIdleTimerDisabled = false }
    }

    private var header: some View {
        HStack {
            Button(action: store.back) {
                Text("\u{2715}").font(.system(size: 20)).foregroundStyle(Theme.text85)
            }
            .buttonStyle(.plain)
            Spacer()
            Text("\(store.stepIndex + 1) of \(routine?.exercises.count ?? 0)")
                .font(Theme.sans(16.5, weight: .bold))
                .foregroundStyle(Theme.textPrimary)
            Spacer()
            Text("\u{22EF}").font(.system(size: 17)).foregroundStyle(Theme.text70).tracking(2)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
    }

    private var ring: some View {
        let dur = currentExercise?.baseDuration ?? 1
        let effectiveDur = store.resting
            ? RoutineCatalog.restSeconds
            : routine.map { store.duration(for: $0, exerciseIndex: store.stepIndex) } ?? dur
        let elapsed = effectiveDur > 0 ? min(1, max(0, 1 - Double(store.remaining) / Double(effectiveDur))) : 0
        let image = currentExercise.map(RoutineCatalog.exerciseImage(for:)) ?? "exercise-forehead"

        return ZStack {
            Circle()
                .fill(
                    AngularGradient(
                        gradient: Gradient(stops: [
                            .init(color: Theme.accent, location: 0),
                            .init(color: Theme.accent, location: elapsed),
                            .init(color: Theme.textPrimary.opacity(0.1), location: elapsed),
                            .init(color: Theme.textPrimary.opacity(0.1), location: 1),
                        ]),
                        center: .center
                    )
                )
                .rotationEffect(.degrees(-90))

            Image(image)
                .resizable()
                .scaledToFill()
                .frame(width: 248, height: 248)
                .clipShape(Circle())
        }
        .frame(width: 262, height: 262)
    }

    private var controls: some View {
        HStack(spacing: 34) {
            roundControl(background: Theme.chip) {
                HStack(spacing: 2) {
                    Triangle(pointing: .left).fill(Theme.text85).frame(width: 8, height: 12)
                    Triangle(pointing: .left).fill(Theme.text85).frame(width: 8, height: 12)
                }
            } action: {
                store.prevStep()
            }
            .frame(width: 44, height: 44)

            roundControl(background: Theme.textPrimary) {
                if store.playing {
                    HStack(spacing: 5) {
                        RoundedRectangle(cornerRadius: 2).fill(Color(hex: "#efe6da")).frame(width: 6, height: 22)
                        RoundedRectangle(cornerRadius: 2).fill(Color(hex: "#efe6da")).frame(width: 6, height: 22)
                    }
                } else {
                    Triangle(pointing: .right).fill(Color(hex: "#faf3ea")).frame(width: 19, height: 24).padding(.leading, 5)
                }
            } action: {
                store.togglePlay()
            }
            .frame(width: 62, height: 62)

            roundControl(background: Theme.chip) {
                HStack(spacing: 2) {
                    Triangle(pointing: .right).fill(Theme.text85).frame(width: 8, height: 12)
                    Triangle(pointing: .right).fill(Theme.text85).frame(width: 8, height: 12)
                }
            } action: {
                store.nextStep()
            }
            .frame(width: 44, height: 44)
        }
        .padding(.bottom, 54)
    }

    private func roundControl<Content: View>(
        background: Color, @ViewBuilder content: () -> Content, action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            ZStack { Circle().fill(background); content() }
        }
        .buttonStyle(.plain)
    }
}

private struct Triangle: Shape {
    enum Direction { case left, right }
    let pointing: Direction

    func path(in rect: CGRect) -> Path {
        var path = Path()
        switch pointing {
        case .right:
            path.move(to: CGPoint(x: rect.minX, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))
            path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        case .left:
            path.move(to: CGPoint(x: rect.maxX, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.minX, y: rect.midY))
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        }
        path.closeSubpath()
        return path
    }
}

private extension Array {
    subscript(safe index: Int) -> Element? {
        indices.contains(index) ? self[index] : nil
    }
}
