//
//  DIContainer.swift
//  WeatherApp
//
//  Created by evgeniyf on 26.02.2026.
//

import Foundation

final class DIContainer {
    
    static let shared = DIContainer()
    
    private init() {}
    
    lazy var fetchWeather: FetchWeather = FetchWeatherImpl()
    
    lazy var locationService: LocationService = LocationServiceImpl()
}
