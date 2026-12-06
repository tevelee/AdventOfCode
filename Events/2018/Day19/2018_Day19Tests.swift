import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day19

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day19 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("""
            #ip 0
            seti 5 0 1
            seti 6 0 2
            addi 0 1 0
            addr 1 2 3
            setr 1 0 0
            seti 8 0 4
            seti 9 0 5
            """)
            #expect(problem.solvePart1() == 6)
        }

        @Test
        func part2_initialRegisterZero() throws {
            let problem = try CurrentPuzzle("""
            #ip 5
            addi 0 4 0
            """)
            #expect(problem.solvePart2() == 5)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 2352)
            #expect(problem.solvePart2() == 24_619_952)
        }
    }
}
