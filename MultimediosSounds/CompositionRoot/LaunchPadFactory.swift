//
//  Untitled.swift
//  MultimediosSounds
//
//  Created by Abraham Gonzalez Puga on 01/03/26.
//

enum LaunchPadFactory {
    static func make(audioManager: PadAudioManager) -> LaunchPadView {
        let audioService = AudioService()
        let viewModel = LaunchPadViewModel(audioService: audioService, audioManager: audioManager)
        return LaunchPadView(viewModel: viewModel)
    }
}
