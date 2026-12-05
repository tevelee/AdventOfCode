import Utils

public final class AoC_2015_Day11 {
    private let letters: [UInt8]
    private static let forbidden = Set("iol".utf8)

    public init(_ input: Input) throws {
        letters = Array(try input.wholeInput.trimmingCharacters(in: .whitespacesAndNewlines).utf8)
        guard !letters.isEmpty, letters.allSatisfy({ (97...122).contains($0) }) else { throw ParseError() }
    }

    private func increment(_ password: inout [UInt8]) {
        for index in password.indices.reversed() {
            if password[index] < UInt8(ascii: "z") {
                password[index] += 1
                break
            }
            password[index] = UInt8(ascii: "a")
        }
    }

    private func valid(_ password: [UInt8]) -> Bool {
        guard password.count >= 3, Self.forbidden.isDisjoint(with: password) else { return false }
        let hasStraight = password.indices.dropFirst(2).contains { i in
            password[i - 2] + 1 == password[i - 1] && password[i - 1] + 1 == password[i]
        }
        guard hasStraight else { return false }
        var pairs: Set<UInt8> = []
        for i in password.indices.dropFirst() where password[i - 1] == password[i] {
            pairs.insert(password[i])
            if pairs.count == 2 { return true }
        }
        return false
    }

    private func nextPassword(after current: [UInt8]) -> [UInt8] {
        var next = current
        repeat {
            increment(&next)
            if let index = next.firstIndex(where: Self.forbidden.contains) {
                next[index] += 1
                for suffix in next.indices.dropFirst(index + 1) { next[suffix] = UInt8(ascii: "a") }
            }
        } while !valid(next)
        return next
    }

    package var isValidPassword: Bool { valid(letters) }
    package func incremented(by count: Int) -> String {
        var result = letters
        for _ in 0..<count { increment(&result) }
        return String(decoding: result, as: UTF8.self)
    }

    public func solvePart1() -> String { String(decoding: nextPassword(after: letters), as: UTF8.self) }
    public func solvePart2() -> String { String(decoding: nextPassword(after: nextPassword(after: letters)), as: UTF8.self) }
}
