import Foundation
import UIKit

public class NetworkClient {
    private let connection: RequestConnection

    public var unauthorizedAccess: (() -> Void)?
    public var headers: [String: String] = [:]

    init(baseUrl: String) {
        connection = .init(serverPath: baseUrl)
    }

    @discardableResult
    func performService<T: Codable>(
        service: RequestProtocol,
        requestBody: RequestBody? = nil,
        success: ((T) -> Void)? = nil,
        failed: ((Error) -> Void)? = nil
    ) -> URLSessionDataTask {
        connection.performService(
            service,
            requestBody: requestBody,
            headers: headers
        ) { [weak self] response in
            guard let self = self else { return }
            if let error = response.error {
                failed?(error)
            } else if response.isStatusSuccess {
                if let model = response.data?.decode(
                    model: T.self,
                    dateDecodingStrategy: service.dateDecodingStrategy()
                ) {
                    success?(model)
                } else {
                    failed?(self.generateError(
                        with: "Failed to parse into \(T.self)",
                        status: response.httpStatusCode.rawValue
                    ))
                }
            } else if response.httpStatusCode == .unauthorized {
                self.unauthorizedAccess?()
            } else if let model = response.data?.decode(model: ApiResponseMessage.self, dateDecodingStrategy: service.dateDecodingStrategy()) {
                failed?(self.generateError(
                    with: model.message ?? response.httpStatusCode.statusDescription,
                    status: response.httpStatusCode.rawValue
                ))
            } else {
                failed?(self.generateError(
                    with: response.httpStatusCode.statusDescription,
                    status: response.httpStatusCode.rawValue
                ))
            }
        }
    }
    
    private func generateError(with message: String, status: Int) -> Error {
        NSError(
            domain: "NETWORKERROR",
            code: status,
            userInfo: [
                NSLocalizedDescriptionKey: message
            ]
        )
    }
}

extension Data {
    fileprivate func decode<T: Decodable>(
        model: T.Type,
        dateDecodingStrategy: JSONDecoder.DateDecodingStrategy?
    ) -> T? {
        do {
            let decoder = JSONDecoder()
            if let dateDecodingStrategy {
                decoder.dateDecodingStrategy = dateDecodingStrategy
            }
            return try decoder.decode(T.self, from: self)
        } catch {
            Logger.log(error)
        }
        return nil
    }
}
