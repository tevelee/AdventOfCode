// swift-tools-version: 6.0

import Foundation
import PackageDescription

private let utilsAndAsyncAlgorithms: [Target.Dependency] = [
    .target(name: "Utils"),
    .product(name: "AsyncAlgorithms", package: "swift-async-algorithms"),
]
private let lapack: [SwiftSetting] = [.swiftLanguageMode(.v6), .define("ACCELERATE_NEW_LAPACK")]

private struct PuzzleDay {
    private let pathPrefix: String

    init(_ number: Int, in year: Int) {
        let name = String(format: "Day%02d", number)
        pathPrefix = "\(name)/\(year)_\(name)"
    }

    var solution: String { "\(pathPrefix).swift" }
    var tests: String { "\(pathPrefix)Tests.swift" }
    var input: String { "\(pathPrefix).txt" }
    var statements: [String] { [1, 2].map { "\(pathPrefix)_Part\($0).md" } }
}

private func event(
    _ year: Int,
    through lastDay: Int,
    inputsThrough lastInputDay: Int? = nil,
    dependencies: [Target.Dependency] = ["Utils"],
    additionalSources: [String] = [],
    swiftSettings: [SwiftSetting]? = [.swiftLanguageMode(.v6)]
) -> [Target] {
    let path = "Events/\(year)"
    let eventDirectory = URL(fileURLWithPath: #filePath).deletingLastPathComponent().appendingPathComponent(path)
    let days = (1...lastDay).map { PuzzleDay($0, in: year) }
    let solutions = days.map(\.solution) + additionalSources
    let tests = days.map(\.tests)
    let inputs = (1...(lastInputDay ?? lastDay)).map { PuzzleDay($0, in: year).input }
    let statements = days.flatMap(\.statements).filter {
        FileManager.default.fileExists(atPath: eventDirectory.appendingPathComponent($0).path)
    }

    return [
        .target(
            name: "AoC-\(year)",
            dependencies: dependencies,
            path: path,
            exclude: statements + inputs + tests,
            sources: solutions,
            swiftSettings: swiftSettings
        ),
        .testTarget(
            name: "AoC-\(year)-Tests",
            dependencies: [.target(name: "AoC-\(year)"), .target(name: "PuzzleTestSupport")],
            path: path,
            exclude: statements + solutions,
            sources: tests,
            resources: inputs.map { .copy($0) },
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
    ]
}

private let eventTargets = [
    event(2026, through: 6, inputsThrough: 12, dependencies: utilsAndAsyncAlgorithms + [.product(name: "Graphs", package: "swift-graphs")]),
    event(2025, through: 12, dependencies: utilsAndAsyncAlgorithms, swiftSettings: nil),
    event(2024, through: 25, dependencies: utilsAndAsyncAlgorithms, swiftSettings: lapack),
    event(2023, through: 25, dependencies: utilsAndAsyncAlgorithms, additionalSources: ["2023_Imports.swift"], swiftSettings: lapack),
    (2020...2022).reversed().flatMap { year in
        event(year, through: 25, dependencies: utilsAndAsyncAlgorithms, additionalSources: ["\(year)_Imports.swift"])
    },
    (2015...2019).reversed().flatMap { year in
        event(year, through: 25)
    },
].flatMap { $0 }

let package = Package(
    name: "AdventOfCode",
    platforms: [
        .macOS(.v15),
        .iOS(.v18)
    ],
    products: [
        .executable(name: "FetchEvents", targets: ["FetchEvents"]),
        .library(name: "AoC_2023", targets: ["AoC-2023"])
    ],
    dependencies: [
         .package(url: "https://github.com/apple/swift-algorithms.git", from: "1.2.0"),
         .package(url: "https://github.com/apple/swift-async-algorithms.git", from: "1.0.0"),
         .package(url: "https://github.com/apple/swift-argument-parser.git", from: "1.2.0"),
         .package(url: "https://github.com/apple/swift-collections.git", from: "1.0.0"),
         .package(url: "https://github.com/scinfu/SwiftSoup.git", from: "2.4.3"),
         .package(url: "https://github.com/tevelee/swift-graphs.git", from: "0.4.4")
    ],
    targets: eventTargets + [
        .target(
            name: "Utils",
            dependencies: [
                .product(name: "Algorithms", package: "swift-algorithms"),
                .product(name: "AsyncAlgorithms", package: "swift-async-algorithms"),
                .product(name: "Collections", package: "swift-collections"),
                .product(name: "Graphs", package: "swift-graphs"),
            ],
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
        .target(
            name: "PuzzleTestSupport",
            dependencies: ["Utils"],
            path: "Tests/PuzzleTestSupport"
        ),
        .testTarget(
            name: "Utils-Tests",
            dependencies: ["Utils"],
            path: "Tests/Utils",
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),

        .executableTarget(
            name: "FetchEvents",
            dependencies: [
                .product(name: "SwiftSoup", package: "SwiftSoup"),
                .product(name: "ArgumentParser", package: "swift-argument-parser"),
            ],
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
        .testTarget(name: "FetchEventsTests", dependencies: ["FetchEvents"]),
    ]
)
