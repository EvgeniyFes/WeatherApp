//
//  CurrentCell.swift
//  WeatherApp
//
//  Created by evgeniyf on 24.02.2026.
//

import UIKit

final class CurrentCell: BaseWeatherCell {
    
    private let cityLabel = UILabel()
    private let tempLabel = UILabel()
    private let conditionLabel = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    override func configure(with viewModel: WeatherCellViewModelType) {
        guard let vm = viewModel as? CurrentCellViewModel else { return }
        
        cityLabel.text = vm.city
        tempLabel.text = vm.temperature
        conditionLabel.text = vm.condition
    }
}

// MARK: - Private methods

extension CurrentCell {
    
    private func setupUI() {
        backgroundColor = .clear
        
        cityLabel.whiteText
                 .alignment(.center)
                 .font(.systemFont(ofSize: 20, weight: .medium))
        
        tempLabel.whiteText
                 .alignment(.center)
                 .font(.systemFont(ofSize: 64, weight: .bold))
        
        conditionLabel.whiteText
                      .alignment(.center)
                      .font(.systemFont(ofSize: 18))
        
        let stack = UIStackView(arrangedSubviews: [cityLabel,
                                                   tempLabel,
                                                   conditionLabel])
        stack.axis = .vertical
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false
        
        contentView.addSubview(stack)
        stack.bindToSuperview(top: 0,
                              bottom: -20,
                              leading: 20,
                              trailing: -20)
    }
}
