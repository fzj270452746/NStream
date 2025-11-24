//
//  InstructionViewController+Setup.swift
//  NStream
//
//  Created by Zhao on 2025/11/19.
//

import UIKit

extension InstructionViewController {
    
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
    
    func setupScrollView() {
        view.addSubview(scrollView)
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.showsVerticalScrollIndicator = true
        scrollView.alwaysBounceVertical = true
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: retreatButton.bottomAnchor, constant: 16),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        scrollView.addSubview(contentView)
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
    }
    
    func setupContentViews() {
        titleLabel.text = "How to Play"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 32)
        titleLabel.textColor = .white
        titleLabel.textAlignment = .center
        titleLabel.layer.shadowColor = UIColor.black.cgColor
        titleLabel.layer.shadowOpacity = 0.8
        titleLabel.layer.shadowOffset = CGSize(width: 0, height: 2)
        titleLabel.layer.shadowRadius = 4
        
        contentView.addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        instructionText.backgroundColor = UIColor(white: 0, alpha: 0.5)
        instructionText.textColor = .white
        instructionText.font = UIFont.systemFont(ofSize: 17, weight: .medium)
        instructionText.isEditable = false
        instructionText.isScrollEnabled = false
        instructionText.layer.cornerRadius = 16
        instructionText.textContainerInset = UIEdgeInsets(top: 20, left: 16, bottom: 20, right: 16)
        
        let instructionContent = """
        🎮 HOW TO PLAY
        Tap number buttons to match and eliminate falling mahjong tiles.
        
        🎯 GAME MODES
        • Normal Mode: Standard gameplay
        • Chaos Mode: Fast-paced with x3 score multiplier
        
        ❤️ VITALITY
        • Start with 3 lives
        • Lose 1 life when tile reaches bottom
        • Earn +1 life every minute
        
        🏆 SCORING
        • 10 points per tile
        • Chaos Mode: x3 bonus
        • Beat your high score!
        
        Good luck!
        """
        
        instructionText.text = instructionContent
        
        contentView.addSubview(instructionText)
        instructionText.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            instructionText.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 24),
            instructionText.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            instructionText.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            instructionText.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -40)
        ])
    }
    
    @objc func retreatTapped() {
        navigationController?.popViewController(animated: true)
    }
}

