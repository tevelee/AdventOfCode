import AoC_2022
import Testing

private typealias CurrentPuzzle = AoC_2022_Day6

extension Year2022 {
    struct Day6 {
        private let firstSignal: Input = "mjqjpqmgbljsphdztnvjfqwrcgsmlb"

        private let secondSignal: Input = "bvwbjplbgvbhsrlpgdmjqwftvncz"

        private let thirdSignal: Input = "nppdvjthqldpwncqszvftbrmjlhg"

        private let fourthSignal: Input = "nznrnfrfntjfmvfwmzdfjlvtqnbhcprsg"

        private let fifthSignal: Input = "zcfzfwzzqfrljwzlrfnpqdbhtmscgvjw"

        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle(firstSignal)
            #expect(problem.solvePart1() == 7)
        }

        @Test
        func part2_intro1() throws {
            let problem = try CurrentPuzzle(firstSignal)
            #expect(problem.solvePart2() == 19)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle(secondSignal)
            #expect(problem.solvePart1() == 5)
        }

        @Test
        func part2_intro2() throws {
            let problem = try CurrentPuzzle(secondSignal)
            #expect(problem.solvePart2() == 23)
        }

        @Test
        func part1_intro3() throws {
            let problem = try CurrentPuzzle(thirdSignal)
            #expect(problem.solvePart1() == 6)
        }

        @Test
        func part2_intro3() throws {
            let problem = try CurrentPuzzle(thirdSignal)
            #expect(problem.solvePart2() == 23)
        }

        @Test
        func part1_intro4() throws {
            let problem = try CurrentPuzzle(fourthSignal)
            #expect(problem.solvePart1() == 10)
        }

        @Test
        func part2_intro4() throws {
            let problem = try CurrentPuzzle(fourthSignal)
            #expect(problem.solvePart2() == 29)
        }

        @Test
        func part1_intro5() throws {
            let problem = try CurrentPuzzle(fifthSignal)
            #expect(problem.solvePart1() == 11)
        }

        @Test
        func part2_intro5() throws {
            let problem = try CurrentPuzzle(fifthSignal)
            #expect(problem.solvePart2() == 26)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 1920)
            #expect(problem.solvePart2() == 2334)
        }
    }
}
