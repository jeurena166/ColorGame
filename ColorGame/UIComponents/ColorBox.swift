//
//  ColorBox.swift
//  ColorGame
//
//  Created by Jean Urena on 3/27/26.
//

import SwiftUI

struct ColorBox: View {
    var randomColor: Color
    var guessedColor: Color
    
    @State private var timeRemaining: Double = 3.000
    @State private var timer: Timer?
    @State private var timerOpacity: Double = 1.0
    @State private var showGuessedColor: Bool = false
    
    private let shadowOffsetX: CGFloat = 6
    private let shadowOffsetY: CGFloat = 6
    
    var body: some View {
        ZStack {
            // Shadow block
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.black)
                .frame(width: 300, height: 300)
                .offset(x: shadowOffsetX / 2, y: shadowOffsetY / 2)
            
            // Main color box
            RoundedRectangle(cornerRadius: 12)
                .foregroundStyle(showGuessedColor ? guessedColor : randomColor)
                .frame(width: 300, height: 300)
                .overlay(alignment: .topTrailing) {
                    Text(String(format: "%.3f", timeRemaining))
                        .font(Font.custom("Mario-Kart-DS", size: 36))
                        .foregroundStyle(.white)
                        .padding(12)
                        .opacity(timerOpacity)
                }
                .offset(x: -(shadowOffsetX / 2), y: -(shadowOffsetY / 2))
        }
        .frame(width: 300, height: 300)
        .animation(.easeInOut(duration: 0.8), value: showGuessedColor)
        .onAppear {
            timer = Timer.scheduledTimer(withTimeInterval: 0.001, repeats: true) { _ in
                if timeRemaining > 0 {
                    timeRemaining = max(0, timeRemaining - 0.001)
                } else {
                    timer?.invalidate()
                    withAnimation(.easeOut(duration: 0.8)) {
                        timerOpacity = 0.0
                    }
                    showGuessedColor = true
                }
            }
        }
        .onDisappear {
            timer?.invalidate()
        }
    }
}

#Preview {
    ColorBox(
        randomColor: .red, guessedColor: .blue
    )
}
