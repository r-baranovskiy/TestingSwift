import UIKit
import SnapKit
import AccessabilityIDs

final class TestView: UIView
{
    private lazy var loginButton: UIButton = {
        let btn = UIButton()
        let action = UIAction { _ in
            print("Login")
        }
        btn.setTitle("LOGIN", for: .normal)
        btn.addAction(action, for: .touchUpInside)
        btn.backgroundColor = .systemBlue
        btn.titleLabel?.textColor = .white
        btn.layer.masksToBounds = true
        btn.layer.cornerRadius = 8.0
        btn.setAccessability(AccessabilityIdentifier.Main.loginButton)
        return btn
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setAccessability(AccessabilityIdentifier.Main.mainView)
        backgroundColor = .white
        addSubview(loginButton)
        loginButton.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.height.equalTo(50)
            make.directionalHorizontalEdges.equalToSuperview().inset(16)
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
