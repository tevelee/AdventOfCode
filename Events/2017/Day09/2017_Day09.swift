import Utils

public final class AoC_2017_Day9 {
    private let input: Input

    public init(_ input: Input) { self.input = input }

    private func parse() async throws -> (score: Int, garbage: Int) {
        var depth = 0, score = 0, garbage = 0
        var inGarbage = false, canceled = false
        for try await character in input.characters {
            if canceled {
                canceled = false
            } else if inGarbage {
                switch character {
                case "!": canceled = true
                case ">": inGarbage = false
                default: garbage += 1
                }
            } else {
                switch character {
                case "<": inGarbage = true
                case "{": depth += 1
                case "}": score += depth; depth -= 1
                default: break
                }
            }
        }
        return (score, garbage)
    }

    public func solvePart1() async throws -> Int { try await parse().score }
    public func solvePart2() async throws -> Int { try await parse().garbage }
}
