//
//  LoadingView.swift
//  BikeCheck
//
//  Created by Роман Пичугин on 11.12.2026.
//

import UIKit

final class LoadingView: UIView {
    
    //MARK: - Private Properties
    private let backgroundView = UIView()
    private let spinner = UIActivityIndicatorView(style: .medium)
    
    //MARK: - Initializers
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: - Public Methods
    func show() {
        isHidden = false
        spinner.startAnimating()
    }
    
    func hide() {
        isHidden = true
        spinner.stopAnimating()
    }
    
    //MARK: - Private methods
    private func setupUI() {
        isHidden = true
        setupBackgroundView()
        setupSpinner()
    }
    
    private func setupBackgroundView() {
        backgroundView.backgroundColor = .systemBackground.withAlphaComponent(0.5)
        backgroundView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(backgroundView)
        
        NSLayoutConstraint.activate([
            backgroundView.leadingAnchor.constraint(equalTo: leadingAnchor),
            backgroundView.trailingAnchor.constraint(equalTo: trailingAnchor),
            backgroundView.topAnchor.constraint(equalTo: topAnchor),
            backgroundView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
    
    private func setupSpinner() {
        spinner.hidesWhenStopped = true
        spinner.translatesAutoresizingMaskIntoConstraints = false
        addSubview(spinner)
        
        spinner.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        spinner.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
    }
}
