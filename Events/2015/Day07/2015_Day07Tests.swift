import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day7

extension Year2015 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day7 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("""
            123 -> x
            456 -> y
            x AND y -> d
            x OR y -> e
            x LSHIFT 2 -> f
            y RSHIFT 2 -> g
            NOT x -> h
            NOT y -> i
            """)
            let wires = ["d", "e", "f", "g", "h", "i", "x", "y"]
            #expect(wires.map { problem.solvePart1(wire: $0) } == [72, 507, 492, 114, 65_412, 65_079, 123, 456])
        }

        @Test
        func part2_overridesWireB() throws {
            let problem = try CurrentPuzzle("123 -> b\nb LSHIFT 1 -> a")
            #expect(problem.solvePart2() == 492)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(wire: "a") == 3176)
            #expect(problem.solvePart2() == 14_710)
        }
    }
}
