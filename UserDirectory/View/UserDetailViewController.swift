//
//  UserDetailViewController.swift
//  UserDirectory
//
//  Created by Shubham Lekhak on 11/06/2026.
//

import UIKit

class UserDetailViewController: UIViewController {

    private let scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        return scrollView
    }()

    private let stackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 20
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()
    
    var user: User?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
        populateContent()
        
    }
    
    private func setupViews() {
        view.addSubview(scrollView)
        scrollView.addSubview(stackView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            stackView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 24),
            stackView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor, constant: -16),
            stackView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -24),
            stackView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor, constant: -32)
        ])
    }

    private func populateContent() {
        stackView.addArrangedSubview(makeInfoRow(title: "Full Name", value: user?.name ?? ""))
        stackView.addArrangedSubview(makeInfoRow(title: "Email", value: user?.email ?? ""))
        stackView.addArrangedSubview(makeInfoRow(title: "Phone Number", value: user?.phone ?? ""))
        stackView.addArrangedSubview(makeInfoRow(title: "Company", value: user?.company?.name ?? ""))
        stackView.addArrangedSubview(makeInfoRow(title: "Website", value: user?.website ?? ""))
    }
    
    private func makeInfoRow(title: String, value: String) -> UIView {
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 13, weight: .medium)
        titleLabel.textColor = .secondaryLabel

        let valueLabel = UILabel()
        valueLabel.text = value
        valueLabel.font = .systemFont(ofSize: 17)
        valueLabel.numberOfLines = 0

        let container = UIStackView(arrangedSubviews: [titleLabel, valueLabel])
        container.axis = .vertical
        container.spacing = 4
        return container
    }

}
