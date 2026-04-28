//
//  Model.swift
//  LoginSwiftUI
//
//  Created by user on 14/04/26.
//

import Foundation
import SwiftUI

struct UserLogin : Codable {
//    let id = UUID()
    let status: Bool
    var data : [DataUser]
}

struct DataUser : Codable, Identifiable {
    let id = UUID()
    let user_id : String
    let user_name : String
    let user_pin : String
    let branch_id : String
}

struct LoginResponse : Codable {
    var data : DataUser
}
