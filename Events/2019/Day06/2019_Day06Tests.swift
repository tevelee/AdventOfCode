import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day6

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day6 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("""
            COM)B
            B)C
            C)D
            D)E
            E)F
            B)G
            G)H
            D)I
            E)J
            J)K
            K)L
            """)
            #expect(problem.solvePart1() == 42)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("""
            COM)B
            B)C
            C)D
            D)E
            E)F
            B)G
            G)H
            D)I
            E)J
            J)K
            K)L
            K)YOU
            I)SAN
            """)
            #expect(problem.solvePart2() == 4)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 204_521)
            #expect(problem.solvePart2() == 307)
        }
    }
}
