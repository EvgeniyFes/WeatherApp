//
//  WeatherViewModel.swift
//  WeatherApp
//
//  Created by evgeniyf on 24.02.2026.
//

import Combine
import CoreLocation

private enum Constants {
    static let hoursCount = 25
    static let currentHourTitle = "Now"
}

final class WeatherViewModel {
    
    @Published private(set) var state: WeatherViewState = .idle
    @Published private(set) var locationAccess: Bool = true
    
    private let locationService: LocationService
    private let weatherService: FetchWeather
    
    init(locationService: LocationService,
         weatherService: FetchWeather) {
        self.locationService = locationService
        self.weatherService = weatherService
    }
    
    @MainActor
    func load() {
        locationAccess = locationService.isAuthorized
        Task {
            await fetchWeather()
        }
    }
    
    @MainActor
    private func fetchWeather() async {
        state = .loading
        
        let coordinates = await locationService.requestLocation()
        await fetchWeatherRequest(coordinates: coordinates)
    }
}

// MARK: - Request

extension WeatherViewModel {
    
    private func fetchWeatherRequest(coordinates: CLLocationCoordinate2D, isCurrent: Bool = false) async {
        do {
            let weather: Weather
            if isCurrent {
                weather = try await weatherService.executeCurrent(lat: coordinates.latitude,
                                                                  lon: coordinates.longitude)
            } else {
                weather = try await weatherService.executeForecast(lat: coordinates.latitude,
                                                                   lon: coordinates.longitude)
            }
            
            let viewData = configureCellViewModels(from: weather)
            state = .loaded(viewData)
            
        } catch {
            guard isCurrent else {
                await fetchWeatherRequest(coordinates: coordinates, isCurrent: true)
                return
            }
            state = .error(error.localizedDescription)
        }
    }
}

// MARK: - Cell configuration

extension WeatherViewModel {
    
    private func configureCellViewModels(from weather: Weather) -> [WeatherSectionType: [WeatherCellViewModelType]] {
        var result: [WeatherSectionType: [WeatherCellViewModelType]] = [:]
        
        // Current Section
        let currentCellVM = CurrentCellViewModel(city: weather.location.city, model: weather.current)
        result[.current] = [currentCellVM]
        
        // Hourly Section
        let hourlyCellVMs = configureHourlySection(from: weather)
        if hourlyCellVMs.count > 0 {
            result[.hourly] = hourlyCellVMs
        }
        
        // Daily Section
        let dailyCellVMs = weather.daily.map { DailyCellViewModel(model: $0) }
        if dailyCellVMs.count > 0 {
            result[.daily] = dailyCellVMs
        }
        
        return result
    }
    
    private func configureHourlySection(from weather: Weather) -> [WeatherCellViewModelType] {
        var allHours = weather.daily.map { $0.hourly } .flatMap { $0 }
        guard allHours.count > 0 else { return [] }
        
        let currentHour = Calendar.current.component(.hour, from: Date())
        allHours.removeFirst(currentHour)
        
        var isFirst = true
        let array = Array(allHours.prefix(Constants.hoursCount)).map {
            var vm = HourlyCellViewModel(model: $0)
            if isFirst {
                vm.timeText = Constants.currentHourTitle
                isFirst = false
            }
            return vm
        }
        return array
    }
}
