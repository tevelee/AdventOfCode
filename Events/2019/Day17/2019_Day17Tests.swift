import AoC_2019
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2019_Day17

private struct Day17 {
    @Test
    func cameraReportsOneIntersection() throws {
        // The camera prints ".#.", "###", ".#^". The intersection is at (1, 1).
        let problem = try CurrentPuzzle("104,46,104,35,104,46,104,10,104,35,104,35,104,35,104,10,104,46,104,35,104,94,104,10,99")
        #expect(problem.solvePart1() == 1)
    }

    private func cameraProgram(_ view: String) -> [Int] {
        (view + "\n").utf8.flatMap { [104, Int($0)] } + [99]
    }

    @Test
    func publishedIntersections() {
        let problem = CurrentPuzzle(program: cameraProgram("""
        ..#..........
        ..#..........
        #######...###
        #.#...#...#.#
        #############
        ..#...#...#..
        ..#####...^..
        """))
        #expect(problem.solvePart1() == 76)
    }

    private let movementExample = """
    #######...#####
    #.....#...#...#
    #.....#...#...#
    ......#...#...#
    ......#...###.#
    ......#.....#.#
    ^########...#.#
    ......#.#...#.#
    ......#########
    ........#...#..
    ....#########..
    ....#...#......
    ....#...#......
    ....#...#......
    ....#####......
    """

    @Test
    func publishedMovementRoutine() {
        let problem = CurrentPuzzle(program: cameraProgram(movementExample))
        #expect(problem.coversScaffold(main: "A,B,C,B,A,C", a: "R,8,R,8", b: "R,4,R,4,R,8", c: "L,6,L,2"))
    }

    private func vacuumRobot(view: String) -> CurrentPuzzle {
        // Both modes show the scaffold. Camera mode halts. The awake robot reads five lines before reporting dust.
        var program = [1, 1, 1, 10_000] + cameraProgram(view).dropLast()
        let readLine = program.count + 7
        let halt = readLine + 20
        program += [1008, 10_000, 2, 10_001, 1005, 10_001, halt]
        program += [3, 10_001, 1008, 10_001, 10, 10_001, 1, 10_002, 10_001, 10_002]
        program += [1008, 10_002, 5, 10_001, 1006, 10_001, readLine, 104, 400, 99, 99]
        return CurrentPuzzle(program: Array(program))
    }

    @Test
    func wakesRobotAndReadsDust() {
        let problem = vacuumRobot(view: movementExample)
        #expect(problem.solvePart2() == 400)
    }

    @Test
    func finishesAfterCoveringClosedScaffold() {
        let problem = vacuumRobot(view: """
        ^##
        #.#
        ###
        """)
        #expect(problem.solvePart2() == 400)
    }

    @Test
    func rejectsRouteThatLoopsPastUnvisitedScaffold() {
        let problem = vacuumRobot(view: """
        .#.
        ^##
        #.#
        ###
        """)
        #expect(problem.solvePart2() == 0)
    }

    @Test
    func rejectsRouteThatEndsBeforeCoveringScaffold() {
        let problem = vacuumRobot(view: """
        .#.
        ^##
        """)
        #expect(problem.solvePart2() == 0)
    }

    @Test
    func asciiMovementInput() {
        let problem = CurrentPuzzle(program: cameraProgram(movementExample))
        let input = problem.movementInput(main: "A,A,B,C,B,C,B,C", a: "10,L,8,R,6", b: "R,8", c: "L,6", video: false)
        #expect(input == Array("A,A,B,C,B,C,B,C\n10,L,8,R,6\nR,8\nL,6\nn\n".utf8))
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 9544)
        #expect(problem.solvePart2() == 1_499_679)
    }
}
