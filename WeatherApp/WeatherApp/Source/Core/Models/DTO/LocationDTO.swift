//
//  LocationDTO.swift
//  WeatherApp
//
//  Created by evgeniyf on 25.02.2026.
//

import Foundation

struct LocationDTO: Decodable {
    let name: String
    let region: String
    let country: String
    let lat: Double
    let lon: Double
    let timeZoneID: String
    let localtimeEpoch: Int
    let localtime: String
    
    enum CodingKeys: String, CodingKey {
        case name
        case region
        case country
        case lat
        case lon
        case timeZoneID = "tz_id"
        case localtimeEpoch = "localtime_epoch"
        case localtime
    }
}
