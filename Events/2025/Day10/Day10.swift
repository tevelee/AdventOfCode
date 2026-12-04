import Utils
import Graphs

public final class AoC_2025_Day10 {
    private let machines: [Machine]

    public init(_ input: Input) throws {
        machines = try input.wholeInput.lines
            .compactMap { line -> Machine? in
                guard let match = try /\[(?<lights>.*?)\] (?<buttons>.*?) \{(?<joltages>.*?)\}/.wholeMatch(in: line)?.output else { return nil }
                let lights = match.lights.map { $0 == "#" }
                let joltages = match.joltages.integers
                precondition(lights.count == joltages.count)
                let buttons = match.buttons.matches(of: /\(.*?\)/).map { Set($0.output.integers) }
                return Machine(lights: lights, buttons: buttons, joltages: joltages)
            }
    }

    public func solvePart1() -> Int {
        machines.sum { minButtonPressesForLights($0) }
    }

    public func solvePart2() -> Int {
        machines.sum { minButtonPressesForJoltages($0) }
    }

    private func minButtonPressesForLights(_ machine: Machine) -> Int {
        LazyIncidenceGraph { lights in
            machine.buttons.map { button -> Machine.Lights in
                var next = lights
                for index in button {
                    next[index].toggle()
                }
                return next
            }
        }
        .search(
            from: Array(repeating: false, count: machine.lights.count),
            using: .bfs()
        )
        .first { $0.currentVertex == machine.lights }
        .map { Int($0.depth()) } ?? 0
    }

    private func minButtonPressesForJoltages(_ machine: Machine) -> Int {
        let panel = JoltagePanel(machine)
        return panel.minimumPresses(for: machine.joltages) ?? 0
    }
}

private struct Machine {
    typealias Lights = [Bool]
    typealias Button = Set<Int>
    let lights: Lights
    let buttons: [Button]
    let joltages: [Int]
}

private struct JoltagePanel {
    private struct Presses {
        let increments: [Int]
        let count: Int
    }

    private let byParity: [[Int]: [Presses]]

    init(_ machine: Machine) {
        let unpressed = Array(repeating: 0, count: machine.joltages.count)
        var combinations = [unpressed: 0]
        for button in machine.buttons {
            for (increments, count) in combinations {
                var pressed = increments
                for counter in button { pressed[counter] += 1 }
                combinations[pressed, default: .max] = min(combinations[pressed] ?? .max, count + 1)
            }
        }
        let presses = combinations.map { Presses(increments: $0.key, count: $0.value) }
        byParity = Dictionary(grouping: presses) { $0.increments.map { $0 % 2 } }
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
