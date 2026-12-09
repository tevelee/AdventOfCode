import AoC_2026
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2026_Day9

extension Year2026 {
    struct Day9 {
        @Test(arguments: [
            ("""
            ...#..
            ......
            F...F.
            L..7..
            ......
            ...#..
            """, 290_521, 662_985),
            ("""
            F-7
            |#|
            L-J
            """, 50_104, 50_104),
            ("""
            ..........
            .|.F..|...
            ..|....-..
            ...L.F-..J
            L...#...-.
            .....-...|
            ..7#L..|..
            |.........
            ..||..-.-.
            ..........
            """, 1_853_455, 2_663_193),
        ])
        func examples(board: String, partial: Int, circuit: Int) throws {
            let problem = try CurrentPuzzle(.text(board))
            #expect(problem.solvePart1() == partial)
            #expect(try problem.solvePart2() == circuit)
        }

        @Test
        func rejectsTwoClosedLoops() throws {
            let problem = try CurrentPuzzle("""
            F7#F7
            LJ#LJ
            """)
            #expect(throws: ParseError.self) { try problem.solvePart2() }
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 7_949_369_805)
            #expect(try problem.solvePart2() == 8_699_156_735)
        }
    }
}
