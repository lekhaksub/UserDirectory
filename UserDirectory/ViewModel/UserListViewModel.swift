//
//  UserListViewModel.swift
//  UserDirectory
//
//  Created by Shubham Lekhak on 11/06/2026.
//

import Foundation

enum ViewState {
    case loading
    case loaded
    case empty
    case error(String)
}


final class UserListViewModel {

    private(set) var users: [User] = []
    private let service: APIServiceProtocol

    var onStateChange: ((ViewState) -> Void)?

    init(service: APIServiceProtocol = APIService()) {
        self.service = service
    }

    var numberOfUsers: Int {
        users.count
    }

    func user(at index: Int) -> User {
        users[index]
    }

    func loadUsers() async {
        onStateChange?(.loading)
        do {
            users = try await service.fetchUsers()
            onStateChange?(users.isEmpty ? .empty : .loaded)
        } catch {
            users = []
            onStateChange?(.error(error.localizedDescription))
        }
    }
}
