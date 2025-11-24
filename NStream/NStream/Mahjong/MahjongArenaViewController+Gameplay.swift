//
//  MahjongArenaViewController+Gameplay.swift
//  NStream
//
//  Created by Zhao on 2025/11/19.
//

import UIKit

extension MahjongArenaViewController {
    
    func commenceGameplay() {
        // Ensure layout is complete before starting
        view.layoutIfNeeded()
        
        // Add chaos mode visual effect
        if gameMode == .chaos {
            addChaosVisualEffects()
            startChaosProgression()
        }
        
        // Start game timer
        gameTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            self?.updateGameTimer()
        }
        
        // Start tile generation with mode-specific interval
        startTileGeneration()
        
        // Generate first tiles immediately
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
            self?.generateTilesForCurrentMode()
        }
    }
    
    func startTileGeneration() {
        // Stop existing timer if any
        tileGenerationTimer?.invalidate()
        
        let interval = getCurrentGenerationInterval()
        tileGenerationTimer = Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { [weak self] _ in
            self?.generateTilesForCurrentMode()
        }
    }
    
    func getCurrentGenerationInterval() -> TimeInterval {
        if gameMode == .chaos {
            // Start slower and gradually speed up
            // Level 1: 1.2s, Level 2: 0.9s, Level 3: 0.6s, Level 4: 0.4s, Level 5+: 0.3s
            switch chaosIntensityLevel {
            case 1: return 1.2
            case 2: return 0.9
            case 3: return 0.6
            case 4: return 0.4
            default: return 0.3
            }
        } else {
            return gameMode.tileGenerationInterval
        }
    }
    
    func startChaosProgression() {
        // Increase intensity every 15 seconds
        chaosProgressionTimer = Timer.scheduledTimer(withTimeInterval: 15.0, repeats: true) { [weak self] _ in
            self?.increaseChaosIntensity()
        }
    }
    
    func generateTilesForCurrentMode() {
        let count = getCurrentTileCount()
        for _ in 0..<count {
            generateRandomTile()
        }
    }
    
    func getCurrentTileCount() -> Int {
        if gameMode == .chaos {
            // Start with 1 tile, gradually increase
            // Level 1: 1 tile, Level 2: 1-2 tiles, Level 3: 2 tiles, Level 4: 2-3 tiles, Level 5+: 3 tiles
            switch chaosIntensityLevel {
            case 1: return 1
            case 2: return Bool.random() ? 1 : 2  // 50% chance of 1 or 2
            case 3: return 2
            case 4: return Bool.random() ? 2 : 3  // 50% chance of 2 or 3
            default: return 3
            }
        } else {
            return gameMode.tilesPerGeneration
        }
    }
    
    func increaseChaosIntensity() {
        chaosIntensityLevel += 1
        
        // Restart tile generation with new interval
        startTileGeneration()
        
        // Show prominent intensity increase notification
        showIntensityUpgradeAlert()
        
        // Visual feedback: flash the border
        UIView.animate(withDuration: 0.3, animations: {
            self.gameContainerView.layer.borderWidth = 4
        }) { _ in
            UIView.animate(withDuration: 0.3) {
                self.gameContainerView.layer.borderWidth = 2
            }
        }
    }
    
    func showIntensityUpgradeAlert() {
        // Create a simple, compact upgrade notification
        let alertView = UIView()
        alertView.backgroundColor = UIColor(red: 1.0, green: 0.3, blue: 0.1, alpha: 0.7)
        alertView.layer.cornerRadius = 12
        
        let levelLabel = UILabel()
        levelLabel.text = "⚡ Level \(chaosIntensityLevel)"
        levelLabel.font = UIFont.boldSystemFont(ofSize: 22)
        levelLabel.textColor = .white
        levelLabel.textAlignment = .center
        
        alertView.addSubview(levelLabel)
        view.addSubview(alertView)
        
        levelLabel.translatesAutoresizingMaskIntoConstraints = false
        alertView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            alertView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            alertView.topAnchor.constraint(equalTo: timerLabel.bottomAnchor, constant: 16),
            alertView.widthAnchor.constraint(equalToConstant: 140),
            alertView.heightAnchor.constraint(equalToConstant: 50),
            
            levelLabel.centerXAnchor.constraint(equalTo: alertView.centerXAnchor),
            levelLabel.centerYAnchor.constraint(equalTo: alertView.centerYAnchor)
        ])
        
        // Animation: quick fade in and out
        alertView.alpha = 0
        alertView.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        
        UIView.animate(withDuration: 0.2, animations: {
            alertView.alpha = 1
            alertView.transform = .identity
        }) { _ in
            // Auto dismiss after 1 second
            UIView.animate(withDuration: 0.2, delay: 1.0, animations: {
                alertView.alpha = 0
                alertView.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            }) { _ in
                alertView.removeFromSuperview()
            }
        }
    }
    
    func addChaosVisualEffects() {
        // Add pulsing animation to mode label
        let pulseAnimation = CABasicAnimation(keyPath: "transform.scale")
        pulseAnimation.fromValue = 1.0
        pulseAnimation.toValue = 1.15
        pulseAnimation.duration = 0.5
        pulseAnimation.autoreverses = true
        pulseAnimation.repeatCount = .infinity
        modeLabel.layer.add(pulseAnimation, forKey: "pulse")
        
        // Add glow effect to container
        gameContainerView.layer.borderWidth = 2
        gameContainerView.layer.borderColor = UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 0.6).cgColor
        
        let glowAnimation = CABasicAnimation(keyPath: "borderColor")
        glowAnimation.fromValue = UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 0.3).cgColor
        glowAnimation.toValue = UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 0.9).cgColor
        glowAnimation.duration = 0.8
        glowAnimation.autoreverses = true
        glowAnimation.repeatCount = .infinity
        gameContainerView.layer.add(glowAnimation, forKey: "glow")
    }
    
    func terminateGameplay() {
        gameTimer?.invalidate()
        gameTimer = nil
        tileGenerationTimer?.invalidate()
        tileGenerationTimer = nil
        chaosProgressionTimer?.invalidate()
        chaosProgressionTimer = nil
        
        // Remove all active tiles
        activeTiles.forEach { $0.removeFromSuperview() }
        activeTiles.removeAll()
    }
    
    func updateGameTimer() {
        elapsedSeconds += 1
        let minutes = elapsedSeconds / 60
        let seconds = elapsedSeconds % 60
        timerLabel.text = String(format: "%02d:%02d", minutes, seconds)
        
        // Award bonus vitality every minute
        if minutes > lastVitalityBonusMinute && minutes > 0 {
            lastVitalityBonusMinute = minutes
            vitalityRemaining += 1
            updateVitalityDisplay()
            showBonusAnimation(text: "+1 Vitality!")
        }
    }
    
    func generateRandomTile() {
        guard gameContainerView.bounds.width > 0 && gameContainerView.bounds.height > 0 else {
            return
        }
        
        let numeralValue = Int.random(in: 1...9)
        let categories: [MahjongVitality.TileCategory] = [.luminary, .meridian, .nebula]
        let randomCategory = categories.randomElement()!
        
        let vitality = MahjongVitality(numeralValue: numeralValue, tileCategory: randomCategory)
        let tileView = MahjongTileView(vitality: vitality)
        
        //麻将的宽高
        // Determine tile size based on device (taller and narrower)
        let isIPad = view.traitCollection.userInterfaceIdiom == .pad
        let tileWidth: CGFloat = isIPad ? 65 : 50
        let tileHeight: CGFloat = isIPad ? 90 : 65
        
        // Random horizontal position
        let maxX = max(0, gameContainerView.bounds.width - tileWidth)
        let randomX = maxX > 0 ? CGFloat.random(in: 0...maxX) : 0
        
        // Start from above the container
        tileView.frame = CGRect(x: randomX, y: -tileHeight, width: tileWidth, height: tileHeight)
        gameContainerView.addSubview(tileView)
        activeTiles.append(tileView)
        
        // Animate tile falling
        animateTileDescending(tileView)
    }
    
    func animateTileDescending(_ tile: MahjongTileView) {
        let containerHeight = gameContainerView.bounds.height
        var speed = gameMode.fallSpeed
        
        // Increase fall speed with chaos intensity
        if gameMode == .chaos {
            // Base speed 50, increases by 5 per level, max 80
            speed = min(50.0 + CGFloat(chaosIntensityLevel - 1) * 5, 80.0)
        }
        
        let fallDuration = TimeInterval(containerHeight / speed)
        
        UIView.animate(withDuration: fallDuration, delay: 0, options: .curveLinear, animations: {
            tile.frame.origin.y = containerHeight
        }) { [weak self] finished in
            if finished {
                self?.tileReachedBottom(tile)
            }
        }
    }
    
    func tileReachedBottom(_ tile: MahjongTileView) {
        guard activeTiles.contains(tile) else { return }
        
        // Remove tile
        if let index = activeTiles.firstIndex(of: tile) {
            activeTiles.remove(at: index)
        }
        tile.removeFromSuperview()
        
        // Lose vitality
        vitalityRemaining -= 1
        updateVitalityDisplay()
        shakeVitalityLabel()
        
        if vitalityRemaining <= 0 {
            concludeGame()
        }
    }
    
    func updateVitalityDisplay() {
        let hearts = String(repeating: "❤️", count: max(0, vitalityRemaining))
        vitalityLabel.text = hearts.isEmpty ? "💔" : hearts
        
        if vitalityRemaining <= 1 {
            vitalityLabel.textColor = UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 1.0)
        } else {
            vitalityLabel.textColor = .white
        }
    }
    
    func shakeVitalityLabel() {
        let animation = CAKeyframeAnimation(keyPath: "transform.translation.x")
        animation.timingFunction = CAMediaTimingFunction(name: .linear)
        animation.duration = 0.5
        animation.values = [-10, 10, -8, 8, -5, 5, 0]
        vitalityLabel.layer.add(animation, forKey: "shake")
    }
    
    @objc func numeralButtonTapped(_ sender: UIButton) {
        let targetNumber = sender.tag
        eliminateTilesWithNumeral(targetNumber)
    }
    
    func eliminateTilesWithNumeral(_ numeral: Int) {
        var tilesToEliminate: [MahjongTileView] = []
        
        for tile in activeTiles {
            if tile.vitalityData.numeralValue == numeral {
                tilesToEliminate.append(tile)
            }
        }
        
        guard !tilesToEliminate.isEmpty else { return }
        
        // Remove from active tiles array
        activeTiles.removeAll { tilesToEliminate.contains($0) }
        
        // Animate elimination with shake
        for tile in tilesToEliminate {
            tile.layer.removeAllAnimations()
            tile.animateShakeAndDisappear { [weak tile] in
                tile?.removeFromSuperview()
            }
        }
        
        // Update score with multiplier
        let basePoints = tilesToEliminate.count * 10
        let pointsEarned = basePoints * gameMode.scoreMultiplier
        scoreAccumulation += pointsEarned
        scoreLabel.text = "Score: \(scoreAccumulation)"
        
        // Always show score animation
        let displayText = gameMode == .chaos ? "+\(pointsEarned) (x\(gameMode.scoreMultiplier))" : "+\(pointsEarned)"
        showBonusAnimation(text: displayText)
    }
    
    func showBonusAnimation(text: String) {
        let bonusLabel = UILabel()
        bonusLabel.text = text
        bonusLabel.font = UIFont.boldSystemFont(ofSize: 24)
        bonusLabel.textColor = UIColor(red: 1.0, green: 0.84, blue: 0.0, alpha: 1.0)
        bonusLabel.textAlignment = .center
        bonusLabel.layer.shadowColor = UIColor.black.cgColor
        bonusLabel.layer.shadowOpacity = 0.8
        bonusLabel.layer.shadowOffset = CGSize(width: 0, height: 2)
        bonusLabel.layer.shadowRadius = 4
        
        view.addSubview(bonusLabel)
        bonusLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            bonusLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            bonusLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -50)
        ])
        
        bonusLabel.alpha = 0
        bonusLabel.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
        
        UIView.animate(withDuration: 0.5, animations: {
            bonusLabel.alpha = 1
            bonusLabel.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
        }) { _ in
            UIView.animate(withDuration: 0.3, delay: 0.3, animations: {
                bonusLabel.alpha = 0
                bonusLabel.transform = CGAffineTransform(translationX: 0, y: -30)
            }) { _ in
                bonusLabel.removeFromSuperview()
            }
        }
    }
    
    func concludeGame() {
        terminateGameplay()
        
        // Save game record
        let chronicle = GameChronicle(scoreAccumulation: scoreAccumulation, durationInSeconds: elapsedSeconds, timestampOfCompletion: Date())
        ChronicleRepository.sharedArchive.preserveChronicle(chronicle)
        
        // Show game over alert
        let alert = UIAlertController(title: "Game Over", message: "Final Score: \(scoreAccumulation)\nTime Survived: \(formatTime(elapsedSeconds))", preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Play Again", style: .default) { [weak self] _ in
            self?.resetGame()
        })
        
        alert.addAction(UIAlertAction(title: "Main Menu", style: .cancel) { [weak self] _ in
            self?.navigationController?.popViewController(animated: true)
        })
        
        present(alert, animated: true)
    }
    
    func formatTime(_ seconds: Int) -> String {
        let minutes = seconds / 60
        let secs = seconds % 60
        return String(format: "%02d:%02d", minutes, secs)
    }
    
    func resetGame() {
        // Clear existing tiles
        activeTiles.forEach { $0.removeFromSuperview() }
        activeTiles.removeAll()
        
        // Reset game state
        scoreAccumulation = 0
        vitalityRemaining = 3
        elapsedSeconds = 0
        lastVitalityBonusMinute = 0
        chaosIntensityLevel = 1
        
        // Update UI
        scoreLabel.text = "Score: 0"
        updateVitalityDisplay()
        timerLabel.text = "00:00"
        
        // Restart game
        commenceGameplay()
    }
}

