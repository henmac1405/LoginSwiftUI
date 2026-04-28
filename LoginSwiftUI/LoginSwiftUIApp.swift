//
//  LoginSwiftUIApp.swift
//  LoginSwiftUI
//
//  Created by user on 13/04/26.
//

import SwiftUI

@main
struct LoginSwiftUIApp: App {
    @StateObject private var authUser = AuthUser()
    var body: some Scene {
        WindowGroup {
            ContentView().environmentObject(authUser)
        }
    }
}
