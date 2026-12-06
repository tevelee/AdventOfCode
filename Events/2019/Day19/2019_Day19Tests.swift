import AoC_2019
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2019_Day19

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day19 {
        // Report a beam at every nonnegative coordinate with x <= y.
        private let triangularBeam: Input = "3,20,3,21,7,21,20,22,1008,22,0,22,4,22,99"

        @Test
        func countsHalfOfSurveyIncludingDiagonal() throws {
            let problem = try CurrentPuzzle(triangularBeam)
            #expect(problem.solvePart1(scanSize: 50) == 1275)
        }

        @Test
        func firstSquareStartsAtRow99() throws {
            let problem = try CurrentPuzzle(triangularBeam)
            #expect(problem.solvePart2(squareSize: 100) == 99)
        }

        // Look up (x, y) in the published 40-column scan. The table begins at address 17.
        private var publishedScan: [Int] {
            let scan = """
            #.......................................
            .#......................................
            ..##....................................
            ...###..................................
            ....###.................................
            .....####...............................
            ......#####.............................
            ......######............................
            .......#######..........................
            ........########........................
            .........#########......................
            ..........#########.....................
            ...........##########...................
            ...........############.................
            ............############................
            .............#############..............
            ..............##############............
            ...............###############..........
            ................###############.........
            ................#################.......
            .................##################.....
            ..................##################....
            ...................###################..
            ....................####################
            .....................###################
            .....................###################
            ......................##################
            .......................#################
            ........................################
            .........................###############
            ..........................##############
            ..........................##############
            ...........................#############
            ............................############
            .............................###########
            """
            let table = scan.filter { $0 != "\n" }.map { $0 == "#" ? 1 : 0 }
            return [3, 2000, 3, 2001, 1002, 2001, 40, 2001, 1, 2000, 2001, 2001, 9, 2001, 204, 17, 99] + table
        }

        @Test
        func publishedTenByTenScan() {
            let problem = CurrentPuzzle(program: publishedScan)
            #expect(problem.solvePart1(scanSize: 10) == 27)
        }

        @Test
        func closestTenByTenSquare() {
            let problem = CurrentPuzzle(program: publishedScan)
            #expect(problem.solvePart2(squareSize: 10) == 250_020)
        }

        @Test
        func emitterIsInTheBeam() {
            let problem = CurrentPuzzle(program: publishedScan)
            #expect(problem.solvePart1(scanSize: 1) == 1)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(scanSize: 50) == 231)
            #expect(problem.solvePart2(squareSize: 100) == 9_210_745)
        }
    }
}
