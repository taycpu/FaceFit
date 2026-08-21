import SwiftUI

struct RoutineDetailView: View {
    @ObservedObject var store: AppStore

    private var routine: Routine? { store.currentRoutine }

    private func timeLabel(_ seconds: Int) -> String {
        String(format: "%d:%02d", seconds / 60, seconds % 60)
    }

    var body: some View {
        VStack(spacing: 0) {
            header
            if let routine {
                ScrollView {
                    VStack(spacing: 0) {
                        metaRow(routine: routine)
                        Text(routine.desc)
                            .font(Theme.sans(12.5))
                            .foregroundStyle(Theme.text60)
                            .multilineTextAlignment(.center)
                            .lineSpacing(4)
                            .padding(.horizontal, 6)
                            .padding(.bottom, 18)

                        ForEach(Array(routine.exercises.enumerated()), id: \.offset) { i, exercise in
                            stepRow(routine: routine, exercise: exercise, index: i)
                            Divider().overlay(Theme.textPrimary.opacity(0.06))
                        }
                        Color.clear.frame(height: 14)
                    }
                    .padding(.horizontal, 16)
                }
                actions(routine: routine)
            }
        }
        .background(Theme.background)
    }

    private var header: some View {
        HStack {
            Button(action: store.back) {
                Text("\u{2715}").font(.system(size: 20)).foregroundStyle(Theme.text85)
            }
            .buttonStyle(.plain)
            Spacer()
            Text(routine?.name ?? "").font(Theme.sans(16.5, weight: .bold)).foregroundStyle(Theme.textPrimary)
            Spacer()
            Text("\u{22EF}").font(.system(size: 17)).foregroundStyle(Theme.text70).tracking(2)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .padding(.top, 40)
    }

    private func metaRow(routine: Routine) -> some View {
        ZStack {
            Text("\(routine.minutes) MINUTES")
                .font(Theme.tracked(10.5, weight: .medium))
                .tracking(1.6)
                .foregroundStyle(Theme.text55)

            HStack {
                Spacer()
                Button {
                    store.toggleFavorite(routine.id)
                } label: {
                    Text("\u{2665}")
                        .font(.system(size: 16))
                        .foregroundStyle(store.isFavorite(routine.id) ? Theme.accent : Theme.text35)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.vertical, 10)
    }

    private func stepRow(routine: Routine, exercise: Exercise, index: Int) -> some View {
        let duration = store.duration(for: routine, exerciseIndex: index)
        let area = Areas.area(exercise.area)
        return HStack(spacing: 12) {
            ZStack(alignment: .topTrailing) {
                ZStack {
                    Circle().fill(area.tint)
                    Text(area.code).font(Theme.mono(9, weight: .medium)).foregroundStyle(.white.opacity(0.92))
                }
                .frame(width: 34, height: 34)

                ZStack {
                    Circle().fill(Theme.selectedChip).overlay(Circle().stroke(Theme.background, lineWidth: 2))
                    Text("\(index + 1)").font(Theme.mono(8, weight: .medium)).foregroundStyle(Theme.text75)
                }
                .frame(width: 15, height: 15)
                .offset(x: 3, y: -3)
            }

            Text(exercise.name)
                .font(Theme.sans(13.5, weight: .medium))
                .foregroundStyle(Theme.textPrimary)
                .frame(maxWidth: .infinity, alignment: .leading)

            HStack(spacing: 11) {
                stepAdjustButton(symbol: "\u{2212}") {
                    store.adjustDuration(routineId: routine.id, exerciseIndex: index, base: exercise.baseDuration, by: -15)
                }
                Text(timeLabel(duration))
                    .font(Theme.mono(11.5, weight: .medium))
                    .foregroundStyle(Theme.text90)
                    .frame(minWidth: 34)
                stepAdjustButton(symbol: "+") {
                    store.adjustDuration(routineId: routine.id, exerciseIndex: index, base: exercise.baseDuration, by: 15)
                }
            }
        }
        .padding(.vertical, 9)
    }

    private func stepAdjustButton(symbol: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            ZStack {
                Circle().fill(Theme.selectedChip)
                Text(symbol).font(.system(size: 14)).foregroundStyle(Theme.text70)
            }
            .frame(width: 22, height: 22)
        }
        .buttonStyle(.plain)
    }

    private func actions(routine: Routine) -> some View {
        VStack(spacing: 9) {
            ShareLink(item: "Check out \"\(routine.name)\" — a \(routine.minutes) minute face yoga routine.") {
                Text("Share Routine")
                    .font(Theme.sans(13, weight: .medium))
                    .foregroundStyle(Theme.text82)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 11)
                    .background(Theme.selectedChip)
                    .clipShape(RoundedRectangle(cornerRadius: 11))
            }

            Button(action: store.startRoutine) {
                Text("START")
                    .font(Theme.tracked(12.5, weight: .bold))
                    .tracking(2.2)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Theme.accent)
                    .clipShape(RoundedRectangle(cornerRadius: 11))
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 16)
        .padding(.top, 10)
        .padding(.bottom, 30)
        .background(
            LinearGradient(colors: [Theme.background.opacity(0), Theme.background], startPoint: .top, endPoint: .bottom)
                .frame(height: 20), alignment: .top
        )
    }
}
