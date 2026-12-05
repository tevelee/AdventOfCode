import Utils

public final class AoC_2025_Day10 {
    private let machines: [Machine]

    public init(_ input: Input) throws {
        machines = try input.wholeInput.lines.map { line in
            guard let match = line.wholeMatch(of: /\[(?<lights>[.#]+)\] (?<buttons>.*?) \{(?<joltages>.*?)\}/)?.output else {
                throw ParseError("Invalid machine diagram")
            }
            let lights = match.lights.map { $0 == "#" }
            let joltages = match.joltages.integers
            let buttons = match.buttons.matches(of: /\(.*?\)/).map { $0.output.integers }
            guard lights.count == joltages.count, buttons.allSatisfy({ $0.allSatisfy(lights.indices.contains) }) else {
                throw ParseError("Machine wiring does not match the panel")
            }
            let panel = ButtonPanel(buttons: buttons, counterCount: joltages.count)
            return Machine(lights: lights, joltages: joltages, panel: panel)
        }
    }

    public func solvePart1() -> Int {
        machines.sum { $0.panel.minimumPresses(lighting: $0.lights) ?? 0 }
    }

    public func solvePart2() -> Int {
        machines.sum { $0.panel.minimumPresses(for: $0.joltages) ?? 0 }
    }
}

private struct Machine {
    let lights: [Bool]
    let joltages: [Int]
    let panel: ButtonPanel
}

private struct ButtonPanel {
    private struct Presses {
        let increments: [Int]
        let count: Int
    }

    private let byParity: [[Int]: [Presses]]

    init(buttons: [[Int]], counterCount: Int) {
        let unpressed = Array(repeating: 0, count: counterCount)
        var combinations = [unpressed: 0]
        for button in buttons {
            for (increments, count) in combinations {
                var pressed = increments
                for counter in button { pressed[counter] += 1 }
                combinations[pressed] = min(combinations[pressed] ?? .max, count + 1)
            }
        }
        let presses = combinations.map { Presses(increments: $0.key, count: $0.value) }
        byParity = Dictionary(grouping: presses) { $0.increments.map { $0 % 2 } }
    }

    func minimumPresses(lighting lights: [Bool]) -> Int? {
        // Pressing a button twice cancels its effect on every light.
        byParity[lights.map { $0 ? 1 : 0 }]?.minValue(of: \.count)
    }

    func minimumPresses(for target: [Int]) -> Int? {
        var minimum: [[Int]: Int] = [:]
        func solve(_ target: [Int]) -> Int {
            if target.allSatisfy({ $0 == 0 }) { return 0 }
            if let cached = minimum[target] { return cached }

            // Press the buttons used an odd number of times once each. The rest
            // of the presses come in pairs, so the remaining target can be halved.
            var best = Int.max
            for presses in byParity[target.map { $0 % 2 }] ?? [] {
                let remainder = zip(target, presses.increments).map(-)
                guard remainder.allSatisfy({ $0 >= 0 }) else { continue }
                let pairs = solve(remainder.map { $0 / 2 })
                if pairs != .max { best = min(best, presses.count + 2 * pairs) }
            }
            minimum[target] = best
            return best
        }
        let presses = solve(target)
        return presses == .max ? nil : presses
    }
}
