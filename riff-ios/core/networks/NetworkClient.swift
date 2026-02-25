// MARK: - NetworkClient.swift

import Foundation

final class NetworkClient {
    static let shared = NetworkClient()
    private init() {}
    
    private let session: URLSession = {
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest  = 30
        config.timeoutIntervalForResource = 30
        config.httpCookieAcceptPolicy     = .never
        config.httpShouldSetCookies       = false
        return URLSession(configuration: config)
    }()
    
    // MARK: - Request with Decodable Response
    func request<T: Decodable>(
        endpoint: String,
        method: String = "GET",
        body: Encodable? = nil,
        retry: Bool = true
    ) async throws -> T {
        
        let fullURL = NetworkConstants.baseURL + endpoint
        print("📡 [\(method)] Requesting: \(fullURL)")
        
        guard let url = URL(string: fullURL) else {
            print("❌ Invalid URL: \(fullURL)")
            throw NetworkError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        if let token = TokenManager.shared.accessToken {
            print("🔑 Attaching token: \(token.prefix(20))...")
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
            request.setValue("AccessToken=\(token)", forHTTPHeaderField: "Cookie")
        } else {
            print("⚠️ No token found, sending unauthenticated request")
        }
        
        if let body {
            do {
                let encoded = try JSONEncoder().encode(body)
                request.httpBody = encoded
                print("📦 Request body: \(String(data: encoded, encoding: .utf8) ?? "unreadable")")
            } catch {
                print("❌ Failed to encode body: \(error)")
                throw error
            }
        }
        
        print("🚀 Sending request...")
        
        do {
            let (data, response) = try await session.data(for: request)
            
            guard let http = response as? HTTPURLResponse else {
                print("❌ Response is not HTTPURLResponse")
                throw NetworkError.unknown("Invalid response")
            }
            
            print("📥 Status code: \(http.statusCode)")
            print("📥 Raw response body: \(String(data: data, encoding: .utf8) ?? "unreadable")")
            
            TokenManager.shared.extractTokens(from: http)
            print("🍪 Access token after extraction: \(TokenManager.shared.accessToken ?? "nil")")
            print("🍪 Refresh token after extraction: \(TokenManager.shared.refreshToken ?? "nil")")
            
            switch http.statusCode {
            case 200, 201:
                do {
                    let decoded = try JSONDecoder().decode(T.self, from: data)
                    print("✅ Successfully decoded response")
                    return decoded
                } catch {
                    print("❌ Decoding error: \(error)")
                    print("❌ Failed to decode: \(String(data: data, encoding: .utf8) ?? "unreadable")")
                    throw NetworkError.decodingError
                }
                
            case 401:
                print("🔐 Got 401, retry: \(retry)")
                guard retry else {
                    print("❌ Retry disabled, clearing tokens")
                    TokenManager.shared.clearTokens()
                    throw NetworkError.unauthorized
                }
                print("🔄 Attempting token refresh...")
                try await refreshTokens()
                return try await self.request(
                    endpoint: endpoint,
                    method: method,
                    body: body,
                    retry: false
                )
                
            default:
                print("❌ Unhandled status code: \(http.statusCode)")
                print("❌ Error body: \(String(data: data, encoding: .utf8) ?? "unreadable")")
                throw NetworkError.serverError(http.statusCode)
            }
            
        } catch let urlError as URLError {
            print("❌ URLError code: \(urlError.code.rawValue)")
            print("❌ URLError description: \(urlError.localizedDescription)")
            print("❌ URLError failingURL: \(urlError.failingURL?.absoluteString ?? "nil")")
            throw NetworkError.unknown(urlError.localizedDescription)
        } catch {
            print("❌ Unexpected error: \(error)")
            print("❌ Error type: \(type(of: error))")
            throw error
        }
    }
    
    // MARK: - Request with Empty Response
    func requestEmpty(
        endpoint: String,
        method: String = "GET",
        body: Encodable? = nil
    ) async throws {
        
        let fullURL = NetworkConstants.baseURL + endpoint
        print("📡 [\(method)] Requesting: \(fullURL)")
        
        guard let url = URL(string: fullURL) else {
            print("❌ Invalid URL: \(fullURL)")
            throw NetworkError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        if let token = TokenManager.shared.accessToken {
            print("🔑 Attaching token: \(token.prefix(20))...")
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
            request.setValue("AccessToken=\(token)", forHTTPHeaderField: "Cookie")
        } else {
            print("⚠️ No token found, sending unauthenticated request")
        }
        
        if let body {
            do {
                let encoded = try JSONEncoder().encode(body)
                request.httpBody = encoded
                print("📦 Request body: \(String(data: encoded, encoding: .utf8) ?? "unreadable")")
            } catch {
                print("❌ Failed to encode body: \(error)")
                throw error
            }
        }
        
        print("🚀 Sending request...")
        
        do {
            let (_, response) = try await session.data(for: request)
            
            guard let http = response as? HTTPURLResponse else {
                print("❌ Response is not HTTPURLResponse")
                throw NetworkError.unknown("Invalid response")
            }
            
            print("📥 Status code: \(http.statusCode)")
            
            TokenManager.shared.extractTokens(from: http)
            print("🍪 Access token: \(TokenManager.shared.accessToken ?? "nil")")
            print("🍪 Refresh token: \(TokenManager.shared.refreshToken ?? "nil")")
            
            switch http.statusCode {
            case 200, 201:
                print("✅ Request successful")
                return
            case 401:
                print("❌ Unauthorized")
                TokenManager.shared.clearTokens()
                throw NetworkError.unauthorized
            default:
                print("❌ Error status: \(http.statusCode)")
                throw NetworkError.serverError(http.statusCode)
            }
            
        } catch let urlError as URLError {
            print("❌ URLError code: \(urlError.code.rawValue)")
            print("❌ URLError description: \(urlError.localizedDescription)")
            print("❌ URLError failingURL: \(urlError.failingURL?.absoluteString ?? "nil")")
            throw NetworkError.unknown(urlError.localizedDescription)
        } catch {
            print("❌ Unexpected error: \(error)")
            print("❌ Error type: \(type(of: error))")
            throw error
        }
    }
    
    // MARK: - Token Refresh
    private func refreshTokens() async throws {
        print("🔄 Starting token refresh...")
        
        guard let token = TokenManager.shared.refreshToken, !token.isEmpty else {
            print("❌ No refresh token found")
            throw NetworkError.unauthorized
        }
        
        guard let url = URL(string: NetworkConstants.baseURL + NetworkConstants.Auth.refresh) else {
            print("❌ Invalid refresh URL")
            throw NetworkError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("RefreshToken=\(token)", forHTTPHeaderField: "Cookie")
        
        let (_, response) = try await session.data(for: request)
        
        guard let http = response as? HTTPURLResponse,
              http.statusCode == 200 || http.statusCode == 201 else {
            print("❌ Refresh failed")
            TokenManager.shared.clearTokens()
            throw NetworkError.unauthorized
        }
        
        TokenManager.shared.extractTokens(from: http)
        print("✅ Token refresh successful")
        print("🍪 New access token: \(TokenManager.shared.accessToken ?? "nil")")
    }
}
