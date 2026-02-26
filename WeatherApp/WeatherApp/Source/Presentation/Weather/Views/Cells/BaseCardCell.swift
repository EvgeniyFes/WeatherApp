//
//  BaseCardCell.swift
//  WeatherApp
//
//  Created by evgeniyf on 24.02.2026.
//

import UIKit



private enum Constants {
    static let backgroundColor = UIColor(white: 1, alpha: 0.4)
    static let cornerRadius: CGFloat = 20
}

class BaseWeatherCell: UICollectionViewCell, Reusable {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder: NSCoder) {
        fatalError()
    }
    
    private func setup() {
        backgroundColor = Constants.backgroundColor
        clipsToBounds = true
        layer.cornerRadius = Constants.cornerRadius
    }
    
    func configure(with viewModel: WeatherCellViewModelType) {}
}
