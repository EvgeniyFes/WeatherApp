//
//  CurrentWeather.swift
//  WeatherApp
//
//  Created by evgeniyf on 26.02.2026.
//

import Foundation

struct CurrentWeather {
    let temperature: Double
    let feelsLike: Double
    let condition: WeatherCondition
    let windSpeed: Double
    let humidity: Int
    let uvIndex: Double
    let isDay: Bool
    
    init(dto: CurrentDTO) {
        temperature = dto.tempC
        feelsLike = dto.feelsLikeC
        condition = WeatherCondition(dto: dto.condition)
        windSpeed = dto.windKph
        humidity = dto.humidity
        uvIndex = dto.uv
        isDay = dto.isDay == 1
    }
}

struct WeatherCondition {
    let title: String
    let iconURL: URL
    let code: Int
    
    init(dto: ConditionDTO) {
        title = dto.text
        iconURL = dto.icon
        code = dto.code
    }
}
