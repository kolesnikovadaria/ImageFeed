import Foundation
import UIKit

// MARK: - ImagesListViewControllerProtocol
@MainActor
protocol ImagesListViewControllerProtocol: AnyObject {
    var presenter: ImagesListPresenterProtocol? { get set }
    func updateTableViewAnimated(oldCount: Int, newCount: Int)
    func showLikeErrorAlert()
}

// MARK: - ImagesListPresenterProtocol
@MainActor
protocol ImagesListPresenterProtocol: AnyObject {
    var view: ImagesListViewControllerProtocol? { get set }
    var photosCount: Int { get }
    func viewDidLoad()
    func viewWillAppear()
    func photo(at index: Int) -> Photo
    func formattedDate(for photo: Photo) -> String
    func willDisplayRow(at indexPath: IndexPath)
    func didTapLike(at indexPath: IndexPath, completion: @escaping (Bool) -> Void)
}

// MARK: - ImagesListPresenter
final class ImagesListPresenter: ImagesListPresenterProtocol {
    
    // MARK: - Public Properties
    weak var view: ImagesListViewControllerProtocol?
    var photosCount: Int {
        photos.count
    }
    
    // MARK: - Private Properties
    private var photos: [Photo] = []
    private let imagesListService: ImagesListService
    private var imagesListServiceObserver: NSObjectProtocol?
    
    private lazy var dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        formatter.timeStyle = .none
        return formatter
    }()
    
    // MARK: - Initializers
    init(imagesListService: ImagesListService = .shared) {
        self.imagesListService = imagesListService
    }
    
    // MARK: - Public Methods
    func viewDidLoad() {
        imagesListServiceObserver = NotificationCenter.default.addObserver(
            forName: ImagesListService.didChangeNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            Task { @MainActor in
                self?.didUpdatePhotos()
            }
        }
        
        imagesListService.fetchPhotosNextPage()
    }
    
    func viewWillAppear() {
        if photos.isEmpty {
            imagesListService.fetchPhotosNextPage()
        }
    }
    
    func photo(at index: Int) -> Photo {
        photos[index]
    }
    
    func formattedDate(for photo: Photo) -> String {
        guard let createdAt = photo.createdAt else { return "" }
        return dateFormatter.string(from: createdAt)
    }
    
    func willDisplayRow(at indexPath: IndexPath) {
        if indexPath.row + 1 == photos.count {
            imagesListService.fetchPhotosNextPage()
        }
    }
    
    func didTapLike(at indexPath: IndexPath, completion: @escaping (Bool) -> Void) {
        let photo = photos[indexPath.row]
        
        UIBlockingProgressHUD.show()
        imagesListService.changeLike(photoId: photo.id, isLike: !photo.isLiked) { [weak self] result in
            guard let self = self else { return }
            UIBlockingProgressHUD.dismiss()
            
            switch result {
            case .success:
                self.photos = self.imagesListService.photos
                completion(self.photos[indexPath.row].isLiked)
            case .failure:
                self.view?.showLikeErrorAlert()
            }
        }
    }
    
    // MARK: - Private Methods
    private func didUpdatePhotos() {
        let oldCount = photos.count
        let newCount = imagesListService.photos.count
        photos = imagesListService.photos
        
        if oldCount != newCount {
            view?.updateTableViewAnimated(oldCount: oldCount, newCount: newCount)
        }
    }
}

