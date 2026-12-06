import AoC_2019
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2019_Day21

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day21 {
        // The fixture reads until WALK (W) or RUN (U), then emits a distinct non-ASCII damage report.
        private let modeProbe: Input = "3,40,1008,40,87,41,1005,41,19,1008,40,85,41,1005,41,22,1105,1,0,104,300,99,104,400,99"

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(modeProbe)
            #expect(problem.solvePart1() == 300)
        }

        @Test
        func jumpWhenTheNextTileIsAHole() throws {
            let problem = try CurrentPuzzle()
            let trace = problem.transcript(for: "NOT A J\nWALK\n")
            #expect(trace.contains("#####.##@########"))
        }

        @Test
        func jumpOverThreeHolesOnly() throws {
            let problem = try CurrentPuzzle()
            let trace = problem.transcript(for: "NOT A J\nNOT B T\nAND T J\nNOT C T\nAND T J\nAND D J\nWALK\n")
            #expect(trace.contains("#####@###########"))
        }

        @Test
        func jumpingIntoAHole() throws {
            let problem = try CurrentPuzzle()
            let trace = problem.transcript(for: "NOT D J\nWALK\n")
            #expect(trace.contains("""
            .................
            .................
            @................
            #####.###########

            .................
            .................
            .@...............
            #####.###########

            .................
            ..@..............
            .................
            #####.###########

            ...@.............
            .................
            .................
            #####.###########

            .................
            ....@............
            .................
            #####.###########

            .................
            .................
            .....@...........
            #####.###########

            .................
            .................
            .................
            #####@###########
            """))
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(modeProbe)
            #expect(problem.solvePart2() == 400)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 19_359_996)
            #expect(problem.solvePart2() == 1_143_330_711)
        }
    }
}
