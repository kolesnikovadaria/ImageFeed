import XCTest

class ImageFeedUITests: XCTestCase {
    private let app = XCUIApplication()
    
    override func setUpWithError() throws {
        continueAfterFailure = false
        app.launchArguments = ["UITest"]
    }
    
    func testAuth() throws {
        app.launchArguments = ["UITest", "resetAuth"]
        app.launch()
        
        let authButton = app.buttons["Authenticate"]
        XCTAssertTrue(authButton.waitForExistence(timeout: 10))
        authButton.tap()
        
        let webView = app.webViews["UnsplashWebView"]
        XCTAssertTrue(webView.waitForExistence(timeout: 10))
        
        let acceptButton = webView.buttons["I Accept"]
        if acceptButton.waitForExistence(timeout: 3) {
            acceptButton.tap()
        }
        
        let loginTextField = webView.descendants(matching: .textField).element
        XCTAssertTrue(loginTextField.waitForExistence(timeout: 15))
        
        loginTextField.tap()
        sleep(1)
        app.typeText("ЛОГИН")
        
        
        let doneButton = app.toolbars.buttons["Done"]
        if doneButton.exists {
            doneButton.tap()
        }
        
        UIPasteboard.general.string = "ПАРОЛЬ"

        let passwordTextField = webView.descendants(matching: .secureTextField).element
        XCTAssertTrue(passwordTextField.waitForExistence(timeout: 10))
        passwordTextField.tap()
        sleep(1)
        passwordTextField.doubleTap()

        let pasteButton = app.menuItems["Paste"].exists ? app.menuItems["Paste"] : app.menuItems["Вставить"]
        XCTAssertTrue(pasteButton.waitForExistence(timeout: 5))
        pasteButton.tap()

        
        if doneButton.exists {
            doneButton.tap()
        }

        let loginButton = webView.buttons["Login"]
        XCTAssertTrue(loginButton.waitForExistence(timeout: 5))
        loginButton.tap()
        
        let continueButton = webView.buttons.matching(
            NSPredicate(format: "label CONTAINS[c] 'Войти как' OR label CONTAINS[c] 'Continue as'")
        ).firstMatch
        if continueButton.waitForExistence(timeout: 10) {
            continueButton.tap()
        }
        
        let tablesQuery = app.tables
        let cell = tablesQuery.children(matching: .cell).element(boundBy: 0)
        XCTAssertTrue(cell.waitForExistence(timeout: 15))
    }
    
    func testFeed() throws {
        app.launch()
        
        let tablesQuery = app.tables
        
        let cell = tablesQuery.children(matching: .cell).element(boundBy: 0)
        XCTAssertTrue(cell.waitForExistence(timeout: 10))
        cell.swipeUp()
        
        sleep(2)
        
        let cellToLike = tablesQuery.children(matching: .cell).element(boundBy: 1)
        
        let likeOffButton = cellToLike.buttons["like button off"]
        let likeOnButton = cellToLike.buttons["like button on"]
        
        if likeOffButton.exists {
             likeOffButton.tap()
             XCTAssertTrue(likeOnButton.waitForExistence(timeout: 10))
             sleep(2)
             likeOnButton.tap()
             XCTAssertTrue(likeOffButton.waitForExistence(timeout: 10))
         } else {
             likeOnButton.tap()
             XCTAssertTrue(likeOffButton.waitForExistence(timeout: 10))
             sleep(2)
             likeOffButton.tap()
             XCTAssertTrue(likeOnButton.waitForExistence(timeout: 10))
         }
        
        sleep(2)
        
        cellToLike.tap()
        
        sleep(2)
        
        let image = app.scrollViews.images.element(boundBy: 0)
        // Zoom in
        image.pinch(withScale: 3, velocity: 1)
        // Zoom out
        image.pinch(withScale: 0.5, velocity: -1)
        
        let navBackButtonWhiteButton = app.buttons["nav back button white"]
        navBackButtonWhiteButton.tap()
    }

    
    func testProfile() throws {
        
        app.launch()
        
        let profileTabButton = app.tabBars.buttons.element(boundBy: 1)
        XCTAssertTrue(profileTabButton.waitForExistence(timeout: 15))
        profileTabButton.tap()
        
        XCTAssertTrue(app.staticTexts["Daria Kolesnikova"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["@talyanovadaria"].exists)
        
        app.buttons["logout button"].tap()
        
        let logoutAlert = app.alerts["Пока, пока!"]
        XCTAssertTrue(logoutAlert.waitForExistence(timeout: 5))
        logoutAlert.scrollViews.otherElements.buttons["Да"].tap()
    }
}
