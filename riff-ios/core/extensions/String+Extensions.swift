//
//  String+Extensions.swift
//  riff-ios
//
//  Created by Magd on 23/02/2026.
//

import Foundation

extension String{
    var isEmptyOrWhiteSpace:Bool{
        self.trimmingCharacters(in: .whitespacesAndNewlines ).isEmpty
    }
    
    var isValidPassword:Bool{
        self.count > 8
    }
    
    var isValidEmail:Bool{
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        return self.range(of: emailRegex,options:.regularExpression ,range:nil,locale:nil) != nil
        
    }
}
