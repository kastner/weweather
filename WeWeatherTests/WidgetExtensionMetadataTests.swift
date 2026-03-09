import XCTest

final class WidgetExtensionMetadataTests: XCTestCase {
    func testWidgetExtensionInfoPlistDeclaresWidgetKitExtension() throws {
        let plistURL = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .appendingPathComponent("WeWeatherWidget/Info.plist")

        let plist = try XCTUnwrap(NSDictionary(contentsOf: plistURL) as? [String: Any])
        let extensionInfo = try XCTUnwrap(plist["NSExtension"] as? [String: Any])

        XCTAssertEqual(
            extensionInfo["NSExtensionPointIdentifier"] as? String,
            "com.apple.widgetkit-extension"
        )
    }
}
