//
//  MainView.swift
//  ColorGame
//
//  Created by Jean Urena on 3/26/26.
//

import SwiftUI

struct MainView: View {
    @Binding var currentScreen: AppView
    @Binding var hasAnimated: Bool
    
    let bgColor = Color(red: 235/255, green: 202/255, blue: 179/255)
    let playColor = Color(red: 151/255, green: 183/255, blue: 153/255)
    let resultsColor = Color(red: 73/255, green: 95/255, blue: 106/255)
    
    @State private var buttonOpacity: Double  = 0.0
    @State private var creditOpacity: Double = 1.0

    var body: some View {
        ZStack{
            Color(red: 216 / 255, green: 170 / 255, blue: 143 / 255).ignoresSafeArea()
            
            VStack {
                PixelatedRectangle(text: "THE COLOR GAME", fontSize: 32, backgroundColor: bgColor, width: 230, height: 230)
                    .offset(y: hasAnimated ? -60 : 0)
                    .animation(.easeInOut(duration: 0.6), value: hasAnimated)
                
                if hasAnimated {
                    VStack(spacing: 12) {
                        PixelatedRectangle(text: "PLAY", fontSize: 24, backgroundColor: playColor, width: 190, height: 70)
                            .onTapGesture {
                                SoundController.shared.playSFX(file: "click-5")
                                currentScreen = .game
                            }
                        
                        PixelatedRectangle(text: "CAREER", fontSize: 24, backgroundColor: resultsColor, width: 190, height: 70)
                            .onTapGesture {
                                SoundController.shared.playSFX(file: "click-5")
                            }
                    }
                    .opacity(buttonOpacity)
                    .onAppear {
                        if buttonOpacity == 0 {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) {
                                withAnimation(.easeIn(duration: 0.5)) {
                                    buttonOpacity = 1.0
                                }
                            }
                        }
                    }
                }

                
                Text("MADE BY JEAN URENA")
                    .font(Font.custom("Mario-Kart-DS", size: 18))
                    .foregroundStyle(Color.black)
                    .opacity(creditOpacity)
                    .onAppear {
                        if !hasAnimated {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                                withAnimation(.easeOut(duration: 0.5)) {
                                    creditOpacity = 0.0
                                }
                            }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                                hasAnimated = true
                            }
                        }
                    }
            }
            .padding()
        }
        .onAppear {
            if !hasAnimated {
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                    hasAnimated = true
                }
            }
        }
    }
}

#Preview {
    @Previewable @State var hasAnimated: Bool = false
    
    MainView(currentScreen: .constant(.main), hasAnimated: $hasAnimated)
}
