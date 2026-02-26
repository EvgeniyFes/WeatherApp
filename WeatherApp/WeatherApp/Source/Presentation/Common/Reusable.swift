//
//  Reusable.swift
//  WeatherApp
//
//  Created by evgeniyf on 26.02.2026.
//


protocol Reusable: AnyObject {
    static var reuseID: String { get }
}

extension Reusable {
    
    static var reuseID: String {
        "\(Self.self)"
    }
}