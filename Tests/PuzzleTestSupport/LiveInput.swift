import Foundation
import Testing
import Utils

extension Input {
    /// Loads the input beside the calling test, e.g. 2024_Day16.txt for 2024_Day16Tests.swift.
    package static func live(in bundle: Bundle, fileID: String = #fileID) throws -> Input {
        let filename = URL(filePath: fileID).lastPathComponent
        let suffix = "Tests.swift"
        try #require(filename.hasSuffix(suffix), "Expected a puzzle test filename, got \(filename)")
        let name = String(filename.dropLast(suffix.count))
        let url = try #require(bundle.url(forResource: name, withExtension: "txt"), "Missing live input \(name).txt")
        return .contentsOfFile(url)
    }
}
