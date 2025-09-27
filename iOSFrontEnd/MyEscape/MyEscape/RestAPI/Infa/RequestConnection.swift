import Foundation

public final class RequestConnection {
    private let urlSession: URLSession
    private let serverPath: String?

    public init(serverPath: String?) {
        self.serverPath = serverPath
        urlSession = URLSession(configuration: RequestConnectionConfiguration.shared.configuration)
        #if DEBUG
        RequestConnectionConfiguration.shared.isLogging = true
        #endif
    }

    /**
     Perform request to fetch data
     - parameter request:           request
     - parameter userInfo:          userinfo
     - parameter completionHandler: handler
     */
    func performService(
        _ service: RequestProtocol,
        requestBody: RequestBody? = nil,
        headers: [String: String]?,
        completionHandler: @escaping (_ response: NetworkResponse) -> Void
    ) -> URLSessionDataTask {
        var request = service.prepareRequest(requestBody: requestBody, serverPath: serverPath)
        for (key, value) in headers ?? [:] {
            request.setValue(value, forHTTPHeaderField: key)
        }
        let task = urlSession.dataTask(with: request) { [weak self] data, response, error in
            guard let self = self else { return }
//            self.logResponse(
//                response, data: data, error: error, inputBody: request.httpBody, method: request.httpMethod
//            )
            let dataResponse = NetworkResponse(data: data, response: response, error: error, service: service)
            completionHandler(dataResponse)
        }
        task.resume()
        return task
    }

    private func logResponse(_ response: URLResponse?, data: Data?, error: Error?, inputBody: Data?, method: String?) {
        #if DEBUG
        let path = response?.url?.absoluteString ?? ""
        let statusCode = (response as? HTTPURLResponse)?.statusCode ?? 0
        let dataString = String(data: data ?? Data(), encoding: .utf8) ?? ""
        let inputString = String(data: inputBody ?? Data(), encoding: .utf8) ?? ""
        Logger.log("*************************************")
        Logger.log("Path:", method ?? "", path)
        Logger.log("Parameters:", inputString)
        Logger.log("Status Code:", statusCode)
        do {
            let jsonObject = try JSONSerialization.jsonObject(with: data ?? Data())
            let prettyJsonData = try JSONSerialization.data(withJSONObject: jsonObject, options: .prettyPrinted)
            let prettyPrintedJson = String(data: prettyJsonData, encoding: .utf8) ?? ""
            Logger.log("Response:", prettyPrintedJson)
        } catch {
            Logger.log("Response:", dataString)
        }
        Logger.log("Error:", error ?? "N/A")
        Logger.log("*************************************")
        #endif
    }
}
