//
//  DailyCellViewModel.swift
//  WeatherApp
//
//  Created by evgeniyf on 24.02.2026.
//

import Foundation

private enum Constants {
    static let todayString = "Today"
}

struct DailyCellViewModel: WeatherCellViewModelType {
    let type: WeatherSectionType = .daily
    private let calendar = Calendar.current
    
    let dateText: String
    let tempRangeText: String
    let iconURL: URL?
    
    init(model: DailyWeather) {
        let minTempString = "↓ \(Int(model.minTemp))°"
        let maxTempString = "↑ \(Int(model.maxTemp))°"
        tempRangeText = minTempString + " / " + maxTempString
        iconURL = model.condition.iconURL
        
        if calendar.isDateInToday(model.date) {
            dateText = Constants.todayString
        } else {
            let weekDay = calendar.component(.weekday, from: model.date)
            dateText = calendar.shortWeekdaySymbols[weekDay - 1]
        }
    }
}
