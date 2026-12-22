//
//  HistoryCoordinator.swift
//  BikeCheck
//
//  Created by Роман Пичугин on 20.12.2026.
//

import UIKit

final class HistoryCoordinator: CoordinatorProtocol {
    
    //MARK: - Public Properties
    let navigationController: UINavigationController
    
    //MARK: - Private Properties
    private let screenFactory: ScreenFactory
    
    //MARK: - Initializers
    init(screenFactory: ScreenFactory) {
        self.screenFactory = screenFactory
        self.navigationController = UINavigationController()
        self.navigationController.setupAppearance()
    }
    
    //MARK: - Public Methods
    func start() {
        let historyViewController = screenFactory.makeHistoryScreen()
        historyViewController.onServiceTapped = { [weak self, weak historyViewController] display in
            guard let self, let historyViewController else { return }
            openServiceDetailScreen(display: display, source: historyViewController)
        }
        navigationController.setViewControllers([historyViewController], animated: false)
    }
    
    //MARK: - Private Methods
    private func openServiceDetailScreen(display: ServiceDetailDisplay, source: UIViewController) {
        let serviceDetailViewController = screenFactory.makeServiceDetailScreen(with: display)
        let serviceDetailNavigationController = UINavigationController(rootViewController: serviceDetailViewController)
        serviceDetailNavigationController.setupAppearance()
        source.present(serviceDetailNavigationController, animated: true)
    }
}
