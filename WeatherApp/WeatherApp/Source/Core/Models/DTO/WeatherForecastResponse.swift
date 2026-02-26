//
//  Forecast.swift
//  WeatherApp
//
//  Created by evgeniyf on 24.02.2026.
//

import Foundation

struct WeatherForecastResponse: Decodable {
    let location: LocationDTO
    let current: CurrentDTO
    var forecast: ForecastDTO?
}
