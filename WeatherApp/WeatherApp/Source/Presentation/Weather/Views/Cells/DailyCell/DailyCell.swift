//
//  DailyCell.swift
//  WeatherApp
//
//  Created by evgeniyf on 24.02.2026.
//

import UIKit

final class DailyCell: BaseWeatherCell {
    
    private let dayLabel = UILabel()
    private let rangeLabel = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    override func configure(with viewModel: WeatherCellViewModelType) {
        guard let vm = viewModel as? DailyCellViewModel else { return }
        
        dayLabel.text = vm.dateText
        rangeLabel.text = vm.tempRangeText
    }
}

// MARK: - Private methods

extension DailyCell {
    
    private func setupUI() {
        dayLabel.whiteText
                .font(.systemFont(ofSize: 16))
        rangeLabel.whiteText
                .font(.systemFont(ofSize: 17, weight: .medium))
        
        let stack = UIStackView(arrangedSubviews: [dayLabel, UIView(), rangeLabel])
        stack.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(stack)
        
        stack.bindToSuperview(leading: 16,
                              trailing: -16)
    }
}
