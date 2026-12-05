import Utils

public final class AoC_2019_Day13 {
    private let program: [Int]
    public init(_ input: Input) throws { program = try input.wholeInput.integers }

    private struct Arcade {
        var screen: [SIMD2<Int>: Int] = [:]
        var score = 0
        var paddleX = 0, ballX = 0

        mutating func draw(x: Int, y: Int, value: Int) {
            if x == -1 && y == 0 { score = value; return }
            screen[SIMD2(x, y)] = value
            if value == 3 { paddleX = x }
            if value == 4 { ballX = x }
        }
    }

    private func play(freePlay: Bool) -> Arcade {
        var computer = IntcodeComputer(program)
        if freePlay { computer[0] = 2 }
        var game = Arcade()
        while true {
            switch computer.nextEvent() {
            case .output(let x):
                guard case .output(let y) = computer.nextEvent(),
                      case .output(let value) = computer.nextEvent() else { return game }
                game.draw(x: x, y: y, value: value)
            case .needsInput: computer.input.append((game.ballX - game.paddleX).signum())
            case .halted: return game
            }
        }
    }

    package func tile(x: Int, y: Int) -> Int { play(freePlay: false).screen[SIMD2(x, y), default: 0] }
    public func solvePart1() -> Int { play(freePlay: false).screen.values.count { $0 == 2 } }
    public func solvePart2() -> Int { play(freePlay: true).score }
}
