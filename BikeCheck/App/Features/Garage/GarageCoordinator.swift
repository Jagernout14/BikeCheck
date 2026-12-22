//
//  GarageCoordinator.swift
//  BikeCheck
//
//  Created by Роман Пичугин on 20.12.2026.
//

import UIKit

final class GarageCoordinator: CoordinatorProtocol {
    
    //MARK: - Public Properties
    let navigationController: UINavigationController
    
    //MARK: - Private Properties
    private let screenFactory: ScreenFactory
    
    //MARK: - Callbacks
    var onLogout: (() -> Void)?
    
    //MARK: - Initializers
    init(screenFactory: ScreenFactory) {
        self.screenFactory = screenFactory
        self.navigationController = UINavigationController()
        self.navigationController.setupAppearance()
    }
    
    //MARK: - Public Methods
    func start() {
        let garageViewController = screenFactory.makeGarageScreen()
        garageViewController.onLogoutTapped = { [weak self] in
            self?.onLogout?()
        }
        
        garageViewController.onBikeDetailTapped = { [weak self, weak garageViewController] bikeId in
            guard let self, let garageViewController else { return }
            openBikeDetailScreen(bikeId: bikeId) {
                garageViewController.loadGarage()
            }
        }
        
        garageViewController.onAddBikeTapped = { [weak self, weak garageViewController] in
            guard let self, let garageViewController else { return }
            openAddBikeScreen(source: garageViewController) { bikeId in
                garageViewController.bikeCreated(id: bikeId)
            }
        }
        
        navigationController.setViewControllers([garageViewController], animated: false)
    }
    
    //MARK: - Private Methods
    private func openBikeDetailScreen(bikeId: Int, onBikeChanged: @escaping () -> Void) {
        let bikeViewController = screenFactory.makeBikeDetailScreen(with: bikeId)
        bikeViewController.onAddTapped = { [weak self, weak bikeViewController] in
            guard let self, let bikeViewController else { return }
            openCatalogScreen(bikeId: bikeId, source: bikeViewController) { [weak bikeViewController] in
                bikeViewController?.loadBike()
                onBikeChanged()
            }
        }
        
        bikeViewController.onComponentTapped = { [weak self] componentId in
            guard let self else { return }
            openComponentScreen(componentId: componentId)
        }
        
        bikeViewController.onComponentDeleted = {
            onBikeChanged()
        }
        
        bikeViewController.onBikeRenamed = {
            onBikeChanged()
        }
        
        bikeViewController.onBikeDeleted = { [weak self] in
            guard let self else { return }
            navigationController.popViewController(animated: true)
            onBikeChanged()
        }
        
        navigationController.pushViewController(bikeViewController, animated: true)
    }
    
    private func openCatalogScreen(bikeId: Int, source: UIViewController, onInstalled: @escaping () -> Void) {
        let catalogViewController = screenFactory.makeCatalogScreen(with: bikeId)
        let catalogNavigationController = UINavigationController(rootViewController: catalogViewController)
        catalogNavigationController.setupAppearance()
        
        catalogViewController.onInstalledComponent = { [weak source] in
            source?.dismiss(animated: true)
            onInstalled()
        }
        
        catalogViewController.onAddButtonTapped = { [weak self, weak catalogNavigationController, weak catalogViewController] in
            guard let self, let catalogNavigationController, let catalogViewController else { return }
            self.openAddCatalogItemScreen(catalogNavigationController: catalogNavigationController) { id in
                catalogViewController.installComponent(catalogId: id)
            }
        }
        
        source.present(catalogNavigationController, animated: true)
    }
    
    private func openComponentScreen(componentId: Int) {
        let componentViewController = screenFactory.makeComponentScreen(with: componentId)
        
        componentViewController.onAddServiceTapped = { [weak self, weak componentViewController] in
            guard let self, let componentViewController else { return }
            openAddServiceScreen(source: componentViewController, componentId: componentId) { [weak componentViewController] in
                componentViewController?.loadComponent()
            }
        }
        
        componentViewController.onServiceTapped = { [weak self, weak componentViewController] display in
            guard let self, let componentViewController else { return }
            openServiceDetailScreen(display: display, source: componentViewController)
        }
        
        navigationController.pushViewController(componentViewController, animated: true)
    }
    
    private func openAddCatalogItemScreen(catalogNavigationController: UINavigationController, onCreated: @escaping (Int) -> Void) {
        let viewController = screenFactory.makeAddCatalogItemScreen()
        viewController.onCreatedItem = { id in
            onCreated(id)
        }
        catalogNavigationController.pushViewController(viewController, animated: true)
    }
    
    private func openAddBikeScreen(source: UIViewController, onCreated: @escaping (Int) -> Void) {
        let addBikeViewController = screenFactory.makeAddBikeScreen()
        let addBikeNavigationController = UINavigationController(rootViewController: addBikeViewController)
        addBikeNavigationController.setupAppearance()
        
        addBikeViewController.onBikeCreated = { [weak source] bikeId in
            source?.dismiss(animated: true)
            onCreated(bikeId)
        }
        
        source.present(addBikeNavigationController, animated: true)
    }
    
    private func openAddServiceScreen(source: UIViewController, componentId: Int, onCreated: @escaping () -> Void) {
        let addServiceViewController = screenFactory.makeAddServiceScreen(with: componentId)
        let addServiceNavigationController = UINavigationController(rootViewController: addServiceViewController)
        addServiceNavigationController.setupAppearance()
        
        addServiceViewController.onServiceCreated = { [weak source] in
            source?.dismiss(animated: true)
            onCreated()
        }
        
        source.present(addServiceNavigationController, animated: true)
    }
    
    private func openServiceDetailScreen(display: ServiceDetailDisplay, source: UIViewController) {
        let serviceDetailViewController = screenFactory.makeServiceDetailScreen(with: display)
        let serviceDetailNavigationController = UINavigationController(rootViewController: serviceDetailViewController)
        serviceDetailNavigationController.setupAppearance()
        source.present(serviceDetailNavigationController, animated: true)
    }
}
