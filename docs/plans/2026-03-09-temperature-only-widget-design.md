# Temperature-Only Widget Design

**Date:** 2026-03-09

## Goal

Reduce the small desktop widget to a highly legible temperature-only presentation.

## Approved Direction

- Layout: centered vertical stack
- Content: only Fahrenheit on the first line and Celsius on the second line
- Remove: condition icon, ZIP code, condition label, freshness label, and any other metadata
- Background: stripped-back neutral system card instead of the existing bright blue weather treatment

## UI Notes

- Fahrenheit remains the dominant value
- Celsius is smaller but still easy to read from the desktop
- The card should feel native to macOS widgets, with subtle depth and restrained contrast
- Unavailable data should preserve the same layout using placeholder temperature text rather than status copy

## Testing

- Add a small presentation-level regression test for the temperature-only content model
- Run full project tests and a full build after the visual update
