//
//  ViewController.swift
//  UserDirectory
//
//  Created by Shubham Lekhak on 11/06/2026.
//

import UIKit

class UserListViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!
    @IBOutlet weak var messageLabel: UILabel!
    @IBOutlet weak var retryButton: UIButton!
    
    var viewModel = UserListViewModel()
    private let refreshControl = UIRefreshControl()

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Users"
        setupViews()
        bindViewModel()
        
        Task {
            await viewModel.loadUsers()
        }
    }

    func setupViews() {
        tableView.delegate =  self
        tableView.dataSource = self
        tableView.refreshControl = refreshControl
        tableView.register(UserTableViewCell.self, forCellReuseIdentifier: UserTableViewCell.reuseIdentifier)
        refreshControl.addTarget(self, action: #selector(refreshData), for: .valueChanged)
    }

    @objc func refreshData() {
        Task {
            await viewModel.loadUsers()
        }
    }
    
    @IBAction func retryButtonClicked(_ sender: UIButton) {
        refreshData()
    }
    
    private func bindViewModel() {
        viewModel.onStateChange = { [weak self] state in
            guard let self else { return }
            switch state {
            case .loading:
                if !self.refreshControl.isRefreshing {
                    self.activityIndicator.startAnimating()
                }
                self.messageLabel.isHidden = true
                self.retryButton.isHidden = true
            case .loaded:
                self.activityIndicator.stopAnimating()
                self.refreshControl.endRefreshing()
                self.messageLabel.isHidden = true
                self.retryButton.isHidden = true
                self.tableView.reloadData()
            case .empty:
                self.activityIndicator.stopAnimating()
                self.refreshControl.endRefreshing()
                self.tableView.reloadData()
                self.messageLabel.text = "No users found."
                self.messageLabel.isHidden = false
                self.retryButton.isHidden = true
            case .error(let message):
                self.activityIndicator.stopAnimating()
                self.refreshControl.endRefreshing()
                self.tableView.reloadData()
                self.messageLabel.text = message
                self.messageLabel.isHidden = false
                self.retryButton.isHidden = false
            }
        }
    }

}

extension UserListViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.numberOfUsers
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: UserTableViewCell.reuseIdentifier, for: indexPath) as? UserTableViewCell else {
            return UITableViewCell()
        }
        cell.configure(with: viewModel.user(at: indexPath.row))
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let user = viewModel.user(at: indexPath.row)
        
        let storyBoard = UIStoryboard(name: "Main", bundle: nil)
        guard let viewController = storyBoard.instantiateViewController(withIdentifier: "UserDetailViewController") as? UserDetailViewController else {
            print("No View Controller named UserDetailViewController found")
            return
        }
        viewController.user = user
        self.navigationController?.pushViewController(viewController, animated: true)
        
    }
}

