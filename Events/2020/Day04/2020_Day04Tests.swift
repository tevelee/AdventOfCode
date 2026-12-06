import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day4

extension Year2020 {
    struct Day4 {
        private let example: Input = """
        ecl:gry pid:860033327 eyr:2020 hcl:#fffffd
        byr:1937 iyr:2017 cid:147 hgt:183cm

        iyr:2013 ecl:amb cid:350 eyr:2023 pid:028048884
        hcl:#cfa07d byr:1929

        hcl:#ae17e1 iyr:2013
        eyr:2024
        ecl:brn pid:760753108 byr:1931
        hgt:179cm

        hcl:#cfa07d eyr:2025 pid:166559648
        iyr:2011 ecl:brn hgt:59in
        """

        private let invalidPassports: Input = """
        eyr:1972 cid:100
        hcl:#18171d ecl:amb hgt:170 pid:186cm iyr:2018 byr:1926

        iyr:2019
        hcl:#602927 eyr:1967 hgt:170cm
        ecl:grn pid:012533040 byr:1946

        hcl:dab227 iyr:2012
        ecl:brn hgt:182cm pid:021572410 eyr:2020 byr:1992 cid:277

        hgt:59cm ecl:zzz
        eyr:2038 hcl:74454a iyr:2023
        pid:3556412378 byr:2007
        """

        private let validPassports: Input = """
        pid:087499704 hgt:74in ecl:grn iyr:2012 eyr:2030 byr:1980
        hcl:#623a2f

        eyr:2029 ecl:blu cid:129 byr:1989
        iyr:2014 pid:896056539 hcl:#a97842 hgt:165cm

        hcl:#888785
        hgt:164cm byr:2001 iyr:2015 cid:88
        pid:545766238 ecl:hzl
        eyr:2022

        iyr:2010 hgt:158cm hcl:#b6652a ecl:blu byr:1944 eyr:2021 pid:093154719
        """

        private func passport(at index: Int, in batch: Input) throws -> String {
            try batch.wholeInput.components(separatedBy: "\n\n")[index]
        }

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 2)
        }

        @Test
        func allFieldsPresent() throws {
            let problem = try CurrentPuzzle(passport(at: 0, in: example))
            #expect(problem.solvePart1() == 1)
        }

        @Test
        func missingHeight() throws {
            let problem = try CurrentPuzzle(passport(at: 1, in: example))
            #expect(problem.solvePart1() == 0)
        }

        @Test
        func missingOnlyCountryID() throws {
            let problem = try CurrentPuzzle(passport(at: 2, in: example))
            #expect(problem.solvePart1() == 1)
        }

        @Test
        func missingBirthYearAndCountryID() throws {
            let problem = try CurrentPuzzle(passport(at: 3, in: example))
            #expect(problem.solvePart1() == 0)
        }

        @Test
        func part2_invalidPassports() throws {
            let problem = try CurrentPuzzle(invalidPassports)
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func part2_validPassports() throws {
            let problem = try CurrentPuzzle(validPassports)
            #expect(problem.solvePart2() == 4)
        }

        @Test
        func invalidPassport1() throws {
            let problem = try CurrentPuzzle(passport(at: 0, in: invalidPassports))
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func invalidPassport2() throws {
            let problem = try CurrentPuzzle(passport(at: 1, in: invalidPassports))
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func invalidPassport3() throws {
            let problem = try CurrentPuzzle(passport(at: 2, in: invalidPassports))
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func invalidPassport4() throws {
            let problem = try CurrentPuzzle(passport(at: 3, in: invalidPassports))
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func validPassport1() throws {
            let problem = try CurrentPuzzle(passport(at: 0, in: validPassports))
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func validPassport2() throws {
            let problem = try CurrentPuzzle(passport(at: 1, in: validPassports))
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func validPassport3() throws {
            let problem = try CurrentPuzzle(passport(at: 2, in: validPassports))
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func validPassport4() throws {
            let problem = try CurrentPuzzle(passport(at: 3, in: validPassports))
            #expect(problem.solvePart2() == 1)
        }

        private func passport(
            byr: String = "1980", hgt: String = "74in", hcl: String = "#623a2f",
            ecl: String = "grn", pid: String = "087499704"
        ) -> String {
            "byr:\(byr) iyr:2012 eyr:2030 hgt:\(hgt) hcl:\(hcl) ecl:\(ecl) pid:\(pid)"
        }

        @Test
        func lastValidBirthYear() {
            let problem = CurrentPuzzle(passport(byr: "2002"))
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func birthYearTooLate() {
            let problem = CurrentPuzzle(passport(byr: "2003"))
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func heightInInches() {
            let problem = CurrentPuzzle(passport(hgt: "60in"))
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func heightInCentimeters() {
            let problem = CurrentPuzzle(passport(hgt: "190cm"))
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func heightTooTallInInches() {
            let problem = CurrentPuzzle(passport(hgt: "190in"))
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func heightWithNoUnit() {
            let problem = CurrentPuzzle(passport(hgt: "190"))
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func heightWithExtraUnitCharacter() {
            let problem = CurrentPuzzle(passport(hgt: "160ccm"))
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func hexadecimalHairColor() {
            let problem = CurrentPuzzle(passport(hcl: "#123abc"))
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func hairColorWithNonHexDigit() {
            let problem = CurrentPuzzle(passport(hcl: "#123abz"))
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func hairColorWithoutHash() {
            let problem = CurrentPuzzle(passport(hcl: "123abc"))
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func brownEyes() {
            let problem = CurrentPuzzle(passport(ecl: "brn"))
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func unrecognizedEyeColor() {
            let problem = CurrentPuzzle(passport(ecl: "wat"))
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func passportIDWithLeadingZeroes() {
            let problem = CurrentPuzzle(passport(pid: "000000001"))
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func passportIDWithTenDigits() {
            let problem = CurrentPuzzle(passport(pid: "0123456789"))
            #expect(problem.solvePart2() == 0)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 219)
            #expect(problem.solvePart2() == 127)
        }
    }
}
