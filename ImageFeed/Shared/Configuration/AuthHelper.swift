import Foundation

// MARK: - AuthHelperProtocol

protocol AuthHelperProtocol {
    func authRequest() -> URLRequest?
    func code(from url: URL) -> String?
}

// MARK: - AuthHelperProtocol
final class AuthHelper: AuthHelperProtocol {
    
    // MARK: - Public Properties
    let configuration: AuthConfiguration

    // MARK: - Initializers
    init(configuration: AuthConfiguration = .standard) {
        self.configuration = configuration
    }
    
    // MARK: - Public Methods
    func authRequest() -> URLRequest? {
        guard let url = authURL() else { return nil }
        
        return URLRequest(url: url)
    }

    func authURL() -> URL? {
        guard var urlComponents = URLComponents(string: configuration.authURLString) else {
            return nil
        }
        urlComponents.queryItems = [
            URLQueryItem(name: "client_id", value: configuration.accessKey),
            URLQueryItem(name: "redirect_uri", value: configuration.redirectURI),
            URLQueryItem(name: "response_type", value: "code"),
            URLQueryItem(name: "scope", value: configuration.accessScope)
        ]
        
        return urlComponents.url
    }
    
    func code(from url: URL) -> String? {
        if let urlComponents = URLComponents(string: url.absoluteString),
           let items = urlComponents.queryItems,
           let codeItem = items.first(where: { $0.name == "code" }) {
            return codeItem.value
        }
        return nil
    }
}
  
//    func code(from url: URL) -> String? {
//        guard
//            let urlComponents = URLComponents(string: url.absoluteString),
//            let items = urlComponents.queryItems,
//            let codeItem = items.first(where: { $0.name == "code" })
//        else {
//            return nil
//        }
//        
//        let isCustomRedirect = (url.scheme?.lowercased() == "myapp" && url.host?.lowercased() == "ImageFeedDK")
//        let isNativeRedirect = (urlComponents.path == "/oauth/authorize/native")
//        
//        guard isCustomRedirect || isNativeRedirect else {
//            return nil
//        }
//        
//        return codeItem.value
//    }
// }
