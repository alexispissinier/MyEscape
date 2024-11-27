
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
    static let kBaseURL          = "https://api.dev.myescapegame.fr/"
}
enum WinLooseEnum: String {
    case win = "win"
    case lose = "lose"
    
    var apiParam: String {
        switch self {
        case .win:
            return "WIN"
        case .lose:
            return "LOSE"
        }
    }
}

enum DifficultyEnum: String {
    case Easy = "1"
    case Medium = "2"
    case Hard = "3"
    case Expert = "4"
    case unrated = "0"
    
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
        case .unrated:
            return "Unrated"~
        }
    }
    var difficultyColor: UIColor {
        switch self {
        case .Easy:
            return UIColor.hexStringToUIColor(hexStr: "2F6926")
        case .Medium:
            return UIColor.hexStringToUIColor(hexStr: "008425")
        case .Hard:
            return UIColor(red: 145/255.0, green: 57/255.0, blue: 57/255.0, alpha: 1.0)
        case .Expert:
            return UIColor.appRed
        case .unrated:
            return UIColor.lightGray
        }
    }
}

postfix operator ~
postfix func ~ (string: String) -> String {
    return NSLocalizedString(string, comment: "")
}
