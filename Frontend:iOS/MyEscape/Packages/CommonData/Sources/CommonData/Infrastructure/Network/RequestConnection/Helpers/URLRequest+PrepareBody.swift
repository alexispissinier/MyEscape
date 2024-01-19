import Foundation

extension URLRequest {
    mutating func prepareHeaders(_ headers: [String: String]) {
        for (key, value) in headers {
            addValue(value, forHTTPHeaderField: key)
        }
    }
}

extension URLRequest {
    mutating func prepareBody(_ requestBody: RequestBody, service: RequestProtocol) {
        switch requestBody.bodyEncodeType {
        case .json:
            prepareJSONBody(requestBody, dateEncodingStrategy: service.dateEncodingStrategy())
        case .formData:
            prepareFormURLEncodedBody(requestBody, dateEncodingStrategy: service.dateEncodingStrategy())
        case .binary:
            httpBody = requestBody.data
        default:
            if httpMethod == "GET" {
                prepareGETBody(requestBody, dateEncodingStrategy: service.dateEncodingStrategy())
            } else {
                prepareJSONBody(requestBody, dateEncodingStrategy: service.dateEncodingStrategy())
            }
        }
        preparePathParams(requestBody, dateEncodingStrategy: service.dateEncodingStrategy())
    }

    mutating func preparePathParams(_ requestBody: RequestBody, dateEncodingStrategy: JSONEncoder.DateEncodingStrategy?) {
        let params = requestBody.getBodyDictionary(dateEncodingStrategy)
        var absoluteString = url?.absoluteString ?? ""
        for (key, value) in params {
            guard absoluteString.contains(":\(key)") else { continue }
            if let item = value as? String {
                absoluteString = absoluteString.replacingOccurrences(of: ":\(key)", with: item)
            } else {
                absoluteString = absoluteString.replacingOccurrences(of: ":\(key)", with: "\(value)")
            }
        }
        // Assign updated url
        url = URL(string: absoluteString)
    }

    private mutating func prepareGETBody(_ requestBody: RequestBody, dateEncodingStrategy: JSONEncoder.DateEncodingStrategy?) {
        let params = requestBody.getBodyDictionary(dateEncodingStrategy)
        // Prepare query items
        var queryItems = [URLQueryItem]()
        let allPathParams = url?.absoluteString.components(separatedBy: "/").filter { $0.contains(":") } ?? []
        var isKeyAdded = false
        for (key, value) in params {
            if allPathParams.contains(":\(key)") { continue }
            if let item = value as? String {
                queryItems.append(URLQueryItem(name: key, value: item))
            } else {
                queryItems.append(URLQueryItem(name: key, value: (value as AnyObject).description))
            }
            isKeyAdded = true
        }
        // Assign query items
        if isKeyAdded {
            var components = URLComponents(string: url?.absoluteString ?? "")
            components?.queryItems = queryItems
            url = components?.url
        }
    }

    private mutating func prepareJSONBody(_ requestBody: RequestBody, dateEncodingStrategy: JSONEncoder.DateEncodingStrategy?) {
        let params = requestBody.getBodyDictionary(dateEncodingStrategy)
        do {
            let data: Data = try JSONSerialization.data(withJSONObject: params, options: .prettyPrinted)
            httpBody = data
            addValue("application/json", forHTTPHeaderField: "Content-Type")
            addValue("application/json", forHTTPHeaderField: "Accept")
        } catch let parseError {
            Logger.log(parseError)
        }
    }

    private mutating func prepareFormDataBody(_ requestBody: RequestBody, dateEncodingStrategy: JSONEncoder.DateEncodingStrategy?) {
        let params = requestBody.getBodyDictionary(dateEncodingStrategy)
        var data = [String]()
        for (key, value) in params {
            data.append(key + "=\(value)")
        }
        let formDataBody = data.map { String($0) }.joined(separator: "&")
        httpBody = formDataBody.data(using: .utf8)
    }

    private mutating func prepareFormURLEncodedBody(_ requestBody: RequestBody, dateEncodingStrategy: JSONEncoder.DateEncodingStrategy?) {
        let params = requestBody.getBodyDictionary(dateEncodingStrategy)
        let boundary = UUID().uuidString

        var requestData = Data()
        // Append parameters body
        for (key, value) in params {
            requestData.appentString("--\(boundary)\r\n")
            requestData.appentString("Content-Disposition:form-data; name=\"\(key)\"")
            requestData.appentString("\r\n\r\n\(value)\r\n")
        }

        // Append Files
        for (key, file) in requestBody.files ?? [:] {
            requestData.appentString("--\(boundary)\r\n")
            requestData.appentString("Content-Disposition: form-data; name=\"\(key)\"; filename=\"\(file.name)\"\r\n")
            requestData.appentString("Content-Type: \"\(file.contentType)\"\r\n\r\n")
            requestData.append(file.data)
            requestData.appentString("\r\n")
        }

        requestData.appentString("--\(boundary)--\r\n")
        httpBody = requestData
        addValue(requestData.count.description, forHTTPHeaderField: "Content-Length")
        addValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
    }

    private mutating func prepareTextBody(_ requestBody: RequestBody, dateEncodingStrategy: JSONEncoder.DateEncodingStrategy?) {
        let params = requestBody.getBodyDictionary(dateEncodingStrategy)
        var data = [String]()
        for (key, value) in params {
            data.append(key + ":\(value)")
        }
    }
}

private extension RequestBody {
    func getBodyDictionary(_ dateEncodingStrategy: JSONEncoder.DateEncodingStrategy?) -> [String: Any] {
        if let body = model {
            return body.toJSONRequest(keyEncodingStrategy, dateEncodingStrategy: dateEncodingStrategy)
        } else if let body = bodyInKeyValuePair {
            return body
        }
        return [:]
    }
}

private extension Encodable {
    func toJSONRequest(_ keyEncodingStrategy: JSONEncoder.KeyEncodingStrategy?, dateEncodingStrategy: JSONEncoder.DateEncodingStrategy?) -> [String: Any] {
        do {
            let encoder = JSONEncoder()
            if let strategy = keyEncodingStrategy { encoder.keyEncodingStrategy = strategy }
            if let strategy = dateEncodingStrategy { encoder.dateEncodingStrategy = strategy }
            let jsonData = try encoder.encode(self)
            let json = try JSONSerialization.jsonObject(with: jsonData, options: JSONSerialization.ReadingOptions.allowFragments)
            return json as? [String: Any] ?? [:]
        } catch {
            Logger.log(error)
            return [:]
        }
    }
}

extension Data {
    fileprivate mutating func appentString(_ string: String) {
        guard let data = string.data(using: .utf8) else { return }
        append(data)
    }
}
