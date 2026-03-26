//
//  ResultsView.swift
//  ColorGame
//
//  Created by Jean Urena on 4/9/26.
//

import SwiftUI

private struct ColorSwatch: View {
    let color: Color
    let label: String

    private let shadowOffsetX: CGFloat = 6
    private let shadowOffsetY: CGFloat = 6

    var body: some View {
        VStack(spacing: 10) {
            ZStack {
                // Shadow block
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.black)
                    .frame(width: 150, height: 150)
                    .offset(x: shadowOffsetX / 2, y: shadowOffsetY / 2)

                // Main swatch
                RoundedRectangle(cornerRadius: 16)
                    .fill(color)
                    .frame(width: 150, height: 150)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.white.opacity(0.25), lineWidth: 1.5)
                    )
                    .offset(x: -(shadowOffsetX / 2), y: -(shadowOffsetY / 2))
            }
            .frame(width: 150, height: 150)

            Text(label)
                .font(.custom("Mario-kart-DS", size: 16))
                .tracking(3)
                .foregroundStyle(.white.opacity(0.9))
        }
    }
}

private func arcColor(for percent: Double) -> Color {
        switch percent {
        case 85...100: return Color(hue: 0.38, saturation: 0.7, brightness: 0.85) // green
        case 60..<85:  return Color(hue: 0.13, saturation: 0.8, brightness: 0.95) // amber
        default:       return Color(hue: 0.02, saturation: 0.7, brightness: 0.9)  // red-ish
        }
    }

struct ResultsView: View{
    let targetColor: HSBColor
    let guessColor: HSBColor
    let score: ColorScore
    let onNext: () -> Void
    
    // Drives the animated percentage counter
    @State private var displayedPercent: Double = 0
    // Drives the staggered fade-ins
    @State private var showColors: Bool = false
    @State private var showScore: Bool = false
    @State private var showGrade: Bool = false
    @State private var showButton: Bool = false
    
    var body: some View{
        ZStack{
            Color(red: 216 / 255, green: 170 / 255, blue: 143 / 255).ignoresSafeArea()
            
            VStack{
                Text("RESULTS")
                    .font(.custom("Mario-kart-DS", size: 36))
                    .tracking(8)
                    .foregroundStyle(.white)
                    .padding(.top, 56)
                    .padding(.bottom, 36)
                
                HStack(spacing: 24) {
                    ColorSwatch(color: targetColor.color, label: "TARGET")
                    
                    ColorSwatch(color: guessColor.color, label: "YOUR GUESS")
                }
                .opacity(showColors ? 1 : 0)
                .scaleEffect(showColors ? 1 : 0.85)
                .animation(.spring(response: 0.5, dampingFraction: 0.7), value: showColors)
                .padding(.horizontal, 32)
                
                Spacer().frame(height: 48)
                
                ZStack {
                    // Track
                    Circle()
                        .stroke(Color.white.opacity(0.15), lineWidth: 14)
                        .frame(width: 160, height: 160)
                    
                    // Fill
                    Circle()
                        .trim(from: 0, to: displayedPercent / 100)
                        .stroke(
                            arcColor(for: score.overall),
                            style: StrokeStyle(lineWidth: 14, lineCap: .round)
                        )
                        .frame(width: 160, height: 160)
                        .rotationEffect(.degrees(-90))
                        .animation(.easeOut(duration: 1.2), value: displayedPercent)
                    
                    // Number
                    VStack(spacing: 2) {
                        Text("\(Int(displayedPercent.rounded()))%")
                            .font(.custom("Mario-kart-DS", size: 42))
                            .foregroundStyle(.white)
                        Text("match")
                            .font(.custom("Mario-kart-DS", size: 16))
                            .tracking(4)
                            .foregroundStyle(.white.opacity(0.55))
                    }
                }
                .opacity(showScore ? 1 : 0)
                .animation(.easeIn(duration: 0.4), value: showScore)
                
                Spacer().frame(height: 32)
                
                Text(score.grade)
                    .font(.custom("Mario-kart-DS", size: 28))
                    .foregroundStyle(.white)
                    .opacity(showGrade ? 1 : 0)
                    .scaleEffect(showGrade ? 1 : 0.6)
                    .animation(.spring(response: 0.45, dampingFraction: 0.55), value: showGrade)
                
                Spacer()
                
                Button {
                    SoundController.shared.playSFX(file: "click-5")
                    onNext()
                } label: {
                    PixelatedRectangle(
                        text: "next →",
                        fontSize: 22,
                        backgroundColor: .white,
                        width: 220,
                        height: 70
                    )
                }
                .opacity(showButton ? 1 : 0)
                .offset(y: showButton ? 0 : 20)
                .animation(.spring(response: 0.5, dampingFraction: 0.7), value: showButton)
                .padding(.bottom, 52)
            }
        }
        .onAppear{
            startAnimations()
        }
    }
    
    private func startAnimations() {
            // Stagger each section in
            withAnimation { showColors = true }
     
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                showScore = true
                // Animate the counter from 0 → actual score
                withAnimation(.easeOut(duration: 1.2)) {
                    displayedPercent = score.overall
                }
            }
     
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) {
                showGrade = true
            }
     
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                showButton = true
            }
        }
}

#Preview{
    ResultsView(targetColor: HSBColor(hue: 0.58, saturation: 0.75, brightness: 0.85),
                guessColor:  HSBColor(hue: 0.62, saturation: 0.68, brightness: 0.80),
                score: ColorScore(
                    overall: 87.4,
                    hueScore: 92.0,
                    saturationScore: 86.0,
                    brightnessScore: 94.0
                ),
                onNext: {})
}
