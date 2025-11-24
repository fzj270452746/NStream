//
//  MahjongArenaViewController.swift
//  NStream
//
//  Created by Zhao on 2025/11/19.
//

import UIKit

enum GameMode {
    case normal
    case chaos
    
    var displayName: String {
        switch self {
        case .normal: return "Normal Mode"
        case .chaos: return "Chaos Mode"
        }
    }
    
    var tileGenerationInterval: TimeInterval {
        switch self {
        case .normal: return 1.5
        case .chaos: return 0.3 // Much faster generation
        }
    }
    
    var tilesPerGeneration: Int {
        switch self {
        case .normal: return 1
        case .chaos: return 3 // Generate 3 tiles at once
        }
    }
    
    var scoreMultiplier: Int {
        switch self {
        case .normal: return 1
        case .chaos: return 3 // Triple score
        }
    }
    
    var fallSpeed: CGFloat {
        switch self {
        case .normal: return 50.0
        case .chaos: return 70.0 // Faster falling
        }
    }
}

class MahjongArenaViewController: UIViewController {
    
    let panoramicBackground = PanoramicBackgroundView()
    let retreatButton = RetreatButton()
    let gameContainerView = UIView()
    let numeralButtonsContainer = UIView()
    let scoreLabel = UILabel()
    let vitalityLabel = UILabel()
    let timerLabel = UILabel()
    let modeLabel = UILabel()
    let multiplierLabel = UILabel()
    
    var gameMode: GameMode = .normal
    var activeTiles: [MahjongTileView] = []
    var scoreAccumulation = 0
    var vitalityRemaining = 3
    var elapsedSeconds = 0
    var gameTimer: Timer?
    var tileGenerationTimer: Timer?
    var lastVitalityBonusMinute = 0
    
    var numeralButtons: [UIButton] = []
    var hasStartedGame = false
    
    // Chaos mode progression
    var chaosIntensityLevel = 1
    var chaosProgressionTimer: Timer?
    
    convenience init(mode: GameMode) {
        self.init()
        self.gameMode = mode
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupBackgroundView()
        setupRetreatButton()
        setupGameUI()
        setupNumeralButtons()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        // Start game after layout is complete
        if !hasStartedGame {
            hasStartedGame = true
            commenceGameplay()
        }
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        terminateGameplay()
    }
    
    deinit {
        terminateGameplay()
    }
}

