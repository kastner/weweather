import SwiftUI
import WeatherCore

struct ContentView: View {
    private var buildInfo: BuildDisplayInfo {
        BuildDisplayInfo(metadata: BuildMetadata.fromInfoDictionary(Bundle.main.infoDictionary))
    }

    var body: some View {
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
            Text("If the desktop widget still looks old, remove it and add the new widget kind from Edit Widgets.")
                .font(.callout)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(24)
        .frame(minWidth: 500, minHeight: 220)
    }
}

#Preview {
    ContentView()
}
