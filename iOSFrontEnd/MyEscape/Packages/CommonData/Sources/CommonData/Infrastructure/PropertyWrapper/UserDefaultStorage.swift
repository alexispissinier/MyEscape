import Foundation

private let storageIdentifier = "com.myescape.ios.localstorage."

@propertyWrapper struct UserDefaultStorage<Value> {
    let key: String

    var wrappedValue: Value? {
        get { UserDefaults.standard.value(forKey: storageIdentifier + key) as? Value }
        set {
            UserDefaults.standard.setValue(newValue, forKey: storageIdentifier + key)
            UserDefaults.standard.synchronize()
        }
    }
}

@propertyWrapper public struct UserDefaultCustomStorage<Value: Codable> {
    let key: String

    public var wrappedValue: Value? {
        get {
            if let data = UserDefaults.standard.value(forKey: storageIdentifier + key) as? Data {
                let value = try? JSONDecoder().decode(Value.self, from: data)
                return value
            }
            return nil
        }
        set {
            let data = try? JSONEncoder().encode(newValue)
            UserDefaults.standard.setValue(data, forKey: storageIdentifier + key)
            UserDefaults.standard.synchronize()
        }
    }
}
