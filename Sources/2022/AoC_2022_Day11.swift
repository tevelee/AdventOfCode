import RegexBuilder
import Utils

public final class AoC_2022_Day11 {
    private let startingMonkeys: [Monkey]

    public init(_ input: Input) throws {
        startingMonkeys = try input.wholeInput.paragraphs.map { try Self.parse(string: $0.joined(separator: "\n")) }
    }

    public func solvePart1() -> Int {
        run(rounds: 20) { Int($0 / 3) }
    }

    public func solvePart2() -> Int {
        run(rounds: 10_000) { $0 }
    }

    private func run(rounds: Int, rule: (Int) -> Int) -> Int {
        var monkeys = startingMonkeys
        let commonDivisor = monkeys.map(\.divisor).product()
        for _ in 1...rounds {
            for index in monkeys.indices {
                let monkey = monkeys[index]
                for item in monkey.items {
                    let worryLevel = rule(monkey.operation(item)) % commonDivisor
                    let recipient = monkey.throwToMonkey(worryLevel)
                    monkeys[recipient].items.append(worryLevel)
                }
                monkeys[index].numberOfInspectedItems += monkey.items.count
                monkeys[index].items.removeAll()
            }
        }
        return monkeys.map(\.numberOfInspectedItems).max(count: 2).product()
    }

    private static func parse(string: String) throws -> Monkey {
        let regex = #/
        Monkey\ (?<monkey>\d+):\
        \ \ Starting\ items:\ (?<items>.*)\
        \ \ Operation:\ new\ =\ (?<lhs>.*)\ (?<operation>.)\ (?<rhs>.*)\
        \ \ Test:\ divisible\ by\ (?<divisor>\d+)\
        \ \ \ \ If\ true:\ throw\ to\ monkey\ (?<true>\d+)\
        \ \ \ \ If\ false:\ throw\ to\ monkey\ (?<false>\d+)
        /#
        guard let output = string.wholeMatch(of: regex)?.output,
              let operation = Operation(output.operation),
              let index = Int(output.monkey),
              let divisor = Int(output.divisor),
              let trueMonkey = Int(output.true),
              let falseMonkey = Int(output.false) else {
            throw ParseError()
        }
        return Monkey(index: index,
                      items: output.items.split(separator: ", ").map(String.init).compactMap(Int.init),
                      divisor: divisor,
                      operation: {
                        operation.perform(Int(output.lhs) ?? $0,
                                          Int(output.rhs) ?? $0)
                      },
                      throwToMonkey: {
                        $0.isMultiple(of: divisor) ? trueMonkey : falseMonkey
                      })
    }
}

private struct ParseError: Error {}

private struct Monkey {
    let index: Int
    var items: [Int]
    var numberOfInspectedItems: Int = 0
    var divisor: Int
    let operation: (Int) -> Int
    let throwToMonkey: (Int) -> Int
}

private struct Operation: Sendable {
    let sign: String
    let perform: @Sendable (Int, Int) -> Int

    static let addition = Operation(sign: "+") { $0 + $1 }
    static let multiplication = Operation(sign: "*") { $0 * $1 }
}

private extension Operation {
    init?(_ rawValue: some StringProtocol) {
        switch rawValue {
        case "+":
            self = .addition
        case "*":
            self = .multiplication
        default:
            return nil
        }
    }

}
