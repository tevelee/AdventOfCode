import Utils

public final class AoC_2017_Day25 {
    private struct Action { let write: Bool, right: Bool, next: Int }
    private let actions: [[Action]]
    private let start, steps: Int

    public init(_ input: Input) throws {
        let paragraphs = try input.wholeInput.paragraphs
        guard let header = paragraphs.first, header.count == 2, let steps = header[1].integers.first else { throw ParseError() }
        func state(in line: String) -> String { String(line.words.last!.dropLast()) }
        let ids = Dictionary(uniqueKeysWithValues: paragraphs.dropFirst().enumerated().map { (state(in: $1[0]), $0) })
        guard let start = ids[state(in: header[0])] else { throw ParseError() }
        self.start = start
        self.steps = steps
        actions = try paragraphs.dropFirst().map { state in
            guard state.count == 9 else { throw ParseError() }
            return try [2, 6].map { index in
                let name = String(state[index + 2].words.last!.dropLast())
                guard let next = ids[name] else { throw ParseError() }
                return Action(write: state[index].integers.first == 1, right: state[index + 1].contains("right"), next: next)
            }
        }
    }

    public func solvePart1() -> Int {
        var left: [Bool] = [], right: [Bool] = [], head = false, state = start
        for _ in 0..<steps {
            let action = actions[state][head ? 1 : 0]
            if action.right {
                left.append(action.write)
                head = right.popLast() ?? false
            } else {
                right.append(action.write)
                head = left.popLast() ?? false
            }
            state = action.next
        }
        return left.count(where: { $0 }) + right.count(where: { $0 }) + (head ? 1 : 0)
    }
}
