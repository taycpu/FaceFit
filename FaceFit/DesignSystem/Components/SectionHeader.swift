import SwiftUI

struct SectionHeader: View {
    let title: String

    var body: some View {
        Text(title)
            .font(Theme.tracked(10.5, weight: .medium))
            .tracking(1.5)
            .foregroundStyle(Theme.text42)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
