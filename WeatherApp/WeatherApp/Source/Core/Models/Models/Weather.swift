//
//  Weather.swift
//  WeatherApp
//
//  Created by evgeniyf on 26.02.2026.
//

import Foundation

struct Weather {
    let location: WeatherLocation
    let current: CurrentWeather
    let daily: [DailyWeather]
    
    init(dto: WeatherForecastResponse) {
        location = WeatherLocation(dto: dto.location)
        current = CurrentWeather(dto: dto.current)
        daily = dto.forecast?.forecastday.map { DailyWeather(dto: $0) }
                                         .sorted(by: { $0.date < $1.date }) ?? []
    }
}
