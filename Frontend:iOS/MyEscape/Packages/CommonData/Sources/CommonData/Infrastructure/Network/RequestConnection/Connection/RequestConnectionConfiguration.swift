import Foundation

final class RequestConnectionConfiguration {
    fileprivate init() {}

    // Public Configurations
    var configuration = URLSessionConfiguration.default
    var authenticationTokenKeyInHeader: String?
    var isLogging: Bool = false
    var timeoutInterval: TimeInterval = 30

    // MARK: - Singleton Instance

    class var shared: RequestConnectionConfiguration {
        enum Singleton {
            static let instance = RequestConnectionConfiguration()
        }
        return Singleton.instance
    }
}
