//
//  SkeletonContainerView.swift
//  MyEscape
//
//  Created by Kshitij on 01/08/23.
//

import UIKit
import SkeletonView

public class SkeletonContainerView: UIView {
    public init(
        frame: CGRect,
        backgroundColor: UIColor = .init(red: 0.92, green: 0.97, blue: 0.94, alpha: 1),
        configurations: [Configuration]
    ) {
        super.init(frame: frame)
        self.backgroundColor = backgroundColor
        initializeUI(with: configurations)
        startAnimation()
    }

    public func startAnimation() {
        let start = UIColor.appRed.withAlphaComponent(0.30)
        let end = UIColor.appRed.withAlphaComponent(0.40)
        for view in subviews where view.isSkeletonable {
            view.showAnimatedGradientSkeleton(
                usingGradient: .init(
                    baseColor: start,
                    secondaryColor: end
                )
            )
        }
    }

    public func stopAnimation() {
        for view in subviews where view.isSkeletonable {
            view.hideSkeleton()
        }
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

private extension SkeletonContainerView {
    func initializeUI(with configurations: [Configuration]) {
        for configuration in configurations {
            addSubview(getView(from: configuration))
        }
    }
    
    func getView(from configuration: Configuration) -> UIView {
        switch configuration {
        case let .skeleton(frame, cornerRadius):
            let view = UIView(frame: frame)
            view.layer.cornerRadius = cornerRadius
            view.clipsToBounds = true
            view.isSkeletonable = true
            return view
        case let .view(frame, backgroundColor, cornerRadius):
            let view = UIView(frame: frame)
            view.backgroundColor = backgroundColor
            view.layer.cornerRadius = cornerRadius
            view.clipsToBounds = true
            view.isSkeletonable = false
            return view
        }
    }
}

public extension SkeletonContainerView {
    enum Configuration {
        case skeleton(frame: CGRect, cornerRadius: CGFloat = 8)
        case view(frame: CGRect, backgroundColor: UIColor, cornerRadius: CGFloat = 8)
    }
}

fileprivate extension UIColor {
    static func from(code: CGFloat, alpha: CGFloat) -> UIColor {
        .init(red: code/255.0, green: code/255.0, blue: code/255.0, alpha: alpha)
    }
}

