//
//  CustomTextField.swift
//  riff-ios
//
//  Created by Magd on 24/02/2026.
//
// MARK: - CustomTextField.swift

import SwiftUI

enum FieldState {
    case idle, valid, error
}

struct CustomTextField: View {
    let label: String
    let placeholder: String
    var isSecure: Bool = false
    @Binding var text: String
    var fieldState: FieldState = .idle
    var errorMessage: String? = nil

    @State private var isPasswordVisible: Bool = false

    var borderColor: Color {
        switch fieldState {
        case .idle:    return Color.lighterGrey
        case .valid:   return Color.appGreen
        case .error:   return Color.appRed
        }
    }

    var trailingIcon: some View {
        Group {
            switch fieldState {
            case .valid:
                Image(systemName: "checkmark.circle")
                    .foregroundStyle(Color.appGreen)
            case .error:
                Image(systemName: "exclamationmark.circle")
                    .foregroundStyle(Color.appRed)
            case .idle:
                if isSecure {
                    Button(action: { isPasswordVisible.toggle() }) {
                        Image(systemName: isPasswordVisible ? "eye" : "eye.slash")
                            .foregroundStyle(Color.normalGrey)
                    }
                }
            }
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.customfont(.medium, fontSize: 15))
                .foregroundStyle(Color.primaryBlack)

            HStack {
                if isSecure && !isPasswordVisible {
                    SecureField(placeholder, text: $text)
                        .font(.customfont(.medium, fontSize: 15))
                } else {
                    TextField(placeholder, text: $text)
                        .font(.customfont(.medium, fontSize: 15))
                        .keyboardType(label == "Email" ? .emailAddress : .default)
                        .autocapitalization(label == "Email" ? .none : .words)
                }
                trailingIcon
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 16)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(borderColor, lineWidth: 1.5)
            )

            if fieldState == .error, let message = errorMessage {
                Text(message)
                    .font(.customfont(.medium, fontSize: 12))
                    .foregroundStyle(Color.appRed)
            }
        }
    }
}


