//
//  ContentView.swift
//  MultimediosSounds
//
//  Created by Abraham Gonzalez Puga on 01/03/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var audioManager = PadAudioManager()
    
    var body: some View {
        TabView {
            LaunchPadFactory.make(audioManager: audioManager)
                .tabItem {
                    Label("SoundsPad", systemImage: "music.note")
                }
            
            LaunchPadFactory.make(audioManager: audioManager)
                .tabItem {
                    Label("SoundsPad", systemImage: "star")
                }
        }
    }
}

#Preview {
    ContentView()
}
