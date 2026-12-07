//import UIKit
//import Kingfisher
//
//enum ConstantProfileView {
//    enum ProfileView {
//        static let namePlaceholder = "Имя не указано"
//        static let nicknamePlaceholder = "@неизвестный_пользователь"
//        static let descriptionPlaceholder = "Профиль не заполнен"
//        static let logoutImage = "Exit"
//        
//        static let backgroundColor = "YP Black"
//        static let whiteColor = "YP White"
//        static let grayColor = "YP Gray"
//    }
//}
//
//final class ProfileViewController: UIViewController {
//    
//    // MARK: - Services
//    private let profileService = ProfileService.shared
//    private var profileImageServiceObserver: NSObjectProtocol?
//    
//    
//    // MARK: - UI Elements
//    
//    private let imageView: UIImageView = {
//        let profileImage = UIImage(systemName: "person.circle.fill")?
//            .withTintColor(.lightGray, renderingMode: .alwaysOriginal)
//            .withConfiguration(UIImage.SymbolConfiguration(pointSize: 70, weight: .regular, scale: .large))
//        let imageView = UIImageView(image: profileImage)
//        imageView.contentMode = .scaleAspectFit
//        imageView.clipsToBounds = true
//        imageView.layer.cornerRadius = 35
//        imageView.translatesAutoresizingMaskIntoConstraints = false
//        return imageView
//    }()
//    
//    private lazy var nameLabel: UILabel = {
//        let label = UILabel()
//        label.text = ConstantProfileView.ProfileView.namePlaceholder
//        label.textColor = UIColor(named: ConstantProfileView.ProfileView.whiteColor) ?? .white
//        label.font = UIFont.systemFont(ofSize: 23, weight: .bold)
//        label.translatesAutoresizingMaskIntoConstraints = false
//        return label
//    }()
//    
//    private lazy var loginNameLabel: UILabel = {
//        let label = UILabel()
//        label.text = ConstantProfileView.ProfileView.nicknamePlaceholder
//        label.textColor = UIColor(named: ConstantProfileView.ProfileView.grayColor) ?? .gray
//        label.font = UIFont.systemFont(ofSize: 13, weight: .regular)
//        label.translatesAutoresizingMaskIntoConstraints = false
//        return label
//    }()
//    
//    private lazy var descriptionLabel: UILabel = {
//        let label = UILabel()
//        label.text = ConstantProfileView.ProfileView.descriptionPlaceholder
//        label.textColor = UIColor(named: ConstantProfileView.ProfileView.whiteColor) ?? .white
//        label.font = UIFont.systemFont(ofSize: 13, weight: .regular)
//        label.translatesAutoresizingMaskIntoConstraints = false
//        return label
//    }()
//    
//    private lazy var logoutButton: UIButton = {
//        let image = UIImage(named: ConstantProfileView.ProfileView.logoutImage) ?? UIImage()
//        let button = UIButton.systemButton(
//            with: image,
//            target: self,
//            action: #selector(didTapLogoutButton)
//        )
//        button.tintColor = .red
//        button.translatesAutoresizingMaskIntoConstraints = false
//        return button
//    }()
//    
//    // MARK: - Lifecycle
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        setupConstraints()
//        
//        if let profile = ProfileService.shared.profile {
//            updateProfileDetails(profile: profile)
//        }
//        
//        profileImageServiceObserver = NotificationCenter.default
//            .addObserver(
//                forName: ProfileImageService.didChangeNotification,
//                object: nil,
//                queue: .main
//            ) { [weak self] _ in
//                guard let self = self else { return }
//                self.updateAvatar()
//            }
//        
//        updateAvatar()
//    }
//    
//    // MARK: - Logic
//    private func updateAvatar() {
//        guard
//            let profileImageURL = ProfileImageService.shared.avatarURL,
//            let imageUrl = URL(string: profileImageURL)
//        else { return }
//        
//        let placeholderImage = UIImage(systemName: "person.circle.fill")?
//            .withTintColor(.lightGray, renderingMode: .alwaysOriginal)
//            .withConfiguration(UIImage.SymbolConfiguration(pointSize: 70, weight: .regular, scale: .large))
//        
//        let processor = RoundCornerImageProcessor(cornerRadius: 35)
//        imageView.kf.indicatorType = .activity
//        imageView.kf.setImage(
//            with: imageUrl,
//            placeholder: placeholderImage,
//            options: [
//                .processor(processor),
//                .scaleFactor(UIScreen.main.scale),
//                .cacheOriginalImage,
//                .forceRefresh
//            ])
//    }
//    
//    
//    private func updateProfileDetails(profile: Profile) {
//        nameLabel.text = profile.name.isEmpty
//        ? ConstantProfileView.ProfileView.namePlaceholder
//        : profile.name
//        
//        loginNameLabel.text = profile.loginName.isEmpty
//        ? ConstantProfileView.ProfileView.nicknamePlaceholder
//        : profile.loginName
//        
//        descriptionLabel.text = (profile.bio?.isEmpty ?? true)
//        ? ConstantProfileView.ProfileView.descriptionPlaceholder
//        : profile.bio
//    }
//    
//    // MARK: - Actions
//    @objc private func didTapLogoutButton() {
//        let alert = UIAlertController(
//                   title: "Пока, пока!",
//                   message: "Уверены, что хотите выйти?",
//                   preferredStyle: .alert
//               )
//               
//               let yesAction = UIAlertAction(title: "Да", style: .default) { _ in
//                   ProfileLogoutService.shared.logout()
//               }
//               
//               let noAction = UIAlertAction(title: "Нет", style: .cancel)
//               
//               alert.addAction(yesAction)
//               alert.addAction(noAction)
//               
//               present(alert, animated: true)
//           }
//    
//    // MARK: - Setup UI
//    private func setupConstraints() {
//        
//        view.backgroundColor = UIColor(named: ConstantProfileView.ProfileView.backgroundColor)
//        
//        view.addSubview(imageView)
//        view.addSubview(nameLabel)
//        view.addSubview(loginNameLabel)
//        view.addSubview(descriptionLabel)
//        view.addSubview(logoutButton)
//        
//        let size: CGFloat = 70
//        NSLayoutConstraint.activate([
//            imageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 56),
//            imageView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
//            imageView.widthAnchor.constraint(equalToConstant: size),
//            imageView.heightAnchor.constraint(equalToConstant: size),
//            
//            nameLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 8),
//            nameLabel.leadingAnchor.constraint(equalTo: imageView.leadingAnchor),
//            
//            loginNameLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 8),
//            loginNameLabel.leadingAnchor.constraint(equalTo: imageView.leadingAnchor),
//            
//            descriptionLabel.topAnchor.constraint(equalTo: loginNameLabel.bottomAnchor, constant: 8),
//            descriptionLabel.leadingAnchor.constraint(equalTo: imageView.leadingAnchor),
//            
//            logoutButton.centerYAnchor.constraint(equalTo: imageView.centerYAnchor),
//            logoutButton.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16)
//        ])
//    }
//}
//
//
import UIKit
import Kingfisher

final class ProfileViewController: UIViewController & ProfileViewControllerProtocol {
    
    // MARK: - Public Properties
    var presenter: ProfilePresenterProtocol?
    
    // MARK: - Private Properties (UI)
    private lazy var avatarImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "avatar_placeholder")
        imageView.layer.cornerRadius = 35
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private lazy var nameLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.font = .systemFont(ofSize: 23, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var loginNameLabel: UILabel = {
        let label = UILabel()
        label.textColor = UIColor(named: "ypGray") ?? .gray
        label.font = .systemFont(ofSize: 13, weight: .regular)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var descriptionLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.font = .systemFont(ofSize: 13, weight: .regular)
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var logoutButton: UIButton = {
        let button = UIButton(type: .system)
        let image = UIImage(named: "logout_button") ?? UIImage(systemName: "ipad.and.arrow.forward")
        button.setImage(image, for: .normal)
        button.tintColor = UIColor(named: "ypRed") ?? .systemRed
        button.addTarget(self, action: #selector(didTapLogoutButton), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.accessibilityIdentifier = "logout button"
        return button
    }()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
        setupConstraints()
        presenter?.viewDidLoad()
    }
    
    // MARK: - Public Methods
    func configure(_ presenter: ProfilePresenterProtocol) {
        self.presenter = presenter
        presenter.view = self
    }
    
    func updateProfileDetails(name: String, loginName: String, bio: String) {
        nameLabel.text = name
        loginNameLabel.text = loginName
        descriptionLabel.text = bio
    }
    
    func updateAvatar(url: URL) {
        let processor = RoundCornerImageProcessor(cornerRadius: 35)
        avatarImageView.kf.setImage(
            with: url,
            placeholder: UIImage(named: "avatar_placeholder"),
            options: [.processor(processor)]
        )
    }
    
    func showLogoutAlert() {
        let alert = UIAlertController(
            title: "Пока, пока!",
            message: "Уверены что хотите выйти?",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Да", style: .default) { [weak self] _ in
            self?.presenter?.confirmLogout()
        })
        alert.addAction(UIAlertAction(title: "Нет", style: .cancel))
        present(alert, animated: true)
    }
    
    // MARK: - Private Methods
    private func setupViews() {
        view.backgroundColor = UIColor(named: "ypBlack") ?? .black
        view.addSubview(avatarImageView)
        view.addSubview(nameLabel)
        view.addSubview(loginNameLabel)
        view.addSubview(descriptionLabel)
        view.addSubview(logoutButton)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            avatarImageView.widthAnchor.constraint(equalToConstant: 70),
            avatarImageView.heightAnchor.constraint(equalToConstant: 70),
            avatarImageView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            avatarImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 32),
            
            nameLabel.leadingAnchor.constraint(equalTo: avatarImageView.leadingAnchor),
            nameLabel.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            nameLabel.topAnchor.constraint(equalTo: avatarImageView.bottomAnchor, constant: 8),
            
            loginNameLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            loginNameLabel.trailingAnchor.constraint(equalTo: nameLabel.trailingAnchor),
            loginNameLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 8),
            
            descriptionLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            descriptionLabel.trailingAnchor.constraint(equalTo: nameLabel.trailingAnchor),
            descriptionLabel.topAnchor.constraint(equalTo: loginNameLabel.bottomAnchor, constant: 8),
            
            logoutButton.widthAnchor.constraint(equalToConstant: 44),
            logoutButton.heightAnchor.constraint(equalToConstant: 44),
            logoutButton.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            logoutButton.centerYAnchor.constraint(equalTo: avatarImageView.centerYAnchor)
        ])
    }
    
    // MARK: - Actions
    @objc private func didTapLogoutButton() {
        presenter?.didTapLogoutButton()
    }
}
