import AoC_2019
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2019_Day25

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day25 {
        // Echo each command, including its terminating newline.
        private let echo: Input = "3,100,4,100,1105,1,0"

        @Test
        func movementCommands() throws {
            let problem = try CurrentPuzzle(echo)
            #expect(problem.transcript(after: ["north", "south", "east", "west"]) == "north\nsouth\neast\nwest\n")
        }

        @Test
        func takeRedBall() throws {
            let problem = try CurrentPuzzle(echo)
            #expect(problem.transcript(after: ["take red ball"]) == "take red ball\n")
        }

        @Test
        func dropGreenBall() throws {
            let problem = try CurrentPuzzle(echo)
            #expect(problem.transcript(after: ["drop green ball"]) == "drop green ball\n")
        }

        @Test
        func inventoryCommand() throws {
            let problem = try CurrentPuzzle(echo)
            #expect(problem.transcript(after: ["inv"]) == "inv\n")
        }

        @Test
        func readsKeypadPassword() {
            let message = "You should be able to get in by typing 12345 on the keypad at the main airlock.\n"
            let problem = CurrentPuzzle(program: message.utf8.flatMap { [104, Int($0)] } + [99])
            #expect(problem.solvePart1() == 12_345)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 8_401_920)
        }
    }
}
