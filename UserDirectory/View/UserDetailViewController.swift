//
//  UserDetailViewController.swift
//  UserDirectory
//
//  Created by Shubham Lekhak on 11/06/2026.
//

import UIKit

class UserDetailViewController: UIViewController {
    
//MARK: stackView created programatically to reduce repeated info view design in storyboard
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
        view.addSubview(stackView)

        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            stackView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            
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
