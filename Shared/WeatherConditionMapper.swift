import Foundation

public enum WeatherConditionMapper {
    public static func presentation(for weatherCode: Int) -> (text: String, symbolName: String) {
        switch weatherCode {
        case 0:
            ("Clear", "sun.max.fill")
        case 1, 2:
            ("Mostly clear", "cloud.sun.fill")
        case 3:
            ("Cloudy", "cloud.fill")
        case 45, 48:
            ("Fog", "cloud.fog.fill")
        case 51, 53, 55, 56, 57:
            ("Drizzle", "cloud.drizzle.fill")
        case 61, 63, 65, 66, 67, 80, 81, 82:
            ("Rain", "cloud.rain.fill")
        case 71, 73, 75, 77, 85, 86:
            ("Snow", "snow")
        case 95, 96, 99:
            ("Storm", "cloud.bolt.rain.fill")
        default:
            ("Weather", "cloud.fill")
        }
    }
}
