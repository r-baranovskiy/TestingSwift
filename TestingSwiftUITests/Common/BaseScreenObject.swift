import Foundation
import XCTest

public class BaseScreenObject
{
    public let app: XCUIApplication
    
    public init(app: XCUIApplication) {
        self.app = app
    }
    
    @discardableResult
    public func assert(_ element: XCUIElement,
                       _ predicates: [Predicate],
                       timeout: TimeInterval = 2) -> Self {
        let compound = NSCompoundPredicate(
            andPredicateWithSubpredicates: predicates.map { $0.predicate }
        )
        
        let expectation = XCTNSPredicateExpectation(
            predicate: compound,
            object: element
        )
        
        guard XCTWaiter.wait(for: [expectation], timeout: timeout) == .completed else {
            XCTFail("Element - \(element.description) not found with predicates: \(predicates)")
            return self
        }
        
        return self
    }
}
