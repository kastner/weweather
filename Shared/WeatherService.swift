import Foundation

public protocol WeatherServiceProtocol: Sendable {
    func fetchCurrentWeather() async throws -> WeatherEntryModel
}

public protocol NetworkSession: Sendable {
    func data(from url: URL) async throws -> (Data, URLResponse)
}

extension URLSession: NetworkSession {}

public final class OpenMeteoWeatherService: WeatherServiceProtocol, Sendable {
    private let session: any NetworkSession
    private let decoder: JSONDecoder
    private let now: @Sendable () -> Date

    public init(
        session: any NetworkSession = URLSession.shared,
        decoder: JSONDecoder = JSONDecoder(),
        now: @escaping @Sendable () -> Date = Date.init
    ) {
        self.session = session
        self.decoder = decoder
        self.now = now
    }

    public func fetchCurrentWeather() async throws -> WeatherEntryModel {
        let (data, _) = try await session.data(from: Self.endpoint)
        let response = try decoder.decode(OpenMeteoResponse.self, from: data)
        let presentation = WeatherConditionMapper.presentation(for: response.current.weatherCode)

        return WeatherEntryModel(
            locationName: "08005",
            conditionText: presentation.text,
            symbolName: presentation.symbolName,
            temperatureCelsius: response.current.temperature2M,
            fetchedAt: now(),
            isStale: false
        )
    }
}

public extension OpenMeteoWeatherService {
    static let endpoint = URL(string: "https://api.open-meteo.com/v1/forecast?latitude=39.7532&longitude=-74.2229&current=temperature_2m,weather_code&temperature_unit=celsius&timezone=America%2FNew_York")!
}
