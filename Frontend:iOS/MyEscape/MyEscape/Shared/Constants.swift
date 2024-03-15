
import Foundation
import UIKit

let screenWidth  = UIScreen.main.bounds.width
let screenHeight = UIScreen.main.bounds.height

enum Constants {
    enum Api {
        static let apiUrl = "https://api.github.com/"
        static let term = "term"
        static let limit = "limit"
        static let endpoint = "search/repositories"
    }
    
    enum LibraryKeys{
        static let GoogleAPIKey = "AIzaSyCB78y5kktmDoxwNBcxY38QcXpDnq0CHy4"
    }
}

enum UserDefaultsKeys: String {
    case isLoggedIn = "isEscapeLoggedIn"
    case loggedInUserId = "loggedInUserId"
    case authToken = "authToken"
    case isStaging = "isStaging"
    case isPushNotificationPermissionAvailable = "isPushNotificationPermissionAvailable"
}

struct AppConstant{
//    static var kBaseURL : String {
//        get {
//            return AppController.shared.getBaseURL()
//        }
//    }
//    static let kBaseURL             = ""
    static let kBaseURL          = ""
}
enum WinLooseEnum: String {
    case win = "win"
    case lose = "lose"
}

enum DifficultyEnum: String {
    case Easy = "1"
    case Medium = "2"
    case Hard = "3"
    case Expert = "4"
    
    var displayTitle: String {
        switch self {
        case .Easy:
            return "Easy"~
        case .Medium:
            return "Medium"~
        case .Hard:
            return "Hard"~
        case .Expert:
            return "Expert"~
        }
    }
}

postfix operator ~
postfix func ~ (string: String) -> String {
    return NSLocalizedString(string, comment: "")
}
