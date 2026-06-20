//
//  ApiRequest.swift
//  hrms
//
//  Created by Alvish on 01/01/26.
//

import Foundation

struct EmptyRequest: Encodable {}
struct EmptyResponse: Decodable {}

enum HttpMethod: String {
    case get
    case post
    case put
    case delete
}

class ApiRequest<Parameters: Encodable, Model: Decodable> {
    static func call(
        scheme: String = Config.shared.scheme,
        host: String = Config.shared.host,
        path: String,
        method: HttpMethod,
        authorized: Bool,
        queryItems: [URLQueryItem]? = nil,
        parameters: Parameters? = nil
    ) async throws -> Model {
        var components = URLComponents()
        components.scheme = scheme          // "https"
        components.host = host              // "api.example.com"
        components.path = path              // "/login"
        
        if let queryItems = queryItems {
            components.queryItems = queryItems      // ?key=value
        }
        
        guard let url = components.url else {   //Final URL
            throw ApiError.invalidURL
        }
        
        var request = URLRequest(url: url)      //Defining HTTP Request
        request.httpMethod = method.rawValue
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        
        if let parameters = parameters {
            request.httpBody = try JSONEncoder().encode(parameters)
        }
        if authorized, let token = Auth.shared.getAccessToken() {
            request.addValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }
        
        do {
           let (data, response) = try await URLSession.shared.data(for: request)
           
           // Step 7: Check HTTP status code
           if let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode >= 400 {
               throw ApiError.response
           }
           
           // Step 8: Decode JSON response
           let decoded = try JSONDecoder().decode(Model.self, from: data)
           return decoded
                   
           } catch let error as DecodingError {
               // JSON decoding failed
               throw ApiError.jsonDecoding
           } catch {
               // Other errors (network, etc.)
               throw ApiError.response
           }
        }
}
