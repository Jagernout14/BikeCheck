//
//  MainTabBarCoordinator.swift
//  BikeCheck
//
//  Created by Роман Пичугин on 20.12.2026.
//

final class MainTabBarCoordinator: CoordinatorProtocol {
    
    //MARK: - Public Properties
    let mainTabBarController: MainTabBarController
    
    //MARK: - Private Properties
    private let screenFactory: ScreenFactory
    
    //MARK: - Initializers
    init(screenFactory: ScreenFactory) {
        self.screenFactory = screenFactory
        self.mainTabBarController = MainTabBarController(screenFactory: screenFactory)
    }
    
    //MARK: - Public Methods
    func start() {
        
    }
}
