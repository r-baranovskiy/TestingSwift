import XCTest

final class TestingSwiftUITests: XCTestCase {
    func test_view_exist() {
        // Given
        let env = Environment()
        let sut = env.sut
        
        // When
        env.app.launch()
        
        // Then
        sut.assert(sut.mainView, [.exists])
    }
    
    func test_login_button_controll_exist() {
        // Given
        let env = Environment()
        let sut = env.sut
        
        // When
        env.app.launch()
        sut.loginButton.tap()
        
        // Then
        sut.assert(sut.loginButton, [.contains("LOGIN"), .isEnabled])
    }
}

private extension TestingSwiftUITests
{
    final class Environment
    {
        let app = XCUIApplication()
        let sut: MainViewScreenObject
        
        init() {
            self.sut = MainViewScreenObject(app: app)
        }
    }
}
