//
//  MahjongTileView.swift
//  NStream
//
//  Created by Zhao on 2025/11/19.
//

import UIKit

class MahjongTileView: UIView {
    let vitalityData: MahjongVitality
    let tileImageView = UIImageView()
    
    init(vitality: MahjongVitality) {
        self.vitalityData = vitality
        super.init(frame: .zero)
        configureAppearance()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureAppearance() {
        tileImageView.image = vitalityData.fetchTileImage()
        tileImageView.contentMode = .scaleAspectFill
        tileImageView.layer.cornerRadius = 5
        tileImageView.clipsToBounds = true
        addSubview(tileImageView)
        
        // Add shadow for depth
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.3
        layer.shadowOffset = CGSize(width: 0, height: 2)
        layer.shadowRadius = 4
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        // Use frame-based layout for better performance and compatibility
        tileImageView.frame = bounds
    }
    
    func animateDismissal(completion: @escaping () -> Void) {
        UIView.animate(withDuration: 0.3, animations: {
            self.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
            self.alpha = 0
        }) { _ in
            completion()
        }
    }
    
    func animateShakeAndDisappear(completion: @escaping () -> Void) {
        // Create shake animation
        let shakeAnimation = CAKeyframeAnimation(keyPath: "transform.rotation")
        shakeAnimation.values = [0, -0.15, 0.15, -0.15, 0.15, -0.1, 0.1, 0]
        shakeAnimation.keyTimes = [0, 0.125, 0.25, 0.375, 0.5, 0.625, 0.75, 1]
        shakeAnimation.duration = 0.4
        
        layer.add(shakeAnimation, forKey: "shake")
        
        // Fade out and scale down after shaking
        UIView.animate(withDuration: 0.3, delay: 0.35, options: .curveEaseIn, animations: {
            self.alpha = 0
            self.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
        }) { _ in
            completion()
        }
    }
}

