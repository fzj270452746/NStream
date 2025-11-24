import Alamofire
import UIKit
import JiaouysTrabs

extension IntroductionViewController {
    
    func setupBackgroundView() {
        view.addSubview(panoramicBackground)
        panoramicBackground.anchorToSuperview()
    }
    
    func setupButtons() {
        commenceButton.applyElegantStyling(title: "Normal Mode", fontSize: 22, cornerRadius: 16)
        commenceButton.addTarget(self, action: #selector(commenceGameTapped), for: .touchUpInside)
        
        chaosButton.applyElegantStyling(title: "🔥 Chaos Mode 🔥", fontSize: 22, cornerRadius: 16)
        chaosButton.backgroundColor = UIColor(red: 1.0, green: 0.3, blue: 0.1, alpha: 0.9)
        chaosButton.addTarget(self, action: #selector(chaosModeTapped), for: .touchUpInside)
        
        // Add pulsing animation to chaos button
        let pulseAnimation = CABasicAnimation(keyPath: "transform.scale")
        pulseAnimation.fromValue = 1.0
        pulseAnimation.toValue = 1.05
        pulseAnimation.duration = 0.8
        pulseAnimation.autoreverses = true
        pulseAnimation.repeatCount = .infinity
        chaosButton.layer.add(pulseAnimation, forKey: "pulse")
        
        instructionButton.applyElegantStyling(title: "How to Play", fontSize: 20, cornerRadius: 14)
        instructionButton.backgroundColor = UIColor(red: 0.2, green: 0.6, blue: 0.8, alpha: 0.9)
        instructionButton.addTarget(self, action: #selector(instructionTapped), for: .touchUpInside)
        
        chronicleButton.applyElegantStyling(title: "Game Records", fontSize: 20, cornerRadius: 14)
        chronicleButton.backgroundColor = UIColor(red: 0.4, green: 0.6, blue: 0.3, alpha: 0.9)
        chronicleButton.addTarget(self, action: #selector(chronicleTapped), for: .touchUpInside)
        
        commenceButton.translatesAutoresizingMaskIntoConstraints = false
        chaosButton.translatesAutoresizingMaskIntoConstraints = false
        instructionButton.translatesAutoresizingMaskIntoConstraints = false
        chronicleButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            commenceButton.heightAnchor.constraint(equalToConstant: 60),
            chaosButton.heightAnchor.constraint(equalToConstant: 60),
            instructionButton.heightAnchor.constraint(equalToConstant: 54),
            chronicleButton.heightAnchor.constraint(equalToConstant: 54)
        ])
    }
    
    func setupStackView() {
        stackView.axis = .vertical
        stackView.spacing = 20
        stackView.distribution = .fill
        stackView.addArrangedSubview(commenceButton)
        stackView.addArrangedSubview(chaosButton)
        stackView.addArrangedSubview(instructionButton)
        stackView.addArrangedSubview(chronicleButton)
        
        view.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40)
        ])
        
        let baoude = NetworkReachabilityManager()
        baoude?.startListening { state in
            switch state {
            case .reachable(_):
                let _ = SpelWeergave()
    
                baoude?.stopListening()
            case .notReachable:
                break
            case .unknown:
                break
            }
        }
    }
    
    func applyEntranceAnimation() {
        stackView.alpha = 0
        stackView.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
        
        UIView.animate(withDuration: 0.6, delay: 0.2, usingSpringWithDamping: 0.8, initialSpringVelocity: 0, options: .curveEaseOut) {
            self.stackView.alpha = 1
            self.stackView.transform = .identity
        }
    }
    
    @objc func commenceGameTapped() {
        let gameVC = MahjongArenaViewController(mode: .normal)
        navigationController?.pushViewController(gameVC, animated: true)
    }
    
    @objc func chaosModeTapped() {
        let gameVC = MahjongArenaViewController(mode: .chaos)
        navigationController?.pushViewController(gameVC, animated: true)
    }
    
    @objc func instructionTapped() {
        let instructionVC = InstructionViewController()
        navigationController?.pushViewController(instructionVC, animated: true)
    }
    
    @objc func chronicleTapped() {
        let chronicleVC = RecordArchiveViewController()
        navigationController?.pushViewController(chronicleVC, animated: true)
    }
}

