//
//  BikeDetailViewModel.swift
//  BikeCheck
//
//  Created by Роман Пичугин on 12.11.2026.
//

import Foundation

final class BikeDetailViewModel {
    
    // MARK: - Public Properties
    private(set) var bike: BikeDetail?
    var components: [Component] { bike?.components ?? [] }
    
    // MARK: - Private Properties
    private let client: NetworkClient
    private let bikeId: Int
    
    //MARK: - Callbacks
    var onLoading: ((Bool) -> Void)?
    var onError: ((String) -> Void)?
    var onUpdate: (() -> Void)?
    var onComponentDeleted: (() -> Void)?
    var onBikeDeleted: (() -> Void)?
    var onBikeRenamed: (() -> Void)?
    
    // MARK: - Initializers
    init(client: NetworkClient, bikeId: Int) {
        self.client = client
        self.bikeId = bikeId
    }
    
    // MARK: - Public Methods
    func load() {
        onLoading?(true)
        Task { [weak self] in
            guard let self else { return }
            defer { onLoading?(false) }
            do {
                let bike: BikeDetail = try await client.request(BikeEndpoint.get(id: bikeId))
                self.bike = bike
                onUpdate?()
            } catch {
                onError?((error as? NetworkError)?.userMessage ?? "Что-то пошло не так. Попробуйте еще раз")
            }
        }
    }
    
    func delete(componentId: Int) {
        onLoading?(true)
        Task { [weak self] in
            guard let self else { return }
            defer { onLoading?(false) }
            do {
                try await client.send(ComponentsEndpoint.remove(id: componentId))
                load()
                onComponentDeleted?()
            } catch {
                onError?((error as? NetworkError)?.userMessage ?? "Не получилось удалить компонент, попробуйте еще раз")
            }
        }
    }
    
    func deleteBike() {
        onLoading?(true)
        Task { [weak self] in
            guard let self else { return }
            defer { onLoading?(false) }
            do {
                try await client.send(BikeEndpoint.delete(id: bikeId))
                onBikeDeleted?()
            } catch {
                onError?((error as? NetworkError)?.userMessage ?? "Не удалось удалить велосипед, попробуйте снова")
            }
        }
    }
    
    func renameBike(name: String) {
        let newName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !newName.isEmpty else {
            onError?("Неверное имя велосипеда")
            return
        }
        onLoading?(true)
        Task { [weak self] in
            guard let self else { return }
            defer { onLoading?(false) }
            do {
                let updatedBike = UpdateBike(name: newName, photoUrl: nil)
                try await client.send(BikeEndpoint.update(id: bikeId, updatedBike))
                load()
                onBikeRenamed?()
            } catch {
                onError?((error as? NetworkError)?.userMessage ?? "Не удалось переименовать велосипед")
            }
        }
    }
}
