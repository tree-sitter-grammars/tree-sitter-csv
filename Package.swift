// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "TreeSitterCSV",
    products: [
        .library(name: "TreeSitterCSV", targets: ["TreeSitterCSV", "TreeSitterPSV", "TreeSitterTSV"]),
    ],
    dependencies: [
        .package(url: "https://github.com/tree-sitter/swift-tree-sitter", from: "0.9.0"),
    ],
    targets: [
        .target(
            name: "TreeSitterCSV",
            dependencies: [],
            path: ".",
            sources: [
                "csv/src/parser.c",
            ],
            resources: [
                .copy("csv/queries")
            ],
            publicHeadersPath: "bindings/swift/csv",
            cSettings: [.headerSearchPath("csv/src")]
        ),
        .target(
            name: "TreeSitterPSV",
            dependencies: [],
            path: ".",
            sources: [
                "psv/src/parser.c",
            ],
            resources: [
                .copy("psv/queries")
            ],
            publicHeadersPath: "bindings/swift/psv",
            cSettings: [.headerSearchPath("psv/src")]
        ),
        .target(
            name: "TreeSitterTSV",
            dependencies: [],
            path: ".",
            sources: [
                "tsv/src/parser.c",
            ],
            resources: [
                .copy("tsv/queries")
            ],
            publicHeadersPath: "bindings/swift/tsv",
            cSettings: [.headerSearchPath("tsv/src")]
        ),
        .testTarget(
            name: "TreeSitterCSVTests",
            dependencies: [
                .product(name: "SwiftTreeSitter", package: "swift-tree-sitter"),
                "TreeSitterCSV",
                "TreeSitterPSV",
                "TreeSitterTSV",
            ],
            path: "bindings/swift/TreeSitterCSVTests"
        )
    ],
    cLanguageStandard: .c11
)
