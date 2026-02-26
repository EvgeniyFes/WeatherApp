//
//  Config.swift
//  WeatherApp
//
//  Created by evgeniyf on 26.02.2026.
//

import Foundation

enum Config {
    
    static let weatherAPIKey: String = {
        guard let key = Bundle.main.object(forInfoDictionaryKey: "WeatherAPIKey") as? String else {
            fatalError("API key missing")
        }
        return key
    }()
}
