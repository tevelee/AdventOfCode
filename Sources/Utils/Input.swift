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
                String(staticString: value)
            case .text(let value):
                value
            case .contentsOfFile(let url):
                try String(contentsOf: url, encoding: .utf8)
            }
        }
    }

    /// Nonempty lines, read on demand. A final newline terminates the last record.
    /// Use `wholeInput.paragraphs` when blank lines separate groups in the puzzle.
    @inlinable public var lines: Lines {
        switch self {
        case .staticString(let value):
            Input.text(String(staticString: value)).lines
        case .text(let value):
            value.utf8.async.lines.eraseToAnyAsyncSequence()
        case .contentsOfFile(let url):
            url.lines.eraseToAnyAsyncSequence()
        }
    }

    @inlinable public var characters: some AsyncSequence<Character, any Error> {
        switch self {
        case .staticString(let value):
            String(staticString: value).async.eraseToAnyAsyncSequence()
        case .text(let value):
            value.async.eraseToAnyAsyncSequence()
        case .contentsOfFile(let url):
            url.resourceBytes.characters.eraseToAnyAsyncSequence()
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
