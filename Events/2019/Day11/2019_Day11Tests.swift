import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day11

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day11 {
        @Test
        func part1_intro() throws {
            // Emit the seven paint/turn pairs from the worked example.
            let problem = try CurrentPuzzle("104,1,104,0,104,0,104,0,104,1,104,0,104,1,104,0,104,0,104,1,104,1,104,0,104,1,104,0,99")
            #expect(problem.solvePart1() == 6)
        }

        @Test
        func startsOnWhite() throws {
            // Echo the starting panel's color back as the paint instruction.
            let problem = try CurrentPuzzle("3,20,4,20,104,0,99")
            #expect(problem.paintedHull(startingOnWhite: true) == "#")
        }

        @Test
        func readsEightPaintedLetters() {
            // One down-and-back pass paints a pair of columns and returns to its starting pose.
            let stripe: [(x: Int, y: Int, turn: Int)] = [
                (0, 0, 1), (1, 0, 1), (1, 1, 1), (0, 1, 0), (0, 2, 0),
                (1, 2, 1), (1, 3, 1), (0, 3, 0), (0, 4, 0), (1, 4, 1),
                (1, 5, 1), (0, 5, 1), (0, 4, 1), (1, 4, 0), (1, 3, 0),
                (0, 3, 1), (0, 2, 1), (1, 2, 0), (1, 1, 0), (0, 1, 1),
            ]
            let moveRight: [(x: Int, y: Int, turn: Int)] = [(0, 0, 1), (1, 0, 1), (1, 1, 0), (2, 1, 0)]
            var program: [Int] = []
            for column in stride(from: 0, to: 40, by: 2) {
                for step in stripe + (column < 38 ? moveRight : []) {
                    let x = (column + step.x) % 5
                    let white = x == 0 || (step.y == 5 && x < 4)
                    program += [3, 10_000, 104, white ? 1 : 0, 104, step.turn]
                }
            }
            let problem = CurrentPuzzle(program: program + [99])
            #expect(problem.solvePart2() == "LLLLLLLL")
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 2336)
            #expect(problem.solvePart2() == "UZAEKBLP")
        }
    }
}
