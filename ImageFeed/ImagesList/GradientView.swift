import UIKit

final class GradientView: UIView {

    override class var layerClass: AnyClass {
        CAGradientLayer.self
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupGradient()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupGradient()
    }

    private func setupGradient() {
        guard let gradientLayer = layer as? CAGradientLayer else {
            return
        }

        gradientLayer.colors = [
            UIColor.ypBackground.withAlphaComponent(0).cgColor,
            UIColor.ypBackground.withAlphaComponent(1).cgColor
        ]

        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0)
        gradientLayer.endPoint = CGPoint(x: 0.5, y: 1)

        backgroundColor = .clear
        isUserInteractionEnabled = false
    }
}
