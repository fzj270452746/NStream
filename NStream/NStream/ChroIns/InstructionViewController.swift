//
//  InstructionViewController.swift
//  NStream
//
//  Created by Zhao on 2025/11/19.
//

import UIKit

class InstructionViewController: UIViewController {
    
    let panoramicBackground = PanoramicBackgroundView()
    let scrollView = UIScrollView()
    let contentView = UIView()
    let titleLabel = UILabel()
    let instructionText = UITextView()
    let retreatButton = RetreatButton()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupBackgroundView()
        setupRetreatButton()
        setupScrollView()
        setupContentViews()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
}

