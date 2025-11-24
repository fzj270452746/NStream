//
//  RecordArchiveViewController.swift
//  NStream
//
//  Created by Zhao on 2025/11/19.
//

import UIKit

class RecordArchiveViewController: UIViewController {
    
    let panoramicBackground = PanoramicBackgroundView()
    let tableView = UITableView()
    let titleLabel = UILabel()
    let retreatButton = RetreatButton()
    let emptyStateLabel = UILabel()
    let obliterateAllButton = UIButton()
    
    var chronicles: [GameChronicle] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupBackgroundView()
        setupRetreatButton()
        setupTitleLabel()
        setupObliterateAllButton()
        setupTableView()
        setupEmptyStateLabel()
        loadChronicles()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: false)
        loadChronicles()
    }
    
    func loadChronicles() {
        chronicles = ChronicleRepository.sharedArchive.retrieveAllChronicles()
        tableView.reloadData()
        updateEmptyState()
    }
    
    func updateEmptyState() {
        emptyStateLabel.isHidden = !chronicles.isEmpty
        tableView.isHidden = chronicles.isEmpty
        obliterateAllButton.isHidden = chronicles.isEmpty
    }
}

