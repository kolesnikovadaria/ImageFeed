@testable import ImageFeed
import XCTest

// MARK: - Test Doubles (Spies)

@MainActor
final class ImagesListPresenterSpy: ImagesListPresenterProtocol {
    var view: ImagesListViewControllerProtocol?
    var photosCount: Int = 0
    var viewDidLoadCalled = false
    var viewWillAppearCalled = false
    var willDisplayRowCalled = false
    var didTapLikeCalled = false
    
    private let stubPhoto = Photo(
        id: "1",
        size: CGSize(width: 100, height: 100),
        createdAt: Date(),
        welcomeDescription: "Test",
        thumbImageURL: "https://example.com",
        largeImageURL: "https://example.com",
        isLiked: false
    )
    
    func viewDidLoad() {
        viewDidLoadCalled = true
    }
    
    func photo(at index: Int) -> Photo {
        return stubPhoto
    }
    
    func formattedDate(for photo: Photo) -> String {
        return "1 января 2026"
    }
    
    func willDisplayRow(at indexPath: IndexPath) {
        willDisplayRowCalled = true
    }
    
    func didTapLike(at indexPath: IndexPath, completion: @escaping (Bool) -> Void) {
        didTapLikeCalled = true
        completion(true)
    }
}

@MainActor
final class ImagesListViewControllerSpy: ImagesListViewControllerProtocol {
    var presenter: ImagesListPresenterProtocol?
    var updateTableViewAnimatedCalled = false
    var showLikeErrorAlertCalled = false
    var showLoadingHUDCalled = false
     var hideLoadingHUDCalled = false
    
    
    func updateTableViewAnimated(oldCount: Int, newCount: Int) {
        updateTableViewAnimatedCalled = true
    }
    
    func showLikeErrorAlert() {
        showLikeErrorAlertCalled = true
    }
    func showLoadingHUD() {
        showLoadingHUDCalled = true
    }
    
    func hideLoadingHUD() {
        hideLoadingHUDCalled = true
    }
}

// MARK: - ImagesListTests

@MainActor
final class ImagesListTests: XCTestCase {
    
    func testViewControllerCallsViewDidLoad() {
        // given
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let sut = storyboard.instantiateViewController(
            withIdentifier: "ImagesListViewController"
        ) as! ImagesListViewController
        let presenter = ImagesListPresenterSpy()
        sut.configure(presenter)
        
        // when
        _ = sut.view
        
        // then
        XCTAssertTrue(presenter.viewDidLoadCalled)
    }
    
    func testPresenterFormatsNilDateAsEmptyString() {
        // given
        let sut = ImagesListPresenter()
        let photoWithoutDate = Photo(
            id: "1",
            size: CGSize(width: 100, height: 100),
            createdAt: nil,
            welcomeDescription: nil,
            thumbImageURL: "",
            largeImageURL: "",
            isLiked: false
        )
        
        // when
        let formatted = sut.formattedDate(for: photoWithoutDate)
        
        // then
        XCTAssertEqual(formatted, "")
    }
    
    func testPresenterFormatsValidDate() {
        // given
        let sut = ImagesListPresenter()
        let date = Date(timeIntervalSince1970: 0)
        let photoWithDate = Photo(
            id: "1",
            size: CGSize(width: 100, height: 100),
            createdAt: date,
            welcomeDescription: nil,
            thumbImageURL: "",
            largeImageURL: "",
            isLiked: false
        )
        
        // when
        let formatted = sut.formattedDate(for: photoWithDate)
        
        // then
        XCTAssertFalse(formatted.isEmpty)
    }
}

