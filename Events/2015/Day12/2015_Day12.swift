import CoreFoundation
import Foundation
import Utils

public final class AoC_2015_Day12 {
    private let document: Any

    public init(_ input: Input) throws {
        document = try JSONSerialization.jsonObject(with: Data(input.wholeInput.utf8), options: .fragmentsAllowed)
    }

    private func sum(_ value: Any, excludingRed: Bool) -> Int {
        switch value {
        case let number as NSNumber:
            CFGetTypeID(number) == CFBooleanGetTypeID() ? 0 : number.intValue
        case let children as [Any]:
            children.sum { sum($0, excludingRed: excludingRed) }
        case let object as [String: Any]:
            if excludingRed && object.values.contains(where: { $0 as? String == "red" }) { 0 }
            else { object.values.sum { sum($0, excludingRed: excludingRed) } }
        default: 0
        }
    }

    public func solvePart1() -> Int { sum(document, excludingRed: false) }
    public func solvePart2() -> Int { sum(document, excludingRed: true) }
}
