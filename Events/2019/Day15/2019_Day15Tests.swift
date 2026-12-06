import AoC_2019
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2019_Day15

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day15 {
        // The oxygen system is one step north of the start. All other exits are walls.
        private let twoRooms: Input = "3,100,1005,101,21,1008,100,1,102,1006,102,37,1101,1,0,101,104,2,1105,1,0,1008,100,2,102,1006,102,37,1101,0,0,101,104,1,1105,1,0,104,0,1105,1,0"

        @Test
        func distanceToOxygen() throws {
            let problem = try CurrentPuzzle(twoRooms)
            #expect(problem.solvePart1() == 1)
        }

        @Test
        func minutesToFillBothRooms() throws {
            let problem = try CurrentPuzzle(twoRooms)
            #expect(problem.solvePart2() == 1)
        }

        // Each group of four destinations describes the north, south, west and east exits.
        // Room 0 is the start, room 3 holds oxygen, and -1 marks a wall.
        private let publishedMaze: Input = """
        3,200,1002,201,4,202,1,202,200,202,9,202,1201,50,0,203,1002,202,-1,202,9,202,
        1007,203,0,204,1005,204,46,1001,203,0,201,1008,201,3,204,1001,204,1,204,
        4,204,1105,1,0,104,0,1105,1,0,
        -1,2,-1,1,-1,-1,0,-1,0,-1,3,-1,-1,-1,4,2,
        5,-1,-1,3,6,4,-1,-1,-1,5,-1,7,-1,-1,6,-1
        """

        @Test
        func publishedRouteToOxygen() throws {
            let problem = try CurrentPuzzle(publishedMaze)
            #expect(problem.solvePart1() == 2)
        }

        @Test
        func publishedOxygenFill() throws {
            let problem = try CurrentPuzzle(publishedMaze)
            #expect(problem.solvePart2() == 4)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 218)
            #expect(problem.solvePart2() == 544)
        }
    }
}
