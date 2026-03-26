//
//  ColorSlider.swift
//  ColorGame
//
//  Created by Jean Urena on 4/8/26.
//

import SwiftUI

enum SliderKind {
    case hue
    case saturation(hue: Double, brightness: Double)
    case brightness(hue: Double, saturation: Double)
 
    var gradientColors: [Color] {
        switch self {
        case .hue:
            return stride(from: 0.0, through: 1.0, by: 1.0 / 12.0).map {
                Color(hue: $0, saturation: 1.0, brightness: 1.0)
            }
 
        case .saturation(let hue, let brightness):
            return [
                Color(hue: hue, saturation: 0.0, brightness: brightness),
                Color(hue: hue, saturation: 1.0, brightness: brightness)
            ]
 
        case .brightness(let hue, let saturation):
            return [
                Color(hue: hue, saturation: saturation, brightness: 0.0),
                Color(hue: hue, saturation: saturation, brightness: 1.0)
            ]
        }
    }
}

struct GradientSlider: View {
    @Binding var value: Double
    let kind: SliderKind

    private let trackHeight: CGFloat = 14
    private let thumbSize: CGFloat = 40
    private let borderWidth: CGFloat = 4
    private let shadowOffsetX: CGFloat = 6
    private let shadowOffsetY: CGFloat = 6

    var body: some View {
        GeometryReader { geo in
            let trackWidth = geo.size.width
            let thumbX = value * trackWidth

            ZStack(alignment: .leading) {
                // Shadow block
                Rectangle()
                    .fill(Color.black)
                    .frame(width: trackWidth, height: trackHeight * 2)
                    .offset(x: shadowOffsetX / 2, y: shadowOffsetY / 2)

                // Gradient track face
                Rectangle()
                    .fill(LinearGradient(
                        colors: kind.gradientColors,
                        startPoint: .leading,
                        endPoint: .trailing
                    ))
                    .frame(height: trackHeight * 2)
//                    .overlay(Rectangle().strokeBorder(.black, lineWidth: borderWidth))
                    .offset(x: -(shadowOffsetX / 2), y: -(shadowOffsetY / 2))

                // Thumb (untouched, but shifted left by shadow offset so it stays visually aligned)
                Rectangle()
                    .fill(Color(white: 0.82))
                    .frame(width: thumbSize * 0.8, height: thumbSize)
                    .overlay(Rectangle().strokeBorder(.black, lineWidth: borderWidth))
                    .overlay(alignment: .topLeading) {
                        Rectangle().frame(height: 3).foregroundStyle(.white.opacity(0.8))
                    }
                    .overlay(alignment: .leading) {
                        Rectangle().frame(width: 3).foregroundStyle(.white.opacity(0.8))
                    }
                    .overlay(alignment: .bottom) {
                        Rectangle().frame(height: 3).foregroundStyle(.black.opacity(0.35))
                    }
                    .overlay(alignment: .trailing) {
                        Rectangle().frame(width: 3).foregroundStyle(.black.opacity(0.35))
                    }
                    .offset(x: thumbX - thumbSize / 2, y: -(shadowOffsetY / 2))
            }
            .frame(height: thumbSize)
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { drag in
                        let newValue = drag.location.x / trackWidth
                        value = min(max(newValue, 0), 1)
                    }
            )
        }
        .frame(height: trackHeight + 6)
    }
}

struct ColorSlider: View{
    let color: Color
    let kind: SliderKind
    @Binding var value: Double
    var range: ClosedRange<Double> = 0...1
    
    var body: some View{
        VStack{
            GradientSlider(value: $value, kind: kind)
        }
        .frame(width: 340)
    }
}


#Preview {
    @Previewable @State var value: Double = 0.5
    
    ColorSlider(color: .blue, kind: .hue, value: $value)
}
