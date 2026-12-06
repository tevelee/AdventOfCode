import AoC_2022
import Testing

private typealias CurrentPuzzle = AoC_2022_Day25

extension Year2022 {
    struct Day25 {
        private let example: Input = """
        1=-0-2
        12111
        2=0=
        21
        2=01
        111
        20012
        112
        1=-1=
        1-12
        12
        1=
        122
        """

        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solve() == "2=-1=0")
        }

        @Test
        func zeroFuel() async throws {
            let problem = CurrentPuzzle("2\n=")
            #expect(try await problem.solve() == "0")
        }

        @Test
        func negativeFuel() async throws {
            let problem = CurrentPuzzle("=\n=")
            #expect(try await problem.solve() == "-1")
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solve() == "2-=2-0=-0-=0200=--21")
        }
    }
}
