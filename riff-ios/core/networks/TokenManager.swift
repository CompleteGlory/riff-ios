// MARK: - TokenManager.swift

import Foundation

final class TokenManager {
    static let shared = TokenManager()
    private init() {}
    
    var accessToken: String? {
        get { UserDefaults.standard.string(forKey: SharedPrefKeys.userToken) }
        set { UserDefaults.standard.set(newValue, forKey: SharedPrefKeys.userToken) }
    }
    
    var refreshToken: String? {
        get { UserDefaults.standard.string(forKey: SharedPrefKeys.refreshToken) }
        set { UserDefaults.standard.set(newValue, forKey: SharedPrefKeys.refreshToken) }
    }
    
    func extractTokens(from response: HTTPURLResponse) {
        guard let cookieHeader = response.allHeaderFields["Set-Cookie"] as? String else {
            print("⚠️ No Set-Cookie header found")
            return
        }
        
        print("🍪 Raw Set-Cookie: \(cookieHeader)")
        
        let cookies = cookieHeader.components(separatedBy: ", ")
        
        for cookie in cookies {
            let parts = cookie.components(separatedBy: ";")
            guard let first = parts.first?.trimmingCharacters(in: .whitespaces) else { continue }
            
            if first.hasPrefix("AccessToken=") {
                accessToken = first.replacingOccurrences(of: "AccessToken=", with: "")
                print("✅ Access token extracted")
            } else if first.hasPrefix("RefreshToken=") {
                refreshToken = first.replacingOccurrences(of: "RefreshToken=", with: "")
                print("✅ Refresh token extracted")
            }
        }
    }
    
    func clearTokens() {
        accessToken  = nil
        refreshToken = nil
    }
}
