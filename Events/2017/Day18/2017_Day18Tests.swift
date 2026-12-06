import AoC_2017
import Testing

private typealias CurrentPuzzle = AoC_2017_Day18

extension Year2017 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day18 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("""
            set a 1
            add a 2
            mul a a
            mod a 5
            snd a
            set a 0
            rcv a
            jgz a -1
            set a 1
            jgz a -2
            """)
            #expect(problem.solvePart1() == 4)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("""
            snd 1
            snd 2
            snd p
            rcv a
            rcv b
            rcv c
            rcv d
            """)
            #expect(problem.solvePart2() == 3)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 7071)
            #expect(problem.solvePart2() == 8001)
        }
    }
}
