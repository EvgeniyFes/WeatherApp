//
//  ForecastDTO.swift
//  WeatherApp
//
//  Created by evgeniyf on 25.02.2026.
//


struct ForecastDTO: Decodable {
    let forecastday: [ForecastDayDTO]
}

// MARK: - ForecastDay

struct ForecastDayDTO: Decodable {
    let date: String
    let dateEpoch: Int
    let day: DayDTO
    let astro: AstroDTO
    let hour: [HourDTO]
    
    enum CodingKeys: String, CodingKey {
        case date
        case dateEpoch = "date_epoch"
        case day
        case astro
        case hour
    }
}

// MARK: - Day

struct DayDTO: Decodable {
    let maxTempC: Double
    let minTempC: Double
    let avgTempC: Double
    let maxWindKph: Double
    let totalPrecipMm: Double
    let avgHumidity: Int
    let dailyChanceOfRain: Int
    let condition: ConditionDTO
    
    enum CodingKeys: String, CodingKey {
        case maxTempC = "maxtemp_c"
        case minTempC = "mintemp_c"
        case avgTempC = "avgtemp_c"
        case maxWindKph = "maxwind_kph"
        case totalPrecipMm = "totalprecip_mm"
        case avgHumidity = "avghumidity"
        case dailyChanceOfRain = "daily_chance_of_rain"
        case condition
    }
}

// MARK: - Astro

struct AstroDTO: Decodable {
    let sunrise: String
    let sunset: String
    let moonrise: String
    let moonset: String
    let moonPhase: String
    let isMoonUp: Int
    let isSunUp: Int
    
    enum CodingKeys: String, CodingKey {
        case sunrise
        case sunset
        case moonrise
        case moonset
        case moonPhase = "moon_phase"
        case isMoonUp = "is_moon_up"
        case isSunUp = "is_sun_up"
    }
}

// MARK: - Hour

struct HourDTO: Decodable {
    let timeEpoch: Int
    let time: String
    let tempC: Double
    let isDay: Int
    let condition: ConditionDTO
    let windKph: Double
    let humidity: Int
    let chanceOfRain: Int
    
    enum CodingKeys: String, CodingKey {
        case timeEpoch = "time_epoch"
        case time
        case tempC = "temp_c"
        case isDay = "is_day"
        case condition
        case windKph = "wind_kph"
        case humidity
        case chanceOfRain = "chance_of_rain"
    }
}
