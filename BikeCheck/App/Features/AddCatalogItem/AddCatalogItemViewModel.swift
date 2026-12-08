//
//  AddCatalogItemViewModel.swift
//  BikeCheck
//
//  Created by Роман Пичугин on 08.12.2026.
//

import Foundation

final class AddCatalogItemViewModel {
    
    //MARK: - Public Properties
    var name = "" {
        didSet { validateForm() }
    }
    var brand = ""
    var category: ComponentCategory? {
        didSet { validateForm() }
    }
    var weightText = "" {
        didSet { validateForm() }
    }
    var needsService = true
    
    //MARK: - Private properties
    private let client: NetworkClient
    private var isLoading = false
    
    private var trimmedName: String {
        name.trimmingCharacters(in: .whitespaces)
    }
    
    private var brandValue: String? {
        let trimmed = brand.trimmingCharacters(in: .whitespaces)
        return trimmed.isEmpty ? nil : trimmed
    }
    
    private var weightValue: Int? {
        let trimmed = weightText.trimmingCharacters(in: .whitespaces)
        guard let number = Int(trimmed), (0...100_000).contains(number) else {
            return nil
        }
        return number
    }
    
    //MARK: - Callbacks
    var onCreated: ((Int) -> Void)?
    var onLoading: ((Bool) -> Void)?
    var onError: ((String) -> Void)?
    var onSaveEnabledChange: ((Bool) -> Void)?
    
    //MARK: - Initializers
    init(client: NetworkClient) {
        self.client = client
    }
    
    //MARK: - Private Methods
    private func validateForm() {
        let isNameValid = !trimmedName.isEmpty
        let isCategorySelected = category != nil
        let isWeightValid = weightText.trimmingCharacters(in: .whitespaces).isEmpty || weightValue != nil
        onSaveEnabledChange?(isNameValid && isCategorySelected && isWeightValid)
    }
}
