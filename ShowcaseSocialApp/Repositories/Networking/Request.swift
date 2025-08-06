//
//  Request.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 28/07/2025.
//

import Foundation

// MARK: - HTTP Definitions

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case patch = "PATCH"
    case delete = "DELETE"

    var hasBody: Bool {
        switch self {
        case .post, .put, .patch:
            true
        default:
            false
        }
    }
}

enum ContentType: String {
    case json = "application/json"
}

enum AcceptType: String {
    case json = "application/json"
    case urlencoded = "application/x-www-form-urlencoded"
}

// MARK: - Request Definition

struct Request: Sendable {
    let baseURLString: String = Constants.baseURLString
    private(set) var path: String = ""
    private(set) var method: HTTPMethod = .get
    private(set) var queryParameters: [String: String]?
    private(set) var bodyData: Data?
    private(set) var headers: [String: String] = [:]
    private(set) var contentType: ContentType = .json
    private(set) var acceptType: AcceptType?
    private(set) var requiresAuth: Bool = false
}

// MARK: - Builder Extensions

extension Request {
    func withPath(_ value: String) -> Request {
        replacing(\.path, with: value)
    }

    func withMethod(_ method: HTTPMethod) -> Request {
        replacing(\.method, with: method)
    }

    func withQueryParameters(_ queryParameters: [String: String]) -> Request {
        replacing(\.queryParameters, with: queryParameters)
    }

    func withBody<Body: Encodable>(_ body: Body) -> Request {
        guard let data = try? JSONEncoder().encode(body) else { return self }
        return replacing(\.bodyData, with: data)
    }

    func withRawBody(_ data: Data) -> Request {
        replacing(\.bodyData, with: data)
    }

    func withMultipartFormData(imageData: Data, fieldName: String, fileName: String) -> Request {
        let boundary = "Boundary-\(UUID().uuidString)"
        let contentType = "multipart/form-data; boundary=\(boundary)"

        var body = Data()

        // Add form field
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"\(fieldName)\"; filename=\"\(fileName)\"\r\n".data(using: .utf8)!)
        body.append("Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!)
        body.append(imageData)
        body.append("\r\n--\(boundary)--\r\n".data(using: .utf8)!)

        return self
            .withRawBody(body)
            .withHeaders(["Content-Type": contentType])
    }

    func withHeaders(_ additionalHeaders: [String: String]) -> Request {
        var mergedHeaders = headers
        additionalHeaders.forEach { mergedHeaders[$0.key] = $0.value }
        return replacing(\.headers, with: mergedHeaders)
    }

    func withContentType(_ type: ContentType) -> Request {
        replacing(\.contentType, with: type)
    }

    func withAcceptType(_ type: AcceptType) -> Request {
        replacing(\.acceptType, with: type)
    }

    func withAuthorization() -> Request {
        replacing(\.requiresAuth, with: true)
    }
}

private extension Request {
    func replacing<T>(_ keyPath: WritableKeyPath<Request, T>, with value: T) -> Request {
        var copy = self
        copy[keyPath: keyPath] = value
        return copy
    }
}

// MARK: - URLRequest Builder

extension Request {
    func buildURLRequest(with accessToken: String? = nil) throws -> URLRequest {
        guard let url = URL(string: baseURLString)?.appendingPathComponent(path) else {
            throw RequestError.invalidBaseURLString(baseURLString)
        }

        guard var components = URLComponents(url: url, resolvingAgainstBaseURL: true) else {
            throw RequestError.invalidURL(url)
        }

        if let queryParameters {
            components.queryItems = queryParameters.map { URLQueryItem(name: $0.key, value: $0.value) }
        }

        guard let componentsURL = components.url else {
            throw RequestError.nilComponentsURL
        }

        var urlRequest = URLRequest(url: componentsURL)

        urlRequest.httpMethod = method.rawValue

        if let acceptType {
            urlRequest.setValue(acceptType.rawValue, forHTTPHeaderField: "Accept")
        }

        if method.hasBody {
            urlRequest.setValue(contentType.rawValue, forHTTPHeaderField: "Content-Type")
        }

        if let bodyData {
            urlRequest.httpBody = bodyData
        }

        headers.forEach { urlRequest.setValue($0.value, forHTTPHeaderField: $0.key) }

        if requiresAuth, let accessToken {
            urlRequest.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        }

        return urlRequest
    }
}
