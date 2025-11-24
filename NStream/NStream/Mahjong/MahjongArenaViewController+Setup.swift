//
//  MahjongArenaViewController+Setup.swift
//  NStream
//
//  Created by Zhao on 2025/11/19.
//

import UIKit

extension MahjongArenaViewController {
    
    func setupBackgroundView() {
        view.addSubview(panoramicBackground)
        panoramicBackground.anchorToSuperview()
    }
    
    func setupRetreatButton() {
        view.addSubview(retreatButton)
        retreatButton.addTarget(self, action: #selector(retreatTapped), for: .touchUpInside)
        
        NSLayoutConstraint.activate([
            retreatButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            retreatButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16)
        ])
    }
    
    func setupGameUI() {
        // Game Container
        gameContainerView.backgroundColor = .clear
        gameContainerView.clipsToBounds = true
        view.addSubview(gameContainerView)
        gameContainerView.translatesAutoresizingMaskIntoConstraints = false
        
        // Mode Label
        modeLabel.text = gameMode.displayName
        modeLabel.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        modeLabel.textColor = gameMode == .chaos ? UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 1.0) : .white
        modeLabel.textAlignment = .center
        modeLabel.layer.shadowColor = UIColor.black.cgColor
        modeLabel.layer.shadowOpacity = 0.8
        modeLabel.layer.shadowOffset = CGSize(width: 0, height: 2)
        modeLabel.layer.shadowRadius = 4
        
        view.addSubview(modeLabel)
        modeLabel.translatesAutoresizingMaskIntoConstraints = false
        
        // Score Label
        scoreLabel.text = "Score: 0"
        scoreLabel.font = UIFont.boldSystemFont(ofSize: 24)
        scoreLabel.textColor = .white
        scoreLabel.textAlignment = .center
        scoreLabel.layer.shadowColor = UIColor.black.cgColor
        scoreLabel.layer.shadowOpacity = 0.8
        scoreLabel.layer.shadowOffset = CGSize(width: 0, height: 2)
        scoreLabel.layer.shadowRadius = 4
        
        view.addSubview(scoreLabel)
        scoreLabel.translatesAutoresizingMaskIntoConstraints = false
        
        // Multiplier Label (for Chaos Mode) - Shows score multiplier
        if gameMode == .chaos {
            multiplierLabel.text = "x\(gameMode.scoreMultiplier) Score"
            multiplierLabel.font = UIFont.boldSystemFont(ofSize: 16)
            multiplierLabel.textColor = UIColor(red: 1.0, green: 0.8, blue: 0.0, alpha: 1.0)
            multiplierLabel.textAlignment = .left
            multiplierLabel.layer.shadowColor = UIColor.black.cgColor
            multiplierLabel.layer.shadowOpacity = 0.8
            multiplierLabel.layer.shadowOffset = CGSize(width: 0, height: 2)
            multiplierLabel.layer.shadowRadius = 4
            
            view.addSubview(multiplierLabel)
            multiplierLabel.translatesAutoresizingMaskIntoConstraints = false
        }
        
        // Timer Label (below score)
        timerLabel.text = "00:00"
        timerLabel.font = UIFont.monospacedSystemFont(ofSize: 18, weight: .bold)
        timerLabel.textColor = .white
        timerLabel.textAlignment = .center
        timerLabel.layer.shadowColor = UIColor.black.cgColor
        timerLabel.layer.shadowOpacity = 0.8
        timerLabel.layer.shadowOffset = CGSize(width: 0, height: 2)
        timerLabel.layer.shadowRadius = 4
        
        view.addSubview(timerLabel)
        timerLabel.translatesAutoresizingMaskIntoConstraints = false
        
        // Vitality Label
        vitalityLabel.text = "❤️ 3"
        vitalityLabel.font = UIFont.boldSystemFont(ofSize: 22)
        vitalityLabel.textColor = .white
        vitalityLabel.textAlignment = .center
        vitalityLabel.layer.shadowColor = UIColor.black.cgColor
        vitalityLabel.layer.shadowOpacity = 0.8
        vitalityLabel.layer.shadowOffset = CGSize(width: 0, height: 2)
        vitalityLabel.layer.shadowRadius = 4
        
        view.addSubview(vitalityLabel)
        vitalityLabel.translatesAutoresizingMaskIntoConstraints = false
        
        // Numeral Buttons Container
        numeralButtonsContainer.backgroundColor = UIColor(white: 0, alpha: 0.4)
        numeralButtonsContainer.layer.cornerRadius = 20
        view.addSubview(numeralButtonsContainer)
        numeralButtonsContainer.translatesAutoresizingMaskIntoConstraints = false
        
        let timerTopAnchor = gameMode == .chaos ? multiplierLabel.bottomAnchor : scoreLabel.bottomAnchor
        
        var constraints: [NSLayoutConstraint] = [
            modeLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            modeLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            scoreLabel.topAnchor.constraint(equalTo: modeLabel.bottomAnchor, constant: 8),
            scoreLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            timerLabel.topAnchor.constraint(equalTo: timerTopAnchor, constant: 8),
            timerLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            vitalityLabel.centerYAnchor.constraint(equalTo: scoreLabel.centerYAnchor),
            vitalityLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            gameContainerView.topAnchor.constraint(equalTo: timerLabel.bottomAnchor, constant: 20),
            gameContainerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            gameContainerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            gameContainerView.bottomAnchor.constraint(equalTo: numeralButtonsContainer.topAnchor, constant: -20),
            
            numeralButtonsContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            numeralButtonsContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            numeralButtonsContainer.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            numeralButtonsContainer.heightAnchor.constraint(equalToConstant: determineButtonContainerHeight())
        ]
        
        // Add multiplier label constraints if in chaos mode
        if gameMode == .chaos {
            constraints.append(contentsOf: [
                multiplierLabel.topAnchor.constraint(equalTo: scoreLabel.bottomAnchor, constant: 4),
                multiplierLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor)
            ])
        }
        
        NSLayoutConstraint.activate(constraints)
    }
    
    func determineButtonContainerHeight() -> CGFloat {
        let isIPad = view.traitCollection.userInterfaceIdiom == .pad
        return isIPad ? 180 : 140
    }
    
    func setupNumeralButtons() {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually
        stackView.spacing = 8
        
        numeralButtonsContainer.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: numeralButtonsContainer.topAnchor, constant: 16),
            stackView.leadingAnchor.constraint(equalTo: numeralButtonsContainer.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: numeralButtonsContainer.trailingAnchor, constant: -16),
            stackView.bottomAnchor.constraint(equalTo: numeralButtonsContainer.bottomAnchor, constant: -16)
        ])
        
        // Create top row (1-5)
        let topRow = UIStackView()
        topRow.axis = .horizontal
        topRow.distribution = .fillEqually
        topRow.spacing = 8
        
        // Create bottom row (6-9)
        let bottomRow = UIStackView()
        bottomRow.axis = .horizontal
        bottomRow.distribution = .fillEqually
        bottomRow.spacing = 8
        
        stackView.axis = .vertical
        stackView.addArrangedSubview(topRow)
        stackView.addArrangedSubview(bottomRow)
        
        for number in 1...9 {
            let button = UIButton()
            button.setTitle("\(number)", for: .normal)
            button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 28)
            button.backgroundColor = UIColor(red: 0.2, green: 0.5, blue: 0.8, alpha: 0.9)
            button.setTitleColor(.white, for: .normal)
            button.layer.cornerRadius = 12
            button.layer.shadowColor = UIColor.black.cgColor
            button.layer.shadowOpacity = 0.4
            button.layer.shadowOffset = CGSize(width: 0, height: 3)
            button.layer.shadowRadius = 6
            button.tag = number
            button.addTarget(self, action: #selector(numeralButtonTapped(_:)), for: .touchUpInside)
            
            // Add press animation
            button.addTarget(self, action: #selector(buttonPressed(_:)), for: .touchDown)
            button.addTarget(self, action: #selector(buttonReleased(_:)), for: [.touchUpInside, .touchUpOutside, .touchCancel])
            
            numeralButtons.append(button)
            
            if number <= 5 {
                topRow.addArrangedSubview(button)
            } else {
                bottomRow.addArrangedSubview(button)
            }
        }
    }
    
    @objc func buttonPressed(_ sender: UIButton) {
        UIView.animate(withDuration: 0.1) {
            sender.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
            sender.backgroundColor = UIColor(red: 0.3, green: 0.7, blue: 1.0, alpha: 1.0)
        }
    }
    
    @objc func buttonReleased(_ sender: UIButton) {
        UIView.animate(withDuration: 0.1) {
            sender.transform = .identity
            sender.backgroundColor = UIColor(red: 0.2, green: 0.5, blue: 0.8, alpha: 0.9)
        }
    }
    
    @objc func retreatTapped() {
        let alert = UIAlertController(title: "Leave Game", message: "Are you sure you want to quit? Your progress will be lost.", preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Quit", style: .destructive) { [weak self] _ in
            self?.navigationController?.popViewController(animated: true)
        })
        
        present(alert, animated: true)
    }
}

