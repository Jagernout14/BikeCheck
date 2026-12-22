//
//  ScreenFactory.swift
//  BikeCheck
//
//  Created by Роман Пичугин on 17.12.2026.
//

import UIKit

final class ScreenFactory {
    //MARK: - Private Properties
    private let client: NetworkClient
    private let selectedBikeStorage: SelectedBikeStorageProtocol
    private let tokenStorage: TokenStorageProtocol
    
    //MARK: - Initializers
    init(client: NetworkClient, selectedBikeStorage: SelectedBikeStorageProtocol, tokenStorage: TokenStorageProtocol) {
        self.client = client
        self.selectedBikeStorage = selectedBikeStorage
        self.tokenStorage = tokenStorage
    }
    
    //MARK: - Public Methods
    func makeLoginScreen() -> LoginViewController {
        let vm = LoginViewModel(client: client, tokenStorage: tokenStorage)
        let vc = LoginViewController(viewModel: vm)
        return vc
    }
    
    func makeGarageScreen() -> GarageViewController {
        let vm = GarageViewModel(client: client, selectedBikeStorage: selectedBikeStorage)
        let vc = GarageViewController(viewModel: vm)
        return vc
    }
    
    func makeHistoryScreen() -> HistoryViewController {
        let vm = HistoryViewModel(client: client)
        let vc = HistoryViewController(viewModel: vm)
        return vc
    }
    
    func makeAddBikeScreen() -> AddBikeViewController {
        let vm = AddBikeViewModel(client: client)
        let vc = AddBikeViewController(viewModel: vm)
        return vc
    }
    
    func makeBikeDetailScreen(with bikeId: Int) -> BikeDetailViewController {
        let vm = BikeDetailViewModel(client: client, bikeId: bikeId)
        let vc = BikeDetailViewController(viewModel: vm)
        return vc
    }
    
    func makeCatalogScreen(with bikeId: Int) -> CatalogViewController {
        let vm = CatalogViewModel(client: client, bikeId: bikeId)
        let vc = CatalogViewController(viewModel: vm)
        return vc
    }
    
    func makeComponentScreen(with componentId: Int) -> ComponentViewController {
        let vm = ComponentViewModel(client: client, componentId: componentId)
        let vc = ComponentViewController(viewModel: vm)
        return vc
    }
    
    func makeAddCatalogItemScreen() -> AddCatalogItemViewController {
        let vm = AddCatalogItemViewModel(client: client)
        let vc = AddCatalogItemViewController(viewModel: vm)
        return vc
    }
    
    func makeAddServiceScreen(with componentId: Int) -> AddServiceViewController {
        let vm = AddServiceViewModel(client: client, componentId: componentId)
        let vc = AddServiceViewController(viewModel: vm)
        return vc
    }
    
    func makeServiceDetailScreen(with serviceDetailDisplay: ServiceDetailDisplay) -> ServiceDetailViewController {
        ServiceDetailViewController(serviceDetailDisplay: serviceDetailDisplay)
    }
}
