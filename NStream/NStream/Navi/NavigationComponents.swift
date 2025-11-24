//
//  NavigationComponents.swift
//  NStream
//
//  Created by Zhao on 2025/11/19.
//

import UIKit

class RetreatButton: UIButton {
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureAppearance()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureAppearance() {
        let config = UIImage.SymbolConfiguration(pointSize: 22, weight: .semibold)
        let image = UIImage(systemName: "arrow.left.circle.fill", withConfiguration: config)
        setImage(image, for: .normal)
        tintColor = .white
        backgroundColor = UIColor(white: 0, alpha: 0.4)
        layer.cornerRadius = 22
        
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.3
        layer.shadowOffset = CGSize(width: 0, height: 2)
        layer.shadowRadius = 4
        
        translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            widthAnchor.constraint(equalToConstant: 44),
            heightAnchor.constraint(equalToConstant: 44)
        ])
    }
}

class PanoramicBackgroundView: UIView {
    let imageView = UIImageView()
    let overlayView = UIView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureComponents()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureComponents() {
        imageView.image = UIImage(named: "forStream")
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        addSubview(imageView)
        imageView.anchorToSuperview()
        
        overlayView.backgroundColor = UIColor.black.withAlphaComponent(0.3)
        addSubview(overlayView)
        overlayView.anchorToSuperview()
    }
}

