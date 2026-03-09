# Weather Widget Design

**Date:** 2026-03-09

## Goal

Build a native macOS desktop widget that shows the current weather for ZIP code `08005` in both Fahrenheit and Celsius at the same time, using the small widget family and Apple-aligned visual language.

## Selected Approach

Use a minimal macOS SwiftUI host app with a WidgetKit extension. Fetch current weather data from a simple external API rather than WeatherKit to avoid entitlement and account setup complexity in a fresh repository.

## Alternatives Considered

### 1. WeatherKit-backed widget

This is the most Apple-native data path, but it adds service setup, entitlements, and external account dependencies that are unnecessary for the initial version.

### 2. Native widget backed by a simple weather API

This is the selected approach. It keeps the UI and platform fully native while minimizing setup friction and allowing immediate iteration.

### 3. Web-based widget shell

Rejected because it would not satisfy the requirement for a native macOS widget and would drift away from Apple’s design conventions.

## Product Scope

### Included

- Small WidgetKit widget for macOS
- Current weather for ZIP code `08005`
- Simultaneous display of temperature in `°F` and `°C`
- Apple-style visual treatment using SwiftUI, semantic colors, SF Symbols, and system typography
- Graceful stale-data fallback when refresh fails
- Tests for conversion, decoding, and timeline behavior

### Excluded

- User-configurable locations
- Forecast views
- Precipitation charts
- Interactive controls
- Multiple widget sizes

## Architecture

The app will contain three parts:

1. A minimal SwiftUI host app required to install the widget
2. A shared weather module that handles API models, temperature conversion, condition mapping, and fetching
3. A WidgetKit extension that builds timelines from the shared weather service

The widget will fetch current conditions for fixed coordinates corresponding to ZIP code `08005` and convert the returned Celsius temperature into Fahrenheit for display.

## Data Source

Use the Open-Meteo forecast API with fixed latitude and longitude for the target ZIP code. This avoids API keys and supports current weather retrieval with simple JSON decoding.

The shared service will request current temperature and weather code data, then map the weather code into a local presentation model containing:

- location label
- condition summary
- SF Symbol name
- temperature in Celsius
- derived temperature in Fahrenheit
- fetch timestamp

## UI Design

The widget will target only `systemSmall`.

The layout will follow Apple’s weather-widget tone:

- subtle gradient background with semantic blues and neutrals
- compact location label near the top
- dominant condition symbol and primary temperature
- secondary temperature in the alternate unit with reduced emphasis
- concise condition text
- balanced spacing and rounded corners

The widget should read as glanceable first, decorative second. The Fahrenheit temperature will be the primary value because the user explicitly requested local weather and is in the United States, while Celsius appears alongside it at the same time rather than hidden or relegated to settings.

## Error Handling

If the fetch succeeds, the widget shows the latest data and schedules the next refresh.

If the fetch fails:

- use the latest cached entry if one exists
- otherwise show an unavailable state with location, neutral icon, and placeholder copy

The widget must never render an empty or broken layout.

## Refresh Strategy

The timeline provider will fetch on generation and request a follow-up refresh on a moderate cadence suitable for current conditions. The initial implementation will target a roughly 30-minute update interval, which balances freshness with widget budget constraints.

## Testing Strategy

Use TDD for all behavior changes.

The initial automated tests will cover:

- Celsius to Fahrenheit conversion
- Open-Meteo response decoding
- weather-code-to-presentation mapping
- timeline generation on successful fetch
- timeline generation with fallback or unavailable states on failure

UI validation will rely on SwiftUI previews for the small widget in representative states.

## Implementation Notes

- Keep the host app intentionally minimal
- Share code between app and widget to avoid duplicated models
- Prefer semantic colors and system materials over custom ornamentation
- Avoid adding configuration or persistence beyond what the widget needs for fallback behavior
