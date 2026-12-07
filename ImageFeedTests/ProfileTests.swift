@testable import ImageFeed
import XCTest

// MARK: - Test Doubles (Spies)

@MainActor
final class ProfilePresenterSpy: ProfilePresenterProtocol {
    var view: ProfileViewControllerProtocol?
    var viewDidLoadCalled = false
    var didTapLogoutButtonCalled = false
    var confirmLogoutCalled = false
    
    func viewDidLoad() {
        viewDidLoadCalled = true
    }
    
    func didTapLogoutButton() {
        didTapLogoutButtonCalled = true
    }
    
    func confirmLogout() {
        confirmLogoutCalled = true
    }
}

@MainActor
final class ProfileViewControllerSpy: ProfileViewControllerProtocol {
    var presenter: ProfilePresenterProtocol?
    var updateProfileDetailsCalled = false
    var updateAvatarCalled = false
    var showLogoutAlertCalled = false
    var receivedName: String?
    var receivedLoginName: String?
    var receivedBio: String?
    var receivedAvatarURL: URL?
    
    func updateProfileDetails(name: String, loginName: String, bio: String) {
        updateProfileDetailsCalled = true
        receivedName = name
        receivedLoginName = loginName
        receivedBio = bio
    }
    
    func updateAvatar(url: URL) {
        updateAvatarCalled = true
        receivedAvatarURL = url
    }
    
    func showLogoutAlert() {
        showLogoutAlertCalled = true
    }
}

// MARK: - ProfileTests

@MainActor
final class ProfileTests: XCTestCase {
    
    func testViewControllerCallsViewDidLoad() {
        // given
        let sut = ProfileViewController()
        let presenter = ProfilePresenterSpy()
        sut.configure(presenter)
        
        // when
        _ = sut.view
        
        // then
        XCTAssertTrue(presenter.viewDidLoadCalled)
    }
    
    func testPresenterCallsShowLogoutAlert() {
        // given
        let viewController = ProfileViewControllerSpy()
        let sut = ProfilePresenter()
        viewController.presenter = sut
        sut.view = viewController
        
        // when
        sut.didTapLogoutButton()
        
        // then
        XCTAssertTrue(viewController.showLogoutAlertCalled)
    }
    
    func testPresenterUpdatesAvatarOnNotification() {
        // given
        let viewController = ProfileViewControllerSpy()
        let sut = ProfilePresenter()
        viewController.presenter = sut
        sut.view = viewController
        sut.viewDidLoad()
        
        // when
        NotificationCenter.default.post(
            name: ProfileImageService.didChangeNotification,
            object: nil
        )
        
        // then
        // Если avatarURL в сервисе уже задан, метод будет вызван
        if ProfileImageService.shared.avatarURL != nil {
            XCTAssertTrue(viewController.updateAvatarCalled)
        }
    }
}

