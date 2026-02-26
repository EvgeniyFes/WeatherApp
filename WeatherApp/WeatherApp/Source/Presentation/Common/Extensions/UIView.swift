//
//  UIView.swift
//  WeatherApp
//
//  Created by evgeniyf on 25.02.2026.
//

import UIKit

extension UIView {
    
    func bindToSuperview(top: CGFloat = 0.0,
                         bottom: CGFloat = 0.0,
                         leading: CGFloat = 0.0,
                         trailing: CGFloat = 0.0) {
        guard let superview = superview else { return }
        
        translatesAutoresizingMaskIntoConstraints = false
        topAnchor.constraint(equalTo: superview.topAnchor, constant: top).isActive = true
        bottomAnchor.constraint(equalTo: superview.bottomAnchor, constant: bottom).isActive = true
        leadingAnchor.constraint(equalTo: superview.leadingAnchor, constant: leading).isActive = true
        trailingAnchor.constraint(equalTo: superview.trailingAnchor, constant: trailing).isActive = true
    }
    
    func addGradient(colors: (UIColor, UIColor)) {
        let gradient = CAGradientLayer()
        gradient.colors = [colors.0.cgColor, colors.1.cgColor]
        gradient.locations = [0, 1]
        gradient.frame = bounds
        layer.insertSublayer(gradient, at: 0)
    }
}
