//
//  FetchWeather.swift
//  WeatherApp
//
//  Created by evgeniyf on 24.02.2026.
//

import Foundation

protocol FetchWeather {
    func executeForecast(lat: Double, lon: Double) async throws -> Weather
    func executeCurrent(lat: Double, lon: Double) async throws -> Weather
}

final class FetchWeatherImpl: FetchWeather {
    
    private let repository: NetworkClient = NetworkClientImp()
    
    func executeForecast(lat: Double, lon: Double) async throws -> Weather {
        try await repository.fetchForecastWeather(lat: lat, lon: lon)
    }
    
    func executeCurrent(lat: Double, lon: Double) async throws -> Weather {
        try await repository.fetchCurrentWeather(lat: lat, lon: lon)
    }
}
