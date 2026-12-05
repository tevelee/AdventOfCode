import CommonCrypto

/// The older Advent puzzles use MD5 and lowercase hexadecimal digits as puzzle rules.
package enum PuzzleMD5 {
    package static let hexDigits = Array("0123456789abcdef".utf8)

    @inlinable package static func hash(_ message: [UInt8], into digest: inout [UInt8]) {
        message.withUnsafeBytes { bytes in
            _ = CC_MD5(bytes.baseAddress, CC_LONG(bytes.count), &digest)
        }
    }

    package static func hexadecimal(_ digest: [UInt8], into digits: inout [UInt8]) {
        for (index, byte) in digest.enumerated() {
            digits[2 * index] = hexDigits[Int(byte >> 4)]
            digits[2 * index + 1] = hexDigits[Int(byte & 15)]
        }
    }
}
