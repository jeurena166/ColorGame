//
//  ColorGameApp.swift
//  ColorGame
//
//  Created by Jean Urena on 3/26/26.
//

import SwiftUI
import SwiftData
import AVFoundation

enum AppView {
    case main
    case game
    case result(target: HSBColor, guess: HSBColor, score: ColorScore)
}

@main
struct ColorGameApp: App {
    @State private var currentScreen: AppView = .main
    @State private var hasAnimated: Bool = false
    @State private var audioPlayer: AVAudioPlayer?

    var body: some Scene {
        WindowGroup {
            Group {
                switch currentScreen {
                case .main:
                    MainView(currentScreen: $currentScreen, hasAnimated: $hasAnimated)
                case .game:
                    GameView(currentScreen: $currentScreen)
                case .result(let target, let guess, let score):
                    ResultsView(
                        targetColor: target,
                        guessColor: guess,
                        score: score,
                        onNext: { currentScreen = .game }
                    )
                }
            }
            .onAppear {
                SoundController.shared.playMusic(file: "bgMusic0")
            }
        }
        .modelContainer(for: UserData.self)
    }
}
