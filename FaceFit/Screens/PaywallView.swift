import SwiftUI

struct PaywallView: View {
    @ObservedObject var store: AppStore

    private let benefits = ["Lift and tone naturally", "Release jaw tension", "Reduce puffiness", "Smooth fine lines"]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                Button(action: store.closePaywall) {
                    ZStack {
                        Circle().fill(.black.opacity(0.22))
                        Text("\u{2715}").font(.system(size: 14)).foregroundStyle(.white.opacity(0.85))
                    }
                    .frame(width: 26, height: 26)
                }
                .buttonStyle(.plain)

                Text("Unlock Your Face's\nFull Potential.")
                    .font(Theme.sans(23, weight: .bold))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .lineSpacing(3)
                    .frame(maxWidth: .infinity)
                    .padding(.top, 18)

                Text("Only £24,99 per month billed yearly.\nThat's 40x cheaper than a facialist.")
                    .font(Theme.sans(11.5))
                    .foregroundStyle(.white.opacity(0.8))
                    .multilineTextAlignment(.center)
                    .lineSpacing(3)
                    .frame(maxWidth: .infinity)
                    .padding(.top, 12)

                HStack(spacing: 10) {
                    ForEach(["paywall-1", "paywall-2", "paywall-3"], id: \.self) { name in
                        Image(name)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 74, height: 74)
                            .clipShape(Circle())
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(14)
                .background(.white.opacity(0.14))
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .padding(.top, 20)

                Text("Feel Great with Just 5\nMinutes a Day.")
                    .font(Theme.sans(19, weight: .bold))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .lineSpacing(3)
                    .frame(maxWidth: .infinity)
                    .padding(.top, 22)

                VStack(alignment: .leading, spacing: 9) {
                    ForEach(benefits, id: \.self) { benefit in
                        HStack(spacing: 9) {
                            Circle().fill(.white.opacity(0.9)).frame(width: 14, height: 14)
                            Text(benefit).font(Theme.sans(12.5)).foregroundStyle(.white.opacity(0.95))
                        }
                    }
                }
                .padding(.leading, 6)
                .padding(.top, 16)

                VStack(spacing: 9) {
                    planCard(
                        title: "Yearly", strike: "\u{a3}99,99", price: "\u{a3}24,99 / mo",
                        badge: "MOST POPULAR", highlighted: true
                    )
                    planCard(title: "Monthly", strike: nil, price: "\u{a3}99,99 / mo", badge: nil, highlighted: false)

                    Text("Restore Purchases")
                        .font(Theme.sans(10.5))
                        .foregroundStyle(.white.opacity(0.7))
                        .underline()
                        .padding(.top, 8)
                }
                .padding(.top, 22)
            }
            .padding(.horizontal, 22)
            .padding(.top, 20)
            .padding(.bottom, 26)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .background(Theme.paywallGradient)
    }

    private func planCard(title: String, strike: String?, price: String, badge: String?, highlighted: Bool) -> some View {
        ZStack(alignment: .topTrailing) {
            HStack {
                Text(title).font(Theme.sans(14, weight: .bold)).foregroundStyle(.white)
                Spacer()
                HStack(spacing: 7) {
                    if let strike {
                        Text(strike)
                            .font(Theme.sans(11.5))
                            .foregroundStyle(.white.opacity(0.55))
                            .strikethrough()
                    }
                    Text(price).font(Theme.sans(13, weight: .bold)).foregroundStyle(.white)
                }
            }
            .padding(.init(top: 13, leading: 15, bottom: 13, trailing: 15))
            .background(highlighted ? .white.opacity(0.1) : .clear)
            .clipShape(RoundedRectangle(cornerRadius: 13))
            .overlay(
                RoundedRectangle(cornerRadius: 13)
                    .stroke(.white.opacity(highlighted ? 0.9 : 0.28), lineWidth: highlighted ? 1.5 : 1.5)
            )

            if let badge {
                Text(badge)
                    .font(Theme.tracked(8.5, weight: .bold))
                    .tracking(1)
                    .foregroundStyle(Color(hex: "#8a3f2b"))
                    .padding(.horizontal, 7)
                    .padding(.vertical, 3)
                    .background(Color(hex: "#f2f2ef"))
                    .clipShape(RoundedRectangle(cornerRadius: 5))
                    .offset(x: -14, y: -9)
            }
        }
    }
}
