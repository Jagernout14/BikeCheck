//
//  LoadingDisplayable.swift
//  BikeCheck
//
//  Created by Роман Пичугин on 11.12.2026.
//

import UIKit

protocol LoadingDisplayable: UIView {
    
    var loadingView: LoadingView { get }
}

extension LoadingDisplayable {
    func addLoadingView() {
        loadingView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(loadingView)
        
        NSLayoutConstraint.activate([
            loadingView.topAnchor.constraint(equalTo: topAnchor),
            loadingView.bottomAnchor.constraint(equalTo: bottomAnchor),
            loadingView.leadingAnchor.constraint(equalTo: leadingAnchor),
            loadingView.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])
    }
    
    func setLoading(isLoading: Bool) {
        isLoading ? loadingView.show() : loadingView.hide()
    }
}
