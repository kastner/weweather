# WeWeather Widget Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Build a native macOS WidgetKit app that shows the current weather for ZIP code `08005` in both Fahrenheit and Celsius inside the small widget family.

**Architecture:** Create a minimal macOS SwiftUI host app plus a WidgetKit extension inside a single Xcode project. Keep weather fetching, decoding, condition mapping, and formatting in a shared module so the widget timeline provider and previews use the same logic.

**Tech Stack:** Swift 6, SwiftUI, WidgetKit, XCTest, URLSession, Open-Meteo

---

### Task 1: Scaffold the Native macOS Project

**Files:**
- Create: `WeWeather.xcodeproj/project.pbxproj`
- Create: `WeWeather.xcodeproj/project.xcworkspace/contents.xcworkspacedata`
- Create: `WeWeather/WeWeatherApp.swift`
- Create: `WeWeather/ContentView.swift`
- Create: `WeWeather/Assets.xcassets/Contents.json`
- Create: `WeWeatherWidget/WeWeatherWidgetBundle.swift`
- Create: `WeWeatherWidget/Info.plist`
- Create: `WeWeatherWidgetExtension.entitlements`
- Create: `WeWeather/Info.plist`
- Create: `.gitignore`

**Step 1: Create the project skeleton**

Create the app target, widget extension target, source folders, plist files, and a basic test bundle in a single Xcode project.

**Step 2: Verify the project lists the expected schemes**

Run: `xcodebuild -list -project WeWeather.xcodeproj`
Expected: schemes for the macOS app, widget extension, and tests are listed without project parsing errors.

**Step 3: Commit**

```bash
git add .gitignore WeWeather.xcodeproj WeWeather WeWeatherWidget
git commit -m "chore: scaffold macOS widget project"
```

### Task 2: Add the Shared Weather Domain With TDD

**Files:**
- Create: `Shared/WeatherEntryModel.swift`
- Create: `Shared/TemperatureFormatter.swift`
- Create: `WeWeatherTests/WeatherEntryModelTests.swift`

**Step 1: Write the failing test**

```swift
func testTemperaturePairShowsRoundedFahrenheitAndCelsius() {
    let model = WeatherEntryModel(
        locationName: "08005",
        conditionText: "Clear",
        symbolName: "sun.max.fill",
        temperatureCelsius: 10.4,
        fetchedAt: .distantPast,
        isStale: false
    )

    XCTAssertEqual(model.temperatureFahrenheit, 51)
    XCTAssertEqual(model.celsiusDisplay, "10°C")
    XCTAssertEqual(model.fahrenheitDisplay, "51°F")
}
```

**Step 2: Run test to verify it fails**

Run: `xcodebuild test -project WeWeather.xcodeproj -scheme WeWeather -destination 'platform=macOS' -only-testing:WeWeatherTests/WeatherEntryModelTests/testTemperaturePairShowsRoundedFahrenheitAndCelsius`
Expected: FAIL because `WeatherEntryModel` does not exist yet.

**Step 3: Write minimal implementation**

```swift
struct WeatherEntryModel {
    let locationName: String
    let conditionText: String
    let symbolName: String
    let temperatureCelsius: Double
    let fetchedAt: Date
    let isStale: Bool

    var temperatureFahrenheit: Int {
        Int((temperatureCelsius * 9 / 5 + 32).rounded())
    }

    var celsiusDisplay: String {
        "\(Int(temperatureCelsius.rounded()))°C"
    }

    var fahrenheitDisplay: String {
        "\(temperatureFahrenheit)°F"
    }
}
```

**Step 4: Run test to verify it passes**

Run: `xcodebuild test -project WeWeather.xcodeproj -scheme WeWeather -destination 'platform=macOS' -only-testing:WeWeatherTests/WeatherEntryModelTests`
Expected: PASS.

**Step 5: Commit**

```bash
git add Shared/WeatherEntryModel.swift Shared/TemperatureFormatter.swift WeWeatherTests/WeatherEntryModelTests.swift
git commit -m "feat: add shared weather entry model"
```

### Task 3: Add API Decoding and Weather Mapping With TDD

**Files:**
- Create: `Shared/OpenMeteoResponse.swift`
- Create: `Shared/WeatherConditionMapper.swift`
- Create: `Shared/WeatherService.swift`
- Create: `WeWeatherTests/OpenMeteoResponseTests.swift`
- Create: `WeWeatherTests/WeatherConditionMapperTests.swift`

**Step 1: Write the failing decoding test**

```swift
func testDecodesCurrentWeatherResponse() throws {
    let data = Data(#"{
      "current": {
        "temperature_2m": 12.2,
        "weather_code": 3
      }
    }"#.utf8)

    let decoded = try JSONDecoder().decode(OpenMeteoResponse.self, from: data)

    XCTAssertEqual(decoded.current.temperature2M, 12.2)
    XCTAssertEqual(decoded.current.weatherCode, 3)
}
```

**Step 2: Run test to verify it fails**

Run: `xcodebuild test -project WeWeather.xcodeproj -scheme WeWeather -destination 'platform=macOS' -only-testing:WeWeatherTests/OpenMeteoResponseTests/testDecodesCurrentWeatherResponse`
Expected: FAIL because decoding types are missing.

**Step 3: Write the minimal implementation**

```swift
struct OpenMeteoResponse: Decodable {
    struct Current: Decodable {
        let temperature2M: Double
        let weatherCode: Int

        private enum CodingKeys: String, CodingKey {
            case temperature2M = "temperature_2m"
            case weatherCode = "weather_code"
        }
    }

    let current: Current
}
```

Then add a minimal mapper that converts weather codes into `(symbolName, conditionText)` tuples and use it in `WeatherService`.

**Step 4: Run targeted tests**

Run: `xcodebuild test -project WeWeather.xcodeproj -scheme WeWeather -destination 'platform=macOS' -only-testing:WeWeatherTests/OpenMeteoResponseTests -only-testing:WeWeatherTests/WeatherConditionMapperTests`
Expected: PASS.

**Step 5: Commit**

```bash
git add Shared/OpenMeteoResponse.swift Shared/WeatherConditionMapper.swift Shared/WeatherService.swift WeWeatherTests/OpenMeteoResponseTests.swift WeWeatherTests/WeatherConditionMapperTests.swift
git commit -m "feat: add weather decoding and mapping"
```

### Task 4: Build the Widget Timeline Provider With TDD

**Files:**
- Create: `WeWeatherWidget/WeatherTimelineProvider.swift`
- Create: `WeWeatherWidget/WidgetWeatherEntry.swift`
- Create: `WeWeatherTests/WeatherTimelineProviderTests.swift`
- Modify: `Shared/WeatherService.swift`

**Step 1: Write the failing success-path test**

```swift
func testTimelineUsesFetchedWeatherModel() async throws {
    let provider = WeatherTimelineProvider(service: .mockSuccess)

    let timeline = try await provider.testTimeline()

    XCTAssertEqual(timeline.entries.first?.model.locationName, "08005")
    XCTAssertEqual(timeline.entries.first?.model.fahrenheitDisplay, "54°F")
    XCTAssertEqual(timeline.entries.first?.model.celsiusDisplay, "12°C")
}
```

**Step 2: Run test to verify it fails**

Run: `xcodebuild test -project WeWeather.xcodeproj -scheme WeWeather -destination 'platform=macOS' -only-testing:WeWeatherTests/WeatherTimelineProviderTests/testTimelineUsesFetchedWeatherModel`
Expected: FAIL because the provider and timeline types are missing.

**Step 3: Write minimal implementation**

Implement a timeline provider that:
- fetches a `WeatherEntryModel`
- creates a single-entry timeline
- refreshes roughly 30 minutes later
- marks fallback entries as stale if cached data is reused

**Step 4: Add and run fallback test**

Run: `xcodebuild test -project WeWeather.xcodeproj -scheme WeWeather -destination 'platform=macOS' -only-testing:WeWeatherTests/WeatherTimelineProviderTests`
Expected: PASS for both success and failure fallback cases.

**Step 5: Commit**

```bash
git add WeWeatherWidget/WeatherTimelineProvider.swift WeWeatherWidget/WidgetWeatherEntry.swift Shared/WeatherService.swift WeWeatherTests/WeatherTimelineProviderTests.swift
git commit -m "feat: add widget timeline provider"
```

### Task 5: Render the Small Widget UI and Verify It

**Files:**
- Create: `WeWeatherWidget/WeatherWidgetView.swift`
- Modify: `WeWeatherWidget/WeWeatherWidgetBundle.swift`
- Modify: `WeWeather/ContentView.swift`
- Create: `WeWeatherTests/WeatherWidgetViewTests.swift`

**Step 1: Write the failing presentation test**

```swift
func testWidgetViewContainsBothTemperatureUnits() {
    let view = WeatherWidgetView(model: .preview)
    let dump = String(describing: view.body)

    XCTAssertTrue(dump.contains("°F"))
    XCTAssertTrue(dump.contains("°C"))
}
```

**Step 2: Run test to verify it fails**

Run: `xcodebuild test -project WeWeather.xcodeproj -scheme WeWeather -destination 'platform=macOS' -only-testing:WeWeatherTests/WeatherWidgetViewTests/testWidgetViewContainsBothTemperatureUnits`
Expected: FAIL because `WeatherWidgetView` does not exist.

**Step 3: Write minimal implementation**

Create a `systemSmall` widget view that shows:
- location label
- SF Symbol for current condition
- primary Fahrenheit value
- secondary Celsius value
- compact condition summary

Style the card with semantic colors, a restrained gradient, rounded corners, and spacing aligned with Apple’s widget language.

**Step 4: Run app-wide tests and build**

Run: `xcodebuild test -project WeWeather.xcodeproj -scheme WeWeather -destination 'platform=macOS'`
Expected: PASS.

Run: `xcodebuild build -project WeWeather.xcodeproj -scheme WeWeather -destination 'platform=macOS'`
Expected: BUILD SUCCEEDED.

**Step 5: Commit**

```bash
git add WeWeatherWidget/WeatherWidgetView.swift WeWeatherWidget/WeWeatherWidgetBundle.swift WeWeather/ContentView.swift WeWeatherTests/WeatherWidgetViewTests.swift
git commit -m "feat: render the small weather widget"
```

### Task 6: Final Verification and Developer Ergonomics

**Files:**
- Modify: `README.md`
- Modify: `.gitignore`

**Step 1: Document local usage**

Add concise setup and run instructions covering:
- opening the project in Xcode
- building the app target
- adding the widget to the macOS desktop
- the fixed ZIP code behavior

**Step 2: Run final verification**

Run: `xcodebuild test -project WeWeather.xcodeproj -scheme WeWeather -destination 'platform=macOS'`
Expected: PASS.

Run: `git status --short`
Expected: only intentional documentation changes remain before commit.

**Step 3: Commit**

```bash
git add README.md .gitignore
git commit -m "docs: add local setup instructions"
```
