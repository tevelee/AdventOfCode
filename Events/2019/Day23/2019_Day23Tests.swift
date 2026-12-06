import AoC_2019
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2019_Day23

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day23 {
        // Each computer sends (0, 42) to address 255, then polls its input forever.
        private let networkProgram: Input = "3,100,104,255,104,0,104,42,3,101,1105,1,8"

        @Test
        func firstPacketToNAT() throws {
            let problem = try CurrentPuzzle(networkProgram)
            #expect(problem.solvePart1() == 42)
        }

        @Test
        func repeatedDeliveryFromNAT() throws {
            let problem = try CurrentPuzzle(networkProgram)
            #expect(problem.solvePart2() == 42)
        }

        @Test
        func forwardsPacketToComputerTen() throws {
            // Computer 0 sends (20, 30) to computer 10. Only computer 10 forwards a packet to the NAT.
            let problem = try CurrentPuzzle("""
            3,100,1008,100,0,101,1005,101,36,3,102,1008,102,-1,101,1005,101,9,
            3,103,1008,100,10,101,1006,101,9,104,255,4,102,4,103,1105,1,9,
            104,10,104,20,104,30,1105,1,9
            """)
            #expect(problem.solvePart1() == 30)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 16_685)
            #expect(problem.solvePart2() == 11_048)
        }
    }
}
