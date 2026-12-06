import AoC_2025
import Testing

private typealias CurrentPuzzle = AoC_2025_Day11

extension Year2025 {
    struct Day11 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("""
            aaa: you hhh
            you: bbb ccc
            bbb: ddd eee
            ccc: ddd eee fff
            ddd: ggg
            eee: out
            fff: out
            ggg: out
            hhh: ccc fff iii
            iii: out
            """)
            #expect(problem.solvePart1() == 5)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("""
            svr: aaa bbb
            aaa: fft
            fft: ccc
            bbb: tty
            tty: ccc
            ccc: ddd eee
            ddd: hub
            hub: fff
            eee: dac
            dac: fff
            fff: ggg hhh
            ggg: out
            hhh: out
            """)
            #expect(problem.solvePart2() == 2)
        }

        @Test
        func pathsCanVisitTheDACBeforeTheFFT() throws {
            let problem = try CurrentPuzzle("""
            svr: left right out
            left: dac
            right: dac
            dac: fft out
            fft: out
            """)
            #expect(problem.solvePart2() == 2)
        }

        @Test
        func separateBranchesCannotVisitBothDevices() throws {
            let problem = try CurrentPuzzle("""
            svr: fft dac
            fft: out
            dac: out
            """)
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func longChainHasOneRoute() throws {
            let links = (1..<4_000).map { "node\($0): node\($0 + 1)" }
            let wiring = (["you: node1"] + links + ["node4000: out"]).joined(separator: "\n")
            let problem = try CurrentPuzzle(.text(wiring))
            #expect(problem.solvePart1() == 1)
        }

        @Test
        func releasesPuzzleAfterSolving() throws {
            weak var solved: CurrentPuzzle?
            do {
                let problem = try CurrentPuzzle("you: out")
                #expect(problem.solvePart1() == 1)
                solved = problem
            }
            #expect(solved == nil)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 571)
            #expect(problem.solvePart2() == 511_378_159_390_560)
        }
    }
}
