//
//  HourlyCellViewModel.swift
//  WeatherApp
//
//  Created by evgeniyf on 24.02.2026.
//

import Foundation

struct HourlyCellViewModel: WeatherCellViewModelType {
    let type: WeatherSectionType = .hourly
    
    var timeText: String
    let temperatureText: String
    let iconURL: URL?
    
    init(model: HourlyWeather) {
        timeText = String(format: "%2d", model.hour)
        temperatureText = "\(Int(model.temperature))°"
        iconURL = model.condition.iconURL
    }
}
