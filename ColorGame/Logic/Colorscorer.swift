//
//  Colorscorer.swift
//  ColorGame
//
//  Created by Jean Urena on 4/9/26.
//

import SwiftUI

struct ColorScore {
    let overall: Double
 
    let hueScore: Double
    let saturationScore: Double
    let brightnessScore: Double
 
    var grade: String {
        switch overall {
        case 95...100: return "PERFECT! 🎨"
        case 85..<95:  return "EXCELLENT!"
        case 70..<85:  return "GREAT!"
        case 50..<70:  return "NOT BAD!"
        case 25..<50:  return "KEEP TRYING…"
        default:       return "WAY OFF!"
        }
    }
}

struct ColorScorer {
    private static let hueWeight:        Double = 0.50
    private static let saturationWeight: Double = 0.25
    private static let brightnessWeight: Double = 0.25
 
    /// Compares two HSB colors and returns a `ColorScore`.
    ///
    /// - Parameters:
    ///   - target: The original random color the player is trying to match.
    ///   - guess:  The color produced by the player's sliders.
    /// - Returns:  A `ColorScore` with per-channel and overall percentages.
    static func score(target: HSBColor, guess: HSBColor) -> ColorScore {
 
        // --- Hue (circular distance) ---
        // Hue wraps around at 1.0, so the real difference is the shorter arc.
        let rawHueDiff = abs(target.hue - guess.hue)
        let hueDiff    = min(rawHueDiff, 1.0 - rawHueDiff) // 0.0 … 0.5
        let hueScore   = (1.0 - hueDiff * 2.0) * 100.0     // 0 … 100
 
        // --- Saturation (linear) ---
        let satDiff   = abs(target.saturation - guess.saturation)
        let satScore  = (1.0 - satDiff) * 100.0
 
        // --- Brightness (linear) ---
        let briDiff   = abs(target.brightness - guess.brightness)
        let briScore  = (1.0 - briDiff) * 100.0
 
        // --- Weighted overall ---
        let overall = hueScore        * hueWeight
                    + satScore        * saturationWeight
                    + briScore        * brightnessWeight
 
        return ColorScore(
            overall:          overall.clamped(to: 0...100),
            hueScore:         hueScore.clamped(to: 0...100),
            saturationScore:  satScore.clamped(to: 0...100),
            brightnessScore:  briScore.clamped(to: 0...100)
        )
    }
}

private extension Double {
    func clamped(to range: ClosedRange<Double>) -> Double {
        min(max(self, range.lowerBound), range.upperBound)
    }
}
