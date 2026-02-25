//
//  PrimaryButton.swift
//  riff-ios
//
//  Created by Magd on 24/02/2026.
//

import SwiftUI

struct PrimaryButton: View {
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Spacer()
                Text(title)
                    .font(.customfont(.medium, fontSize: 18))
                    .foregroundStyle(Color.white)
                Image(systemName: "arrow.right")
                    .foregroundStyle(Color.white)
                    .fontWeight(.semibold)
                Spacer()
            }
            .padding(.vertical, 18)
            .background(Color.primaryBlack)
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }
}
