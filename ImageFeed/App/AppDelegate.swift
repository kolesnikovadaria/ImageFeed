//import UIKit
//import ProgressHUD
//import SwiftUI
//
//@main
//class AppDelegate: UIResponder, UIApplicationDelegate {
//
//
//
//    func application(
//        _ application: UIApplication,
//        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
//    ) -> Bool {
//        if ProcessInfo.processInfo.arguments.contains("resetAuth") {
//            OAuth2TokenStorage.shared.token = nil
//        }
//        if ProcessInfo.processInfo.environment["XCTestConfigurationFilePath"] == nil {
//            ProgressHUD.animationType = .activityIndicator
//            ProgressHUD.colorHUD = .white
//            ProgressHUD.colorAnimation = .black
//        }
//        return true
//    }
//
//    // MARK: UISceneSession Lifecycle
//
//    func application(
//       _ application: UIApplication,
//       configurationForConnecting connectingSceneSession: UISceneSession,
//       options: UIScene.ConnectionOptions
//    ) -> UISceneConfiguration {
//       let sceneConfiguration = UISceneConfiguration(         
//           name: "Main",
//           sessionRole: connectingSceneSession.role
//       )
//       sceneConfiguration.delegateClass = SceneDelegate.self
//       return sceneConfiguration
//    }
//    
//    
//
//    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
//    }
//
//
//}
//
import UIKit
import WebKit
import ProgressHUD
import SwiftUI

@main
final class AppDelegate: UIResponder, UIApplicationDelegate {

    // MARK: - UIApplicationDelegate
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        if ProcessInfo.processInfo.arguments.contains("resetAuth") {
            OAuth2TokenStorage.shared.token = nil
            HTTPCookieStorage.shared.removeCookies(since: Date.distantPast)
            WKWebsiteDataStore.default().removeData(
                ofTypes: WKWebsiteDataStore.allWebsiteDataTypes(),
                modifiedSince: Date.distantPast
            ) {}
        }
        
        if ProcessInfo.processInfo.environment["XCTestConfigurationFilePath"] == nil {
            ProgressHUD.animationType = .activityIndicator
            ProgressHUD.colorHUD = .white
            ProgressHUD.colorAnimation = .black
        }
        
        return true
    }

    // MARK: - UISceneSession Lifecycle
    func application(
        _ application: UIApplication,
        configurationForConnecting connectingSceneSession: UISceneSession,
        options: UIScene.ConnectionOptions
    ) -> UISceneConfiguration {
        let sceneConfiguration = UISceneConfiguration(
            name: "Main",
            sessionRole: connectingSceneSession.role
        )
        sceneConfiguration.delegateClass = SceneDelegate.self
        return sceneConfiguration
    }

    func application(
        _ application: UIApplication,
        didDiscardSceneSessions sceneSessions: Set<UISceneSession>
    ) {}
}
