import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day13

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day13 {
        @Test
        func countsOnlyBlockTiles() throws {
            // Draw a paddle, a ball, and one block.
            let problem = try CurrentPuzzle("104,1,104,2,104,3,104,6,104,5,104,4,104,0,104,0,104,2,99")
            #expect(problem.solvePart1() == 1)
        }

        @Test
        func readsScoreUpdate() throws {
            let problem = try CurrentPuzzle("2,0,0,0,104,-1,104,0,104,123,99")
            #expect(problem.solvePart2() == 123)
        }

        @Test
        func scoreUpdate() throws {
            let problem = try CurrentPuzzle("2,0,0,0,104,-1,104,0,104,12345,99")
            #expect(problem.solvePart2() == 12_345)
        }

        @Test
        func paddleAndBallCoordinates() throws {
            let problem = try CurrentPuzzle("104,1,104,2,104,3,104,6,104,5,104,4,99")
            #expect(problem.tile(x: 1, y: 2) == 3)
            #expect(problem.tile(x: 6, y: 5) == 4)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 273)
            #expect(problem.solvePart2() == 13_140)
        }
    }
}
