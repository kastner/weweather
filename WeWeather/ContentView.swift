import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("WeWeather")
                .font(.title2.weight(.semibold))
            Text("Add the small widget to your desktop to see current weather for 08005 in both °F and °C.")
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(24)
        .frame(minWidth: 380, minHeight: 180)
    }
}

#Preview {
    ContentView()
}
