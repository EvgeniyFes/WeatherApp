//
//  WeatherLocation.swift
//  WeatherApp
//
//  Created by evgeniyf on 26.02.2026.
//

import Foundation

struct WeatherLocation {
    let city: String
    let country: String
    let latitude: Double
    let longitude: Double
    let timeZone: TimeZone
    let localDate: Date
    
    init(dto: LocationDTO) {
        city = dto.name
        country = dto.country
        latitude = dto.lat
        longitude = dto.lon
        timeZone = TimeZone(identifier: dto.timeZoneID) ?? .current
        localDate = Date(timeIntervalSince1970: TimeInterval(dto.localtimeEpoch))
    }
}
