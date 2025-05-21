//
//  EventNavigationView.swift
//  MyEscape
//
//  Created by Kshitij on 04/08/23.
//

import UIKit

class EventNavigationView: UIView {
    private var titleLabel: UILabel!
    private var subtitleLabel: UILabel!
    private var backButton: UIButton!
    private var containerView: UIView!
    private var stackView: UIStackView!
    private var rightButton: UIButton!
    
    var onBackAction: (() -> Void)?
    var onRightTapAction: (() -> Void)?
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        initializeUI()
        addConstraints()
    }
    
    func setup(title: String, subtitle: String, shouldShowSubtitle: Bool = true, rightButtonWithImage: String? = nil) {
        titleLabel.text = title
        subtitleLabel.text = subtitle
        if shouldShowSubtitle == false {
            subtitleLabel.isHidden = true
        }
        if let rightBtnImage = rightButtonWithImage {
            createRightButtonWith(image: rightBtnImage)
            addRightButtonConstraint()
        }
    }
    private func createRightButtonWith(image: String) {
        rightButton = .init(frame: .zero)
        rightButton.translatesAutoresizingMaskIntoConstraints = false
        rightButton.setImage(UIImage(named: image), for: .normal)
        rightButton.addTarget(self, action: #selector(rightButtonTapped), for: .touchUpInside)
        containerView.addSubview(rightButton)
    }
    
    @objc private func backTapped() {
        onBackAction?()
    }
    @objc private func rightButtonTapped() {
        onRightTapAction?()
    }
}

private extension EventNavigationView {
    func initializeUI() {
        translatesAutoresizingMaskIntoConstraints = false
        
        containerView = .init(frame: .zero)
        containerView.translatesAutoresizingMaskIntoConstraints = false
        containerView.backgroundColor = .clear
        addSubview(containerView)
        
        titleLabel = .init(frame: .zero)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.font = .systemFont(ofSize: 20, weight: .semibold)
        titleLabel.textColor = .white
        
        subtitleLabel = .init(frame: .zero)
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        subtitleLabel.font = .systemFont(ofSize: 18, weight: .regular)
        subtitleLabel.textColor = .white.withAlphaComponent(0.7)
        
        backButton = .init(frame: .zero)
        backButton.translatesAutoresizingMaskIntoConstraints = false
        backButton.setImage(UIImage(named: "Chevron"), for: .normal)
        backButton.addTarget(self, action: #selector(backTapped), for: .touchUpInside)
        containerView.addSubview(backButton)
        
        stackView = .init(frame: .zero)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.distribution = .fill
        stackView.axis = .vertical
        containerView.addSubview(stackView)
        
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(subtitleLabel)
    }
    
    func addConstraints() {
        containerView.pinToSuperview()
        
        NSLayoutConstraint.activate([
            backButton.heightAnchor.constraint(equalToConstant: 24),
            backButton.widthAnchor.constraint(equalToConstant: 24),
            backButton.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            backButton.centerYAnchor.constraint(equalTo: containerView.centerYAnchor)
        ])
        
        NSLayoutConstraint.activate([
            stackView.leadingAnchor.constraint(equalTo: backButton.trailingAnchor, constant: 10),
            stackView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor)
        ])
    }
    
    private func addRightButtonConstraint() {
        NSLayoutConstraint.activate([
            rightButton.heightAnchor.constraint(equalToConstant: 24),
            rightButton.widthAnchor.constraint(equalToConstant: 24),
            rightButton.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -10),
            rightButton.centerYAnchor.constraint(equalTo: containerView.centerYAnchor)
        ])
    }
}
