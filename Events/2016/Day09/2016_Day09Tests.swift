import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day9

extension Year2016 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day9 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle("A(1x5)BC")
            #expect(problem.solvePart1() == 7)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle("X(8x2)(3x3)ABCY")
            #expect(problem.solvePart1() == 18)
        }

        @Test
        func part2_intro1() throws {
            let problem = try CurrentPuzzle("X(8x2)(3x3)ABCY")
            #expect(problem.solvePart2() == 20)
        }

        @Test
        func part2_intro2() throws {
            let problem = try CurrentPuzzle("(27x12)(20x12)(13x14)(7x10)(1x12)A")
            #expect(problem.solvePart2() == 241_920)
        }

        @Test
        func noMarkers() throws {
            let problem = try CurrentPuzzle("ADVENT")
            #expect(problem.solvePart1() == 6)
        }

        @Test
        func repeatedSection() throws {
            let problem = try CurrentPuzzle("(3x3)XYZ")
            #expect(problem.solvePart1() == 9)
        }

        @Test
        func adjacentMarkers() throws {
            let problem = try CurrentPuzzle("A(2x2)BCD(2x2)EFG")
            #expect(problem.solvePart1() == 11)
        }

        @Test
        func literalNestedMarker() throws {
            let problem = try CurrentPuzzle("(6x1)(1x3)A")
            #expect(problem.solvePart1() == 6)
        }

        @Test
        func recursiveLiteral() throws {
            let problem = try CurrentPuzzle("(3x3)XYZ")
            #expect(problem.solvePart2() == 9)
        }

        @Test
        func recursiveAdjacentMarkers() throws {
            let problem = try CurrentPuzzle("(25x3)(3x3)ABC(2x3)XY(5x2)PQRSTX(18x9)(3x2)TWO(5x7)SEVEN")
            #expect(problem.solvePart2() == 445)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 183_269)
            #expect(problem.solvePart2() == 11_317_278_863)
        }
    }
}
