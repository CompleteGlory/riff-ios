//
//  RegisterResponse.swift
//  riff-ios
//
//  Created by Magd on 25/02/2026.
//

import SwiftUI

// MARK: - RegisterResponseModel.swift

struct RegisterResponseModel: Decodable {
    let email:    String
    let fullName: String
    let username: String
    
    enum CodingKeys: String, CodingKey {
        case email
        case fullName = "full_name"
        case username
    }
}
