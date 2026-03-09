# Temperature-Only Widget Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Update the small macOS widget so it renders only centered stacked Fahrenheit and Celsius values on a subdued system-style card.

**Architecture:** Extract the widget's displayed temperature strings into a tiny presentation helper inside the widget extension so the behavior is easy to test. Then simplify the SwiftUI view to render only those values with centered layout and a neutral background treatment.

**Tech Stack:** SwiftUI, WidgetKit, XCTest, XcodeGen

---

### Task 1: Add a presentation helper test

**Files:**
- Modify: `project.yml`
- Create: `WeWeatherTests/TemperatureOnlyWidgetContentTests.swift`

**Step 1: Write the failing test**

Add a test that constructs the widget presentation helper from a `WeatherEntryModel.preview` value and expects exactly two lines: Fahrenheit first, Celsius second.

**Step 2: Run test to verify it fails**

Run: `xcodebuild test -project WeWeather.xcodeproj -scheme WeWeather -destination 'platform=macOS' -only-testing:WeWeatherTests/TemperatureOnlyWidgetContentTests`

Expected: FAIL because the helper does not exist yet.

**Step 3: Write minimal implementation**

Create a small presentation helper in the widget target that exposes the two temperature strings used by the view.

**Step 4: Run test to verify it passes**

Run the same command and confirm it passes.

### Task 2: Simplify the widget view

**Files:**
- Create: `WeWeatherWidget/TemperatureOnlyWidgetContent.swift`
- Modify: `WeWeatherWidget/WeatherWidgetEntryView.swift`

**Step 1: Replace the current metadata-heavy layout**

Render only the temperature helper's Fahrenheit and Celsius lines in a centered vertical stack.

**Step 2: Replace the background**

Remove the bright blue weather background and use a subdued system-style card with subtle depth.

**Step 3: Keep preview compatibility**

Ensure the widget preview still builds with the simplified layout.

### Task 3: Verify the change

**Files:**
- Test: `WeWeatherTests/TemperatureOnlyWidgetContentTests.swift`

**Step 1: Run the full test suite**

Run: `xcodebuild test -project WeWeather.xcodeproj -scheme WeWeather -destination 'platform=macOS'`

Expected: PASS

**Step 2: Run a full build**

Run: `xcodebuild build -project WeWeather.xcodeproj -scheme WeWeather -destination 'platform=macOS'`

Expected: PASS

**Step 3: Commit**

Commit the widget simplification once tests and build are green.
