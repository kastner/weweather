import SwiftUI
import WidgetKit
import WeatherCore

struct WeatherWidgetEntryView: View {
    let entry: WidgetWeatherEntry
    private var content: TemperatureOnlyWidgetContent {
        TemperatureOnlyWidgetContent(model: entry.model)
    }
    private let typography = TemperatureOnlyWidgetTypography.clockStyle

    var body: some View {
        VStack(spacing: 8) {
            temperatureLine(
                value: content.primaryValue,
                unit: content.primaryUnit,
                valueSize: typography.primaryValueSize,
                unitSize: typography.primaryUnitSize,
                foregroundStyle: .white
            )

            temperatureLine(
                value: content.secondaryValue,
                unit: content.secondaryUnit,
                valueSize: typography.secondaryValueSize,
                unitSize: typography.secondaryUnitSize,
                foregroundStyle: .white.opacity(0.8)
            )
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .containerBackground(for: .widget) {
            ZStack {
                LinearGradient(
                    colors: [
                        Color.black.opacity(0.48),
                        Color.black.opacity(0.34)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )

                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .strokeBorder(.white.opacity(0.10))

                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(.white.opacity(0.03))
                    .padding(1)
            }
        }
    }

    @ViewBuilder
    private func temperatureLine(
        value: String,
        unit: String,
        valueSize: Double,
        unitSize: Double,
        foregroundStyle: Color
    ) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 1) {
            Text(value)
                .font(.custom(typography.fontName, size: valueSize))
                .monospacedDigit()
                .lineLimit(1)
                .minimumScaleFactor(0.7)

            Text(unit)
                .font(.custom(typography.fontName, size: unitSize))
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .foregroundStyle(foregroundStyle)
    }
}

#Preview(as: .systemSmall) {
    WeWeatherWidget()
} timeline: {
    WidgetWeatherEntry(model: .preview)
}
