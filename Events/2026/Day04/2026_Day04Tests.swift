import AoC_2026
import Testing

private typealias CurrentPuzzle = AoC_2026_Day4

extension Year2026 {
    struct Day4 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("""
            rgbrgbrgbr
            ?rv
            o??v???y
            ??bg?v??
            ??b?????
            ???
            """)
            #expect(problem.solvePart1() == 16)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("""
            rro??
            ?g
            ?g???
            ??r?????
            ??g?
            ??
            yy?v?o
            ???v
            b?g??
            ?y??v?or
            ????r?o
            ??
            ?????
            ?r??v?r
            """)
            #expect(problem.solvePart2() == 16)
        }

        @Test
        func emptyBarcodeNeedsNoInstructions() throws {
            let problem = try CurrentPuzzle("")
            #expect(problem.solvePart2() == 0)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 8046)
            #expect(problem.solvePart2() == 1855)
        }
    }
}
