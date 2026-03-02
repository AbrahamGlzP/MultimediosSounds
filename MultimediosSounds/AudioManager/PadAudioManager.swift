//
//  PadAudioManager.swift
//  MultimediosSounds
//
//  Created by Abraham Gonzalez Puga on 01/03/26.
//

import AVFoundation

@Observable
@MainActor
class PadAudioManager {
    private var player: AVAudioPlayer?
    
    init() {
        configureAudioSession()
    }
    
    private func configureAudioSession() {
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("Audio session error: \(error.localizedDescription)")
        }
    }
    
    func play(_ name: URL) {
        player?.stop()
        player = try? AVAudioPlayer(contentsOf: name)
        player?.play()
    }
}
