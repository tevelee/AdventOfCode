import Utils

public final class AoC_2017_Day16 {
    private enum Move {
        case spin(Int), exchange(Int, Int), partner(Character, Character)
    }
    private let moves: [Move]

    public init(_ input: Input) throws {
        moves = try input.wholeInput.trimmingCharacters(in: .whitespacesAndNewlines).split(separator: ",").map { move in
            let arguments = move.dropFirst().split(separator: "/")
            switch move.first {
            case "s": return .spin(Int(arguments[0])!)
            case "x": return .exchange(Int(arguments[0])!, Int(arguments[1])!)
            case "p": return .partner(Character(String(arguments[0])), Character(String(arguments[1])))
            default: throw ParseError()
            }
        }
    }

    private func dance(_ lineup: inout [Character]) {
        for move in moves {
            switch move {
            case let .spin(count):
                let split = lineup.count - count % lineup.count
                lineup = Array(lineup[split...] + lineup[..<split])
            case let .exchange(left, right): lineup.swapAt(left, right)
            case let .partner(left, right): lineup.swapAt(lineup.firstIndex(of: left)!, lineup.firstIndex(of: right)!)
            }
        }
    }

    public func solvePart1(programs: String) -> String { solvePart2(programs: programs, dances: 1) }

    public func solvePart2(programs: String, dances: Int) -> String {
        var lineup = Array(programs)
        for round in 0..<dances {
            dance(&lineup)
            if String(lineup) == programs {
                for _ in 0..<(dances % (round + 1)) { dance(&lineup) }
                break
            }
        }
        return String(lineup)
    }
}
