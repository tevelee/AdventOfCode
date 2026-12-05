import Utils

public final class AoC_2016_Day10 {
    private enum Recipient { case bot(Int), output(Int) }
    private var instructions: [Int: (low: Recipient, high: Recipient)] = [:]
    private var inputs: [(Recipient, Int)] = []

    public init(_ input: Input) throws {
        for line in try input.wholeInput.lines {
            let words = line.split(separator: " ")
            if words.first == "value" {
                let (chip, bot) = try line.integers.elements()
                inputs.append((.bot(bot), chip))
            } else {
                let (bot, low, high) = try line.integers.elements()
                guard words.count == 12 else { throw ParseError(line) }
                instructions[bot] = (words[5] == "bot" ? .bot(low) : .output(low),
                                     words[10] == "bot" ? .bot(high) : .output(high))
            }
        }
    }

    private lazy var factory: (comparisons: [(bot: Int, low: Int, high: Int)], outputs: [Int: Int]) = {
        var held: [Int: Int] = [:], outputs: [Int: Int] = [:]
        var comparisons: [(Int, Int, Int)] = [], deliveries = inputs
        var next = 0
        while next < deliveries.count {
            let (recipient, chip) = deliveries[next]
            next += 1
            switch recipient {
            case let .output(bin): outputs[bin] = chip
            case let .bot(bot):
                if let other = held.removeValue(forKey: bot), let rule = instructions[bot] {
                    let low = min(chip, other), high = max(chip, other)
                    comparisons.append((bot, low, high))
                    deliveries.append((rule.low, low))
                    deliveries.append((rule.high, high))
                } else { held[bot] = chip }
            }
        }
        return (comparisons, outputs)
    }()

    public func solvePart1(comparing low: Int, and high: Int) -> Int {
        factory.comparisons.first { $0.low == low && $0.high == high }?.bot ?? 0
    }

    public func solvePart2() -> Int { (0...2).product { factory.outputs[$0, default: 0] } }
}
