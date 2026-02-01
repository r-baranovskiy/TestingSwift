import Foundation

public enum Predicate {

    case contains(String)
    case doesNotContain(String)

    case exists
    case doesNotExist

    case `is`(String)
    case isNot(String)

    case isLike(String)
    case isNotLike(String)

    case isHittable
    case isNotHittable

    case isEnabled
    case isNotEnabled


    public var predicate: NSPredicate {
        switch self {
        case .contains(let value):
            return NSPredicate(format: "label CONTAINS[c] %@", value)
        case .doesNotContain(let value):
            return NSPredicate(format: "NOT (label CONTAINS[c] %@)", value)
        case .exists:
            return NSPredicate(format: "exists == true")
        case .doesNotExist:
            return NSPredicate(format: "exists == false")
        case .is(let value):
            return NSPredicate(format: "value == %@", value)

        case .isNot(let value):
            return NSPredicate(format: "value != %@", value)
        case .isLike(let value):
            return NSPredicate(format: "value LIKE[cd] %@", value)
        case .isNotLike(let value):
            return NSPredicate(format: "NOT (value LIKE[cd] %@)", value)
        case .isHittable:
            return NSPredicate(format: "isHittable == true")
        case .isNotHittable:
            return NSPredicate(format: "isHittable == false")
        case .isEnabled:
            return NSPredicate(format: "isEnabled == true")
        case .isNotEnabled:
            return NSPredicate(format: "isEnabled == false")
        }
    }
}
