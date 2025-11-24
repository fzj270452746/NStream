//
//  ChronicleRepository.swift
//  NStream
//
//  Created by Zhao on 2025/11/19.
//

import Foundation

// Game records repository
class ChronicleRepository {
    static let sharedArchive = ChronicleRepository()
    
    let chronicleStorageKey = "GameChronicleArchive"
    
    func preserveChronicle(_ chronicle: GameChronicle) {
        var existingChronicles = retrieveAllChronicles()
        existingChronicles.append(chronicle)
        
        if let encodedData = try? JSONEncoder().encode(existingChronicles) {
            UserDefaults.standard.set(encodedData, forKey: chronicleStorageKey)
        }
    }
    
    func retrieveAllChronicles() -> [GameChronicle] {
        guard let savedData = UserDefaults.standard.data(forKey: chronicleStorageKey),
              let chronicles = try? JSONDecoder().decode([GameChronicle].self, from: savedData) else {
            return []
        }
        return chronicles.sorted { $0.scoreAccumulation > $1.scoreAccumulation }
    }
    
    func obliterateChronicle(at index: Int) {
        var chronicles = retrieveAllChronicles()
        guard index < chronicles.count else { return }
        chronicles.remove(at: index)
        
        if let encodedData = try? JSONEncoder().encode(chronicles) {
            UserDefaults.standard.set(encodedData, forKey: chronicleStorageKey)
        }
    }
    
    func obliterateAllChronicles() {
        UserDefaults.standard.removeObject(forKey: chronicleStorageKey)
    }
}

