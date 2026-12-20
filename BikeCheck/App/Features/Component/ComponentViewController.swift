//
//  ComponentViewController.swift
//  BikeCheck
//
//  Created by Роман Пичугин on 17.11.2026.
//

import UIKit

final class ComponentViewController: UIViewController {
    
    //MARK: - Private Properties
    private let componentView = ComponentView()
    private let viewModel: ComponentViewModel
    
    //MARK: - Callbacks
    var onAddServiceTapped: (() -> Void)?
    var onServiceTapped: ((ServiceDetailDisplay) -> Void)?
    
    //MARK: - Initializers
    init(viewModel: ComponentViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: - Override Methods
    override func loadView() {
        view = componentView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        bind()
        loadComponent()
    }
    
    //MARK: - Public Methods
    func loadComponent() {
        viewModel.load()
    }
    
    //MARK: - Private Methods
    private func setupTableView() {
        navigationItem.largeTitleDisplayMode = .never
        componentView.tableView.dataSource = self
        componentView.tableView.delegate = self
        componentView.tableView.register(UITableViewCell.self, forCellReuseIdentifier: "infoCell")
        componentView.tableView.register(ServiceCell.self, forCellReuseIdentifier: ServiceCell.identifier)
    }
    
    private func bind() {
        viewModel.onError = { [weak self] message in
            let alert = UIAlertController(title: "Ошибка", message: message, preferredStyle: .alert)
            let action = UIAlertAction(title: "ОК", style: .cancel)
            alert.addAction(action)
            self?.present(alert, animated: true)
        }
        
        viewModel.onUpdate = { [weak self] in
            self?.title = self?.viewModel.screenTitle
            self?.componentView.tableView.reloadData()
        }
        
        viewModel.onLoading = { [weak self] isLoading in
            self?.componentView.setLoading(isLoading: isLoading)
        }
        
        componentView.onAddTapped = { [weak self] in
            self?.onAddServiceTapped?()
        }
    }
}

//MARK: - TableViewDataSource
extension ComponentViewController: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        2
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 0:
            return viewModel.infoRows.count
        default:
            return viewModel.serviceRows.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
        case 0:
            let cell = tableView.dequeueReusableCell(withIdentifier: "infoCell", for: indexPath)
            let row = viewModel.infoRows[indexPath.row]
            var content = UIListContentConfiguration.valueCell()
            content.text = row.text
            content.secondaryText = row.secondaryText
            cell.backgroundColor = .bcCard
            content.textProperties.color = .bcTextMain
            content.secondaryTextProperties.color = .bcTextSecondary
            cell.contentConfiguration = content
            return cell
        default:
            guard let cell = tableView.dequeueReusableCell(withIdentifier: ServiceCell.identifier) as? ServiceCell else {
                return UITableViewCell()
            }
            let row = viewModel.serviceRows[indexPath.row]
            cell.configure(title: row.text, subtitle: row.secondaryText, note: row.note)
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        switch section {
        case 0:
            return "Информация"
        default:
            return "История обслуживания"
        }
    }
}

//MARK: - TableViewDelegate
extension ComponentViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, willDisplayHeaderView view: UIView, forSection section: Int) {
        guard let headerView = view as? UITableViewHeaderFooterView else { return }
        guard var configuration = headerView.contentConfiguration as? UIListContentConfiguration else { return }
        configuration.textProperties.color = .bcTextSecondary
        headerView.contentConfiguration = configuration
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        guard indexPath.section == 1 else { return }
        let serviceDisplay = viewModel.makeServiceDetailDisplay(at: indexPath.row)
        onServiceTapped?(serviceDisplay)
    }
}
