//
//  CountdownView.swift
//  ColorGame
//
//  Created by Jean Urena on 3/27/26.
//

import SwiftUI

struct CountdownView: View {
    let countdownWords: [String] = [
        "READY", "SET", "GO!"
    ]
    
    var body: some View {
        ZStack{
            Color(red: 216 / 255, green: 170 / 255, blue: 143 / 255).ignoresSafeArea()
            
            Countdown(words: countdownWords, fadeTime: 0.3)
        }
    }
    
    func Countdown(words: [String], fadeTime: CGFloat) -> some View {
        CountdownAnimationView(words: words, fadeTime: fadeTime)
    }
     
    private struct CountdownAnimationView: View {
        let words: [String]
        let fadeTime: CGFloat
     
        @State private var currentIndex: Int = 0
        @State private var opacity: Double = 0.0
     
        var body: some View {
            ZStack {
                if !words.isEmpty {
                    Text(words[currentIndex])
                        .font(Font.custom("Mario-kart-ds", size: 64))
                        .opacity(opacity)
                        .onAppear {
                            animateNext()
                        }
                }
            }
        }
        
        private func animateNext() {
            withAnimation(.easeIn(duration: fadeTime)) {
                opacity = 1.0
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + fadeTime * 2) {
                withAnimation(.easeOut(duration: fadeTime)) {
                    opacity = 0.0
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + fadeTime) {
                    currentIndex = (currentIndex + 1) % words.count
                    animateNext()
                }
            }
        }
    }
}

#Preview{
    CountdownView()
}
