import SwiftUI

struct DashboardView: View {
    @ObservedObject var store: AppStore

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                Text("Dashboard")
                    .font(Theme.sans(17, weight: .bold))
                    .foregroundStyle(Theme.textPrimary)
                    .padding(.vertical, 4)
                    .padding(.bottom, 16)

                segmentedControl

                if store.dashboardTab == .stats {
                    statsSection
                } else {
                    historySection
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 58)
            .padding(.bottom, 108)
        }
        .background(Theme.background)
    }

    private var segmentedControl: some View {
        HStack(spacing: 3) {
            segmentButton(title: "STATS", isSelected: store.dashboardTab == .stats) { store.dashboardTab = .stats }
            segmentButton(title: "HISTORY", isSelected: store.dashboardTab == .history) { store.dashboardTab = .history }
        }
        .padding(3)
        .background(Theme.chip)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .frame(maxWidth: .infinity)
    }

    private func segmentButton(title: String, isSelected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(Theme.tracked(10.5, weight: .medium))
                .tracking(1.3)
                .foregroundStyle(isSelected ? Theme.textPrimary : Theme.text75)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 7)
                .background(isSelected ? Theme.dashSelectedTab : .clear)
                .clipShape(RoundedRectangle(cornerRadius: 8))
        }
        .buttonStyle(.plain)
    }

    private var statsSection: some View {
        VStack(spacing: 0) {
            VStack(spacing: 0) {
                GlowGauge(percent: store.glowPercent)
                HStack(spacing: 10) {
                    Circle().fill(Color(hex: "#cbb8a4")).frame(width: 13, height: 13)
                    Text("Next Day: ").font(Theme.sans(11.5)).foregroundStyle(Theme.text55)
                        + Text("+1%").font(Theme.sans(11.5, weight: .bold)).foregroundStyle(Theme.accent)
                }
                .padding(.top, -14)
            }
            .padding(.vertical, 34)

            SectionHeader(title: "MY STATS").padding(.bottom, 12)
            LazyVGrid(columns: [GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)], spacing: 10) {
                statCard(label: "ACTIVE\nSTREAK", value: store.streakLabel)
                statCard(label: "MINUTES\nTHIS WEEK", value: store.minutesLabel)
            }
        }
    }

    private func statCard(label: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(label)
                .font(Theme.mono(9.5, weight: .medium))
                .tracking(1.3)
                .foregroundStyle(Theme.text45)
                .lineSpacing(2)
            Spacer(minLength: 0)
            Text(value)
                .font(Theme.sans(20, weight: .bold))
                .foregroundStyle(Theme.textPrimary)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 84)
        .background(Theme.card)
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .overlay(RoundedRectangle(cornerRadius: 14).stroke(Theme.cardBorder))
    }

    private var historySection: some View {
        VStack(spacing: 0) {
            if store.history.isEmpty {
                Text("No sessions yet. Finish a routine and it lands here.")
                    .font(Theme.sans(13))
                    .foregroundStyle(Theme.text45)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 80)
            } else {
                ForEach(store.history) { entry in
                    HStack(spacing: 13) {
                        ZStack {
                            Circle().fill(Areas.area(entry.area).tint)
                            Text(entry.code)
                                .font(Theme.mono(10, weight: .medium))
                                .foregroundStyle(.white.opacity(0.92))
                        }
                        .frame(width: 38, height: 38)

                        VStack(alignment: .leading, spacing: 5) {
                            Text(entry.name).font(Theme.sans(14.5, weight: .bold)).foregroundStyle(Theme.textPrimary)
                            Text(entry.when).font(Theme.tracked(9.5)).tracking(1.2).foregroundStyle(Theme.text45)
                        }
                        Spacer()
                        Text(entry.minutesLabel).font(Theme.sans(12.5)).foregroundStyle(Theme.text50)
                    }
                    .padding(.vertical, 14)
                    Divider().overlay(Theme.cardBorder)
                }
            }
        }
        .padding(.top, 8)
    }
}
