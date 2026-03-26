//
//  HSBColor.swift
//  ColorGame
//
//  Created by Jean Urena on 4/9/26.
//

import SwiftUI

struct HSBColor {
    var hue: Double
    var saturation: Double
    var brightness: Double
 
    var color: Color {
        Color(hue: hue, saturation: saturation, brightness: brightness)
    }
}
