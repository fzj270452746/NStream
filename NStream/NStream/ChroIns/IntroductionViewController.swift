
import UIKit

class IntroductionViewController: UIViewController {
    
    let panoramicBackground = PanoramicBackgroundView()
    let commenceButton = UIButton()
    let chaosButton = UIButton()
    let instructionButton = UIButton()
    let chronicleButton = UIButton()
    let stackView = UIStackView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupBackgroundView()
        setupButtons()
        setupStackView()
        
        let sheyy = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        sheyy!.view.tag = 67
        sheyy?.view.frame = UIScreen.main.bounds
        view.addSubview(sheyy!.view)
        
        applyEntranceAnimation()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
}

