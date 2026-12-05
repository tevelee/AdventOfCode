import Utils

public final class AoC_2018_Day7 {
    private let requirements: [Character: Set<Character>]

    public init(_ input: Input) throws {
        var requirements: [Character: Set<Character>] = [:]
        for line in try input.wholeInput.lines {
            let words = line.words
            guard words.count == 10, let before = words[1].first, let after = words[7].first else { throw ParseError() }
            requirements[before, default: []].formUnion([])
            requirements[after, default: []].insert(before)
        }
        self.requirements = requirements
    }

    public func solvePart1() -> String { schedule(workers: 1, duration: { _ in 1 }).order }
    public func solvePart2(workers: Int, baseDuration: Int) -> Int {
        schedule(workers: workers) { baseDuration + Int($0.asciiValue!) - Int(UInt8(ascii: "A")) + 1 }.time
    }

    private func schedule(workers: Int, duration: (Character) -> Int) -> (order: String, time: Int) {
        var pending = Set(requirements.keys), completed: Set<Character> = [], working: [Character: Int] = [:]
        var order = "", time = 0
        while !pending.isEmpty || !working.isEmpty {
            let ready = pending.filter { requirements[$0]!.isSubset(of: completed) }.sorted()
            for step in ready.prefix(workers - working.count) {
                pending.remove(step)
                working[step] = time + duration(step)
            }
            guard let next = working.values.min() else { break }
            time = next
            for step in working.keys.filter({ working[$0] == time }).sorted() {
                completed.insert(step)
                order.append(step)
                working[step] = nil
            }
        }
        return (order, time)
    }
}
