import Foundation
import Algorithms

public enum Input: Sendable {
    case staticString(StaticString)
    case text(String)
    case contentsOfFile(URL)

    @inlinable public var wholeInput: String {
        get throws {
            switch self {
            case .staticString(let value):
                return String(staticString: value)
            case .text(let value):
                return value
            case .contentsOfFile(let url):
                return try String(contentsOf: url, encoding: .utf8)
            }
        }
    }

    /// Nonempty lines, read on demand. A final newline terminates the last record.
    /// Use `wholeInput.paragraphs` when blank lines separate groups in the puzzle.
    @inlinable public var lines: Lines {
        switch self {
        case .staticString(let value):
            return Input.text(String(staticString: value)).lines
        case .text(let value):
            return value.utf8.async.lines.eraseToAnyAsyncSequence()
        case .contentsOfFile(let url):
            return url.lines.eraseToAnyAsyncSequence()
        }
    }

    @inlinable public var characters: some AsyncSequence<Character, any Error> {
        switch self {
        case .staticString(let value):
            return String(staticString: value).async.eraseToAnyAsyncSequence()
        case .text(let value):
            return value.async.eraseToAnyAsyncSequence()
        case .contentsOfFile(let url):
            return url.resourceBytes.characters.eraseToAnyAsyncSequence()
        }
    }
}

extension Input: ExpressibleByStringLiteral {
    @inlinable public init(stringLiteral value: StaticString) {
        self = .staticString(value)
    }
}

extension String {
    @usableFromInline init(staticString: StaticString) {
        self = staticString.withUTF8Buffer { buffer in
            String(decoding: buffer, as: UTF8.self)
        }
    }
}
