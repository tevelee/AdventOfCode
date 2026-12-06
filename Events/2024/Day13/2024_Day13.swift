import Utils

public final class AoC_2024_Day13: Puzzle {
    private let machines: [ClawMachine]

    public init(_ input: Input) throws {
        machines = try input.wholeInput.paragraphs.map { string in
            let regex = #/
            Button\ A:\ X\+(?<ax>\d+),\ Y\+(?<ay>\d+)\n
            Button\ B:\ X\+(?<bx>\d+),\ Y\+(?<by>\d+)\n
            Prize:\ X=(?<px>\d+),\ Y=(?<py>\d+)
            /#
            let match = try regex.wholeMatch(in: string.joined(separator: "\n"))
            guard let match,
                let ax = Int(match.ax), let ay = Int(match.ay),
                let bx = Int(match.bx), let by = Int(match.by),
                let px = Int(match.px), let py = Int(match.py) else { throw ParseError() }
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
        let determinant = buttonA.cross(buttonB)
        if determinant == 0 {
            return parallelButtonCost(to: target, pressLimit: pressLimit)
        }

        let (a, aRemainder) = target.cross(buttonB).quotientAndRemainder(dividingBy: determinant)
        let (b, bRemainder) = buttonA.cross(target).quotientAndRemainder(dividingBy: determinant)
        guard aRemainder == 0, bRemainder == 0, a >= 0, b >= 0 else { return nil }
        if let pressLimit, a > pressLimit || b > pressLimit { return nil }
        return Int(exactly: 3 * a + b)
    }

    private func parallelButtonCost(to target: Position, pressLimit: Int?) -> Int? {
        guard buttonA.cross(target) == 0, buttonB.cross(target) == 0 else { return nil }
        let useX = buttonA.x != 0 || buttonB.x != 0
        let a = useX ? buttonA.x : buttonA.y
        let b = useX ? buttonB.x : buttonB.y
        let distance = useX ? target.x : target.y

        if a == 0 && b == 0 { return target.x == 0 && target.y == 0 ? 0 : nil }
        if a == 0 || b == 0 {
            let (presses, remainder) = distance.quotientAndRemainder(dividingBy: max(a, b))
            guard remainder == 0, presses <= pressLimit ?? Int.max else { return nil }
            return a == 0 ? presses : 3 * presses
        }

        let mostA = min(distance / a, pressLimit ?? Int.max)
        var leastA = 0
        if let pressLimit, distance / b >= pressLimit {
            let remaining = distance - pressLimit * b
            leastA = remaining / a + (remaining.isMultiple(of: a) ? 0 : 1)
        }
        guard leastA <= mostA else { return nil }

        // Exchanging b/g A presses for a/g B presses covers the same distance.
        // Look for a divisible remainder from the cheaper end of one such period.
        let period = b / greatestCommonDivisor(a, b)
        let favorA = Int128(a) > 3 * Int128(b)
        for offset in 0..<min(period, mostA - leastA + 1) {
            let pressesA = favorA ? mostA - offset : leastA + offset
            let (pressesB, remainder) = (distance - a * pressesA).quotientAndRemainder(dividingBy: b)
            if remainder == 0 { return 3 * pressesA + pressesB }
        }
        return nil
    }
}

private struct Position {
    let x, y: Int

    func cross(_ other: Self) -> Int128 {
        Int128(x) * Int128(other.y) - Int128(y) * Int128(other.x)
    }
}
