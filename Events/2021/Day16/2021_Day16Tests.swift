import AoC_2021
import Testing

private typealias CurrentPuzzle = AoC_2021_Day16

extension Year2021 {
    struct Day16 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle(.staticString("D2FE28"))
            #expect(problem.solvePart1() == 6)
        }

        @Test
        func literalValue() throws {
            let problem = try CurrentPuzzle(.staticString("D2FE28"))
            #expect(problem.solvePart2() == 2021)
        }

        @Test
        func incompleteLiteral() {
            #expect(throws: ParseError.self) { try CurrentPuzzle(.staticString("D2FE")) }
        }

        @Test
        func subpacketCannotReadPastItsDeclaredBody() {
            #expect(throws: ParseError.self) { try CurrentPuzzle(.staticString("000028408")) }
        }

        @Test
        func literalExceedingIntThrows() {
            #expect(throws: ParseError.self) { try CurrentPuzzle(.staticString("1310842108421084210800")) }
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle(.staticString("38006F45291200"))
            #expect(problem.solvePart1() == 9)
        }

        @Test
        func part1_intro3() throws {
            let problem = try CurrentPuzzle(.staticString("EE00D40C823060"))
            #expect(problem.solvePart1() == 14)
        }

        @Test
        func part1_intro4() throws {
            let problem = try CurrentPuzzle(.staticString("8A004A801A8002F478"))
            #expect(problem.solvePart1() == 16)
        }

        @Test
        func part1_intro5() throws {
            let problem = try CurrentPuzzle(.staticString("620080001611562C8802118E34"))
            #expect(problem.solvePart1() == 12)
        }

        @Test
        func part1_intro6() throws {
            let problem = try CurrentPuzzle(.staticString("C0015000016115A2E0802F182340"))
            #expect(problem.solvePart1() == 23)
        }

        @Test
        func part1_intro7() throws {
            let problem = try CurrentPuzzle(.staticString("A0016C880162017C3686B18A3D4780"))
            #expect(problem.solvePart1() == 31)
        }

        @Test
        func part2_intro1() throws {
            let problem = try CurrentPuzzle(.staticString("C200B40A82"))
            #expect(problem.solvePart2() == 3)
        }

        @Test
        func part2_intro2() throws {
            let problem = try CurrentPuzzle(.staticString("04005AC33890"))
            #expect(problem.solvePart2() == 54)
        }

        @Test
        func part2_intro3() throws {
            let problem = try CurrentPuzzle(.staticString("880086C3E88112"))
            #expect(problem.solvePart2() == 7)
        }

        @Test
        func part2_intro4() throws {
            let problem = try CurrentPuzzle(.staticString("CE00C43D881120"))
            #expect(problem.solvePart2() == 9)
        }

        @Test
        func part2_intro5() throws {
            let problem = try CurrentPuzzle(.staticString("D8005AC2A8F0"))
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func part2_intro6() throws {
            let problem = try CurrentPuzzle(.staticString("F600BC2D8F"))
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func part2_intro7() throws {
            let problem = try CurrentPuzzle(.staticString("9C005AC2F8F0"))
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func part2_intro8() throws {
            let problem = try CurrentPuzzle(.staticString("9C0141080250320F1802104A08"))
            #expect(problem.solvePart2() == 1)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 1007)
            #expect(problem.solvePart2() == 834_151_779_165)
        }
    }
}
