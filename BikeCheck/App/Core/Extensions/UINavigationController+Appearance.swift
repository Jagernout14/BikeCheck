//
//  UINavigationController+Appearance.swift
//  BikeCheck
//
//  Created by Роман Пичугин on 20.12.2026.
//

import UIKit

extension UINavigationController {
    func setupAppearance() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .bcBackground
        appearance.shadowColor = .clear
        appearance.titleTextAttributes = [.foregroundColor: UIColor.bcTextMain]
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor.bcTextMain]
        
        navigationBar.standardAppearance = appearance
        navigationBar.scrollEdgeAppearance = appearance
        navigationBar.tintColor = .bcAccent
        navigationBar.prefersLargeTitles = true
    }
}
