//
//  GameView.swift
//  ColorGame
//
//  Created by Jean Urena on 3/27/26.
//

import SwiftUI

struct GameView: View{
    @Binding var currentScreen: AppView
    
    @State private var guessColor = HSBColor(hue: 0.5, saturation: 0.5, brightness: 0.5)
    @State private var targetColor = HSBColor(
        hue: Double.random(in: 0...1),
        saturation: Double.random(in: 0...1),
        brightness: Double.random(in: 0...1)
    )
    
    @State private var showCountdown: Bool = true
    
    var currentColor: Color { targetColor.color }
    var userColor: Color { guessColor.color }
    
    @State private var score: ColorScore? = nil
    
    var body: some View{
        ZStack{
            Color(red: 216 / 255, green: 170 / 255, blue: 143 / 255).ignoresSafeArea()
            
            if showCountdown{
                CountdownView()
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2.7) {
                            withAnimation(.easeOut(duration: 0.4)) {
                                showCountdown = false
                            }
                        }
                    }
            }else{
                VStack{
                    Spacer()
                    
                    ColorBox(
                        randomColor: currentColor,
                        guessedColor: userColor,
                    )
                    .onAppear{
                        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0){
                            withAnimation(.easeInOut(duration: 0.8)) {
                                guessColor.hue = Double.random(in: 0...1)
                                guessColor.saturation = Double.random(in: 0...1)
                                guessColor.brightness = Double.random(in: 0...1)
                            }
                        }
                    }
                    
                    Spacer()
                    
                    ColorSlider(
                        color: .blue, kind: .hue, value: $guessColor.hue
                    )
                    
                    Spacer()
                    
                    ColorSlider(
                        color: .blue, kind: .saturation(hue: guessColor.hue, brightness: guessColor.brightness), value: $guessColor.saturation
                    )
                    
                    Spacer()
                    
                    ColorSlider(
                        color: .blue, kind: .brightness(hue: guessColor.hue, saturation: guessColor.saturation), value: $guessColor.brightness
                    )
                    
                    Spacer()
                    
                    HStack{
                        Button{
                            SoundController.shared.playSFX(file: "click-5")
                            currentScreen = .main
                        } label: {
                            PixelatedRectangle(text: "BACK", fontSize: 16, backgroundColor: .white, width: 80, height: 80)
                        }
                        
                        Button{
                            SoundController.shared.playSFX(file: "click-5")
                            let target = HSBColor(hue: targetColor.hue, saturation: targetColor.saturation, brightness: targetColor.brightness)
                            let guess  = HSBColor(hue: guessColor.hue, saturation: guessColor.saturation, brightness: guessColor.brightness)
                            score = ColorScorer.score(target: target, guess: guess)
                            
                            currentScreen = .result(target: target, guess: guess, score: score!)
                        } label: {
                            PixelatedRectangle(text: "LOCK IN GUESS!", fontSize: 28, backgroundColor: .green, width: 200, height: 100)
                        }
                        .padding()
                        
                    }
                    
                }
            }
        }
    }
}

#Preview{
    GameView(currentScreen: .constant(.game))
}
