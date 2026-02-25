//
//  NetworkConstants.swift
//  riff-ios
//
//  Created by Magd on 25/02/2026.
//

// MARK: - NetworkConstants.swift

import SwiftUI

enum NetworkConstants {
    static let baseURL = "http://192.168.20.222:3000"
    
    enum Auth {
        static let signUp   = "/api/auth/sign-up"
        static let login    = "/api/auth/log-in"
        static let refresh  = "/api/auth/refresh"
    }
}

enum SharedPrefKeys {
    static let userToken    = "userToken"
    static let refreshToken = "refreshToken"
}
