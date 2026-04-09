//
//  PlayedIndicatorBadge.swift
//  MyEscape
//
//  Created by Alexis Pissinier on 07/04/25.
//

import UIKit

class PlayedIndicatorBadge: UIView {
    
    // MARK: - Private Properties
    private let containerView = UIView()
    private let flagImageView = UIImageView()
    private let checkmarkLabel = UILabel()
    
    // MARK: - Initialization
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    // MARK: - Setup
    private func setupUI() {
        // Container view setup
        containerView.backgroundColor = UIColor(red: 0.2, green: 0.8, blue: 0.3, alpha: 0.95)
        containerView.layer.cornerRadius = 16
        containerView.clipsToBounds = true
        containerView.layer.shadowColor = UIColor.black.cgColor
        containerView.layer.shadowOpacity = 0.3
        containerView.layer.shadowOffset = CGSize(width: 0, height: 2)
        containerView.layer.shadowRadius = 4
        
        addSubview(containerView)
        containerView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: topAnchor),
            containerView.leadingAnchor.constraint(equalTo: leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
        
        // Checkmark label setup
        checkmarkLabel.text = "✓"
        checkmarkLabel.font = UIFont.boldSystemFont(ofSize: 20)
        checkmarkLabel.textColor = .white
        checkmarkLabel.textAlignment = .center
        
        containerView.addSubview(checkmarkLabel)
        checkmarkLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            checkmarkLabel.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
            checkmarkLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            checkmarkLabel.widthAnchor.constraint(equalToConstant: 28),
            checkmarkLabel.heightAnchor.constraint(equalToConstant: 28)
        ])
    }
    
    // MARK: - Public Methods
    static func createBadge() -> PlayedIndicatorBadge {
        let badge = PlayedIndicatorBadge()
        badge.translatesAutoresizingMaskIntoConstraints = false
        badge.widthAnchor.constraint(equalToConstant: 32).isActive = true
        badge.heightAnchor.constraint(equalToConstant: 32).isActive = true
        return badge
    }
}
