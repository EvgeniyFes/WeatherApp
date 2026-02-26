//
//  Endpoint.swift
//  WeatherApp
//
//  Created by evgeniyf on 24.02.2026.
//

import Foundation

struct Endpoint {
    let path: String
    let queryItems: [URLQueryItem]
    
    var url: URL {
        var components = URLComponents()
        components.scheme = "https"
        components.host = "api.weatherapi.com"
        components.path = path
        components.queryItems = [.init(name: "key", value: Config.weatherAPIKey)]
        components.queryItems?.append(contentsOf: queryItems)
        return components.url!
    }
}
