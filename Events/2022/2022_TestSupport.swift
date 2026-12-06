import AoC_2022
import XCTest

func file(_ fileName: String, fileExtension: String = "txt") throws -> Input {
    try .contentsOfFile(XCTUnwrap(Bundle.module.url(forResource: fileName, withExtension: fileExtension)))
}
