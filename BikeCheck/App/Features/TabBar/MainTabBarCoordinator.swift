//
//  MainTabBarCoordinator.swift
//  BikeCheck
//
//  Created by Роман Пичугин on 20.12.2026.
//

import UIKit

final class MainTabBarCoordinator: CoordinatorProtocol {
    
    //MARK: - Public Properties
    let mainTabBarController: MainTabBarController
    
    //MARK: - Private Properties
    private let garageCoordinator: GarageCoordinator
    private let historyCoordinator: HistoryCoordinator
    
    //MARK: - Callbacks
    var onLogout: (() -> Void)?
    
    //MARK: - Initializers
    init(screenFactory: ScreenFactory) {
        self.mainTabBarController = MainTabBarController()
        self.garageCoordinator = GarageCoordinator(screenFactory: screenFactory)
        self.historyCoordinator = HistoryCoordinator(screenFactory: screenFactory)
    }
    
    //MARK: - Public Methods
    func start() {
        garageCoordinator.start()
        historyCoordinator.start()
        garageCoordinator.navigationController.tabBarItem = UITabBarItem(
            title: "Гараж",
            image: UIImage(systemName: "bicycle"),
            selectedImage: nil
        )
        historyCoordinator.navigationController.tabBarItem = UITabBarItem(
            title: "История",
            image: UIImage(systemName: "wrench.and.screwdriver"),
            selectedImage: nil
        )
        
        mainTabBarController.viewControllers = [garageCoordinator.navigationController, historyCoordinator.navigationController]
        
        garageCoordinator.onLogout = { [weak self] in
            self?.onLogout?()
        }
    }
}
