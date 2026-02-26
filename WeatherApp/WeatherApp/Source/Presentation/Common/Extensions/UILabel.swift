//
//  UILabel.swift
//  WeatherApp
//
//  Created by evgeniyf on 26.02.2026.
//

import UIKit

extension UILabel {
    
    var whiteText: Self {
        textColor = .white
        return self
    }
    
    @discardableResult
    func alignment(_ alignment: NSTextAlignment) -> Self {
        textAlignment = alignment
        return self
    }
    
    @discardableResult
    func font(_ font: UIFont) -> Self {
        self.font = font
        return self
    }
}
