import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day8

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day8 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("123456789012")
            #expect(problem.solvePart1(width: 3, height: 2) == 1)
        }

        @Test
        func transparentLayers() throws {
            let problem = try CurrentPuzzle("0222112222120000")
            #expect(problem.pixels(width: 2, height: 2) == [0, 1, 1, 0])
        }

        @Test
        func readsLetterFromImage() throws {
            let problem = try CurrentPuzzle("100010001000100010001111")
            #expect(problem.solvePart2(width: 4, height: 6) == "L")
        }

        @Test
        func blackPixelHidesWhiteLayer() throws {
            let problem = try CurrentPuzzle("2201")
            #expect(problem.pixels(width: 1, height: 1) == [0])
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(width: 25, height: 6) == 2500)
            #expect(problem.solvePart2(width: 25, height: 6) == "CYUAH")
        }
    }
}
