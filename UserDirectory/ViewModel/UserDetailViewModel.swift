//
//  UserDetailViewModel.swift
//  UserDirectory
//
//  Created by Shubham Lekhak on 11/06/2026.
//


import Foundation

struct UserDetailViewModel {
    let user: User

    var fullName: String { user.name ?? "" }
    var email: String { user.email ?? ""}
    var phone: String { user.phone ?? ""}
    var companyName: String { user.company?.name ?? ""}
    var website: String { user.website ?? ""}
}
