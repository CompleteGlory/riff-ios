//
//  onboarding.swift
//  riff-ios
//
//  Created by Magd on 24/02/2026.
//

import SwiftUI

struct Onboarding: View {
    @State private var navigateToSignup = false
    
    var body: some View {
        NavigationStack {
            ZStack(alignment: .topLeading) {
                Image("onboarding_background")
                    .resizable()
                    .scaledToFill()
                    .frame(width: .screenWidth, height: .screenHeight)
                
                VStack {
                    Text("Define yourself in your unique way")
                        .font(.customfont(.medium, fontSize: 50))
                        .foregroundStyle(Color.primaryBlack)
                        .multilineTextAlignment(.leading)
                        .padding(.horizontal, 20)
                        .padding(.top, 60)
                    
                    Spacer()
                    
                    PrimaryButton(title: "Get Started") {
                        navigateToSignup = true
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 40)
                }
            }
            .ignoresSafeArea()
            .navigationDestination(isPresented: $navigateToSignup) {
                RegisterScreen()
            }
        }
    }
}

#Preview {
    Onboarding()
}
