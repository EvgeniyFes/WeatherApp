//
//  WeatherViewController.swift
//  WeatherApp
//
//  Created by evgeniyf on 24.02.2026.
//

import UIKit
import Combine

enum WeatherSectionType: CaseIterable {
    case current
    case hourly
    case daily
}

@MainActor
final class WeatherViewController: UIViewController {
    
    // MARK: - Private properties
    
    private var collectionView: UICollectionView!
    private let refreshControl = UIRefreshControl()
    private let loadingView = UIActivityIndicatorView(style: .large)
    
    private var cancellables = Set<AnyCancellable>()
    private var items: [WeatherSectionType: [WeatherCellViewModelType]] = [:]
    private let viewModel: WeatherViewModel
    
    // MARK: - Lifecycle
    
    init(viewModel: WeatherViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        
        bind()
        viewModel.load()
    }
}

// MARK: - Binding

extension WeatherViewController {

    private func bind() {
        viewModel.$state.receive(on: DispatchQueue.main)
                        .sink { [weak self] in self?.render($0) }
                        .store(in: &cancellables)
        
        viewModel.$locationAccess.receive(on: DispatchQueue.main)
                                 .sink { [weak self] in self?.checkNavigationButton($0) }
                                 .store(in: &cancellables)
    }
    
    private func render(_ state: WeatherViewState) {
        switch state {
        case .idle:
            break
            
        case .loading:
            if !refreshControl.isRefreshing {
                loadingView.startAnimating()
            }
            
        case .loaded(let viewData):
            refreshControl.isRefreshing ? refreshControl.endRefreshing()
                                        : loadingView.stopAnimating()
            
            items = viewData
            collectionView.reloadData()
            
        case .error(let message):
            loadingView.stopAnimating()
            refreshControl.endRefreshing()
            showError(message: message)
        }
    }
        
    private func showError(message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(.init(title: "Repeat", style: .default) { [weak self] _ in
            self?.viewModel.load()
        })
        present(alert, animated: true)
    }
}

// MARK: - Setup UI

private extension WeatherViewController {
    
    func setupUI() {
        // Loading view
        loadingView.translatesAutoresizingMaskIntoConstraints = false
        loadingView.color = .white
        loadingView.hidesWhenStopped = true
        view.addSubview(loadingView)
        
        NSLayoutConstraint.activate([
            loadingView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loadingView.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
        
        // Gradient
        view.addGradient(colors: (.systemBlue, .systemIndigo))
        
        // CollectionView
        setupCollectionView()
    }
    
    private func setupCollectionView() {
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: createLayout())
        collectionView.backgroundColor = .clear
        collectionView.dataSource = self
        
        collectionView.refreshControl = refreshControl
        refreshControl.addTarget(self, action: #selector(didPullToRefresh), for: .valueChanged)
        view.addSubview(collectionView)
        collectionView.bindToSuperview()
        
        collectionView.register(CurrentCell.self, forCellWithReuseIdentifier: CurrentCell.reuseID)
        collectionView.register(HourlyCell.self, forCellWithReuseIdentifier: HourlyCell.reuseID)
        collectionView.register(DailyCell.self, forCellWithReuseIdentifier: DailyCell.reuseID)
    }
    
    private func checkNavigationButton(_ isAvavilable: Bool) {
        guard !isAvavilable else {
            navigationItem.rightBarButtonItem = nil
            return
        }
        
        guard navigationItem.rightBarButtonItem == nil else { return }
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .search,
                                                            target: self,
                                                            action: #selector(showLocationAlert))
    }
    
    @objc private func didPullToRefresh() {
        viewModel.load()
    }
    
    @objc private func showLocationAlert() {
        let alert = UIAlertController(title: "Location Access Needed",
                                      message: "To show weather for your area, please enable location access in Settings.",
                                      preferredStyle: .alert)

        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))

        alert.addAction(UIAlertAction(title: "Open Settings", style: .default, handler: { _ in
            guard let url = URL(string: UIApplication.openSettingsURLString),
                  UIApplication.shared.canOpenURL(url) else { return }

            UIApplication.shared.open(url)
        }))

        present(alert, animated: true)
    }
}

// MARK: - UICollectionViewDataSource

extension WeatherViewController: UICollectionViewDataSource {
    
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return items.keys.count
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        let sectionType = WeatherSectionType.allCases[section]
        return items[sectionType]?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let sectionType = WeatherSectionType.allCases[indexPath.section]
        guard let cellViewModel = items[sectionType]?[indexPath.row] else {
            return UICollectionViewCell()
        }
        
        let cell: UICollectionViewCell
        switch cellViewModel.type {
        case .current:
            cell = collectionView.dequeueReusableCell(withReuseIdentifier: CurrentCell.reuseID, for: indexPath)
        case .daily:
            cell = collectionView.dequeueReusableCell(withReuseIdentifier: DailyCell.reuseID, for: indexPath)
        case .hourly:
            cell = collectionView.dequeueReusableCell(withReuseIdentifier: HourlyCell.reuseID, for: indexPath)
        }
        
        (cell as? BaseWeatherCell)?.configure(with: cellViewModel)
        return cell
    }
}

// MARK: - Setup Collection View Layout

private enum WeatherLayoutConstants {
    static let currentLayoutSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1),
                                                          heightDimension: .estimated(200))
    static let hourlyLayoutSize = NSCollectionLayoutSize(widthDimension: .absolute(70),
                                                         heightDimension: .estimated(70))
    
    static let dailyItemLayoutSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1),
                                                            heightDimension: .absolute(60))
    static let dailyGroupLayoutSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1),
                                                             heightDimension: .absolute(68))
    
    static let sectionContentInsets = NSDirectionalEdgeInsets(top: 16,
                                                              leading: 16,
                                                              bottom: 16,
                                                              trailing: 16)
}

private extension WeatherViewController {
    
    func createLayout() -> UICollectionViewLayout {
        UICollectionViewCompositionalLayout { sectionIndex, _ in
            let section = WeatherSectionType.allCases[sectionIndex]
            
            switch section {
            case .current:
                return self.currentSection()
            case .hourly:
                return self.hourlySection()
            case .daily:
                return self.dailySection()
            }
        }
    }
    
    func currentSection() -> NSCollectionLayoutSection {
        let item = NSCollectionLayoutItem(layoutSize: WeatherLayoutConstants.currentLayoutSize)
        let group = NSCollectionLayoutGroup.vertical(layoutSize: WeatherLayoutConstants.currentLayoutSize, subitems: [item])
        let section = NSCollectionLayoutSection(group: group)
        section.contentInsets = WeatherLayoutConstants.sectionContentInsets
        
        return section
    }
    
    func hourlySection() -> NSCollectionLayoutSection {
        let item = NSCollectionLayoutItem(layoutSize: WeatherLayoutConstants.hourlyLayoutSize)
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: WeatherLayoutConstants.hourlyLayoutSize, subitems: [item])
        let section = NSCollectionLayoutSection(group: group)
        section.orthogonalScrollingBehavior = .continuous
        section.interGroupSpacing = 8
        section.contentInsets = WeatherLayoutConstants.sectionContentInsets
        
        return section
    }
    
    func dailySection() -> NSCollectionLayoutSection {
        let item = NSCollectionLayoutItem(layoutSize: WeatherLayoutConstants.dailyItemLayoutSize)
        let group = NSCollectionLayoutGroup.vertical(layoutSize: WeatherLayoutConstants.dailyGroupLayoutSize, subitems: [item])
        let section = NSCollectionLayoutSection(group: group)
        section.contentInsets = WeatherLayoutConstants.sectionContentInsets
        
        return section
    }
}
