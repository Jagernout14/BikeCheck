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
    
    //MARK: - Initializers
    init(client: NetworkClient) {
        self.client = client
    }
    
    //MARK: - Public Methods
    func makeAddBikeScreen() -> AddBikeViewController {
        let vm = AddBikeViewModel(client: client)
        let vc = AddBikeViewController(viewModel: vm)
        return vc
    }
}
