public final class AoC_2020_Day4: Puzzle {
    private let passports: [[String: String]]
    private static let requiredFields = ["byr", "iyr", "eyr", "hcl", "ecl", "pid", "hgt"]

    public convenience init(_ input: Input) throws {
        try self.init(input.wholeInput)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ input: String) {
        var passports: [[String: String]] = []
        var fields: [String: String] = [:]
        for line in (input + "\n").lines(includeEmptyLines: true) {
            if line.isEmpty {
                passports.append(fields)
                fields = [:]
                continue
            }
            for field in line.split(separator: " ") {
                let parts = field.split(separator: ":", maxSplits: 1)
                if parts.count == 2 { fields[String(parts[0])] = String(parts[1]) }
            }
        }
        self.passports = passports
    }

    public func solvePart1() -> Int {
        solve(validate: hasRequiredFields)
    }

    public func solvePart2() -> Int {
        solve(validate: isValidPassport)
    }

    public func solve(validate: @escaping ([String: String]) -> Bool) -> Int {
        passports.count(where: validate)
    }

    private func hasRequiredFields(_ passport: [String: String]) -> Bool {
        Self.requiredFields.allSatisfy { passport[$0] != nil }
    }

    private func isValidPassport(_ passport: [String: String]) -> Bool {
        hasRequiredFields(passport) && passport.allSatisfy(isValidField)
    }

    private func isValidField(_ field: String, value: String) -> Bool {
        switch field {
            case "byr": value.isYear(between: 1920...2002)
            case "iyr": value.isYear(between: 2010...2020)
            case "eyr": value.isYear(between: 2020...2030)
            case "hcl":
                value.count == 7 && value.hasPrefix("#") && value.dropFirst().allSatisfy("abcdef0123456789".contains)
            case "ecl":
                ["amb", "blu", "brn", "gry", "grn", "hzl", "oth"].contains(value)
            case "pid":
                value.count == 9 && value.allSatisfy { $0.isASCII && $0.isNumber }
            case "hgt": value.isValidPassportHeight
            case "cid": true
            default: false
        }
    }
}

private extension String {
    var isValidPassportHeight: Bool {
        let digits = dropLast(2)
        guard digits.allSatisfy({ $0.isASCII && $0.isNumber }), let height = Int(digits) else { return false }
        return switch suffix(2) {
            case "cm": (150...193).contains(height)
            case "in": (59...76).contains(height)
            default: false
        }
    }

    func isYear(between range: ClosedRange<Int>) -> Bool {
        guard count == 4, let int = Int(self) else { return false }
        return range.contains(int)
    }
}
