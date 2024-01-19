import Foundation

public struct RequestBody {
    var headers: [String: Any]?
    var model: Codable?
    var bodyInKeyValuePair: [String: Any]?
    var data: Data?
    var files: [String: File]?
    var bodyEncodeType: RequestBodyEncodeType?
    var keyEncodingStrategy: JSONEncoder.KeyEncodingStrategy?
    
    public struct File {
        let name: String
        let contentType: String
        let data: Data
    }
}
