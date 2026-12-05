import Utils

public final class AoC_2019_Day21 {
    private let program: [Int]

    public init(_ input: Input) throws { program = try input.wholeInput.integers }

    // Jump over a hole in the next three tiles only when the landing tile is ground.
    private let jump = """
    NOT A J
    NOT B T
    OR T J
    NOT C T
    OR T J
    AND D J
    """

    private func run(_ script: String) -> [Int] {
        var droid = IntcodeComputer(program)
        return droid.send(script)
    }

    package func transcript(for springScript: String) -> String {
        String(decoding: run(springScript).compactMap(UInt8.init(exactly:)), as: UTF8.self)
    }

    public func solvePart1() -> Int { run(jump + "\nWALK\n").last ?? 0 }

    public func solvePart2() -> Int {
        // After landing, the droid must be able to walk one step or jump a second time.
        run(jump + "\nNOT E T\nNOT T T\nOR H T\nAND T J\nRUN\n").last ?? 0
    }
}
