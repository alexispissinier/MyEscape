import Foundation

struct Logger {
    static func log(_ message: Any...) {
        if RequestConnectionConfiguration.shared.isLogging {
            for item in message {
                print(item, separator: " ", terminator: " ")
            }
            print("")
        }
    }
}
