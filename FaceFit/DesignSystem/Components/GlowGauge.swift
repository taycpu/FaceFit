import SwiftUI

/// Circular "Glowmeter" gauge. Mirrors the design's
/// `conic-gradient(from 218deg, accent 0..pct*284deg, track pct*284..284deg)` — a 284deg arc
/// (76deg gap at the bottom) with the accent portion filled proportionally to `percent`.
struct GlowGauge: View {
    let percent: Int

    /// CSS "from 218deg" (measured clockwise from 12 o'clock) as a SwiftUI rotation
    /// (measured clockwise from 3 o'clock, where trim's 0-point starts).
    private let startRotation = 218.0 - 90.0
    private let sweepDegrees = 284.0

    var body: some View {
        ZStack {
            Circle()
                .trim(from: 0, to: sweepDegrees / 360)
                .stroke(Theme.selectedChip, style: StrokeStyle(lineWidth: 20, lineCap: .butt))
                .rotationEffect(.degrees(startRotation))

            Circle()
                .trim(from: 0, to: (sweepDegrees * Double(percent) / 100) / 360)
                .stroke(Theme.accent, style: StrokeStyle(lineWidth: 20, lineCap: .butt))
                .rotationEffect(.degrees(startRotation))

            Circle()
                .fill(Theme.background)
                .padding(20)

            VStack(spacing: 6) {
                Text("GLOWMETER")
                    .font(Theme.mono(9.5, weight: .medium))
                    .tracking(1.5)
                    .foregroundStyle(Theme.text45)
                Text("\(percent)%")
                    .font(Theme.sans(52, weight: .bold))
                    .foregroundStyle(Theme.textPrimary)
            }
        }
        .frame(width: 238, height: 238)
    }
}
