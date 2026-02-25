//
//  RegisterRequestModel.swift
//  riff-ios
//
//  Created by Magd on 25/02/2026.
//

import SwiftUI

// MARK: - RegisterRequestModel.swift

struct RegisterRequestModel: Encodable {
    let email:     String
    let password:  String
    let full_name: String
    let username:  String
}
