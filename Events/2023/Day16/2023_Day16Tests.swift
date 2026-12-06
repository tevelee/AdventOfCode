import AoC_2023
import Testing

private typealias CurrentPuzzle = AoC_2023_Day16

extension Year2023 {
    struct Day16 {
        private let example: Input = #"""
        .|...\....
        |.-.\.....
        .....|-...
        ........|.
        ..........
        .........\
        ..../.\\..
        .-.-/..|..
        .|....-|.\
        ..//.|....
        """#

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 46)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 51)
        }

        @Test
        func part1_mirrorAtEntry() throws {
            let problem = try CurrentPuzzle("""
            /.
            ..
            """)
            #expect(problem.solvePart1() == 1)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 7927)
            #expect(problem.solvePart2() == 8246)
        }
    }
}
