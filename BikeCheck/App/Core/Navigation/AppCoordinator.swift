//
//  AppCoordinator.swift
//  BikeCheck
//
//  Created by Роман Пичугин on 08.11.2026.
//

import UIKit

final class AppCoordinator: CoordinatorProtocol {
    
    // MARK: - Private Properties
    private let window: UIWindow
    private let tokenStorage: TokenStorageProtocol
    private let selectedBikeStorage: SelectedBikeStorageProtocol
    private let screenFactory: ScreenFactory
    private var mainTabBarCoordinator: MainTabBarCoordinator?
    
    // MARK: - Initializers
    init(window: UIWindow, tokenStorage: TokenStorageProtocol, screenFactory: ScreenFactory, selectedBikeStorage: SelectedBikeStorageProtocol) {
        self.window = window
        self.tokenStorage = tokenStorage
        self.selectedBikeStorage = selectedBikeStorage
        self.screenFactory = screenFactory
    }
    
    // MARK: - Public Methods
    func start() {
        if tokenStorage.token != nil {
            showMain()
        } else {
            showLogin()
        }
    }
    
    // MARK: - Private Methods
    private func showLogin() {
        let viewController = screenFactory.makeLoginScreen()
        viewController.onLoginSuccess = { [weak self] in
            self?.showMain()
        }
        setRoot(viewController)
    }
    
    private func showMain() {
        let coordinator = MainTabBarCoordinator(screenFactory: screenFactory)
        mainTabBarCoordinator = coordinator
        coordinator.start()
        coordinator.mainTabBarController.onLogout = { [weak self] in
            guard let self else { return }
            do {
                try self.tokenStorage.clear()
            } catch {
                print(error.localizedDescription)
            }
            selectedBikeStorage.clear()
            mainTabBarCoordinator = nil
            self.showLogin()
        }
        setRoot(coordinator.mainTabBarController)
    }
    
    private func setRoot(_ viewController: UIViewController) {
        window.rootViewController = viewController
        //TODO: - не забыть добавить анимацию
    }
}
