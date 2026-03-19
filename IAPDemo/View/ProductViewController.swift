//
//  ViewController.swift
//  IAPDemo
//
//  Created by MACM72 on 19/03/26.
//

import UIKit
import Combine

class ProductViewController: UIViewController {

    private let viewModel = ProductViewModel()
    private var cancellables = Set<AnyCancellable>()

    // MARK: - UI

    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let imageView = UIImageView()
    private let button = UIButton(type: .system)
    private let loader = UIActivityIndicatorView(style: .large)

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        bind()
    }

    private func setupUI() {
        view.backgroundColor = .white

        [titleLabel, subtitleLabel, imageView, button, loader].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }

        titleLabel.font = .systemFont(ofSize: 24, weight: .medium)
        titleLabel.textAlignment = .center

        subtitleLabel.textAlignment = .center
        subtitleLabel.textColor = .gray

        imageView.contentMode = .scaleAspectFit

        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10

        loader.hidesWhenStopped = true

        button.addTarget(self, action: #selector(buyTapped), for: .touchUpInside)

        NSLayoutConstraint.activate([

            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            imageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            imageView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            imageView.heightAnchor.constraint(equalToConstant: 250),
            imageView.widthAnchor.constraint(equalToConstant: 250),

            subtitleLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 12),
            subtitleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            button.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -30),
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button.widthAnchor.constraint(equalToConstant: 240),
            button.heightAnchor.constraint(equalToConstant: 50),

            loader.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loader.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    // MARK: - Combine Binding

    private func bind() {

        viewModel.$title
            .receive(on: RunLoop.main)
            .sink { [weak self] in self?.titleLabel.text = $0 }
            .store(in: &cancellables)

        viewModel.$subtitle
            .receive(on: RunLoop.main)
            .sink { [weak self] in self?.subtitleLabel.text = $0 }
            .store(in: &cancellables)

        viewModel.$priceText
            .receive(on: RunLoop.main)
            .sink { [weak self] in
                self?.button.setTitle($0, for: .normal)
            }
            .store(in: &cancellables)

        viewModel.$image
            .receive(on: RunLoop.main)
            .sink { [weak self] in self?.imageView.image = $0 }
            .store(in: &cancellables)

        viewModel.$isLoading
            .receive(on: RunLoop.main)
            .sink { [weak self] isLoading in
                isLoading ? self?.loader.startAnimating() : self?.loader.stopAnimating()
            }
            .store(in: &cancellables)

        viewModel.$buttonTitle
            .receive(on: RunLoop.main)
            .sink { [weak self] in
                self?.button.setTitle($0, for: .normal)
            }
            .store(in: &cancellables)
    }

    @objc private func buyTapped() {
        viewModel.buyTapped.send()
    }
}
