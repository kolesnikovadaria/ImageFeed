import Foundation


// MARK: - Constants
enum Constants {
    static let accessKey = "BqFQEnyW8fgeMC9g96Sa22GaQvwmtl97qte4xLYUSXo"
    static let secretKey = "1TZmBIGzzEcIFbD0vOpF6Ttsh5QIJ5l4V5Jyxym14L4"
    //static let redirectURI = "myapp://ImageFeedDK"
    static let redirectURI = "myapp://unsplash-auth"
    static let accessScope = "public+read_user+write_likes"
    static let defaultBaseURLString = "https://api.unsplash.com"
    static let unsplashAuthorizeURLString = "https://unsplash.com/oauth/authorize"
}

// MARK: - AuthConfiguration
struct AuthConfiguration {
    
// MARK: - Public Properties

    let accessKey: String
    let secretKey: String
    let redirectURI: String
    let accessScope: String
    let defaultBaseURLString: String
    let authURLString: String

    // MARK: - Static Properties
    static var standard: AuthConfiguration {
          return AuthConfiguration(accessKey: Constants.accessKey,
                                   secretKey: Constants.secretKey,
                                   redirectURI: Constants.redirectURI,
                                   accessScope: Constants.accessScope,
                                   authURLString: Constants.unsplashAuthorizeURLString,
                                   defaultBaseURLString: Constants.defaultBaseURLString)
      }
    // MARK: - Initializers
    init(accessKey: String, secretKey: String, redirectURI: String, accessScope: String, authURLString: String, defaultBaseURLString: String) {
        self.accessKey = accessKey
        self.secretKey = secretKey
        self.redirectURI = redirectURI
        self.accessScope = accessScope
        self.defaultBaseURLString = defaultBaseURLString
        self.authURLString = authURLString
    }
}
