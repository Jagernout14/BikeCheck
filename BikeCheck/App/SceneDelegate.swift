//
//  SceneDelegate.swift
//  BikeCheck
//
//  Created by Роман Пичугин on 31.10.2026.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    
    var window: UIWindow?
    var coordinator: CoordinatorProtocol?
    
    
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        
        guard let windowScene = scene as? UIWindowScene else { return }
        
        let window = UIWindow(windowScene: windowScene)
        
        let tokenStorage: TokenStorageProtocol = KeychainTokenStorage()
        let selectedBikeStorage: SelectedBikeStorageProtocol = UserDefaultsSelectedBikeStorage()
        let client = NetworkClient(storage: tokenStorage, decoder: BikeCheckCoding.decoder)
        let screenFactory = ScreenFactory(client: client, selectedBikeStorage: selectedBikeStorage, tokenStorage: tokenStorage)
        let coordinator = AppCoordinator(window: window, tokenStorage: tokenStorage, screenFactory: screenFactory, selectedBikeStorage: selectedBikeStorage)
        self.window = window
        self.coordinator = coordinator
        coordinator.start()
        window.overrideUserInterfaceStyle = .dark
        window.makeKeyAndVisible()
    }
}
