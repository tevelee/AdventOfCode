import Algorithms
import RegexBuilder
import Foundation

/// Captures an Int using the supplied digit and sign rules. The default accepts unsigned ASCII digits.
@inlinable public func integerCapture(matching pattern: Regex<Substring> = /[0-9]+/) -> TryCapture<(Substring, Int)> {
    TryCapture(pattern) { Int($0) }
}

/// Skips the whole match and passes its typed captures to `transform` in order.
@inlinable public func dropFirst<First, each Capture, Result>(
    _ transform: @escaping (repeat each Capture) -> Result
) -> (First, repeat each Capture) -> Result {
    { (_: First, captures: repeat each Capture) in transform(repeat each captures) }
}

extension Regex {
    /// Returns the typed output of a whole-record match or identifies the invalid input.
    @inlinable public func parse(_ input: String, as record: String) throws(ParseError) -> RegexOutput {
        guard let match = input.wholeMatch(of: self) else {
            throw ParseError("Invalid \(record): \(input)")
        }
        return match.output
    }

    /// Transforms the output of a whole-record match, for example with `dropFirst(Move.init)`.
    @inlinable public func parse<Result>(
        _ input: String, as record: String, using transform: (RegexOutput) -> Result
    ) throws(ParseError) -> Result {
        transform(try parse(input, as: record))
    }

    @inlinable public static func ~=(regex: Self, input: String) -> Bool {
        input.wholeMatch(of: regex) != nil
    }

    @inlinable public static func ~=(regex: Self, input: Substring) -> Bool {
        input.wholeMatch(of: regex) != nil
    }
}

extension Regex.Match {
    /// Returns the first participating capture of the requested type, skipping the whole match.
    public func firstCapture<Value>(of type: Value.Type) -> Value? {
        AnyRegexOutput(self).dropFirst().firstNonNil { capture in
            guard capture.range != nil else { return nil }
            return capture.value as? Value
        }
    }
}

extension Capture {
    /// Matches the inner pattern as one prefix and transforms its complete, typed output.
    /// The prefix is atomic once matched.
    package init<Fields, Value>(
        @RegexComponentBuilder _ pattern: () -> Regex<Fields>,
        fromCaptures transform: @escaping (Fields) -> Value
    ) where Output == (Substring, Value) {
        self.init(MatchedPrefix(pattern: pattern())) { transform($0.output) }
    }
}

private struct MatchedPrefix<Fields>: CustomConsumingRegexComponent {
    typealias RegexOutput = Regex<Fields>.Match
    let pattern: Regex<Fields>

    func consuming(
        _ input: String, startingAt index: String.Index, in bounds: Range<String.Index>
    ) throws -> (upperBound: String.Index, output: RegexOutput)? {
        guard let match = try pattern.prefixMatch(in: input[index..<bounds.upperBound]) else { return nil }
        return (match.range.upperBound, match)
    }
}

extension Locale {
    public static let english = Locale(identifier: "en-US")
}

extension RegexComponent where Self == Integer {
    @inlinable public static var integer: Self {
        Integer()
    }
}

public struct Integer: RegexComponent {
    public typealias RegexOutput = Int

    @inlinable public init() {}

    @inlinable public var regex: Regex<Int> {
        Regex {
            .localizedInteger(locale: .english).grouping(.never).sign(strategy: .automatic)
        }
    }
}
