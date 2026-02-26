//
//  NetworkClient.swift
//  WeatherApp
//
//  Created by evgeniyf on 24.02.2026.
//

import Foundation

protocol NetworkClient {
    func fetchForecastWeather(lat: Double, lon: Double) async throws -> Weather
    func fetchCurrentWeather(lat: Double, lon: Double) async throws -> Weather
}

final class NetworkClientImp: NetworkClient {
    
    func fetchForecastWeather(lat: Double, lon: Double) async throws -> Weather {
        return try await sendRequest(path: "/v1/forecast.json",
                                     queryItems: [.init(name: "q", value: "\(lat),\(lon)"),
                                                  .init(name: "days", value: "3")])
    }
    
    func fetchCurrentWeather(lat: Double, lon: Double) async throws -> Weather {
        return try await sendRequest(path: "/v1/current.json",
                                     queryItems: [.init(name: "q", value: "\(lat),\(lon)")])
    }
}

// MARK: - Private methods

enum NetworkError: Error {
    case invalidResponse
}

extension NetworkClientImp {
    
    private func sendRequest(path: String, queryItems: [URLQueryItem]) async throws -> Weather {
        let endpoint = Endpoint(path: path, queryItems: queryItems)
        let dto: WeatherForecastResponse = try await request(endpoint)
        return Weather(dto: dto)
    }
    
    private func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
        let (data, response) = try await URLSession.shared.data(from: endpoint.url)
        
        guard let http = response as? HTTPURLResponse,
              200..<300 ~= http.statusCode else {
            throw NetworkError.invalidResponse
        }
        
        return try JSONDecoder().decode(T.self, from: data)
    }
}
