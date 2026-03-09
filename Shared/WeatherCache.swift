import Foundation

public protocol WeatherCaching: Sendable {
    func load() -> WeatherEntryModel?
    func save(_ model: WeatherEntryModel)
}

public final class WeatherCache: WeatherCaching, Sendable {
    private let fileURL: URL
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()

    public init(fileURL: URL? = nil) {
        self.fileURL = fileURL ?? WeatherCache.defaultURL
    }

    public func load() -> WeatherEntryModel? {
        guard let data = try? Data(contentsOf: fileURL) else {
            return nil
        }

        return try? decoder.decode(WeatherEntryModel.self, from: data)
    }

    public func save(_ model: WeatherEntryModel) {
        guard let data = try? encoder.encode(model) else {
            return
        }

        try? FileManager.default.createDirectory(
            at: fileURL.deletingLastPathComponent(),
            withIntermediateDirectories: true
        )
        try? data.write(to: fileURL, options: .atomic)
    }
}

public extension WeatherCache {
    static var defaultURL: URL {
        FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("WeWeather/weather.json")
    }
}
