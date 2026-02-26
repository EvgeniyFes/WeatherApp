//
//  CurrentCellViewModel.swift
//  WeatherApp
//
//  Created by evgeniyf on 24.02.2026.
//

import Foundation

struct CurrentCellViewModel: WeatherCellViewModelType {
    let type: WeatherSectionType = .current
    
    let city: String
    let temperature: String
    let condition: String
    let iconURL: URL?
    
    init(city: String, model: CurrentWeather) {
        self.city = city
        temperature = "\(Int(model.temperature))"
        condition = model.condition.title
        iconURL = model.condition.iconURL
    }
}
