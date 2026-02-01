import XCTest
import AccessabilityIDs

final class MainViewScreenObject: BaseScreenObject
{
    lazy var mainView = app.otherElements[AccessabilityIdentifier.Main.mainView.rawValue]
    lazy var loginButton = app.buttons[AccessabilityIdentifier.Main.loginButton.rawValue]
}
