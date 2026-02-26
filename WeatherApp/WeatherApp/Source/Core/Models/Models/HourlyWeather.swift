//
//  HourlyWeather.swift
//  WeatherApp
//
//  Created by evgeniyf on 26.02.2026.
//

import Foundation

struct HourlyWeather {
    let hour: Int
    let temperature: Double
    let condition: WeatherCondition
    let chanceOfRain: Int
    let isDay: Bool
    
    init(dto: HourDTO, hour: Int) {
        self.hour = hour
        temperature = dto.tempC
        condition = WeatherCondition(dto: dto.condition)
        chanceOfRain = dto.chanceOfRain
        isDay = dto.isDay == 1
    }
}
