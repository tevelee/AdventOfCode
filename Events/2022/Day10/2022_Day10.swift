import Utils

public final class AoC_2022_Day10 {
    private let input: Input

    public init(_ input: Input) {
        self.input = input
    }

    public func solvePart1() async throws -> Int {
        var signalStrength = 0
        try await forEachCycle { cycle, registerX in
            if (cycle - 20).isMultiple(of: 40) {
                signalStrength += cycle * registerX
            }
        }
        return signalStrength
    }

    public func solvePart2() async throws -> String {
        let rows = try await renderScreen().lines
        return String((0..<8).map { letter in
            let glyph = rows.map { $0.dropFirst(letter * 5).prefix(4) }.joined(separator: "\n")
            return characters4x6[glyph] ?? "?"
        })
    }

    func renderScreen() async throws -> String {
        var screen = ""
        try await forEachCycle { cycle, registerX in
            let column = (cycle - 1) % 40
            if column == 0 && cycle > 1 { screen.append("\n") }
            let sprite = (registerX - 1)...(registerX + 1)
            screen.append(sprite.contains(column) ? "#" : ".")
        }
        return screen
    }

    private func forEachCycle(_ tick: (Int, Int) -> Void) async throws {
        var cycle = 0
        var registerX = 1
        for try await line in input.lines {
            try Task.checkCancellation()
            let instruction = try Instruction(line)
            for _ in 0..<instruction.cycleCount {
                cycle += 1
                tick(cycle, registerX)
            }
            if case .addX(let amount) = instruction {
                registerX += amount
            }
        }
        try Task.checkCancellation()
    }
}

private enum Instruction {
    case noop
    case addX(Int)

    var cycleCount: Int {
        switch self {
        case .noop: 1
        case .addX: 2
        }
    }

    init(_ line: String) throws(ParseError) {
        if line == "noop" {
            self = .noop
        } else if let match = line.wholeMatch(of: /addx (?<amount>[+-]?[0-9]+)/),
                  let amount = Int(match.amount) {
            self = .addX(amount)
        } else {
            throw ParseError("Unknown CPU instruction: \(line)")
        }
    }
}
