import Utils

public final class AoC_2017_Day7 {
    private struct Program {
        let weight: Int
        let children: [String]
    }

    private let programs: [String: Program]
    private let root: String

    public init(_ input: Input) throws {
        var programs: [String: Program] = [:]
        for line in try input.wholeInput.lines {
            let halves = line.components(separatedBy: " -> ")
            guard let name = line.words.first, let weight = halves[0].integers.first else { throw ParseError() }
            let children = halves.count > 1 ? halves[1].components(separatedBy: ", ") : []
            programs[name] = Program(weight: weight, children: children)
        }
        guard let root = Set(programs.keys).subtracting(programs.values.flatMap(\.children)).first else { throw ParseError() }
        self.root = root
        self.programs = programs
    }

    public func solvePart1() -> String { root }
    public func solvePart2() -> Int { weigh(root).correction ?? 0 }

    private func weigh(_ name: String) -> (total: Int, correction: Int?) {
        let program = programs[name]!
        let branches = program.children.map(weigh)
        let total = program.weight + branches.sum(of: \.total)
        if let correction = branches.compactMap(\.correction).first { return (total, correction) }
        let weights = branches.map(\.total).frequencies()
        guard weights.count > 1, let balanced = weights.first(where: { $0.value > 1 })?.key,
              let odd = branches.firstIndex(where: { $0.total != balanced }) else { return (total, nil) }
        return (total, programs[program.children[odd]]!.weight + balanced - branches[odd].total)
    }
}
