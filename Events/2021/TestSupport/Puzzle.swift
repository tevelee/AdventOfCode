import Foundation
import Testing
import Utils

protocol Puzzle {
    init(_ input: Input) throws
}

extension Puzzle {
    init() throws {
        let day = try #require(String(describing: Self.self).integers.last)
        let name = String(format: "Day%02d", day)
        let url = try #require(Bundle.module.url(forResource: name, withExtension: "txt"))
        try self.init(.contentsOfFile(url))
    }
}
