import UIKit

class BottomSheetContainerViewController<T: UIView>: UIViewController {
    private var containerTopConstraint: NSLayoutConstraint!
    private var containerBottomConstraint: NSLayoutConstraint!
    private var animationDuration: CGFloat = 0.3
    private var bottomView: UIView = .init(frame: .zero)
    private let backgroundColor: UIColor = .black.withAlphaComponent(0.6)
    var onDismiss: (() -> ())?
    var containerView: T
    var isBackgroundClose = true
    var bottomViewColor: UIColor? {
        didSet {
            bottomView.backgroundColor = bottomViewColor
        }
    }

    init() {
        containerView = T.fromNib()
        super.init(nibName: nil, bundle: nil)
        modalPresentationStyle = .overCurrentContext
        bottomView.backgroundColor = .white
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        initializeUI()
        addConstraints()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        presentContainerView()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        bottomViewColor = containerView.backgroundColor
    }

    func show(on controller: UIViewController) {
        controller.present(self, animated: false, completion: nil)
    }

    func hide(completion: (() -> Void)? = nil) {
        dismissContainerView { [weak self] in
            self?.dismiss(animated: false, completion: {
                self?.onDismiss?()
                completion?()
            })
        }
    }

    @objc private func backgroundDismissTapped() {
        guard isBackgroundClose else { return }
        dismissContainerView { [weak self] in
            self?.onDismiss?()
            self?.dismiss(animated: false, completion: nil)
        }
    }
}

extension BottomSheetContainerViewController {
    private func presentContainerView() {
        UIView.animate(withDuration: animationDuration) {
            self.view.backgroundColor = self.backgroundColor
            self.containerTopConstraint.isActive = false
            self.containerBottomConstraint.isActive = true
            self.view.layoutIfNeeded()
        }
    }

    private func dismissContainerView(completion: @escaping () -> Void) {
        UIView.animate(withDuration: animationDuration) {
            self.view.backgroundColor = .clear
            self.containerTopConstraint.isActive = true
            self.containerBottomConstraint.isActive = false
            self.view.layoutIfNeeded()
        } completion: { _ in
            completion()
        }
    }

    private func initializeUI() {
        let closeButton = UIButton(frame: .zero)
        closeButton.translatesAutoresizingMaskIntoConstraints = false
        closeButton.addTarget(self, action: #selector(backgroundDismissTapped), for: .touchUpInside)
        view.addSubview(closeButton)
        
        NSLayoutConstraint.activate([
            closeButton.topAnchor.constraint(equalTo: view.topAnchor),
            closeButton.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            closeButton.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            closeButton.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        bottomView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bottomView)

        view.backgroundColor = .clear
        containerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(containerView)
    }

    private func addConstraints() {
        NSLayoutConstraint.activate([
            bottomView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            bottomView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            bottomView.topAnchor.constraint(equalTo: containerView.bottomAnchor),
            bottomView.heightAnchor.constraint(equalToConstant: 60)
        ])

        NSLayoutConstraint.activate([
            containerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])

        containerTopConstraint = containerView.topAnchor.constraint(equalTo: view.bottomAnchor)
        containerTopConstraint.isActive = true

        containerBottomConstraint = containerView.bottomAnchor.constraint(
            equalTo: view.safeAreaLayoutGuide.bottomAnchor
        )
        containerBottomConstraint.isActive = false
    }
}
