import Utils

public final class AoC_2018_Day12 {
    private let initial: Set<Int>
    private let growing: Set<[Bool]>

    public init(_ input: Input) throws {
        let (header, rules) = try input.wholeInput.paragraphs.elements()
        guard let state = header.first?.words.last else { throw ParseError() }
        initial = Set(state.enumerated().compactMap { $1 == "#" ? $0 : nil })
        growing = Set(rules.filter { $0.hasSuffix("#") }.map { $0.prefix(5).map { $0 == "#" } })
    }

    private func next(_ plants: Set<Int>) -> Set<Int> {
        guard let first = plants.min(), let last = plants.max() else { return [] }
        return Set((first - 2...last + 2).filter { pot in
            growing.contains((pot - 2...pot + 2).map(plants.contains))
        })
    }

    public func solvePart1(generations: Int) -> Int {
        var plants = initial, generation = 0
        var seen: [[Int]: (generation: Int, first: Int)] = [:]
        while generation < generations, let first = plants.min() {
            let shape = plants.map { $0 - first }.sorted()
            if let previous = seen[shape] {
                let period = generation - previous.generation
                let repeats = (generations - generation) / period
                if repeats > 0 {
                    plants = Set(plants.map { $0 + repeats * (first - previous.first) })
                    generation += period * repeats
                    continue
                }
            }
            seen[shape] = (generation, first)
            plants = next(plants)
            generation += 1
        }
        return plants.sum()
    }

    public func solvePart2() -> Int { solvePart1(generations: 50_000_000_000) }
}
