//
//  AudioService.swift
//  MultimediosSounds
//
//  Created by Abraham Gonzalez Puga on 01/03/26.
//

import Foundation

class AudioService {
    
    func fetchAudios() -> [PadItem] {
        guard let bundleURL = Bundle.main.resourceURL else { return [] }

        guard let urls = try? FileManager.default
            .contentsOfDirectory(at: bundleURL, includingPropertiesForKeys: nil)
            .filter({ $0.pathExtension == "mp3" }) else {
            return []
        }

        return urls.map { url in
            PadItem(title: url.deletingPathExtension().lastPathComponent, sound: url)
        }
    }
}
