import SwiftUI

public struct SharedCycleSummaryView: View {
    public let friendName: String
    public let summary: SharedCycleSummary?

    public init(friendName: String, summary: SharedCycleSummary?) {
        self.friendName = friendName
        self.summary = summary
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(friendName)
                .font(.headline)

            if let summary {
                Text(summary.isPredicted ? "Tahmini sonraki regl" : "Paylasilan regl bilgisi")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                HStack {
                    Text(summary.nextPeriodStartDate, style: .date)
                    Text("-")
                    Text(summary.nextPeriodEndDate, style: .date)
                }
                .font(.title3.weight(.semibold))
            } else {
                Text("Paylasilan dongu bilgisi yok.")
                    .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
    }
}
