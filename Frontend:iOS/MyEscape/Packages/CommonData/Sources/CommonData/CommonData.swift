public class CommonData {
    public static let shared: CommonData = .init()

    private(set) var networkClient: NetworkClient!
    private init() {}

    public static func initialize(with baseUrl: String) {
        shared.networkClient = NetworkClient(baseUrl: baseUrl)
    }

    static func perform<T: Codable>(
        service: APIService,
        input: Codable?,
        success: ((T) -> Void)?,
        failed: ((Error) -> Void)?
    ) {
        shared.networkClient.performService(
            service: service,
            requestBody: .init(model: input)
        ) { (result: T) in
            success?(result)
        } failed: { error in
            failed?(error)
        }
    }

    static func uploadFile<T: Codable>(
        service: APIService,
        input: RequestBody?,
        success: ((T) -> Void)?,
        failed: ((Error) -> Void)?
    ) {
        shared.networkClient.performService(
            service: service,
            requestBody: input
        ) { (result: T) in
            success?(result)
        } failed: { error in
            failed?(error)
        }
    }
}
