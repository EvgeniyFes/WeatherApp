//
//  CurrentDTO.swift
//  WeatherApp
//
//  Created by evgeniyf on 25.02.2026.
//

import Foundation

struct CurrentDTO: Decodable {
    let tempC: Double
    let tempF: Double
    let isDay: Int
    let condition: ConditionDTO
    let windKph: Double
    let windDegree: Int
    let windDir: String
    let humidity: Int
    let cloud: Int
    let feelsLikeC: Double
    let visKm: Double
    let uv: Double
    let gustKph: Double
    
    enum CodingKeys: String, CodingKey {
        case tempC = "temp_c"
        case tempF = "temp_f"
        case isDay = "is_day"
        case condition
        case windKph = "wind_kph"
        case windDegree = "wind_degree"
        case windDir = "wind_dir"
        case humidity
        case cloud
        case feelsLikeC = "feelslike_c"
        case visKm = "vis_km"
        case uv
        case gustKph = "gust_kph"
    }
}

struct ConditionDTO: Decodable {
    let text: String
    let code: Int
    let icon: URL
    
    enum CodingKeys: String, CodingKey {
        case text
        case icon
        case code
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        text = try container.decode(String.self, forKey: .text)
        code = try container.decode(Int.self, forKey: .code)
        
        let iconPath = try container.decode(String.self, forKey: .icon)
        
        let normalized = iconPath.hasPrefix("//") ? "https:\(iconPath)" : iconPath
        
        guard let url = URL(string: normalized) else {
            throw DecodingError.dataCorruptedError(
                forKey: .icon,
                in: container,
                debugDescription: "Invalid icon URL"
            )
        }
        
        icon = url
    }
}
