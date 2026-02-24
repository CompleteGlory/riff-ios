//
//  ValidationSummaryView.swift
//  riff-ios
//
//  Created by Magd on 24/02/2026.
//

//
//  ValidationSummaryView.swift
//  riff-ios
//
//  Created by Magd on 24/02/2026.
//

import SwiftUI

struct ValidationSummaryView: View {
    let errors: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Label("Please fix the following:", systemImage: "exclamationmark.triangle.fill")
                .font(.subheadline.bold())
                .foregroundStyle(.red)

            ForEach(errors, id: \.self) { error in
                HStack(alignment: .top, spacing: 6) {
                    Image(systemName: "circle.fill")
                        .font(.system(size: 5))
                        .padding(.top, 5)
                    Text(error)
                        .font(.subheadline)
                }
                .foregroundStyle(.red.opacity(0.85))
            }
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.red.opacity(0.08), in: RoundedRectangle(cornerRadius: 10))
        .overlay {
            RoundedRectangle(cornerRadius: 10)
                .strokeBorder(.red.opacity(0.25), lineWidth: 1)
        }
    }
}

#Preview {
    ValidationSummaryView(errors: [
        "Email Cannot be Empty !",
        "Password not correct"
    ])
    .padding()
}
