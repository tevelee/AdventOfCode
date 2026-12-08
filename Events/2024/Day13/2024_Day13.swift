import RegexBuilder
import Utils

public final class AoC_2024_Day13: Puzzle {
    private let machines: [ClawMachine]

    public init(_ input: Input) throws {
        let coordinate = integerCapture()
        let machine = Regex {
            "Button A: X+"
            coordinate
            ", Y+"
            coordinate
            "\nButton B: X+"
            coordinate
            ", Y+"
            coordinate
            "\nPrize: X="
            coordinate
            ", Y="
            coordinate
        }
        machines = try input.wholeInput.paragraphs.map { lines in
            let (_, ax, ay, bx, by, px, py) = try machine.parse(lines.joined(separator: "\n"), as: "claw machine")
            return ClawMachine(
                buttonA: Position(x: ax, y: ay),
                buttonB: Position(x: bx, y: by),
                prize: Position(x: px, y: py)
            )
        }
    }

    public func solvePart1() -> Int {
        machines.sum { $0.minimumTokens(pressLimit: 100) ?? 0 }
    }

    public func solvePart2() -> Int {
        machines.sum { $0.minimumTokens(prizeOffset: 10_000_000_000_000) ?? 0 }
    }
}

private struct ClawMachine {
    let buttonA, buttonB, prize: Position

    func minimumTokens(pressLimit: Int? = nil, prizeOffset: Int = 0) -> Int? {
        let target = Position(x: prize.x + prizeOffset, y: prize.y + prizeOffset)
        guard let presses = solve2x2(buttonA.components, buttonB.components, equals: target.components) else {
            return parallelButtonCost(to: target, pressLimit: pressLimit)
        }

        let (pressesA, aRemainder) = presses.xNumerator.quotientAndRemainder(dividingBy: presses.denominator)
        let (pressesB, bRemainder) = presses.yNumerator.quotientAndRemainder(dividingBy: presses.denominator)
        guard aRemainder == 0, bRemainder == 0, pressesA >= 0, pressesB >= 0 else { return nil }
        if let pressLimit, pressesA > pressLimit || pressesB > pressLimit { return nil }
        return Int(exactly: 3 * pressesA + pressesB)
    }

    private func parallelButtonCost(to target: Position, pressLimit: Int?) -> Int? {
        guard buttonA.cross(target) == 0, buttonB.cross(target) == 0 else { return nil }
        let useX = buttonA.x != 0 || buttonB.x != 0
        let stepA = useX ? buttonA.x : buttonA.y
        let stepB = useX ? buttonB.x : buttonB.y
        let distance = useX ? target.x : target.y

        if stepA == 0 && stepB == 0 { return target.x == 0 && target.y == 0 ? 0 : nil }
        if stepA == 0 || stepB == 0 {
            let (presses, remainder) = distance.quotientAndRemainder(dividingBy: max(stepA, stepB))
            guard remainder == 0, presses <= pressLimit ?? Int.max else { return nil }
            return stepA == 0 ? presses : 3 * presses
        }

        let mostA = min(distance / stepA, pressLimit ?? Int.max)
        var leastA = 0
        if let pressLimit, distance / stepB >= pressLimit {
            let remaining = distance - pressLimit * stepB
            leastA = remaining / stepA + (remaining.isMultiple(of: stepA) ? 0 : 1)
        }
        guard leastA <= mostA else { return nil }

        // Over one period, extra A presses replace enough B presses to travel the same distance.
        let period = stepB / greatestCommonDivisor(stepA, stepB)
        let aTravelsFartherPerToken = Int128(stepA) > 3 * Int128(stepB)
        for offset in 0..<min(period, mostA - leastA + 1) {
            let pressesA = aTravelsFartherPerToken ? mostA - offset : leastA + offset
            let (pressesB, remainder) = (distance - stepA * pressesA).quotientAndRemainder(dividingBy: stepB)
            if remainder == 0 { return 3 * pressesA + pressesB }
        }
        return nil
    }
}

private struct Position {
    let x, y: Int

    var components: (x: Int128, y: Int128) { (Int128(x), Int128(y)) }

    func cross(_ other: Self) -> Int128 {
        Int128(x) * Int128(other.y) - Int128(y) * Int128(other.x)
    }
}
