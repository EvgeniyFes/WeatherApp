//
//  HourlyCell.swift
//  WeatherApp
//
//  Created by evgeniyf on 24.02.2026.
//

import UIKit

final class HourlyCell: BaseWeatherCell {
    
    private let timeLabel = UILabel()
    private let tempLabel = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    override func configure(with viewModel: WeatherCellViewModelType) {
        guard let vm = viewModel as? HourlyCellViewModel else { return }
        
        timeLabel.text = vm.timeText
        tempLabel.text = vm.temperatureText
    }
}

// MARK: - Private methods

extension HourlyCell {
    
    private func setupUI() {
        timeLabel.whiteText
                 .font(.systemFont(ofSize: 12))
        
        tempLabel.whiteText
                 .font(.systemFont(ofSize: 16, weight: .medium))
        
        let stack = UIStackView(arrangedSubviews: [timeLabel, tempLabel])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(stack)
        
        stack.centerXAnchor.constraint(equalTo: contentView.centerXAnchor).isActive = true
        stack.centerYAnchor.constraint(equalTo: contentView.centerYAnchor).isActive = true
    }
}
