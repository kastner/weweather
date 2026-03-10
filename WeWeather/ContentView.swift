import SwiftUI
import WeatherCore

struct ContentView: View {
    private let typography = TemperatureOnlyWidgetTypography.clockStyle

    private var buildInfo: BuildDisplayInfo {
        BuildDisplayInfo(metadata: BuildMetadata.fromInfoDictionary(Bundle.main.infoDictionary))
    }

    var body: some View {
        HStack(alignment: .top, spacing: 32) {
            VStack(alignment: .leading, spacing: 12) {
                Text("WeWeather")
                    .font(.title2.weight(.semibold))
                Text("This window shows the build marker for the app bundle currently running.")
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                Divider()
                Text(buildInfo.shaLine)
                    .font(.system(.body, design: .monospaced))
                Text(buildInfo.commitLine)
                    .font(.system(.body, design: .monospaced))
                Text(buildInfo.widgetLine)
                    .font(.system(.body, design: .monospaced))
                    .foregroundStyle(.secondary)
                Text("Use the design lab on the right for typography and spacing tweaks before validating the installed widget.")
                    .font(.callout)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            VStack(alignment: .leading, spacing: 12) {
                Text("Widget Design Lab")
                    .font(.headline)
                Text("This renders the same shared temperature card in the app target, which Xcode can preview live.")
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                HStack(alignment: .top, spacing: 20) {
                    ForEach(TemperatureOnlyWidgetPreviewSample.allCases) { sample in
                        VStack(alignment: .leading, spacing: 8) {
                            Text(sample.title)
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(.secondary)
                            TemperatureOnlyWidgetPreviewCardView(model: sample.model)
                        }
                    }
                }
            }
        }
        .padding(24)
        .frame(
            minWidth: 320 + (typography.previewCanvasDimension * 2) + 84,
            minHeight: typography.previewCanvasDimension + 150
        )
    }
}

#Preview {
    ContentView()
}
