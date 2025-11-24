//
//  MahjongVitality.swift
//  NStream
//
//  Created by Zhao on 2025/11/19.
//

import Foundation
import UIKit

// Mahjong tile data structure
struct MahjongVitality {
    let numeralValue: Int
    let tileCategory: TileCategory
    
    enum TileCategory {
        case luminary
        case meridian
        case nebula
    }
    
    func fetchTileImage() -> UIImage? {
        switch tileCategory {
        case .luminary:
            switch numeralValue {
            case 1: return streaLImage1
            case 2: return streaLImage2
            case 3: return streaLImage3
            case 4: return streaLImage4
            case 5: return streaLImage5
            case 6: return streaLImage6
            case 7: return streaLImage7
            case 8: return streaLImage8
            case 9: return streaLImage9
            default: return nil
            }
        case .meridian:
            switch numeralValue {
            case 1: return streaMImage1
            case 2: return streaMImage2
            case 3: return streaMImage3
            case 4: return streaMImage4
            case 5: return streaMImage5
            case 6: return streaMImage6
            case 7: return streaMImage7
            case 8: return streaMImage8
            case 9: return streaMImage9
            default: return nil
            }
        case .nebula:
            switch numeralValue {
            case 1: return streaNImage1
            case 2: return streaNImage2
            case 3: return streaNImage3
            case 4: return streaNImage4
            case 5: return streaNImage5
            case 6: return streaNImage6
            case 7: return streaNImage7
            case 8: return streaNImage8
            case 9: return streaNImage9
            default: return nil
            }
        }
    }
}

// Game record data structure
struct GameChronicle: Codable {
    let scoreAccumulation: Int
    let durationInSeconds: Int
    let timestampOfCompletion: Date
    
    var formattedDuration: String {
        let minutes = durationInSeconds / 60
        let seconds = durationInSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    var formattedTimestamp: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: timestampOfCompletion)
    }
}

