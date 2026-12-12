private import BigInt
import RegexBuilder
import Utils

public final class AoC_2022_Day11: Puzzle {
    private let monkeys: [Monkey]

    public init(_ input: Input) throws {
        monkeys = try Monkey.parse(input.wholeInput.paragraphs)
            .sorted { $0.number < $1.number }
        guard monkeys.enumerated().allSatisfy({ index, monkey in
            monkey.number == index && monkeys.indices.contains(monkey.ifDivisible) && monkeys.indices.contains(monkey.otherwise)
        }) else { throw ParseError("Invalid monkey number or throw destination") }
    }

    public func solvePart1() -> Int {
        let rounds = 20
        if let result = monkeyBusinessIfRepresentable(after: rounds, managingWorry: { $0 / 3 }) { return result }

        let testModulus = commonTestModulus
        var reliefs = rounds * monkeys.count
        while true {
            // Knowing worry modulo 3m before relief gives its quotient modulo m afterward.
            // Reserve one factor of three for each inspection an item can visit.
            let modulus = testModulus * BigUInt(3).power(reliefs)
            do {
                return try monkeyBusiness(after: rounds, startingWith: { (value: BigUInt($0), modulus: modulus) }) { monkey, worry in
                    guard worry.modulus > testModulus else { throw InsufficientPrecision() }
                    worry.value = (monkey.operation.applied(to: worry.value) % worry.modulus) / 3
                    worry.modulus /= 3
                    return worry.value.isMultiple(of: BigUInt(monkey.divisor))
                }
            } catch {
                // A monkey can throw an item back to itself more than once in a turn.
                reliefs *= 2
            }
        }
    }

    public func solvePart2() -> Int {
        let modulus = commonTestModulus
        if let word = UInt(exactly: modulus),
           let result = monkeyBusinessIfRepresentable(after: 10_000, managingWorry: { $0 % word }) {
            return result
        }
        return monkeyBusiness(after: 10_000, startingWith: { BigUInt($0) }) { monkey, worry in
            worry = monkey.operation.applied(to: worry) % modulus
            return worry.isMultiple(of: BigUInt(monkey.divisor))
        }
    }

    private struct InsufficientPrecision: Error {}

    private var commonTestModulus: BigUInt {
        monkeys.reduce(1) { multiple, monkey in
            let divisor = BigUInt(monkey.divisor)
            return multiple / multiple.greatestCommonDivisor(with: divisor) * divisor
        }
    }

    private func monkeyBusinessIfRepresentable(after rounds: Int, managingWorry: (UInt) -> UInt) -> Int? {
        try? monkeyBusiness(after: rounds, startingWith: { $0 }) { monkey, worry in
            worry = try managingWorry(monkey.operation.applied(to: worry))
            return worry.isMultiple(of: UInt(monkey.divisor))
        }
    }

    @inline(__always) private func monkeyBusiness<Worry>(
        after rounds: Int, startingWith worry: (UInt) -> Worry,
        inspect: (Monkey, inout Worry) throws -> Bool
    ) rethrows -> Int {
        var items = monkeys.map { $0.startingItems.map(worry) }
        var inspections = Array(repeating: 0, count: monkeys.count)
        for _ in 0..<rounds {
            for (index, monkey) in monkeys.enumerated() {
                var inspected = 0
                while inspected < items[index].count {
                    var item = items[index][inspected]
                    let divisible = try inspect(monkey, &item)
                    let recipient = divisible ? monkey.ifDivisible : monkey.otherwise
                    items[recipient].append(item)
                    inspected += 1
                }
                inspections[index] += inspected
                items[index].removeAll(keepingCapacity: true)
            }
        }
        return inspections.max(count: 2).product()
    }

    private struct Operation {
        let lhs: UInt?
        let rhs: UInt?
        let multiplies: Bool

        func applied(to old: UInt) throws(InsufficientPrecision) -> UInt {
            let left = lhs ?? old, right = rhs ?? old
            let (value, overflow) = multiplies
                ? left.multipliedReportingOverflow(by: right)
                : left.addingReportingOverflow(right)
            guard !overflow else { throw InsufficientPrecision() }
            return value
        }

        func applied(to old: BigUInt) -> BigUInt {
            let left = lhs.map { BigUInt($0) } ?? old
            let right = rhs.map { BigUInt($0) } ?? old
            return multiplies ? left * right : left + right
        }
    }

    private struct Monkey {
        let number: Int
        let startingItems: [UInt]
        let operation: Operation
        let divisor: Int
        let ifDivisible: Int
        let otherwise: Int

        static func parse(_ paragraphs: some Sequence<[String]>) throws -> [Self] {
            let number = integerCapture()
            let notes = Regex {
                "Monkey "
                number
                #/:\n  Starting items: ?(.*)/#
                #/\n  Operation: new = (old|\d+) ([+*]) (old|\d+)/#
                "\n  Test: divisible by "
                number
                "\n    If true: throw to monkey "
                number
                "\n    If false: throw to monkey "
                number
            }
            return try paragraphs.map { lines in
                let record = lines.joined(separator: "\n")
                let (_, id, items, lhs, operation, rhs, divisor, ifDivisible, otherwise) = try notes.parse(record, as: "monkey notes")
                guard divisor > 0 else { throw ParseError("Invalid monkey notes: \(record)") }
                func worry(_ token: Substring) throws -> UInt {
                    guard let value = UInt(token) else { throw ParseError("Invalid worry level: \(token)") }
                    return value
                }
                let startingItems = try items.split(separator: ", ").map(worry)
                let inspection = try Operation(lhs: lhs == "old" ? nil : worry(lhs),
                                               rhs: rhs == "old" ? nil : worry(rhs),
                                               multiplies: operation == "*")
                return Monkey(number: id, startingItems: startingItems, operation: inspection, divisor: divisor,
                              ifDivisible: ifDivisible, otherwise: otherwise)
            }
        }
    }
}
