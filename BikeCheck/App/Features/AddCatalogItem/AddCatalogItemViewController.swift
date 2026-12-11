//
//  AddCatalogItemViewController.swift
//  BikeCheck
//
//  Created by Роман Пичугин on 09.12.2026.
//

import UIKit

final class AddCatalogItemViewController: UIViewController {
    
    //MARK: - Private Properties
    private let viewModel: AddCatalogItemViewModel
    private let addCatalogItemView = AddCatalogItemView()
    
    //MARK: - Callbacks
    var onCreatedItem: ((Int) -> Void)?
    
    //MARK: - Initializers
    init(viewModel: AddCatalogItemViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: - Override Methods
    override func loadView() {
        view = addCatalogItemView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavigationBar()
        bind()
    }
    
    //MARK: - Private Methods
    private func bind() {
        addCatalogItemView.onBrandChanged = { [weak self] brand in
            self?.viewModel.brand = brand
        }
        
        addCatalogItemView.onCategoryChanged = { [weak self] category in
            self?.viewModel.category = category
        }
        
        addCatalogItemView.onNameChanged = { [weak self] name in
            self?.viewModel.name = name
        }
        
        addCatalogItemView.onWeightChanged = { [weak self] weight in
            self?.viewModel.weightText = weight
        }
        
        addCatalogItemView.onNeedsServiceChanged = { [weak self] isNeeded in
            self?.viewModel.needsService = isNeeded
        }
        
        addCatalogItemView.onSaveButtonTapped = { [weak self] in
            self?.viewModel.create()
        }
        
        viewModel.onError = { [weak self] text in
            guard let self else { return }
            let alert = UIAlertController(title: "Ошибка", message: text, preferredStyle: .alert)
            let action = UIAlertAction(title: "OK", style: .cancel)
            alert.addAction(action)
            present(alert, animated: true)
        }
        
        viewModel.onLoading = { [weak self] isLoading in
            self?.addCatalogItemView.setLoading(isLoading: isLoading)
        }
        
        viewModel.onSaveEnabledChange = { [weak self] isEnabled in
            self?.addCatalogItemView.setSaveButtonEnabled(isEnabled: isEnabled)
        }
        
        viewModel.onCreated = { [weak self] id in
            self?.onCreatedItem?(id)
        }
    }
    
    private func setupNavigationBar() {
        title = "Новая деталь"
        navigationItem.largeTitleDisplayMode = .never
    }
}
