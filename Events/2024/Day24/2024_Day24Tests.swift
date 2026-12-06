import AoC_2024
import Testing

private typealias CurrentPuzzle = AoC_2024_Day24

extension Year2024 {
    struct Day24 {
        @Test
        func part1_small() throws {
            let problem = try CurrentPuzzle("""
            x00: 1
            x01: 1
            x02: 1
            y00: 0
            y01: 1
            y02: 0

            x00 AND y00 -> z00
            x01 XOR y01 -> z01
            x02 OR y02 -> z02
            """)
            #expect(problem.solvePart1() == 4)
        }

        @Test
        func part1_large() throws {
            let problem = try CurrentPuzzle("""
            x00: 1
            x01: 0
            x02: 1
            x03: 1
            x04: 0
            y00: 1
            y01: 1
            y02: 1
            y03: 1
            y04: 1

            ntg XOR fgs -> mjb
            y02 OR x01 -> tnw
            kwq OR kpj -> z05
            x00 OR x03 -> fst
            tgd XOR rvg -> z01
            vdt OR tnw -> bfw
            bfw AND frj -> z10
            ffh OR nrd -> bqk
            y00 AND y03 -> djm
            y03 OR y00 -> psh
            bqk OR frj -> z08
            tnw OR fst -> frj
            gnj AND tgd -> z11
            bfw XOR mjb -> z00
            x03 OR x00 -> vdt
            gnj AND wpb -> z02
            x04 AND y00 -> kjc
            djm OR pbm -> qhw
            nrd AND vdt -> hwm
            kjc AND fst -> rvg
            y04 OR y02 -> fgs
            y01 AND x02 -> pbm
            ntg OR kjc -> kwq
            psh XOR fgs -> tgd
            qhw XOR tgd -> z09
            pbm OR djm -> kpj
            x03 XOR y03 -> ffh
            x00 XOR y04 -> ntg
            bfw OR bqk -> z06
            nrd XOR fgs -> wpb
            frj XOR qhw -> z04
            bqk OR frj -> z07
            y03 OR x01 -> nrd
            hwm AND bqk -> z03
            tgd XOR rvg -> z12
            tnw OR pbm -> gnj
            """)
            #expect(problem.solvePart1() == 2_024)
        }

        @Test
        func part1_feedbackLoop() throws {
            let problem = try CurrentPuzzle("""
            x00: 1

            x00 XOR loop -> z00
            z00 AND x00 -> loop
            """)
            #expect(problem.solvePart1() == -1)
        }

        @Test
        func part1_missingInput() throws {
            let problem = try CurrentPuzzle("""
            x00: 0

            x00 AND missing -> z00
            """)
            #expect(problem.solvePart1() == -1)
        }

        @Test
        func part2_crossedCarryAndSumInputs() throws {
            let problem = try CurrentPuzzle("""
            x00: 0
            x01: 0
            y00: 0
            y01: 0

            x00 XOR y00 -> z00
            x00 AND y00 -> generate
            x01 XOR y01 -> propagatedCarry
            x01 AND y01 -> carry
            propagate XOR carry -> z01
            propagate AND carry -> propagate
            generate OR propagatedCarry -> z02
            """)
            #expect(problem.solvePart2() == "carry,generate,propagate,propagatedCarry")
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 49_574_189_473_968)
            #expect(problem.solvePart2() == "ckb,kbs,ksv,nbd,tqq,z06,z20,z39")
        }
    }
}
