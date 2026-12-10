//
//  FormFieldView.swift
//  BikeCheck
//
//  Created by Роман Пичугин on 06.12.2026.
//

import UIKit

final class FormFieldView: UIView {
    
    //MARK: - Private Properties
    private let titleLabel = UILabel()
    private let textField = UITextField()
    private let stackView = UIStackView()
    
    //MARK: - Callbacks
    var onTextChanged: ((String) -> Void)?
    
    //MARK: - Initializers
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: - Actions
    @objc private func textChanged() {
        onTextChanged?(textField.text ?? "")
    }
    
    //MARK: - Public Methods
    func configure(title: String?, placeholder: String, keyboardType: UIKeyboardType = .default) {
        textField.attributedPlaceholder = NSAttributedString(string: placeholder, attributes: [.foregroundColor: UIColor.bcTextSecondary])
        textField.keyboardType = keyboardType
        guard let title else {
            titleLabel.isHidden = true
            return
        }
        titleLabel.isHidden = false
        titleLabel.text = title.uppercased()
    }
    
    //MARK: - Private Methods
    private func setupUI() {
        setupTitleLabel()
        setupTextField()
        setupStackView()
    }
    
    private func setupTitleLabel() {
        titleLabel.font = .systemFont(ofSize: 13, weight: .semibold)
        titleLabel.textColor = .bcTextSecondary
    }
    
    private func setupTextField() {
        textField.layer.cornerRadius = 10
        textField.clipsToBounds = true
        textField.backgroundColor = .bcCard
        textField.font = .systemFont(ofSize: 17)
        textField.textColor = .bcTextMain
        textField.tintColor = .bcAccent
        textField.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 0))
        textField.leftViewMode = .always
        textField.autocorrectionType = .no
        textField.addTarget(self, action: #selector(textChanged), for: .editingChanged)
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.heightAnchor.constraint(equalToConstant: 48).isActive = true
    }
    
    private func setupStackView() {
        stackView.axis = .vertical
        stackView.spacing = 8
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(textField)
        
        stackView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor),
            stackView.topAnchor.constraint(equalTo: topAnchor),
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
}
