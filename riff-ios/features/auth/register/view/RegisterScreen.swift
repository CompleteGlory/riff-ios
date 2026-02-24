//
//  RegisterView.swift
//  riff-ios
//
//  Created by Magd on 23/02/2026.
//

import SwiftUI

struct RegisterScreen: View {
    
    @State private var registrationForm = RegistrationForm()
    @State private var errors: [String] = []
    
    var body: some View {	
        Form{
            TextField("email" ,text: $registrationForm.email)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            TextField("username" ,text: $registrationForm.username)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            TextField("fullname" ,text: $registrationForm.fullname)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            SecureField("password" ,text: $registrationForm.password)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            Button("Register"){
                errors = registrationForm.validate()
            }
            //.disabled(!registrationForm.isValid)
            if !errors.isEmpty{
                //display errors
                ValidationSummaryView(errors: errors)
            }
        }
    }
}

extension RegisterScreen{
    
    private struct RegistrationForm{
        var email: String = ""
        var username: String = ""
        var fullname: String = ""
        var password:  String = ""
        
      var isValid: Bool{
            validate().isEmpty
        }
        
         func validate()->[String]{
            var errors:[String]=[]
            
            if email.isEmptyOrWhiteSpace{
                errors.append("Email Cannot be Empty !")
            }
            if username.isEmptyOrWhiteSpace{
                errors.append("UserName Cannot be Empty !")
            }
            if fullname.isEmptyOrWhiteSpace{
                errors.append("Name Cannot be Empty !")
            }
            if password.isEmptyOrWhiteSpace{
                errors.append("password Cannot be Empty !")
            }
            if !email.isValidEmail{
                errors.append("Email not correct")
            }
            if !password.isValidPassword{
                errors.append("Password not correct")
            }
            return errors
        }
    }
}

#Preview {
    RegisterScreen()
}
