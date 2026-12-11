//
//  AddCatalogItemView.swift
//  BikeCheck
//
//  Created by Роман Пичугин on 06.12.2026.
//

import UIKit

final class AddCatalogItemView: UIView {
    
    //MARK: - Private Properties
    private let nameFieldView = FormFieldView()
    private let brandFieldView = FormFieldView()
    private let categoryTitleLabel = UILabel()
    private let categoryButton = UIButton(type: .system)
    private let categoryStackView = UIStackView()
    private let chevronImageView = UIImageView()
    private let weightFieldView = FormFieldView()
    private let needsServiceContainer = UIView()
    private let needsServiceLabel = UILabel()
    private let needsServiceSwitch = UISwitch()
    private let saveButton = UIButton(type: .system)
    private let mainStackView = UIStackView()
    private let tapGesture = UITapGestureRecognizer()
    private let loadingView = LoadingView()
    
    //MARK: - Callbacks
    var onNameChanged: ((String) -> Void)?
    var onBrandChanged: ((String) -> Void)?
    var onCategoryChanged: ((ComponentCategory) -> Void)?
    var onWeightChanged: ((String) -> Void)?
    var onNeedsServiceChanged: ((Bool) -> Void)?
    var onSaveButtonTapped: (() -> Void)?
    
    //MARK: - Initializers
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: - Actions
    @objc private func toggleNeedsService() {
        onNeedsServiceChanged?(needsServiceSwitch.isOn)
    }
    
    @objc private func saveButtonTapped() {
        onSaveButtonTapped?()
    }
    
    @objc private func hideKeyboard() {
        endEditing(true)
    }
    
    //MARK: - Public Methods
    func setSaveButtonEnabled(isEnabled: Bool) {
        saveButton.isEnabled = isEnabled
        saveButton.alpha = isEnabled ? 1 : 0.5
    }
    
    func setLoading(isLoading: Bool) {
        isLoading ? loadingView.show() : loadingView.hide()
    }
    
    //MARK: - Private Methods
    private func setupUI() {
        self.backgroundColor = .bcBackground
        setupNameFieldView()
        setupBrandFieldView()
        setupCategoryFieldView()
        setupWeightFieldView()
        setupNeedsServiceView()
        setupMainStackView()
        setupSaveButton()
        setupLoadingView()
        setupTapGesture()
    }
    
    private func setupNameFieldView() {
        nameFieldView.configure(title: "Название" , placeholder: "Например, Tech 4 V4")
        nameFieldView.onTextChanged = { [weak self] title in
            self?.onNameChanged?(title)
        }
    }
    
    private func setupBrandFieldView() {
        brandFieldView.configure(title: "Бренд", placeholder: "Например, Hope")
        brandFieldView.onTextChanged = { [weak self] brand in
            self?.onBrandChanged?(brand)
        }
    }
    
    private func setupCategoryFieldView() {
        categoryTitleLabel.font = .systemFont(ofSize: 13, weight: .semibold)
        categoryTitleLabel.textColor = .bcTextSecondary
        categoryTitleLabel.text = "Категория".uppercased()
        
        var configuration = UIButton.Configuration.plain()
        configuration.baseForegroundColor = .bcTextSecondary
        configuration.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 12, bottom: 0, trailing: 0)
        configuration.background.backgroundColor = .bcCard
        configuration.background.cornerRadius = 10
        configuration.cornerStyle = .fixed
        configuration.title = "Выберите категорию"
        categoryButton.configuration = configuration
        categoryButton.contentHorizontalAlignment = .leading
        categoryButton.translatesAutoresizingMaskIntoConstraints = false
        categoryButton.heightAnchor.constraint(equalToConstant: 48).isActive = true
        
        categoryStackView.addArrangedSubview(categoryTitleLabel)
        categoryStackView.addArrangedSubview(categoryButton)
        categoryStackView.axis = .vertical
        categoryStackView.spacing = 8
        
        let actions = ComponentCategory.allCases.map { category in
            UIAction(title: category.title) { [weak self] _ in
                self?.categoryButton.configuration?.title = category.title
                self?.categoryButton.configuration?.baseForegroundColor = .bcTextMain
                self?.onCategoryChanged?(category)
            }
        }
        
        let menu = UIMenu(children: actions)
        categoryButton.menu = menu
        categoryButton.showsMenuAsPrimaryAction = true
        
        chevronImageView.image = UIImage(systemName: "chevron.up.chevron.down")
        chevronImageView.tintColor = .bcTextSecondary
        chevronImageView.translatesAutoresizingMaskIntoConstraints = false
        categoryButton.addSubview(chevronImageView)
        
        NSLayoutConstraint.activate([
            chevronImageView.trailingAnchor.constraint(equalTo: categoryButton.trailingAnchor, constant: -12),
            chevronImageView.centerYAnchor.constraint(equalTo: categoryButton.centerYAnchor)
        ])
    }
    
    private func setupWeightFieldView() {
        weightFieldView.configure(title: "Вес, г", placeholder: "Например, 410", keyboardType: .numberPad)
        weightFieldView.onTextChanged = { [weak self] weight in
            self?.onWeightChanged?(weight)
        }
    }
    
    private func setupNeedsServiceView() {
        needsServiceContainer.backgroundColor = .bcCard
        needsServiceContainer.layer.cornerRadius = 12
        needsServiceContainer.translatesAutoresizingMaskIntoConstraints = false
        needsServiceContainer.heightAnchor.constraint(equalToConstant: 56).isActive = true
        
        needsServiceLabel.font = .systemFont(ofSize: 17)
        needsServiceLabel.textColor = .bcTextMain
        needsServiceLabel.text = "Требует обслуживания"
        needsServiceLabel.translatesAutoresizingMaskIntoConstraints = false
        needsServiceContainer.addSubview(needsServiceLabel)
        needsServiceLabel.centerYAnchor.constraint(equalTo: needsServiceContainer.centerYAnchor).isActive = true
        needsServiceLabel.leadingAnchor.constraint(equalTo: needsServiceContainer.leadingAnchor, constant: 16).isActive = true
        
        needsServiceSwitch.onTintColor = .bcAccent
        needsServiceSwitch.isOn = true
        needsServiceSwitch.addTarget(self, action: #selector(toggleNeedsService), for: .valueChanged)
        needsServiceSwitch.translatesAutoresizingMaskIntoConstraints = false
        needsServiceContainer.addSubview(needsServiceSwitch)
        needsServiceSwitch.trailingAnchor.constraint(equalTo: needsServiceContainer.trailingAnchor, constant: -16).isActive = true
        needsServiceSwitch.centerYAnchor.constraint(equalTo: needsServiceContainer.centerYAnchor).isActive = true
    }
    
    private func setupMainStackView() {
        mainStackView.axis = .vertical
        mainStackView.spacing = 16
        mainStackView.addArrangedSubview(nameFieldView)
        mainStackView.addArrangedSubview(brandFieldView)
        mainStackView.addArrangedSubview(categoryStackView)
        mainStackView.addArrangedSubview(weightFieldView)
        mainStackView.addArrangedSubview(needsServiceContainer)
        
        addSubview(mainStackView)
        mainStackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            mainStackView.leadingAnchor.constraint(equalTo: safeAreaLayoutGuide.leadingAnchor, constant: 16),
            mainStackView.trailingAnchor.constraint(equalTo: safeAreaLayoutGuide.trailingAnchor, constant: -16),
            mainStackView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 16)
        ])
    }
    
    private func setupSaveButton() {
        saveButton.titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        saveButton.setTitle("Сохранить", for: .normal)
        saveButton.setTitleColor(.bcTextOnAccent, for: .normal)
        saveButton.backgroundColor = .bcAccent
        saveButton.layer.cornerRadius = 12
        saveButton.clipsToBounds = true
        setSaveButtonEnabled(isEnabled: false)
        saveButton.addTarget(self, action: #selector(saveButtonTapped), for: .touchUpInside)
        saveButton.translatesAutoresizingMaskIntoConstraints = false
        addSubview(saveButton)
        
        NSLayoutConstraint.activate([
            saveButton.heightAnchor.constraint(equalToConstant: 50),
            saveButton.leadingAnchor.constraint(equalTo: safeAreaLayoutGuide.leadingAnchor, constant: 16),
            saveButton.trailingAnchor.constraint(equalTo: safeAreaLayoutGuide.trailingAnchor, constant: -16),
            saveButton.bottomAnchor.constraint(equalTo: keyboardLayoutGuide.topAnchor, constant: -8)
        ])
    }
    
    private func setupLoadingView() {
        loadingView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(loadingView)
        
        NSLayoutConstraint.activate([
            loadingView.topAnchor.constraint(equalTo: topAnchor),
            loadingView.bottomAnchor.constraint(equalTo: bottomAnchor),
            loadingView.leadingAnchor.constraint(equalTo: leadingAnchor),
            loadingView.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])
    }
    
    private func setupTapGesture() {
        tapGesture.cancelsTouchesInView = false
        tapGesture.addTarget(self, action: #selector(hideKeyboard))
        addGestureRecognizer(tapGesture)
    }
}
