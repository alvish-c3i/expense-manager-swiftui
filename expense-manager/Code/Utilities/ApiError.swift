//
//  ApiError.swift
//  hrms
//
//  Created by Alvish on 01/01/26.
//

enum ApiError: Error {
    case jsonDecoding
    case response
    case noInternet
    case invalidURL
}
