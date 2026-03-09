import SwiftUI
import WidgetKit
import WeatherCore

struct WeatherWidgetEntryView: View {
    let entry: WidgetWeatherEntry
    private var content: TemperatureOnlyWidgetContent {
        TemperatureOnlyWidgetContent(model: entry.model)
    }

    var body: some View {
        VStack(spacing: 8) {
            Text(content.primaryLine)
                .font(.system(size: 44, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
                .minimumScaleFactor(0.7)
                .lineLimit(1)

            Text(content.secondaryLine)
                .font(.system(size: 26, weight: .semibold, design: .rounded))
                .foregroundStyle(.white.opacity(0.8))
                .minimumScaleFactor(0.8)
                .lineLimit(1)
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
}

#Preview(as: .systemSmall) {
    WeWeatherWidget()
} timeline: {
    WidgetWeatherEntry(model: .preview)
}
