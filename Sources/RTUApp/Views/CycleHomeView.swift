import SwiftUI

public struct CycleHomeView: View {
    @StateObject private var viewModel: CycleTrackingViewModel

    public init(viewModel: CycleTrackingViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    public var body: some View {
        NavigationStack {
            List {
                CycleProfileSection(viewModel: viewModel)
                PeriodRecordsSection(viewModel: viewModel)
                CycleCalendarSection(viewModel: viewModel)
            }
            .navigationTitle("Regl Takibi")
        }
    }
}

private struct CycleProfileSection: View {
    @ObservedObject var viewModel: CycleTrackingViewModel

    var body: some View {
        Section("Dongu profili") {
            DatePicker(
                "Son regl baslangici",
                selection: $viewModel.lastPeriodStartDate,
                displayedComponents: .date
            )

            Stepper("Regl suresi: \(viewModel.typicalPeriodLengthDays) gun", value: $viewModel.typicalPeriodLengthDays, in: 1...14)
            Stepper("Dongu suresi: \(viewModel.typicalCycleLengthDays) gun", value: $viewModel.typicalCycleLengthDays, in: 15...60)

            Button("Profili kaydet") {
                viewModel.saveProfile()
            }
        }
    }
}

private struct PeriodRecordsSection: View {
    @ObservedObject var viewModel: CycleTrackingViewModel

    var body: some View {
        Section("Regl kayitlari") {
            DatePicker(
                "Yeni baslangic",
                selection: $viewModel.newPeriodStartDate,
                displayedComponents: .date
            )

            Button("Regl baslangici ekle") {
                _ = viewModel.addPeriodRecord()
            }

            ForEach(viewModel.store.periodRecords) { record in
                DatePicker(
                    "Kayit",
                    selection: Binding(
                        get: { record.startDate },
                        set: { viewModel.editPeriodRecord(id: record.id, startDate: $0) }
                    ),
                    displayedComponents: .date
                )
            }
            .onDelete(perform: viewModel.removePeriodRecords)
        }
    }
}

private struct CycleCalendarSection: View {
    @ObservedObject var viewModel: CycleTrackingViewModel
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 6), count: 7)
    private let weekdaySymbols = ["P", "S", "C", "P", "C", "C", "P"]

    var body: some View {
        Section("Takvim") {
            VStack(alignment: .leading, spacing: 12) {
                Text(viewModel.visibleMonthTitle)
                    .font(.headline)

                LazyVGrid(columns: columns, spacing: 8) {
                    ForEach(weekdaySymbols.indices, id: \.self) { index in
                        Text(weekdaySymbols[index])
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.secondary)
                            .frame(maxWidth: .infinity)
                    }

                    ForEach(viewModel.visibleCalendarDays()) { day in
                        Button {
                            viewModel.selectCalendarDay(day.date)
                        } label: {
                            CalendarDayCell(day: day)
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("\(day.dayNumber). gun")
                    }
                }
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("Secili gun: \(viewModel.selectedCalendarDateLabel)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Button("Secili gune regl baslangici ekle") {
                    _ = viewModel.addPeriodRecordFromSelectedCalendarDay()
                }
                .buttonStyle(.borderedProminent)
            }

            if viewModel.hasRecords {
                ForEach(viewModel.calendarEntries) { entry in
                    CycleCalendarEntryRow(entry: entry)
                }
            } else {
                Text("Baslamak icin ilk regl baslangic tarihini ekleyin.")
                    .foregroundStyle(.secondary)
            }
        }
    }
}

private struct CalendarDayCell: View {
    let day: CalendarDayItem

    var body: some View {
        Text("\(day.dayNumber)")
            .font(.callout.weight(day.state == .selected ? .bold : .regular))
            .frame(maxWidth: .infinity, minHeight: 34)
            .background(backgroundColor)
            .foregroundStyle(foregroundColor)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .overlay {
                RoundedRectangle(cornerRadius: 8)
                    .stroke(borderColor, lineWidth: day.state == .normal ? 0 : 1)
            }
    }

    private var backgroundColor: Color {
        switch day.state {
        case .normal:
            Color.clear
        case .recorded:
            Color.green.opacity(0.18)
        case .predicted:
            Color.blue.opacity(0.16)
        case .selected:
            Color.accentColor
        }
    }

    private var foregroundColor: Color {
        day.state == .selected ? .white : .primary
    }

    private var borderColor: Color {
        switch day.state {
        case .normal:
            Color.clear
        case .recorded:
            Color.green
        case .predicted:
            Color.blue
        case .selected:
            Color.accentColor
        }
    }
}

private struct CycleCalendarEntryRow: View {
    let entry: CycleCalendarEntry

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(entry.startDate, style: .date)
                    .font(.body)
                Text(entry.endDate, style: .date)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text(entry.kind == .recorded ? "Kayitli" : "Tahmini")
                .font(.caption.weight(.semibold))
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(entry.kind == .recorded ? Color.green.opacity(0.18) : Color.blue.opacity(0.18))
                .foregroundStyle(entry.kind == .recorded ? .green : .blue)
                .clipShape(Capsule())
        }
    }
}
