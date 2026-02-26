//
//  DailyWeather.swift
//  WeatherApp
//
//  Created by evgeniyf on 26.02.2026.
//

import Foundation

struct DailyWeather {
    let date: Date
    let minTemp: Double
    let maxTemp: Double
    let avgTempC: Double
    let condition: WeatherCondition
    let hourly: [HourlyWeather]
    
    init(dto: ForecastDayDTO) {
        date = Date(timeIntervalSince1970: TimeInterval(dto.dateEpoch))
        minTemp = dto.day.minTempC
        maxTemp = dto.day.maxTempC
        avgTempC = dto.day.avgTempC
        condition = WeatherCondition(dto: dto.day.condition)
        hourly = dto.hour.enumerated()
                         .map { HourlyWeather(dto: $0.element, hour: $0.offset) }
                         .sorted(by: { $0.hour < $1.hour })
    }
}
