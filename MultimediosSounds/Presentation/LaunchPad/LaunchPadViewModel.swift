//
//  LaunchPadViewModel.swift
//  MultimediosSounds
//
//  Created by Abraham Gonzalez Puga on 01/03/26.
//

import SwiftUI

@Observable
@MainActor
class LaunchPadViewModel {
    private let audioService: AudioService // GETS THE MEDIA
    private let audioManager: PadAudioManager // PLAYS THE MEDIA
    
    var padItems: [PadItem] = []
    
    init(audioService: AudioService, audioManager: PadAudioManager) {
        self.audioService = audioService
        self.audioManager = audioManager
    }
    
    func getPadItems() {
        padItems = audioService.fetchAudios()
    }
    
    func playMedia(_ audioEffect: PadItem) {
        audioManager.play(audioEffect.sound)
    }
}
