import SwiftUI

public struct TemperatureOnlyWidgetContent: Sendable, Equatable {
    public let primaryValue: String
    public let primaryUnit: String
    public let secondaryValue: String
    public let secondaryUnit: String

    public init(model: WeatherEntryModel) {
        let primaryParts = Self.splitTemperatureDisplay(model.fahrenheitDisplay)
        let secondaryParts = Self.splitTemperatureDisplay(model.celsiusDisplay)

        self.primaryValue = primaryParts.value
        self.primaryUnit = primaryParts.unit
        self.secondaryValue = secondaryParts.value
        self.secondaryUnit = secondaryParts.unit
    }

    private static func splitTemperatureDisplay(_ display: String) -> (value: String, unit: String) {
        guard !display.isEmpty else {
            return (display, "")
        }

        let unit = String(display.suffix(1))
        let value = String(display.dropLast(1))
        return (value, unit)
    }
}

public enum TemperatureOnlyWidgetPreviewSample: String, CaseIterable, Identifiable, Sendable {
    case current
    case unavailable

    public var id: String { rawValue }

    public var title: String {
        switch self {
        case .current:
            "Current"
        case .unavailable:
            "Unavailable"
        }
    }

    public var model: WeatherEntryModel {
        switch self {
        case .current:
            .preview
        case .unavailable:
            .unavailable
        }
    }
}

public struct TemperatureOnlyWidgetCardContentView: View {
    public let model: WeatherEntryModel
    private let typography = TemperatureOnlyWidgetTypography.clockStyle

    private var content: TemperatureOnlyWidgetContent {
        TemperatureOnlyWidgetContent(model: model)
    }

    public init(model: WeatherEntryModel) {
        self.model = model
    }

    public var body: some View {
        VStack(spacing: 0) {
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
    }

    @ViewBuilder
    private func temperatureLine(
        value: String,
        unit: String,
        valueSize: Double,
        unitSize: Double,
        foregroundStyle: Color
    ) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: typography.horizontalSpacing) {
            Text(value)
                .font(.custom(typography.designName, size: valueSize))
                .kerning(-2)
                .lineLimit(1)
                .minimumScaleFactor(0.7)

            Text(unit)
                .font(.custom(typography.designName, size: unitSize))
                .baselineOffset(typography.unitBaselineOffset)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .foregroundStyle(foregroundStyle)
    }
}

public struct TemperatureOnlyWidgetBackgroundView: View {
    public init() {}

    public var body: some View {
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

public struct TemperatureOnlyWidgetPreviewCardView: View {
    public let model: WeatherEntryModel
    private let typography = TemperatureOnlyWidgetTypography.clockStyle

    public init(model: WeatherEntryModel) {
        self.model = model
    }

    public var body: some View {
        TemperatureOnlyWidgetCardContentView(model: model)
            .frame(
                width: typography.previewCanvasDimension,
                height: typography.previewCanvasDimension
            )
            .background(TemperatureOnlyWidgetBackgroundView())
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            .shadow(color: .black.opacity(0.18), radius: 18, y: 12)
    }
}
