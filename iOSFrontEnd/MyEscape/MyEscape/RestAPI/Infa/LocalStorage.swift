import Foundation

public struct LocalStorage {
    @UserDefaultCustomStorage(key: "authCredentials") static var userCred: UserCred?
}

public extension LocalStorage {
    static func updateUserCred(_ userCred: UserCred) {
        LocalStorage.userCred = userCred
    }
    static var cred: UserCred?{
        userCred
    }
}

public extension LocalStorage {
    static func clear() {
        userCred = nil
    }
}
