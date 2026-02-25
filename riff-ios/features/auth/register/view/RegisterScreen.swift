// MARK: - RegisterScreen.swift

import SwiftUI

struct RegisterScreen: View {
    
    @StateObject private var vm = RegisterViewModel()
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    // MARK: Header
                    Text("Create an account")
                        .font(.customfont(.medium, fontSize: 32))
                        .foregroundStyle(Color.primaryBlack)
                        .padding(.top, 20)
                    
                    Text("Let's create your account.")
                        .font(.customfont(.medium, fontSize: 15))
                        .foregroundStyle(Color.normalGrey)
                        .padding(.top, 6)
                        .padding(.bottom, 28)
                    
                    // MARK: Fields
                    CustomTextField(
                        label: "Full Name",
                        placeholder: "Enter your full name",
                        text: $vm.fullname,
                        fieldState: vm.fullnameState,
                        errorMessage: vm.fullnameError
                    )
                    .padding(.bottom, 16)
                    
                    CustomTextField(
                        label: "Username",
                        placeholder: "Enter your username",
                        text: $vm.username,
                        fieldState: vm.usernameState,
                        errorMessage: vm.usernameError
                    )
                    .padding(.bottom, 16)
                    
                    CustomTextField(
                        label: "Email",
                        placeholder: "Enter your email address",
                        text: $vm.email,
                        fieldState: vm.emailState,
                        errorMessage: vm.emailError
                    )
                    .padding(.bottom, 16)
                    
                    CustomTextField(
                        label: "Password",
                        placeholder: "Enter your password",
                        isSecure: true,
                        text: $vm.password,
                        fieldState: vm.passwordState,
                        errorMessage: vm.passwordError
                    )
                    .padding(.bottom, 20)
                    
                    // MARK: Terms
                    VStack(alignment: .leading, spacing: 0) {
                        HStack(spacing: 0) {
                            Text("By signing up you agree to our ")
                                .foregroundStyle(Color.darkGrey)
                            Text("Terms").underline().bold()
                                .foregroundStyle(Color.primaryBlack)
                            Text(", ")
                                .foregroundStyle(Color.darkGrey)
                        }
                        HStack(spacing: 0) {
                            Text("Privacy Policy").underline().bold()
                                .foregroundStyle(Color.primaryBlack)
                            Text(", and ")
                                .foregroundStyle(Color.darkGrey)
                            Text("Cookie Use").underline().bold()
                                .foregroundStyle(Color.primaryBlack)
                        }
                    }
                    .font(.customfont(.medium, fontSize: 13))
                    .padding(.bottom, 24)
                    
                    // MARK: Create Account Button
                    PrimaryButton(title: vm.isLoading ? "Creating account..." : "Create an Account") {
                        vm.register()
                    }
                    .opacity((vm.submitted && !vm.isFormValid) || vm.isLoading ? 0.4 : 1.0)
                    .disabled(vm.isLoading)
                    .padding(.bottom, 12)
                    
                    // MARK: API Error
                    if let apiError = vm.errorMessage {
                        Text(apiError)
                            .font(.customfont(.medium, fontSize: 13))
                            .foregroundStyle(Color.appRed)
                            .padding(.bottom, 12)
                    }
                    
                    // MARK: Divider
                    HStack {
                        Rectangle().frame(height: 1).foregroundStyle(Color.lighterGrey)
                        Text("Or")
                            .font(.customfont(.medium, fontSize: 14))
                            .foregroundStyle(Color.normalGrey)
                            .padding(.horizontal, 10)
                        Rectangle().frame(height: 1).foregroundStyle(Color.lighterGrey)
                    }
                    .padding(.bottom, 20)
                    
                    // MARK: Login Link
                    HStack {
                        Spacer()
                        Text("Already have an account? ")
                            .font(.customfont(.medium, fontSize: 14))
                            .foregroundStyle(Color.normalGrey)
                        Button("Log In") {}
                            .font(.customfont(.medium, fontSize: 14))
                            .foregroundStyle(Color.primaryBlack)
                            .underline()
                        Spacer()
                    }
                    .padding(.bottom, 20)
                }
                .padding(.horizontal, 20)
            }
            .background(Color.white)
            .navigationDestination(isPresented: $vm.navigateToHome) {
                HomeTabView()
            }
        }
    }
}

#Preview {
    RegisterScreen()
}
