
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
    static let kBaseURL          = "https://api.myescapegame.fr/"
}
enum Environment {
    case production
    case development
}

struct AppConfig {
    // MARK: - SWITCH_ENVIRONMENT
    //We need to update token in the commondata package as well, search for SWITCH_ENVIRONMENT in the code base. It is at two places one is here and one is in common data. We need to comment the prod one and uncomment dev one for this.
    static let currentEnvironment: Environment = .production  // Change this flag to switch env
    
    static var baseURL: String {
        switch currentEnvironment {
        case .production:
            return "https://api.myescapegame.fr/"
        case .development:
            return "https://api.DEV.myescapegame.fr/"
        }
    }
    
    static var graphQLEndpoint: String {
        switch currentEnvironment {
        case .production:
            return "https://api.myescapegame.fr/graph"
        case .development:
            return "https://api.DEV.myescapegame.fr/graph"
        }
    }

    static var mediaStorageBaseURL: String {
        switch currentEnvironment {
        case .production:
            return "https://myescapeprdstorage.blob.core.windows.net/media-private/"
        case .development:
            return "https://myescapedevstorage.blob.core.windows.net/media-private/"
        }
       
    }

    static var mediaURLPostfix: String {
        switch currentEnvironment {
        case .production:
            return "?sp=racwdl&st=2025-04-25T15:24:33Z&se=2030-05-31T23:24:33Z&spr=https&sv=2024-11-04&sr=c&sig=su9ZZITVAh2s2qpEXLSt5uJQVr0Tc6lNbyG6ivxITrM%3D"
        case .development:
            return "?sp=rac&st=2024-11-14T21:02:39Z&se=2027-06-27T04:02:39Z&spr=https&sv=2022-11-02&sr=c&sig=Ot74WcK6AluJbfn6lfe3TIOKXrpLZFIycQ0bbUR77Ns%3D"
        }
    }

    static var auth0TokenURL: String {
        return "https://dev-bj2yzfekcc3lydv8.us.auth0.com/oauth/token"
    }

    static var auth0ClientID: String {
        return "n4WyKrXP4ijf6tWvUwBmT5WL59fY7bHN"
    }

    static var auth0ClientSecret: String {
        return "loIYs1zn2XcFIp3zMc0pYe-W-4ELxdkC_mNdoS8cDSn1Sb5Mk2zRKUkDqwsEo-9W"
    }

    static var auth0Audience: String {
        return "https://dev-bj2yzfekcc3lydv8.us.auth0.com/api/v2/"
    }

    static var userManagementBaseURL: String {
        return "https://auth.myescapegame.fr/api/v2/users/"
    }

    static var subscriptionKey: String {
        switch currentEnvironment {
        case .production:
            return "bc19dcf13e754aed8f95ff7896072988"
        case .development:
            return "aada2cd75643490980a5e64827ed35ab"
        }
    }
}

enum WinLooseEnum: String {
    case win = "win"
    case lost = "lost"
    
    var apiParam: String {
        switch self {
        case .win:
            return "WIN"
        case .lost:
            return "LOST"
        }
    }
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
    var difficultyColor: UIColor {
        switch self {
        case .Easy:
            return UIColor.hexStringToUIColor(hexStr: "F1A2A2")
        case .Medium:
            return UIColor.hexStringToUIColor(hexStr: "DA9E50")
        case .Hard:
            return UIColor.hexStringToUIColor(hexStr: "7B0D04")
        case .Expert:
            return UIColor.black
       
        }
    }
}

postfix operator ~
postfix func ~ (string: String) -> String {
    return NSLocalizedString(string, comment: "")
}
