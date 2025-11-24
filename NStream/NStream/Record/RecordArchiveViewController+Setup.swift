//
//  RecordArchiveViewController+Setup.swift
//  NStream
//
//  Created by Zhao on 2025/11/19.
//

import UIKit

extension RecordArchiveViewController {
    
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
    
    func setupTitleLabel() {
        titleLabel.text = "Game Records"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 32)
        titleLabel.textColor = .white
        titleLabel.textAlignment = .center
        titleLabel.layer.shadowColor = UIColor.black.cgColor
        titleLabel.layer.shadowOpacity = 0.8
        titleLabel.layer.shadowOffset = CGSize(width: 0, height: 2)
        titleLabel.layer.shadowRadius = 4
        
        view.addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: retreatButton.bottomAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }
    
    func setupObliterateAllButton() {
        obliterateAllButton.applyElegantStyling(title: "Clear All Records", fontSize: 16, cornerRadius: 12)
        obliterateAllButton.backgroundColor = UIColor(red: 0.9, green: 0.3, blue: 0.3, alpha: 0.9)
        obliterateAllButton.addTarget(self, action: #selector(obliterateAllTapped), for: .touchUpInside)
        
        view.addSubview(obliterateAllButton)
        obliterateAllButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            obliterateAllButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            obliterateAllButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            obliterateAllButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40),
            obliterateAllButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    func setupTableView() {
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(ChronicleCell.self, forCellReuseIdentifier: "ChronicleCell")
        
        view.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 24),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            tableView.bottomAnchor.constraint(equalTo: obliterateAllButton.topAnchor, constant: -20)
        ])
    }
    
    func setupEmptyStateLabel() {
        emptyStateLabel.text = "No game records yet.\nStart playing to create your first record!"
        emptyStateLabel.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        emptyStateLabel.textColor = UIColor(white: 1.0, alpha: 0.8)
        emptyStateLabel.textAlignment = .center
        emptyStateLabel.numberOfLines = 0
        emptyStateLabel.layer.shadowColor = UIColor.black.cgColor
        emptyStateLabel.layer.shadowOpacity = 0.6
        emptyStateLabel.layer.shadowOffset = CGSize(width: 0, height: 1)
        emptyStateLabel.layer.shadowRadius = 2
        emptyStateLabel.isHidden = true
        
        view.addSubview(emptyStateLabel)
        emptyStateLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            emptyStateLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyStateLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            emptyStateLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            emptyStateLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40)
        ])
    }
    
    @objc func retreatTapped() {
        navigationController?.popViewController(animated: true)
    }
    
    @objc func obliterateAllTapped() {
        let alert = UIAlertController(title: "Clear All Records", message: "Are you sure you want to delete all game records? This action cannot be undone.", preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Delete All", style: .destructive) { [weak self] _ in
            ChronicleRepository.sharedArchive.obliterateAllChronicles()
            self?.loadChronicles()
        })
        
        present(alert, animated: true)
    }
}

// MARK: - UITableViewDataSource
extension RecordArchiveViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return chronicles.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ChronicleCell", for: indexPath) as! ChronicleCell
        let chronicle = chronicles[indexPath.row]
        cell.configureWithChronicle(chronicle, rank: indexPath.row + 1)
        return cell
    }
}

// MARK: - UITableViewDelegate
extension RecordArchiveViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 130
    }
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let deleteAction = UIContextualAction(style: .destructive, title: "Delete") { [weak self] _, _, completion in
            ChronicleRepository.sharedArchive.obliterateChronicle(at: indexPath.row)
            self?.loadChronicles()
            completion(true)
        }
        deleteAction.backgroundColor = UIColor(red: 0.9, green: 0.3, blue: 0.3, alpha: 1.0)
        return UISwipeActionsConfiguration(actions: [deleteAction])
    }
}

// MARK: - ChronicleCell
class ChronicleCell: UITableViewCell {
    let containerView = UIView()
    let rankLabel = UILabel()
    let scoreLabel = UILabel()
    let durationLabel = UILabel()
    let timestampLabel = UILabel()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupCell()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupCell() {
        backgroundColor = .clear
        selectionStyle = .none
        
        containerView.backgroundColor = UIColor(white: 1, alpha: 0.15)
        containerView.layer.cornerRadius = 12
        containerView.layer.shadowColor = UIColor.black.cgColor
        containerView.layer.shadowOpacity = 0.3
        containerView.layer.shadowOffset = CGSize(width: 0, height: 2)
        containerView.layer.shadowRadius = 4
        
        contentView.addSubview(containerView)
        containerView.translatesAutoresizingMaskIntoConstraints = false
        
        rankLabel.font = UIFont.boldSystemFont(ofSize: 28)
        rankLabel.textColor = UIColor(red: 1.0, green: 0.84, blue: 0.0, alpha: 1.0)
        rankLabel.textAlignment = .center
        
        scoreLabel.font = UIFont.boldSystemFont(ofSize: 24)
        scoreLabel.textColor = .white
        
        durationLabel.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        durationLabel.textColor = UIColor(white: 1.0, alpha: 0.9)
        
        timestampLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        timestampLabel.textColor = UIColor(white: 1.0, alpha: 0.7)
        
        containerView.addSubview(rankLabel)
        containerView.addSubview(scoreLabel)
        containerView.addSubview(durationLabel)
        containerView.addSubview(timestampLabel)
        
        rankLabel.translatesAutoresizingMaskIntoConstraints = false
        scoreLabel.translatesAutoresizingMaskIntoConstraints = false
        durationLabel.translatesAutoresizingMaskIntoConstraints = false
        timestampLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            
            rankLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            rankLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            rankLabel.widthAnchor.constraint(equalToConstant: 50),
            
            scoreLabel.leadingAnchor.constraint(equalTo: rankLabel.trailingAnchor, constant: 16),
            scoreLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 16),
            
            durationLabel.leadingAnchor.constraint(equalTo: scoreLabel.leadingAnchor),
            durationLabel.topAnchor.constraint(equalTo: scoreLabel.bottomAnchor, constant: 8),
            
            timestampLabel.leadingAnchor.constraint(equalTo: scoreLabel.leadingAnchor),
            timestampLabel.topAnchor.constraint(equalTo: durationLabel.bottomAnchor, constant: 4)
        ])
    }
    
    func configureWithChronicle(_ chronicle: GameChronicle, rank: Int) {
        rankLabel.text = "#\(rank)"
        scoreLabel.text = "Score: \(chronicle.scoreAccumulation)"
        durationLabel.text = "Time: \(chronicle.formattedDuration)"
        timestampLabel.text = chronicle.formattedTimestamp
    }
}

