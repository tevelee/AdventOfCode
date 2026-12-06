import Utils

public final class AoC_2022_Day11: Puzzle {
    private let monkeys: [Monkey]

    public init(_ input: Input) throws {
        monkeys = try input.wholeInput.paragraphs.map { try Monkey(notes: $0.joined(separator: "\n")) }
            .sorted { $0.number < $1.number }
        guard monkeys.enumerated().allSatisfy({ index, monkey in
            monkey.number == index && monkeys.indices.contains(monkey.ifDivisible) && monkeys.indices.contains(monkey.otherwise)
        }) else { throw ParseError("Invalid monkey number or throw destination") }
    }

    public func solvePart1() -> Int {
        monkeyBusiness(after: 20) { $0 / 3 }
    }

    public func solvePart2() -> Int {
        let commonMultiple = monkeys.lowestCommonMultiple(of: \.divisor)
        return monkeyBusiness(after: 10_000) { $0 % commonMultiple }
    }

    private func monkeyBusiness(after rounds: Int, manageWorry: (Int) -> Int) -> Int {
        var items = monkeys.map(\.startingItems)
        var inspections = Array(repeating: 0, count: monkeys.count)
        for _ in 0..<rounds {
            for (index, monkey) in monkeys.enumerated() {
                var inspected = 0
                while inspected < items[index].count {
                    let worry = manageWorry(monkey.inspect(items[index][inspected]))
                    let recipient = worry.isMultiple(of: monkey.divisor) ? monkey.ifDivisible : monkey.otherwise
                    items[recipient].append(worry)
                    inspected += 1
                }
                inspections[index] += inspected
                items[index].removeAll(keepingCapacity: true)
            }
        }
        return inspections.max(count: 2).product()
    }

    private struct Monkey {
        let number: Int
        let startingItems: [Int]
        let inspect: (Int) -> Int
        let divisor: Int
        let ifDivisible: Int
        let otherwise: Int

        init(notes: String) throws {
            let pattern = #/
            Monkey\ (?<number>\d+):\
            \ \ Starting\ items:\ ?(?<items>.*)\
            \ \ Operation:\ new\ =\ (?<lhs>old|\d+)\ (?<operation>[+*])\ (?<rhs>old|\d+)\
            \ \ Test:\ divisible\ by\ (?<divisor>\d+)\
            \ \ \ \ If\ true:\ throw\ to\ monkey\ (?<true>\d+)\
            \ \ \ \ If\ false:\ throw\ to\ monkey\ (?<false>\d+)
            /#
            guard let match = notes.wholeMatch(of: pattern), let number = Int(match.number),
                  let divisor = Int(match.divisor), divisor > 0,
                  let ifDivisible = Int(match.true), let otherwise = Int(match.false) else {
                throw ParseError("Invalid monkey notes: \(notes)")
            }
            self.number = number
            self.divisor = divisor
            self.ifDivisible = ifDivisible
            self.otherwise = otherwise
            startingItems = match.items.split(separator: ", ").compactMap { Int($0) }
            let left = Int(match.lhs)
            let right = Int(match.rhs)
            if match.operation == "+" {
                inspect = { old in (left ?? old) + (right ?? old) }
            } else {
                inspect = { old in (left ?? old) * (right ?? old) }
            }
        }
    }
}
