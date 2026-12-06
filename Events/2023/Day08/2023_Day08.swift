import Utils

public final class AoC_2023_Day8: Puzzle {
    private let instructions: [Direction]
    private let routes: [String: (left: String, right: String)]

    public init(_ input: Input) throws {
        let (instructions, network) = try input.wholeInput.paragraphs.elements()
        self.instructions = try instructions.joined().map { symbol in
            guard let direction = Direction(rawValue: symbol) else {
                throw ParseError("Unknown navigation instruction: \(symbol)")
            }
            return direction
        }
        guard !self.instructions.isEmpty else { throw ParseError("Missing navigation instructions") }
        self.routes = Dictionary(uniqueKeysWithValues: network.compactMap { line in
            guard let match = line.firstMatch(of: /(?<origin>.*?) = \((?<left>.*?), (?<right>.*?)\)/)?.output else {
                return nil
            }
            return (String(match.origin), (String(match.left), String(match.right)))
        })
    }

    public func solvePart1() -> Int {
        visits(from: "AAA", to: { $0 == "ZZZ" }).arrivals.first ?? 0
    }

    public func solvePart2() -> Int {
        let ghosts = routes.keys.filter { $0.last == "A" }.map { start in
            visits(from: start, to: { $0.last == "Z" })
        }
        guard let lastToRepeat = ghosts.max(by: { $0.cycleStart < $1.cycleStart }) else { return 0 }
        if let step = lastToRepeat.arrivals.first(where: { step in
            step < lastToRepeat.cycleStart && ghosts.allSatisfy { $0.arrives(at: step) }
        }) {
            return step
        }

        // Each ghost repeats its arrivals once per cycle. Intersect the offsets
        // over one common period before moving on to the next ghost.
        var period = 1
        var offsets = [0]
        for ghost in ghosts {
            let combinedPeriod = lowestCommonMultiple(period, ghost.period)
            offsets = offsets.flatMap { offset in
                stride(from: offset, to: combinedPeriod, by: period).filter {
                    ghost.cycleOffsets.contains($0 % ghost.period)
                }
            }
            period = combinedPeriod
        }
        return offsets.map { offset in
            let start = lastToRepeat.cycleStart
            return start + nonNegativeModulo(of: offset - start, by: period)
        }.min() ?? 0
    }

    private enum Direction: Character {
        case left = "L", right = "R"
    }

    private struct NavigationState: Hashable {
        let node: String
        let instruction: Int
    }

    private struct Visits {
        let arrivals: [Int]
        let cycleStart: Int
        let period: Int
        let cycleOffsets: Set<Int>

        func arrives(at step: Int) -> Bool {
            step < cycleStart ? arrivals.contains(step) : cycleOffsets.contains(step % period)
        }
    }

    private func visits(from start: String, to isDestination: (String) -> Bool) -> Visits {
        var node = start
        var step = 0
        var firstVisit: [NavigationState: Int] = [:]
        var arrivals: [Int] = []
        while true {
            let instruction = step % instructions.count
            let state = NavigationState(node: node, instruction: instruction)
            if let cycleStart = firstVisit[state] {
                let period = step - cycleStart
                let offsets = arrivals.filter { $0 >= cycleStart }.map { $0 % period }
                return Visits(arrivals: arrivals, cycleStart: cycleStart, period: period, cycleOffsets: Set(offsets))
            }
            firstVisit[state] = step
            if isDestination(node) { arrivals.append(step) }
            let route = routes[node]!
            node = switch instructions[instruction] {
            case .left: route.left
            case .right: route.right
            }
            step += 1
        }
    }
}
