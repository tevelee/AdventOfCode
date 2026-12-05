import Utils

public final class AoC_2020_Day18 {
    private let input: Input

    public init(_ input: Input) { self.input = input }

    public func solvePart1() async throws -> Int { try await homework(additionFirst: false) }
    public func solvePart2() async throws -> Int { try await homework(additionFirst: true) }

    private func homework(additionFirst: Bool) async throws -> Int {
        var sum = 0
        for try await line in input.lines {
            var expression = Expression(tokens: line.filter { !$0.isWhitespace }[...], additionFirst: additionFirst)
            sum += try expression.value()
            guard expression.tokens.isEmpty else { throw ParseError(line) }
        }
        return sum
    }

    private struct Expression {
        var tokens: Substring
        let additionFirst: Bool

        mutating func value(minimumPrecedence: Int = 0) throws -> Int {
            var result = try operand()
            while let op = tokens.first, op == "+" || op == "*" {
                let precedence = op == "+" && additionFirst ? 2 : 1
                guard precedence >= minimumPrecedence else { break }
                tokens.removeFirst()
                let right = try value(minimumPrecedence: precedence + 1)
                result = op == "+" ? result + right : result * right
            }
            return result
        }

        private mutating func operand() throws -> Int {
            if tokens.first == "(" {
                tokens.removeFirst()
                let nested = try value()
                guard tokens.popFirst() == ")" else { throw ParseError("Missing closing parenthesis") }
                return nested
            }
            let digits = tokens.prefix(while: \.isNumber)
            guard let number = Int(digits) else { throw ParseError("Expected number") }
            tokens = tokens[digits.endIndex...]
            return number
        }
    }
}
