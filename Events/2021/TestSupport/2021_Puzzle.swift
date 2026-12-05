import Foundation
import Testing
import Utils

protocol Puzzle {
    init(_ input: Input) throws
}

extension Puzzle {
    init() throws {
        let (year, day) = try String(describing: Self.self).integers.elements()
        let name = String(format: "%d_Day%02d", year, day)
        let url = try #require(Bundle.module.url(forResource: name, withExtension: "txt"))
        try self.init(.contentsOfFile(url))
    }
}
