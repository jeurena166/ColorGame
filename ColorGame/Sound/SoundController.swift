//
//  SoundController.swift
//  ColorGame
//
//  Created by Jean Urena on 4/30/26.
//

import AVFoundation
internal import Combine

@MainActor
class SoundController: ObservableObject {
    static let shared = SoundController()

    private var musicPlayer: AVAudioPlayer?
    private var sfxPlayer: AVAudioPlayer?

    @Published var isMusicEnabled: Bool = true
    @Published var isSFXEnabled: Bool = true

    private init() {
        setupAudioSession()
    }

    private func setupAudioSession() {
        do {
            try AVAudioSession.sharedInstance().setCategory(
                .playback,
                mode: .default,
                options: [.mixWithOthers]
            )
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("Audio session error: \(error)")
        }
    }

    func playMusic(file: String, extension ext: String = "m4a", volume: Float = 0.4) {
        guard isMusicEnabled else { return }
        guard let url = Bundle.main.url(forResource: file, withExtension: ext) else {
            print("Music file '\(file).\(ext)' not found")
            return
        }

        do {
            musicPlayer = try AVAudioPlayer(contentsOf: url)
            musicPlayer?.numberOfLoops = -1
            musicPlayer?.volume = volume
            musicPlayer?.play()
        } catch {
            print("Error playing music: \(error)")
        }
    }

    func pauseMusic() {
        musicPlayer?.pause()
    }

    func resumeMusic() {
        guard isMusicEnabled else { return }
        musicPlayer?.play()
    }

    func stopMusic() {
        musicPlayer?.stop()
        musicPlayer = nil
    }

    func setMusicVolume(_ volume: Float) {
        musicPlayer?.volume = volume
    }

    func toggleMusic() {
        isMusicEnabled.toggle()
        if isMusicEnabled {
            resumeMusic()
        } else {
            pauseMusic()
        }
    }

    func playSFX(file: String, extension ext: String = "mp3", volume: Float = 1.0) {
        guard isSFXEnabled else { return }
        guard let url = Bundle.main.url(forResource: file, withExtension: ext) else {
            print("SFX file '\(file).\(ext)' not found")
            return
        }

        do {
            sfxPlayer = try AVAudioPlayer(contentsOf: url)
            sfxPlayer?.volume = volume
            sfxPlayer?.play()
        } catch {
            print("Error playing SFX: \(error)")
        }
    }

    func toggleSFX() {
        isSFXEnabled.toggle()
    }
}
