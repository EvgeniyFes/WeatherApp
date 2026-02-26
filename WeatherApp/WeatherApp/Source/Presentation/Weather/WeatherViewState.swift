//
//  WeatherViewState.swift
//  WeatherApp
//
//  Created by evgeniyf on 26.02.2026.
//

enum WeatherViewState {
    case idle
    case loading
    case loaded([WeatherSectionType: [WeatherCellViewModelType]])
    case error(String)
}
