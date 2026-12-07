import XCTest

class ImageFeedUITests: XCTestCase {
    private let app = XCUIApplication()
    
    override func setUpWithError() throws {
        continueAfterFailure = false
    }
    
    func testAuth() throws {
        app.launchArguments = ["resetAuth"]
        app.launch()
        
        let authButton = app.buttons["Authenticate"]
        XCTAssertTrue(authButton.waitForExistence(timeout: 10))
        authButton.tap()
        
        let webView = app.webViews["UnsplashWebView"]
        XCTAssertTrue(webView.waitForExistence(timeout: 10))
        
        // Закрываем баннер «We Care About Your Privacy», если он появился
        let acceptButton = webView.buttons["I Accept"]
        if acceptButton.waitForExistence(timeout: 3) {
            acceptButton.tap()
        }
        
        let loginTextField = webView.descendants(matching: .textField).element
        XCTAssertTrue(loginTextField.waitForExistence(timeout: 15))
        
        loginTextField.tap()
        sleep(1)
        app.typeText("dasha.tal@yandex.ru")
        
        
        app.typeText("\t")
        sleep(1)
        
        app.typeText("kUjxa6-ranmov-syrkic")
        app.typeText("\n")
        
        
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
        cell.swipeUp()
        
        sleep(2)
        
        let cellToLike = tablesQuery.children(matching: .cell).element(boundBy: 1)
        
        cellToLike.buttons["like button off"].tap()
        cellToLike.buttons["like button on"].tap()
        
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
        
        sleep(3)
        app.tabBars.buttons.element(boundBy: 1).tap()
        
        XCTAssertTrue(app.staticTexts["Daria Kolesnikova"].exists)
        XCTAssertTrue(app.staticTexts["@talyanovadaria"].exists)
        
        app.buttons["logout button"].tap()
        
        app.alerts["Пока, пока!"].scrollViews.otherElements.buttons["Да"].tap()
    }
}
