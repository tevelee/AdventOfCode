import Utils

public final class AoC_2017_Day8 {
    private let input: Input

    public init(_ input: Input) { self.input = input }

    private func execute() async throws -> (final: Int, highest: Int) {
        var registers: [String: Int] = [:], highest = 0
        for try await line in input.lines {
            let words = line.words
            guard words.count == 7, let amount = Int(words[2]), let threshold = Int(words[6]) else { throw ParseError() }
            let register = registers[words[4], default: 0]
            let condition = switch words[5] {
            case "<": register < threshold
            case ">": register > threshold
            case "==": register == threshold
            case "!=": register != threshold
            case "<=": register <= threshold
            case ">=": register >= threshold
            default: throw ParseError()
            }
            if condition {
                registers[words[0], default: 0] += words[1] == "inc" ? amount : -amount
                highest = max(highest, registers[words[0]]!)
            }
        }
        return (registers.values.max() ?? 0, highest)
    }

    public func solvePart1() async throws -> Int { try await execute().final }
    public func solvePart2() async throws -> Int { try await execute().highest }
}
